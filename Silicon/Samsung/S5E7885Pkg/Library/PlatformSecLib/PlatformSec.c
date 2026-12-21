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

  // Clear ABOX_MAGIC (PMU + 0x0814) and request EL3 ABOX unlock
  MmioWrite32 (0x11C80814, 0);
  AboxSmc.Arg0 = 0x82000501;
  ArmCallSmc (&AboxSmc);
}

VOID
PlatformInitialize ()
{
  // Enable Frame Buffer Writes
  EnableFrameBufferWrites ();

  // Unlock ABOX via EL3 SMC
  UnlockAboxSmc ();
}
