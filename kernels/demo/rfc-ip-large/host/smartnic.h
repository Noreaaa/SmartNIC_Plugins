// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#ifndef SMARTNIC_H
#define SMARTNIC_H

#include <cstdint>
#include <string>
#include <iostream>
#include <vector>
#include "etherfabric/smartnic_exts.h"
#include "etherfabric/base.h"
#include "etherfabric/pd.h"

namespace SmartNic
{

// Helper class to manage the lifetime of the ef_vi Driver Handle - a reference to
// interact with the device, which is required to allocate a Protection Domain and
// open a Extension Handle. (See SF-114063-CD).
class DriverHandle
{
    ef_driver_handle DHandle;
  public:
    DriverHandle();
    DriverHandle(const DriverHandle&) = delete;
    DriverHandle& operator = (const DriverHandle&) = delete;

    ef_driver_handle Dh() const { return DHandle; }

    ~DriverHandle();
};

// Helper class to manage the lifetime of a ef_vi Protection Domain, which identifies
// a separate address space for the DMA addresses passed to the adapter. It is used
// to protect multiple ef_vi applications from one another, or allow them to share
// resources. (See SF-114063-CD).
class ProtectionDomain
{
    DriverHandle& DHandle;
    ef_pd PDomain;
  public:
    ProtectionDomain(DriverHandle &Dh, unsigned DeviceIndex);
    ProtectionDomain(const ProtectionDomain&) = delete;
    ProtectionDomain& operator = (const ProtectionDomain&) = delete;

    ef_pd* Pd() { return &PDomain; }
    ef_driver_handle Dh() const { return DHandle.Dh(); }

    ~ProtectionDomain();
};

// Helper class to manage lifetime of a ef_vi Extension Handle, which allows interaction
// with a plugin loaded on the SmartNic. (See SF-123625-SW).
class Extension
{
    ef_extension* ExtensionHandle;
  public:
    Extension(ProtectionDomain &ProtDomain, const ef_uuid_t Uuid);
    Extension(const Extension&) = delete;
    Extension& operator = (const Extension&) = delete;
    int SendMessage(uint32_t Message, void* Payload, size_t PayloadSize);
    ~Extension();
};

}

#endif
