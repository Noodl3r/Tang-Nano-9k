# ─────────────────────────────────────────────
#  Tang Nano 9K — OSS-CAD-Suite Makefile
#  Toolchain: yosys → nextpnr-himbaechel → gowin_pack → openFPGALoader
# ─────────────────────────────────────────────

OSSCAD     := $(HOME)/oss-cad-suite
BIN        := $(OSSCAD)/bin

TOP        := top
SRC        := top.v
CST        := tangnano9k.cst

PARTNUMBER := GW1NR-UV9QN88C6/I5
DEVICE     := GW1N-9C
CHIPDB     := $(OSSCAD)/share/nextpnr/himbaechel/gowin/chipdb-GW1N-9C.bin
NETLIST    := $(TOP).json
PNR_JSON   := $(TOP)_pnr.json
BITSTREAM  := $(TOP).fs

# ─────────────────────────────────────────────

.PHONY: all prog clean

all: $(BITSTREAM)

# Step 1: Synthesis
$(NETLIST): $(SRC)
	$(BIN)/yosys -p "read_verilog $<; synth_gowin -top $(TOP) -json $@"

# Step 2: Place & Route
$(PNR_JSON): $(NETLIST) $(CST)
	$(BIN)/nextpnr-himbaechel \
		--device $(PARTNUMBER) \
		--chipdb $(CHIPDB) \
		--json $< \
		--write $@ \
		--freq 27 \
		-o family=$(DEVICE) \
		-o cst=$(CST)

# Step 3: Pack bitstream
$(BITSTREAM): $(PNR_JSON)
	$(BIN)/gowin_pack -d $(DEVICE) -o $@ $<

# Step 4: Flash
prog: $(BITSTREAM)
	$(BIN)/openFPGALoader -b tangnano9k --write-flash $<

clean:
	rm -f $(NETLIST) $(PNR_JSON) $(BITSTREAM)
