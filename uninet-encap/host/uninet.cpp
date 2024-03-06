// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// SECTION: Header includes
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

#include "uninet.h"
#include "../meta/uninet.h"
#include <stdexcept>
#include <algorithm>
#include <sstream>
#include <cstring>

using SmartNic::ProtectionDomain;
using SmartNic::Extension;

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// uninet definition
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

uninet::uninet(ProtectionDomain &Pd, Direction Dir)
    : Ext{Pd, Uuid(Dir)}
{
    // Create Table objects for each table in the provided configuration
    TableMap["MATCH_UNINET"] = {UNINET_TABLE_MATCH};
    TableMap["BLACKLIST_UNINET"] = {UNINET_TABLE_BLACKLIST};
}

const uint8_t* uninet::Uuid(Direction Dir)
{
    switch (Dir)
    {
        case Direction::TX:
            return XSN_UNINET_TX_PLUGIN;
        case Direction::RX:
            return XSN_UNINET_RX_PLUGIN; 
    }

    throw std::runtime_error("Invalid direction argument for uninet.");
}

int uninet::DoTableOp(uint8_t Table, uint8_t Op, const IpV4Address &Entry)
{
    xsn_uninet_table_op msg = {
        Table,              //table_id
        Op,                 //op
        0,                  //unused
        Entry.Uint32t()     //key
    };

    return Ext.SendMessage(XSN_UNINET_TABLE_OP,
                           &msg, sizeof(msg));
}

int uninet::DoCounterOp(xsn_uninet_read_counters &msg)
{
    return Ext.SendMessage(XSN_UNINET_READ_COUNTERS,
                           &msg, sizeof(msg));
}

void uninet::GetTableNames(std::vector<std::string> &TableNames)
{
    TableNames.clear();
    for (auto Instance : TableMap)
    {
        TableNames.push_back(Instance.first);
    }
}

void uninet::Insert(std::string TableName, IpV4Address &Entry)
{
    auto It = TableMap.find(TableName);
    if (It == TableMap.end())
    {
        std::cout << "Unrecognised table name '" << TableName << "'\n";
        return;
    }

    Table &Instance = It->second;

    int Result = this->DoTableOp(Instance.Id, UNINET_OP_INSERT, Entry);
    if (Result != 0)
    {
        std::cout << "Entry insertion failed: " << std::strerror(-Result) << "\n";
        return;
    }
}

void uninet::Replace(std::string TableName, IpV4Address &OldEntry, IpV4Address &NewEntry)
{
    this->Delete(TableName, OldEntry);
    this->Insert(TableName, NewEntry);
}

void uninet::Delete(std::string TableName, IpV4Address &Entry)
{
    auto It = TableMap.find(TableName);
    if (It == TableMap.end())
    {
        std::cout << "Unrecognised table name '" << TableName << "'\n";
        return;
    }

    Table &Instance = It->second;

    int Result = this->DoTableOp(Instance.Id, UNINET_OP_DELETE, Entry);
    if (Result != 0)
    {
        std::cout << "Entry deletion failed: " << std::strerror(-Result) << "\n";
        return;
    }
}

void uninet::Reset(std::string TableName)
{
    int Result;

    if (TableName.empty())
    {
        Result = this->DoTableOp(UNINET_TABLE_MATCH, UNINET_OP_RESET, {});
        if (Result == 0)
        {
            Result = this->DoTableOp(UNINET_TABLE_BLACKLIST, UNINET_OP_RESET, {});
        }
    }
    else
    {
        auto It = TableMap.find(TableName);
        if (It == TableMap.end())
        {
            std::cout << "Unrecognised table name '" << TableName << "'\n";
            return;
        }

        Table &Instance = It->second;

        Result = this->DoTableOp(Instance.Id, UNINET_OP_RESET, {});
    }
    if (Result != 0)
    {
        std::cout << "Table reset failed: " << std::strerror(-Result) << "\n";
        return;
    }
}

std::pair<int, uninet::CounterValues> uninet::ReadCounters()
{
    CounterValues Values;
    xsn_uninet_read_counters payload = {};

    int Result = this->DoCounterOp(payload);
    if (Result < 0)
    {
        std::cout << "Could not read counters: " << std::strerror(-Result) << "\n";
    }
    else
    {
        Values = {
            .Ipv4 = payload.ipv4,
            .Drop = payload.drop,
            .TstampMod = payload.tstamp_mod
        };
    }
    
    return {Result, Values};
}

void uninet::ClearCounters()
{
    xsn_uninet_read_counters payload = {
        .do_reset = 1
    };

    int Result = this->DoCounterOp(payload);
    if (Result < 0)
    {
        std::cout << "Could not clear counter: " << std::strerror(-Result) << "\n";
    }
}
