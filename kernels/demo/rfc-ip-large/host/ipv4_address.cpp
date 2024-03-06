// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include "ipv4_address.h"

IpV4Address::IpV4Address()
{
    // Set all the bytes to well defined values
    Value[0] = 0;
    Value[1] = 0;
    Value[2] = 0;
    Value[3] = 0;
}

IpV4Address::IpV4Address(const IpV4Address &Address)
{
    // Set all the bytes to the specified values
    Value[0] = Address.Value[0];
    Value[1] = Address.Value[1];
    Value[2] = Address.Value[2];
    Value[3] = Address.Value[3];
}

IpV4Address::IpV4Address(uint8_t A, uint8_t B, uint8_t C, uint8_t D)
{
    // Set all the bytes to the specified values
    Value[0] = A;
    Value[1] = B;
    Value[2] = C;
    Value[3] = D;
}

uint32_t IpV4Address::Uint32t() const
{
    uint32_t result;
    memcpy(&result, Value, 4);
    return result;
}

void IpV4Address::address_inc(int i)
{
    uint32_t result;
    memcpy(&result, Value, 4);
    result += i;
    memcpy(Value, &result, 4);
}

bool operator==(const IpV4Address &Left, const IpV4Address &Right)
{
    // Check that each byte pair matches
    if (Left.Value[0] == Right.Value[0] &&
        Left.Value[1] == Right.Value[1] &&
        Left.Value[2] == Right.Value[2] &&
        Left.Value[3] == Right.Value[3])
    {
        return true;
    }

    return false;
}

std::ostream& operator<<(std::ostream& Out, const IpV4Address &Address)
{
    // Standard IPV4 address format is decimal values separated by '.' characters
    Out << (unsigned)Address.Value[0] << "."
        << (unsigned)Address.Value[1] << "."
        << (unsigned)Address.Value[2] << "."
        << (unsigned)Address.Value[3];
    return Out;
}

std::istream& operator>>(std::istream& In, IpV4Address &Address)
{
    unsigned A, B, C, D;
    char Dot;

    // Standard IPV4 address format is decimal values separated by '.' characters
    In >> A >> Dot >> B >> Dot >> C >> Dot >> D;

    Address.Value[0] = A;
    Address.Value[1] = B;
    Address.Value[2] = C;
    Address.Value[3] = D;

    return In;
}
