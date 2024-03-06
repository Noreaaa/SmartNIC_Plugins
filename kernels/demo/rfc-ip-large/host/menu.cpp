// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#include "menu.h"
#include <chrono>
#include <thread>
#include <atomic>
#include <iomanip>

void Menu::operator()()
{
    std::cout << "rfc781demo command line - v1\n";
    std::cout << "Type 'commands' for a list of recognised commands\n\n";

    while (Running && !std::cin.eof())
    {
        // Issue prompt
        std::cout << Prompt;

        // Read input
        std::string Line;
        std::getline(std::cin, Line);

        // Setup as a stream to help with parsing
        Stream.clear();
        Stream.str(Line);

        // Extract command
        std::string Command;
        Stream >> Command;

        // Ignore empty input
        if (Command.size() == 0)
        {
            continue;
        }

        // Identify (and execute) command
        bool InvalidCommand = true;
        for (auto CurrCommand : CommandList)
        {
            if (CurrCommand.Name == Command)
            {
                CurrCommand.Action(*this);
                InvalidCommand = false;
            }
        }

        if (InvalidCommand)
        {
            std::cout << "Unrecognised command '" << Command << "'\n";
            std::cout << "Type 'commands' for a list of recognised commands\n";
        }
    }
}

void Menu::Commands(Menu& Obj)
{
    for (auto CurrCommand : Obj.CommandList)
    {
        std::cout << " - " << CurrCommand.Name << "\n";
    }
}

void Menu::Help(Menu& Obj)
{
    std::string Command;

    Obj.Stream >> Command;
    if (Command.size() == 0)
    {
        std::cout << "Error - Expected a parameter.  Type 'commands' for a list of recognised values\n";
        return;
    }

    for (auto CurrCommand : Obj.CommandList)
    {
        if (CurrCommand.Name == Command)
        {
            std::cout << " - Name:\t" << CurrCommand.Name << "\n";
            std::cout << " - Description:\t" << CurrCommand.Description << "\n";
            std::cout << " - Syntax:\t" << CurrCommand.Syntax << "\n";
            std::cout << " - Example:\t" << CurrCommand.Example << "\n";
            return;
        }
    }

    std::cout << "Parameter '" << Command << "' is not a recognised commands\n";
}


void Menu::Directions(Menu&)
{
    std::cout << "Supported values for the 'direction' command field are:\n";
    std::cout << " - tx\n";
    std::cout << " - rx\n";
}

void Menu::Tables(Menu& Obj)
{
    Rfc781demo *InstancePtr = Obj.GetDirection();
    if (InstancePtr)
    {
        std::vector<std::string> TableNames;
        InstancePtr->GetTableNames(TableNames);
        std::cout << "Supported values for the 'table' command field are:\n";
        for (auto TableName : TableNames)
        {
            std::cout << " - " << TableName << "\n";
        }
    }
}

void Menu::Insert(Menu& Obj)
{
    int n = 0;
    Rfc781demo *InstancePtr = Obj.GetDirection();
    if (InstancePtr)
    {
        std::string TableName;
        Obj.Stream >> TableName;

        IpV4Address Address;
        Obj.Stream >> Address;
        Obj.Stream >> n;

	for (int i=0; i<n; i++) {
	    std::cout<<Address<<"\n";
            InstancePtr->Insert(TableName, Address);
	    Address.address_inc(1);
	}
    }
}

void Menu::Replace(Menu& Obj)
{
    Rfc781demo *InstancePtr = Obj.GetDirection();
    if (InstancePtr)
    {
        std::string TableName;
        Obj.Stream >> TableName;

        IpV4Address OldAddress;
        Obj.Stream >> OldAddress;

        IpV4Address NewAddress;
        Obj.Stream >> NewAddress;

        InstancePtr->Replace(TableName, OldAddress, NewAddress);
    }
}

void Menu::Delete(Menu& Obj)
{
    Rfc781demo *InstancePtr = Obj.GetDirection();
    if (InstancePtr)
    {
        std::string TableName;
        Obj.Stream >> TableName;

        IpV4Address Address;
        Obj.Stream >> Address;

        InstancePtr->Delete(TableName, Address);
    }
}

