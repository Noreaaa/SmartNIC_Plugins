// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// SECTION: Header includes
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

#include "rfc781demo.h"
#include "../meta/rfc781demo.h"
#include <stdexcept>
#include <algorithm>
#include <sstream>
#include <cstring>

using SmartNic::ProtectionDomain;
using SmartNic::Extension;

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Rfc781demo definition
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

Rfc781demo::Rfc781demo(ProtectionDomain &Pd, Direction Dir)
    : Ext{Pd, Uuid(Dir)}
{
    // Create Table objects for each table in the provided configuration
    TableMap["MATCH_RFC781"] = {RFC781DEMO_TABLE_MATCH};
    TableMap["BLACKLIST_RFC781"] = {RFC781DEMO_TABLE_BLACKLIST};
    TableMap["BLACKLIST_RFC781_1"] = {RFC781DEMO_TABLE_BLACKLIST_1};
    TableMap["BLACKLIST_RFC781_2"] = {RFC781DEMO_TABLE_BLACKLIST_2};
    TableMap["BLACKLIST_RFC781_3"] = {RFC781DEMO_TABLE_BLACKLIST_3};
    TableMap["BLACKLIST_RFC781_4"] = {RFC781DEMO_TABLE_BLACKLIST_4};
    TableMap["BLACKLIST_RFC781_5"] = {RFC781DEMO_TABLE_BLACKLIST_5};
    TableMap["BLACKLIST_RFC781_6"] = {RFC781DEMO_TABLE_BLACKLIST_6};
    TableMap["BLACKLIST_RFC781_7"] = {RFC781DEMO_TABLE_BLACKLIST_7};
    TableMap["BLACKLIST_RFC781_8"] = {RFC781DEMO_TABLE_BLACKLIST_8};
}

const uint8_t* Rfc781demo::Uuid(Direction Dir)
{
    switch (Dir)
    {
        case Direction::TX:
            return XSN_RFC781DEMO_TX_PLUGIN;
        case Direction::RX:
            return XSN_RFC781DEMO_RX_PLUGIN; 
    }

    throw std::runtime_error("Invalid direction argument for Rfc781demo.");
}

int Rfc781demo::DoTableOp(uint8_t Table, uint8_t Op, const IpV4Address &Entry)
{
    xsn_rfc781demo_table_op msg = {
        Table,              //table_id
        Op,                 //op
        0,                  //unused
        Entry.Uint32t()     //key
    };

    return Ext.SendMessage(XSN_RFC781DEMO_TABLE_OP,
                           &msg, sizeof(msg));
}

int Rfc781demo::DoCounterOp(xsn_rfc781demo_read_counters &msg)
{
    return Ext.SendMessage(XSN_RFC781DEMO_READ_COUNTERS,
                           &msg, sizeof(msg));
}

void Rfc781demo::GetTableNames(std::vector<std::string> &TableNames)
{
    TableNames.clear();
    for (auto Instance : TableMap)
    {
        TableNames.push_back(Instance.first);
    }
}

void Rfc781demo::Insert(std::string TableName, IpV4Address &Entry)
{
    auto It = TableMap.find(TableName);
    std::cout<<"table is:: "<<unsigned(It->second.Id)<<"\n";
    if (It == TableMap.end())
    {
        std::cout << "Unrecognised table name '" << TableName << "'\n";
        return;
    }

    Table &Instance = It->second;

    int Result = this->DoTableOp(Instance.Id, RFC781DEMO_OP_INSERT, Entry);
    if (Result != 0)
    {
        std::cout << "Entry insertion failed: " << std::strerror(-Result) << "\n";
        return;
    }
}

void Rfc781demo::Replace(std::string TableName, IpV4Address &OldEntry, IpV4Address &NewEntry)
{
    this->Delete(TableName, OldEntry);
    this->Insert(TableName, NewEntry);
}

void Rfc781demo::Delete(std::string TableName, IpV4Address &Entry)
{
    auto It = TableMap.find(TableName);
    if (It == TableMap.end())
    {
        std::cout << "Unrecognised table name '" << TableName << "'\n";
        return;
    }

    Table &Instance = It->second;

    int Result = this->DoTableOp(Instance.Id, RFC781DEMO_OP_DELETE, Entry);
    if (Result != 0)
    {
        std::cout << "Entry deletion failed: " << std::strerror(-Result) << "\n";
        return;
    }
}

void Rfc781demo::Reset(std::string TableName)
{
    int Result;

    if (TableName.empty())
    {
        Result = this->DoTableOp(RFC781DEMO_TABLE_MATCH, RFC781DEMO_OP_RESET, {});
        if (Result == 0)
        {
            Result = this->DoTableOp(RFC781DEMO_TABLE_BLACKLIST, RFC781DEMO_OP_RESET, {});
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

        Result = this->DoTableOp(Instance.Id, RFC781DEMO_OP_RESET, {});
    }
    if (Result != 0)
    {
        std::cout << "Table reset failed: " << std::strerror(-Result) << "\n";
        return;
    }
}

std::pair<int, Rfc781demo::CounterValues> Rfc781demo::ReadCounters()
{
    CounterValues Values;
    xsn_rfc781demo_read_counters payload = {};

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

void Rfc781demo::ClearCounters()
{
    xsn_rfc781demo_read_counters payload = {
        .do_reset = 1
    };

    int Result = this->DoCounterOp(payload);
    if (Result < 0)
    {
        std::cout << "Could not clear counter: " << std::strerror(-Result) << "\n";
    }
}
