TOP=top
DEVICE=GW1NR-LV9QN88PC6/I5
FAMILY=GW1N-9C
BOARD=tangnano9k

all: $(TOP).fs

$(TOP).json:
	yosys -p "read_verilog src/$(TOP).v; synth_gowin -top $(TOP) -json $@"

$(TOP)_pnr.json: $(TOP).json tangnano9k.cst
	nextpnr-himbaechel \
		--json $< \
		--write $@ \
		--device $(DEVICE) \
		--vopt family=$(FAMILY) \
		--vopt cst=tangnano9k.cst

$(TOP).fs: $(TOP)_pnr.json
	gowin_pack -d $(FAMILY) -o $@ $<

flash: $(TOP).fs
	openFPGALoader -b $(BOARD) $<
