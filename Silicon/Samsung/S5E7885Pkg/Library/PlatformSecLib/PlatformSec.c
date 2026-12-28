/**
  Copyright (c) 2011-2012, ARM Limited. All rights reserved.
  SPDX-License-Identifier: BSD-2-Clause-Patent
**/

#include <Library/IoLib.h>
#include <Library/PlatformSecLib.h>
#include <Library/MemoryMapHelperLib.h>
#include <Library/ArmSmcLib.h>

#include "PlatformRegisters.h"

VOID
EnableFrameBufferWrites ()
{
  EFI_STATUS                   Status;
  EFI_MEMORY_REGION_DESCRIPTOR DeconRegion;

  // Locate "Decon" Memory Region
  Status = LocateMemoryRegionByName ("Decon", &DeconRegion);
  if (EFI_ERROR (Status)) {
    return;
  }

  // Configure Decon
  MmioWrite32 (DeconRegion.Address + HW_SW_TRIG_CONTROL, 0x1281);
}

VOID
UnlockAboxSmc ()
{
  ARM_SMC_ARGS AboxSmc = {0};
  UINT32       Val;
  UINTN        i;
  CONST UINTN  DispaudGates[] = {
    0x1480200C, 0x1480206C, 0x14802088, 0x14802090,
    0x14802098, 0x148020AC, 0x148020D0, 0x148020DC, 0x148020E4
  };
  CONST UINTN  DispaudQchs[] = {
    0x14803000, 0x1480300C, 0x14803034, 0x14803044, 0x1480304C
  };

  // Ensure PMU ABOX option & pad retention are enabled
  MmioOr32 (0x11C81308, 1);
  MmioOr32 (0x11C83048, 0x10000000);

  // Open LHM_AXI_D_ABOX in CMU_CORE
  Val = MmioRead32 (0x12002070);
  MmioWrite32 (0x12002070, (Val & ~(1U << 20)) | (1U << 21));
  MmioAnd32 (0x12003034, ~1U);

  // Open DISPAUD gates & Q-channels before EL3 ABOX unlock SMC
  for (i = 0; i < ARRAY_SIZE (DispaudGates); i++) {
    MmioOr32 (DispaudGates[i], (1U << 21));
  }
  for (i = 0; i < ARRAY_SIZE (DispaudQchs); i++) {
    Val = MmioRead32 (DispaudQchs[i]);
    MmioWrite32 (DispaudQchs[i], (Val & ~1U) | 2U);
  }

  // Request EL3 ABOX unlock (0x82000501) while DISPAUD is clocked
  MmioWrite32 (0x11C80814, 0);
  AboxSmc.Arg0 = 0x82000501;
  ArmCallSmc (&AboxSmc);

  // Clear SMMU_ABOX_CTRL (bypass) and record SMC return in ABOX_MAGIC
  MmioWrite32 (0x14A30000, 0);
  MmioWrite32 (0x11C80814, (UINT32)AboxSmc.Arg0);
}


VOID
UnlockWlbtSmc ()
{
  ARM_SMC_ARGS WlbtSmc = {0};

  WlbtSmc.Arg0 = 0x82000710;
  WlbtSmc.Arg1 = 0;
  WlbtSmc.Arg2 = 0xE9000000;
  WlbtSmc.Arg3 = 0x400000;
  ArmCallSmc (&WlbtSmc);
  MmioWrite32 (0xE9000000, (UINT32)WlbtSmc.Arg0);
}

VOID
PlatformInitialize ()
{
  // Enable Frame Buffer Writes
  EnableFrameBufferWrites ();

  // Unlock ABOX via EL3 SMC
  UnlockAboxSmc ();
    // Unlock WLBT via EL3 SMC
  UnlockWlbtSmc ();

}
