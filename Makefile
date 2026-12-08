SRC = rtl/alu.v
TB  = tb/tb_alu.v

.PHONY: all sim wave clean

all: sim

build/sim.vvp: $(SRC) $(TB)
	mkdir -p build
	iverilog -g2012 -o $@ $(SRC) $(TB)

sim: build/sim.vvp
	vvp build/sim.vvp

wave: sim
	gtkwave alu.vcd &

clean:
	rm -rf build *.vcd
