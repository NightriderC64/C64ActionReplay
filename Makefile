CA65 = ca65
LD65 = ld65
CPU = 6502
CFG = ar6.cfg

BANKS = bank0 bank1 bank2 bank3

.PHONY: all clean verify help

all: $(addsuffix .bin,$(BANKS)) ## Assemble all banks

%.o: %.s
	$(CA65) --cpu $(CPU) -o $@ $<

%.bin: %.o $(CFG)
	$(LD65) -C $(CFG) -o $@ $<

verify: all ## Verify assembled banks match CRT image
	@python3 -c "\
	import sys; \
	crt = open('Action_Replay_V6.0_6.0_1989_PAL.crt', 'rb').read(); \
	offsets = [0x50, 0x2060, 0x4070, 0x6080]; \
	ok = True; \
	[print(f'Bank {i}: ' + ('MATCH' if open(f'bank{i}.bin','rb').read() == crt[o:o+8192] else 'MISMATCH')) or \
	 (ok := ok and open(f'bank{i}.bin','rb').read() == crt[o:o+8192]) \
	 for i, o in enumerate(offsets)]; \
	sys.exit(0 if ok else 1)"

clean: ## Remove build artifacts
	rm -f $(addsuffix .o,$(BANKS)) $(addsuffix .bin,$(BANKS))

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*##' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "}; {printf "  %-12s %s\n", $$1, $$2}'
