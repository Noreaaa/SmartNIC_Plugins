// SPDX-License-Identifier: Apache-2.0
// X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

#ifndef MENU_H
#define MENU_H

#include "rfc781demo.h"
#include <unordered_map>
#include <string>
#include <sstream>
#include <functional>

class Menu
{
    bool Running{true};
    Rfc781demo& Tx;
    Rfc781demo& Rx;
    bool Verbose;
    std::string Prompt;
    std::stringstream Stream;

    Rfc781demo *GetDirection(std::string *ActualValue = nullptr);

    // Command handlers
    static void Commands(Menu& Obj);
    static void Help(Menu& Obj);
    static void Directions(Menu& Obj);
    static void Tables(Menu& Obj);
    static void Insert(Menu& Obj);
    static void Replace(Menu& Obj);
    static void Delete(Menu& Obj);
    static void Reset(Menu& Obj);
    static void Counters(Menu& Obj);
    static void Poll(Menu& Obj);
    static void Sleep(Menu& Obj);
    static void Quit(Menu& Obj);

    void DumpCounters();

    struct Command
    {
        std::function<void(Menu& Obj)> Action;
        std::string Name;
        std::string Description;
        std::string Syntax;
        std::string Example;
    };

    std::vector<Command> CommandList =
    {
        {
            Commands,
            "commands",
            "Display recognised commands",
            "commands",
            "commands"
        },
        {
            Help,
            "help",
            "Get command usage info",
            "help <command_name>",
            "help commands",
        },
        {
            Directions,
            "directions",
            "Display the supported values for the <direction> field in commands",
            "directions",
            "directions"
        },
        {
            Tables,
            "tables",
            "Display the tables available on the specified direction",
            "tables <direction>",
            "tables tx"
        },
        {
            Insert,
            "insert",
            "Insert an entry into the specified table",
            "insert <direction> <table> <ipv4_address>",
            "insert tx MATCH_RFC781 192.168.0.1"
        },
        {
            Replace,
            "replace",
            "Replace an entry in the specified table",
            "replace <direction> <table> <old_ipv4_address> <new_ipv4_address>",
            "replace tx MATCH_RFC781 192.168.0.1 192.168.0.2"
        },
        {
            Delete,
            "delete",
            "Delete an entry from the specified table",
            "delete <direction> <table> <ipv4_address>",
            "delete tx MATCH_RFC781 192.168.0.2"
        },
        {
            Reset,
            "reset",
            "Delete all table entries table",
            "reset [<direction> [<table>]]",
            "reset tx MATCH_RFC781"
        },
        {
            Counters,
            "counters",
            "Display counter values and optionally reset them after reading",
            "counters <direction> [reset]",
            "counters tx reset"
        },
        {
            Poll,
            "poll",
            "Poll counters each second, with an optional iteration limit",
            "poll [iterations]"
            "poll 5"
        },
        {
            Sleep,
            "sleep",
            "Sleep (units of milliseconds)",
            "sleep <duration>",
            "sleep 1000"
        },
        {
            Quit,
            "quit",
            "Quit the program",
            "quit",
            "quit"
        }
    };

  public:
    Menu(Rfc781demo &Tx, Rfc781demo &Rx, bool Verbose, std::string Prompt="> ") : Tx(Tx), Rx(Rx), Verbose(Verbose), Prompt(Prompt) {}
    void operator()();
};

#endif
