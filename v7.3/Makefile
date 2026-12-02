# Action Replay V7.3 (PAL) - Kick Assembler build
#
#   make                       build build/ar73.bin (32 KB) and build/bank0..3.bin
#   make verify ROM=path.bin   compare the build 1:1 with an original ROM (not in the repo)
#   make drivecheck            flag changes to the drive code (sd2iec CRCs), see drive_code.lock
#   make reloctest             build with every bank shifted and report hard-coded ROM addresses
#
# KICKASS = path to KickAss.jar (Kick Assembler 5.x), default: KickAss.jar in this directory.

JAVA    ?= java
KICKASS ?= KickAss.jar
ROM     ?= ARv7.3.bin
BUILD   := build

SOURCES := $(wildcard asm/*.asm asm/*/*.asm)

.PHONY: all verify drivecheck reloctest check clean help

all: $(BUILD)/ar73.bin ## Assemble the ROM

$(BUILD)/ar73.bin: $(SOURCES)
	@mkdir -p $(BUILD)
	$(JAVA) -jar $(KICKASS) asm/ar73.asm -odir $(abspath $(BUILD)) -showmem

verify: $(BUILD)/ar73.bin ## Compare with the original ROM (ROM=path)
	python3 tools/verify_rom.py $(BUILD)/ar73.bin $(ROM)

drivecheck: $(BUILD)/ar73.bin ## Check the drive code against drive_code.lock
	python3 tools/drive_check.py $(BUILD)/ar73.bin

reloctest: ## Relocation test: no hard-coded ROM addresses (WARNINGS=1 lists possible pointers)
	python3 tools/reloc_check.py $(if $(WARNINGS),--warnings) $(KICKASS) $(JAVA)

check: verify drivecheck reloctest ## verify + drivecheck + reloctest

clean: ## Remove build output
	rm -rf $(BUILD)

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*##' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "}; {printf "  %-12s %s\n", $$1, $$2}'
