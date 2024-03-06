// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#ifndef IPV4_ADDRESS_H
#define IPV4_ADDRESS_H

#include <cstdint>
#include <iostream>
#include <cstring>

class IpV4Address
{
  public:
    uint8_t Value[4];   // An IPV4 address is commonly represented as 4 bytes

    IpV4Address();
    IpV4Address(const IpV4Address &Address);
    IpV4Address(uint8_t A, uint8_t B, uint8_t C, uint8_t D);

    uint32_t Uint32t() const;
    void address_inc(int i);

    friend bool operator==(const IpV4Address &Left, const IpV4Address &Right);
    friend std::ostream& operator<<(std::ostream& Out, const IpV4Address &Address);
    friend std::istream& operator>>(std::istream& In, IpV4Address &Address);
};

#endif
