SIM ?= icarus
TOPLEVEL_LANG ?= verilog

VERILOG_SOURCES = \
    $(PWD)/rtl/compute/mac_unit.v \
    $(PWD)/rtl/compute/processing_element.v \
    $(PWD)/rtl/array/skew_buffer_2x2.v \
    $(PWD)/rtl/array/systolic_array_2x2.v

COCOTB_TOPLEVEL = systolic_array_2x2
COCOTB_TEST_MODULES = test_systolic_array_2x2

export PYTHONPATH := $(PWD)/tb/cocotb

COMPILE_ARGS += -g2012 -Wall

include $(shell cocotb-config --makefiles)/Makefile.sim