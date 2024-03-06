// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include "smartnic.h"

#include <stdexcept>
#include <fstream>
#include <cstring>

using SmartNic::DriverHandle;
using SmartNic::ProtectionDomain;
using SmartNic::Extension;

using namespace std::string_literals;

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// ef_vi driver handle definition
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

DriverHandle::DriverHandle()
{
    int Result = ef_driver_open(&DHandle);
    if (Result != 0)
    {
        throw std::runtime_error("Could not open ef driver handle: "s
                                 + std::strerror(-Result));
    }
}

DriverHandle::~DriverHandle()
{
    int Result = ef_driver_close(DHandle);
    if (Result < 0)
    {
        std::cout << "Error freeing ef driver handle: " << std::strerror(-Result) << "\n";
    }
}

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// ef_vi protection domain definition
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

ProtectionDomain::ProtectionDomain(DriverHandle &DHandle, unsigned DeviceIndex)
    : DHandle{DHandle}
{
    int Result = ef_pd_alloc(Pd(), Dh(), DeviceIndex, EF_PD_DEFAULT);
    if (Result != 0)
    {
        throw std::runtime_error("Could not allocate ef protection domain: "s
                                 + std::strerror(-Result));
    }
}

ProtectionDomain::~ProtectionDomain()
{
    int Result = ef_pd_free(Pd(), Dh());
    if (Result < 0)
    {
        std::cout << "Error freeing ef protection domain: " << std::strerror(-Result) << "\n";
    }
}

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// ef_vi extension definition
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

Extension::Extension(ProtectionDomain &ProtDomain, const ef_uuid_t Uuid)
{
    // Open handle to our extension
    enum ef_ext_flags ext_flags = static_cast<enum ef_ext_flags>(0);
    int Result = ef_extension_open(ProtDomain.Pd(), ProtDomain.Dh(),
                                   Uuid, ext_flags, &ExtensionHandle);
    if (Result != 0) {
        throw std::runtime_error("Could not open handle to the extension: "s
                                             + std::strerror(-Result));
    }
}

int Extension::SendMessage(uint32_t Message, void* Payload, size_t PayloadSize)
{
    return ef_extension_send_message(ExtensionHandle,
                                     Message,
                                     Payload, PayloadSize, 0);
}

Extension::~Extension()
{
    int Result = ef_extension_close(ExtensionHandle);
    if (Result < 0)
    {
        std::cout << "Error closing extension handle: " << std::strerror(-Result) << "\n";
    }
}

