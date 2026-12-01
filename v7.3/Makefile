# Action Replay V7.3 (PAL) - disassembly build
# Requires cc65 (ca65, ld65; da65 only for regenerating the sources).
CA65 = ca65
LD65 = ld65
CFG  = ar7.cfg
ROM  = ARv7.3.bin

BANKS  = bank0 bank1 bank2 bank3
DRIVE  = boot0150 page0300 load0400 save0400 warpload0400 warpsave0400 scratch0300

.PHONY: all verify drive clean help src

all: $(addsuffix .bin,$(BANKS)) drive ## Assemble all banks and drive code

%.o: %.s
	$(CA65) --cpu 6502 -o $@ $<

bank%.bin: bank%.o $(CFG)
	$(LD65) -C $(CFG) -o $@ $<

# banks 2 and 3 come from the structured sources in src/ (generated from spec/bankN.py)
bank2.o: src/bank2.s $(wildcard src/bank2/*.s) src/symbols.inc
	$(CA65) --cpu 6502 -I src -o $@ $<

bank3.o: src/bank3.s $(wildcard src/bank3/*.s) src/symbols.inc
	$(CA65) --cpu 6502 -I src -o $@ $<

src: ## Regenerate src/ from the annotation specs (needs ARv7.3.bin)
	python3 tools/symbols.py src/symbols.inc
	python3 tools/gen_src.py $(ROM) spec/bank2.py src
	python3 tools/gen_src.py $(ROM) spec/bank3.py src

drive: $(addprefix drive/,$(addsuffix .out,$(DRIVE)))

drive/%.out: drive/%.o drive/%.info
	$(LD65) -t none -S 0x$$(grep -o 'STARTADDR \$$[0-9A-F]*' drive/$*.info | cut -c12-) -o $@ $<

drive/%.bin: $(ROM) drive/gen.py
	python3 drive/gen.py $(ROM)

verify: all $(addprefix drive/,$(addsuffix .bin,$(DRIVE))) ## Verify banks against ARv7.3.bin and drive code against the extracted blobs
	@python3 verify.py $(ROM) $(DRIVE)

clean: ## Remove build artifacts
	rm -f *.o $(addsuffix .bin,$(BANKS)) drive/*.o drive/*.out

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*##' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "}; {printf "  %-12s %s\n", $$1, $$2}'
