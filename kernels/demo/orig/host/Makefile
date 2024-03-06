# SPDX-License-Identifier: Apache-2.0
# X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

# NB: this makefile dual-operates as both a standalone makefile and an
# inclusion within the PDK makefile
rfc781demo_SRCDIR := $(dir $(lastword $(MAKEFILE_LIST)))
ifdef BUILD_DIR
rfc781demo_BUILD_DIR := $(BUILD_DIR)/
endif
rfc781demo_OBJ_DIR := $(rfc781demo_BUILD_DIR)obj/
rfc781demo_LDFLAGS := -lciul1
ifdef ONLOAD_TREE
rfc781demo_INCLUDE := -I$(ONLOAD_TREE)/src/include
rfc781demo_LDFLAGS := -L$(ONLOAD_TREE)/build/gnu_x86_64/lib/ciul $(rfc781demo_LDFLAGS)
endif
rfc781demo_CXXFLAGS := -Wall -Wextra -Wno-missing-field-initializers \
                       -Og -g -std=c++14 -pthread $(rfc781demo_INCLUDE)

rfc781demo_SOURCES := $(wildcard $(rfc781demo_SRCDIR)*.cpp)
rfc781demo_OBJ := $(patsubst $(rfc781demo_SRCDIR)%.cpp,$(rfc781demo_OBJ_DIR)%.o,$(rfc781demo_SOURCES))
rfc781demo_TARGET := $(rfc781demo_BUILD_DIR)rfc781demo

.PHONY: clean require-onload-tree host

host: $(rfc781demo_TARGET)

$(rfc781demo_TARGET): $(rfc781demo_OBJ)
	@mkdir -p $(@D)
	g++ $(rfc781demo_CXXFLAGS) -o $@ $^ $(rfc781demo_LDFLAGS)

$(rfc781demo_OBJ) : $(rfc781demo_OBJ_DIR)%.o : $(rfc781demo_SRCDIR)%.cpp | require-onload-tree
	@mkdir -p $(@D)
	g++ -c -MD -MP $(rfc781demo_CXXFLAGS) -o $@ $<

-include $(patsubst %.o,%.d,$(rfc781demo_OBJ))

ifndef BUILD_DIR
clean:
	rm -f $(rfc781demo_TARGET) $(rfc781demo_OBJ) $(patsubst %.o,%.d,$(rfc781demo_OBJ))
endif

require-onload-tree:
	@echo|gcc $(rfc781demo_INCLUDE) -E -include etherfabric/smartnic_exts.h -o /dev/null - 2>/dev/null || (echo Onload not found: either use onload_install or pass ONLOAD_TREE to this makefile && false)
