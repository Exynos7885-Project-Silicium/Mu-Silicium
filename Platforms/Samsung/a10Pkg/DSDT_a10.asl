DefinitionBlock ("DSDT.aml", "DSDT", 2, "SAMSUN", "S5E7885 ", 3)
{
    Scope (\_SB)
    {
        Device (CPU0)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 0)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU1)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 1)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU2)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 2)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU3)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 3)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU4)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 4)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU5)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 5)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU6)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 6)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU7)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 7)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (GPI0)
        {
            Name (_HID, "EXNS7881")
            Name (_UID, 0)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x11CB0000, 0x00001000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x20 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x21 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x22 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x23 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x24 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x25 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x26 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x27 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x28 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x29 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2B }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2C }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2D }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2E }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) { 0x2F }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x30 }
            })
            Method (GCNT, 0, NotSerialized)
            {
                Return (45)
            }
        }

        Device (GPI1)
        {
            Name (_HID, "EXNS7880")
            Name (_UID, 1)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x148F0000, 0x00001000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xA2 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xA2 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xA2 }
            })
            Method (GCNT, 0, NotSerialized)
            {
                Return (24)
            }
        }

        Device (GPI2)
        {
            Name (_HID, "EXNS7880")
            Name (_UID, 2)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x13430000, 0x00001000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xB6 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xB6 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xB6 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0xB6 }
            })
            Method (GCNT, 0, NotSerialized)
            {
                Return (32)
            }
        }

        Device (GPI3)
        {
            Name (_HID, "EXNS7880")
            Name (_UID, 3)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x139B0000, 0x00001000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, , , ) { 0x12A }
            })
            Method (GCNT, 0, NotSerialized)
            {
                Return (136)
            }
        }

        Device (BTNS)
        {
            Name (_HID, "ACPI0011")
            Name (_UID, Zero)

            Name (_CRS, ResourceTemplate ()
            {
                GpioInt (Edge, ActiveBoth, ExclusiveAndWake, PullNone,
                    0x0BB8, "\\_SB.GPI0", 0, ResourceConsumer, , )
                {
                    0x001F
                }

                GpioInt (Edge, ActiveBoth, Exclusive, PullNone,
                    0x0BB8, "\\_SB.GPI0", 0, ResourceConsumer, , )
                {
                    0x001D
                }

                GpioInt (Edge, ActiveBoth, Exclusive, PullNone,
                    0x0BB8, "\\_SB.GPI0", 0, ResourceConsumer, , )
                {
                    0x001E
                }
            })

            Name (_DSD, Package (0x02)
            {
                ToUUID ("FA6BD625-9CE8-470D-A2C7-B3CA36C4282E"),
                Package (0x04)
                {
                    Package (0x05)
                    {
                        0, 1, 0, 0x01, 0x0D
                    },

                    Package (0x05)
                    {
                        1, 0, 1, 0x01, 0x81
                    },

                    Package (0x05)
                    {
                        1, 1, 1, 0x0C, 0xE9
                    },

                    Package (0x05)
                    {
                        1, 2, 1, 0x0C, 0xEA
                    }
                }
            })
        }

        Device (MMC0)
        {
            Name (_HID, "EXNS000A")
            Name (_UID, 0)
            Name (_CCA, 0)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x13500000, 0x00002000)

                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, ) { 0xB2 }
            })

            Name (_DSD, Package () {
                ToUUID ("DAFFD814-6EBA-4D8C-8A91-BC9BBF4AA301"),

                Package () {
                    Package () { "fifo-depth",        0x40 },
                    Package () { "clock-frequency",   100000000 },
                    Package () { "max-frequency",     800000000 },
                    Package () { "bus-width",         8 },
                    Package () { "cap-mmc-highspeed", 1 },
                    Package () { "sd-uhs-ddr50",      1 },
                    Package () { "sd-uhs-sdr50",      1 },
                    Package () { "sd-uhs-sdr104",     1 },
                    Package () { "broken-cd",         1 },
                    Package () { "mmc-hs200-1_8v",    1 },
                }
            })

            Method (_DIS, 0, NotSerialized) {}
            Method (_STA, 0, NotSerialized) { Return (0x0F) }

            Device (EMMC)
            {
                Name (_ADR, 8)
                Name (_RMV, 0)
            }
        }

        Device (HSI5)
        {
            Name (_HID, "EXNS7883")
            Name (_UID, 5)
            Name (_CCA, Zero)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x13930000, 0x00001000)
                Memory32Fixed (ReadWrite, 0x10032000, 0x00001000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, , , )
                {
                    300
                }

                PinFunction (Exclusive, PullUp, 2,
                    "\\_SB.GPI3", 0, ResourceConsumer, , )
                {
                    0x82,
                    0x83
                }
            })

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (TSP0)
        {
            Name (_HID, "SECS0001")
            Name (_UID, Zero)

            Name (_CRS, ResourceTemplate ()
            {
                I2cSerialBus (
                    0x48,
                    ControllerInitiated,
                    400000,
                    AddressingMode7Bit,
                    "\\_SB.HSI5",
                    0,
                    ResourceConsumer,
                    ,
                )
                GpioInt (Level, ActiveLow, Exclusive, PullNone, 0,
                    "\\_SB.GPI0", 0, ResourceConsumer, , )
                {
                    0x10
                }
                GpioIo (Exclusive, PullNone, 0, 0, IoRestrictionOutputOnly,
                    "\\_SB.GPI3", 0, ResourceConsumer, , )
                {
                    0x59
                }
            })

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (I2C3)
        {
            Name (_HID, "EXNS7882")
            Name (_UID, 3)

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }

            // Open I2C3_PCLK & configure GPP3-0/1 pinmux before S5E7885I2c.sys starts
            OperationRegion (CTOP, SystemMemory, 0x1206207C, 0x04)
            Field (CTOP, DWordAcc, NoLock, Preserve) { CT3P, 32 }

            OperationRegion (CPER, SystemMemory, 0x1001201C, 0x30)
            Field (CPER, DWordAcc, NoLock, Preserve)
            {
                CPB1, 32,
                Offset (0x28),
                CPI3, 32
            }

            OperationRegion (GPP3, SystemMemory, 0x139B0080, 0x0C)
            Field (GPP3, DWordAcc, NoLock, Preserve)
            {
                P3CN, 32,
                Offset (0x08),
                P3PD, 32
            }

            Method (_INI, 0, NotSerialized)
            {
                If ((CT3P & 0x00100000) && !(CT3P & 0x00200000))
                {
                    CT3P |= 0x00200000
                }
                If ((CPB1 & 0x00100000) && !(CPB1 & 0x00200000))
                {
                    CPB1 |= 0x00200000
                }
                If ((CPI3 & 0x00100000) && !(CPI3 & 0x00200000))
                {
                    CPI3 |= 0x00200000
                }
                P3CN = ((P3CN & 0xFFFFFF00) | 0x22)
                P3PD = ((P3PD & 0xFFFFFFF0) | 0x0F)
            }

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x13860000, 0x00001000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 283 }
            })
        }

        Device (ABOX)
        {
            Name (_HID, "EXNS788A")
            Name (_UID, 0)

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()
            {
                // ABOX core + RDMA0 + SPUS + UAIF3
                Memory32Fixed (ReadWrite, 0x14A50000, 0x00003000)
                // CMU_DISPAUD (PLL_AUD, dividers, gates)
                Memory32Fixed (ReadWrite, 0x14800000, 0x00004000)
                // ABOX_GIC (GICD / GICC)
                Memory32Fixed (ReadWrite, 0x14AF1000, 0x00001000)
                Memory32Fixed (ReadWrite, 0x14AF2000, 0x00001004)
                // ABOX_GIC -> AP SPI 119 (GSIV 151)
                Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive) { 151 }
                // Silicon Mitus SMA1301 Speaker Amp @ 0x1E on I2C3 (400 kHz)
                I2CSerialBusV2 (0x001E, ControllerInitiated, 400000,
                    AddressingMode7Bit, "\\_SB.I2C3",
                    0x00, ResourceConsumer, , Exclusive)
            })
        }
        
        Device (WLBT)
        {
            Name (_HID, "EXNS788B")
            Name (_UID, 0)

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()
            {
                // WLBT R4 Mailbox
                Memory32Fixed (ReadWrite, 0x120C0000, 0x00001000)
                // WLBT M4 Mailbox
                Memory32Fixed (ReadWrite, 0x120E0000, 0x00001000)
                // PMU_ALIVE (WIFI_CTRL_NS / WIFI_CTRL_S / WIFI2AP_MEM_CONFIG)
                Memory32Fixed (ReadWrite, 0x11C80000, 0x00010000)
                // MBOX (SPI 57 -> GSIV 89), ALIVE (SPI 21 -> GSIV 53), WDOG (SPI 286 -> GSIV 318)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 89 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 53 }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 318 }
            })
        }

    }
}
