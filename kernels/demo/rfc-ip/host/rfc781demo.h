// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#ifndef RFC781DEMO_H
#define RFC781DEMO_H

#include "smartnic.h"
#include "ipv4_address.h"

#include <unordered_map>
#include <utility>

struct xsn_rfc781demo_read_counters;

// Helper class to interact with RFC781 plugin inside the SmartNIC
class Rfc781demo
{
  public:
    enum class Direction { RX, TX };

  private:
    struct Table
    {
        uint8_t Id;
    };

    SmartNic::Extension Ext;
    std::unordered_map<std::string, Table> TableMap;

    int DoTableOp(uint8_t Table, uint8_t Op, const IpV4Address &Entry);
    int DoCounterOp(xsn_rfc781demo_read_counters &msg);

    static const uint8_t* Uuid(Direction Dir);

  public:
    struct CounterValues
    {
      uint32_t Ipv4{0};
      uint32_t Drop{0};
      uint32_t TstampMod{0};
    };

    Rfc781demo(SmartNic::ProtectionDomain &Pd, Direction Dir);

    // Identify all tables
    void GetTableNames(std::vector<std::string> &TableNames);

    // Table manipulation
    void Insert(std::string TableName, IpV4Address &Entry);
    void Replace(std::string TableName, IpV4Address &OldEntry, IpV4Address &NewEntry);
    void Delete(std::string TableName, IpV4Address &Entry);
    void Reset(std::string TableName);

    // Counter manipulation
    std::pair<int, CounterValues> ReadCounters();
    void ClearCounters();
};

#endif