void Menu::Reset(Menu& Obj)
{
    std::string Direction;
    Rfc781demo *InstancePtr = Obj.GetDirection(&Direction);
    if (InstancePtr)
    {
        std::string TableName;
        Obj.Stream >> TableName;

        InstancePtr->Reset(TableName);
    }
    else if (Direction.empty())
    {
        Obj.Rx.Reset({});
        Obj.Tx.Reset({});
    }
    else
    {
        std::cout << "Unrecognised direction '" << Direction << "\n'";
    }
}

void Menu::Counters(Menu& Obj)
{
    Rfc781demo *InstancePtr = Obj.GetDirection();
    if (InstancePtr)
    {
        auto counters = InstancePtr->ReadCounters();
        if (counters.first == 0)
        {
            std::cout << "IPV4: " << counters.second.Ipv4 << "\n";
            std::cout << "Timestamped: " << counters.second.TstampMod << "\n";
            std::cout << "Dropped: " << counters.second.Drop << "\n";
        }

        std::string Reset;
        Obj.Stream >> Reset;
        if (Reset.size() != 0)
        {
            if (Reset == "reset")
            {
                InstancePtr->ClearCounters();
                std::cout << "Counters reset\n";
            }
            else
            {
                std::cout << "Ignoring unrecognised option '" << Reset << "'\n";
            }
        }
    }
}

void Menu::Poll(Menu& Obj)
{
    unsigned Limit = 0;
    std::string CounterLabels = "   TX_IPV4 TX_TIMESTAMPED TX_DROPPED |    RX_IPV4 RX_TIMESTAMPED RX_DROPPED";

    Obj.Stream >> Limit;
    if (Limit)
    {
        unsigned Iterations = 0;
        std::cout << "Polling all counters " << Limit << " times\n";
        std::cout << CounterLabels << "\n";

        while (Iterations++ < Limit)
        {
            Obj.DumpCounters();
            std::this_thread::sleep_for(std::chrono::seconds(1));
        }

        std::cout << "\n";
    }
    else
    {
        std::atomic<bool> Waiting(true);
        auto WaitingThread = std::thread([&]
        {
            std::string Line;
            getline(std::cin, Line);
            Waiting = false;
        });

        std::cout << "Polling all counters - press 'Enter' to stop\n";
        std::cout << CounterLabels << "\n";

        // Repeat until user interrupts by unblocking the above thread
        while (Waiting)
        {
            Obj.DumpCounters();
            std::this_thread::sleep_for(std::chrono::seconds(1));
        }

        WaitingThread.join();
    }
}

void Menu::Sleep(Menu& Obj)
{
    unsigned Duration;

    Obj.Stream >> Duration;
    std::this_thread::sleep_for(std::chrono::milliseconds(Duration));
}

void Menu::Quit(Menu& Obj)
{
    Obj.Running = false;
}

Rfc781demo* Menu::GetDirection(std::string *ActualValue)
{
    Rfc781demo* Result = nullptr;

    std::string Direction;
    Stream >> Direction;
    if (ActualValue)
    {
        *ActualValue = Direction;
    }
    if (Direction == "tx")
    {
        Result = &Tx;
    }
    else if (Direction == "rx")
    {
        Result = &Rx;
    }
    else if (!ActualValue)
    {
        std::cout << "Unrecognised direction '" << Direction << "\n'";
    }

    return Result;
}

void Menu::DumpCounters()
{
    // Read all counters
    auto TxCounters = Tx.ReadCounters();
    auto RxCounters = Rx.ReadCounters();

    if (TxCounters.first + RxCounters.first == 0)
    {
        // Pretty print all values
        std::cout << "\r";
        std::cout << std::setw(10) << TxCounters.second.Ipv4 << "     ";
        std::cout << std::setw(10) << TxCounters.second.TstampMod << " ";
        std::cout << std::setw(10) << TxCounters.second.Drop << " | ";

        std::cout << std::setw(10) << RxCounters.second.Ipv4 << "     ";
        std::cout << std::setw(10) << RxCounters.second.TstampMod << " ";
        std::cout << std::setw(10) << RxCounters.second.Drop;
        std::cout.flush();
    }
}
