# SPDX-License-Identifier: Apache-2.0
# X-SPDX-Copyright-Text: (c) Copyright 2021 Xilinx, Inc.

# NB: this makefile dual-operates as both a standalone makefile and an
# inclusion within the PDK makefile
uninet_SRCDIR := $(dir $(lastword $(MAKEFILE_LIST)))
ifdef BUILD_DIR
uninet_BUILD_DIR := $(BUILD_DIR)/
endif
uninet_OBJ_DIR := $(uninet_BUILD_DIR)obj/
uninet_LDFLAGS := -lciul1
ifdef ONLOAD_TREE
uninet_INCLUDE := -I$(ONLOAD_TREE)/src/include
uninet_LDFLAGS := -L$(ONLOAD_TREE)/build/gnu_x86_64/lib/ciul $(uninet_LDFLAGS)
endif
uninet_CXXFLAGS := -Wall -Wextra -Wno-missing-field-initializers \
                       -Og -g -std=c++14 -pthread $(uninet_INCLUDE)

uninet_SOURCES := $(wildcard $(uninet_SRCDIR)*.cpp)
uninet_OBJ := $(patsubst $(uninet_SRCDIR)%.cpp,$(uninet_OBJ_DIR)%.o,$(uninet_SOURCES))
uninet_TARGET := $(uninet_BUILD_DIR)uninet

.PHONY: clean require-onload-tree host

host: $(uninet_TARGET)

$(uninet_TARGET): $(uninet_OBJ)
	@mkdir -p $(@D)
	g++ $(uninet_CXXFLAGS) -o $@ $^ $(uninet_LDFLAGS)

$(uninet_OBJ) : $(uninet_OBJ_DIR)%.o : $(uninet_SRCDIR)%.cpp | require-onload-tree
	@mkdir -p $(@D)
	g++ -c -MD -MP $(uninet_CXXFLAGS) -o $@ $<

-include $(patsubst %.o,%.d,$(uninet_OBJ))

ifndef BUILD_DIR
clean:
	rm -f $(uninet_TARGET) $(uninet_OBJ) $(patsubst %.o,%.d,$(uninet_OBJ))
endif

require-onload-tree:
	@echo|gcc $(uninet_INCLUDE) -E -include etherfabric/smartnic_exts.h -o /dev/null - 2>/dev/null || (echo Onload not found: either use onload_install or pass ONLOAD_TREE to this makefile && false)
