# fort370 -- a FORTRAN 77 compiler for MVS 3.8j.
#
#   make              out/f77, the compiler: Fortran in, IFOX00 assembler out
#   make check-asm    every test program compiles to exactly the assembler
#                     committed beside it (tests/f77, tests/s370, bench/kernels)
#   make test         the host checks: the runtime's exact decimal conversion,
#                     the runtime's external names against the compiler's, and
#                     the MVS runtime regenerated from libf77.c without change
#   make asm          rewrite the committed assembler after a deliberate change
#   make runtime      the runtime's objects for linking on the host with cc370
#                     (needs mvslovers' cc370 and libc370; see bench/mkload.sh)
#   make mvs          the compiler itself as an MVS load module and its XMIT,
#                     out/mvs/FORT370.xmit (cc370 again)
#
# One translation unit: src/f77.c includes the front end and, from
# backend/, the optimizer and the S/370 code generator.  C99, no
# dependencies.  out/f77-s32 is the same front end over the SLOW-32 back
# end it came with, kept as a reference.

CC      ?= cc
CFLAGS  ?= -O1 -w
LDFLAGS ?=
SRC     := src/f77.c $(wildcard src/*.h src/*.c backend/*.h)

all: out/f77

out/f77: $(SRC)
	@mkdir -p out
	$(CC) $(CFLAGS) -DF77_TARGET_S370 -I backend -o $@ src/f77.c $(LDFLAGS)

# The host compiler with the guest's table ceilings (F77_ROOM=1, as on
# MVS): what FORT370 on the guest must match byte for byte
# (bench/port-sweep.py).  out/f77 has four times the room, and for a
# unit too large for the guest's tables it may code better.
out/f77-guest: $(SRC)
	@mkdir -p out
	$(CC) $(CFLAGS) -DF77_TARGET_S370 -DF77_ROOM=1 -I backend -o $@ src/f77.c $(LDFLAGS)

out/f77-s32: $(SRC)
	@mkdir -p out
	$(CC) $(CFLAGS) -I backend -o $@ src/f77.c $(LDFLAGS)

check-asm: out/f77
	@sh tests/check-asm.sh

asm: out/f77
	@sh tests/check-asm.sh --update

test: out/f77
	@CC="$(CC)" sh tests/host/dtoa.sh
	@sh tests/host/rtnames.sh
	@sh tests/host/port.sh
	@sh tests/host/units.sh
	@sh tests/host/rc.sh
	@sh tests/host/listing.sh
	@CC="$(CC)" sh tests/host/stream.sh
	@if command -v python3 >/dev/null; then python3 -I bench/manual.py check; fi

# The reference manual (docs/manual): out/manual/fort370.html by pandoc,
# fort370.pdf by pandoc and xelatex in a container (bench/manual.py).
# manual-run runs its .run examples on MVS (TK5 up) and checks their print.
manual: out/f77
	python3 -I bench/manual.py build

manual-run: out/f77
	python3 -I bench/manual.py run

RT := f77rt f77misc $(shell cat runtime/s370/f77int.lst) f77dtoa f77main f77err f77math f77mz f77mzc f77mchk f77mlr f77mld f77rec millicode
runtime: $(RT:%=out/crt/%.o) out/crt/f77ishim.o out/crt/f77cshim.o out/crt/f77xsum.o out/crt/f77msq.o out/crt/f77mtan.o out/crt/f77matn.o out/crt/f77mexp.o out/crt/f77spie.o

out/crt/%.o: runtime/s370/%.c runtime/s370/f77rt.h runtime/s370/f77rec.h runtime/s370/f77std.h runtime/s370/f77msum.h runtime/s370/f77m.h runtime/s370/f77dtoa.h backend/s370_hfp.h Makefile
	@mkdir -p out/crt
	$(MVSCLOCK) cc370 -O1 -c -o $@ $<

out/crt/f77ishim.o: runtime/s370/f77ishim.asm Makefile
	@mkdir -p out/crt
	$(MVSCLOCK) as370 -o $@ $<

out/crt/f77cshim.o: runtime/s370/f77cshim.asm Makefile
	@mkdir -p out/crt
	$(MVSCLOCK) as370 -o $@ $<

out/crt/f77xsum.o: runtime/s370/f77xsum.asm Makefile
	@mkdir -p out/crt
	$(MVSCLOCK) as370 -o $@ $<

out/crt/f77msq.o: runtime/s370/f77msq.asm Makefile
	@mkdir -p out/crt
	$(MVSCLOCK) as370 -o $@ $<

out/crt/f77mtan.o: runtime/s370/f77mtan.asm Makefile
	@mkdir -p out/crt
	$(MVSCLOCK) as370 -o $@ $<

out/crt/f77matn.o: runtime/s370/f77matn.asm Makefile
	@mkdir -p out/crt
	$(MVSCLOCK) as370 -o $@ $<

out/crt/f77mexp.o: runtime/s370/f77mexp.asm Makefile
	@mkdir -p out/crt
	$(MVSCLOCK) as370 -o $@ $<

out/crt/f77spie.o: runtime/s370/f77spie.asm Makefile
	@mkdir -p out/crt
	$(MVSCLOCK) as370 -o $@ $<

# The compiler as an MVS load module, out/mvs/FORT370 and its XMIT:
# the same C, built with cc370 for libc370 (docs/INSTALL-MVS.txt).
mvs: out/mvs/FORT370.xmit out/mvs/F77RT.upd out/mvs/FORT370.aws

# The clock is pinned (as370 and ld370 stamp the date and time into the
# deck and the module), so two builds of the same source are the same
# bytes and a package's SHA256 reproduces; MVSDATE/MVSTIME choose it.
MVSDATE ?= 26347
MVSTIME ?= 120000
MVSCLOCK = ASMDATE=12/13/26 ASMTIME=12.00 LDDATE=$(MVSDATE) LDTIME=$(MVSTIME)
out/mvs/FORT370.xmit: $(SRC) runtime/s370/millicode.c runtime/s370/f77std.h Makefile
	@mkdir -p out/mvs
	$(MVSCLOCK) cc370 -O1 -w -DF77_TARGET_S370 -I backend -c -o out/mvs/f77.o src/f77.c
	$(MVSCLOCK) cc370 -O1 -c -o out/mvs/millicode.o runtime/s370/millicode.c
	cd out/mvs && $(MVSCLOCK) cc370 -o FORT370 f77.o millicode.o -Wl,--sparse-text -flinker-output=xmit

# The package on a standard-label tape for Hercules: both libraries
# IEBCOPY unloaded, and F77CLG (bench/mktape.py, issue 36)
out/mvs/FORT370.aws: out/mvs/FORT370.xmit out/mvs/F77RT.upd jcl/F77CLG.jcl bench/mktape.py Makefile
	python3 bench/mktape.py out/mvs/FORT370.aws

# The runtime library for MVS: F77RT.upd (IEBUPDTE input) and F77RT.xmit
# (TSO TRANSMIT), the same PDS (bench/mkrtlib.py, bench/xmitpds.py)
out/mvs/F77RT.upd: runtime bench/mkrtlib.py bench/xmitpds.py out/f77
	@mkdir -p out/mvs
	$(MVSCLOCK) python3 bench/mkrtlib.py $@

# The package as one zip, out/mvs/fort370-mvs.zip: the two XMITs, the
# IEBUPDTE deck, the tape, F77CLG, INSTALL, CHANGES and the manual's PDF.
# groups.io keeps one file per entry, so the zip is the whole package
# there.  The PDF carries xelatex's own timestamp, so the zip is not the
# same bytes twice; what it holds of the package is (its SHA256 file).
# Build it after the CHANGES commit; the PDF needs podman running.
out/mvs/fort370-manual.pdf: docs/manual/*.md docs/manual/manual.yaml docs/manual/header.tex out/f77
	@mkdir -p out/mvs
	python3 -I bench/manual.py build
	cp out/manual/fort370.pdf $@

out/mvs/fort370-mvs.zip: out/mvs/FORT370.xmit out/mvs/F77RT.upd out/mvs/FORT370.aws out/mvs/fort370-manual.pdf jcl/F77CLG.jcl docs/INSTALL-MVS.txt CHANGES.md
	rm -rf out/mvs/fort370-mvs $@ && mkdir -p out/mvs/fort370-mvs
	cp out/mvs/FORT370.xmit out/mvs/F77RT.xmit out/mvs/F77RT.upd out/mvs/FORT370.aws out/mvs/fort370-manual.pdf jcl/F77CLG.jcl CHANGES.md out/mvs/fort370-mvs/
	cp docs/INSTALL-MVS.txt out/mvs/fort370-mvs/INSTALL.txt
	cd out/mvs && shasum -a 256 fort370-mvs/FORT370.xmit fort370-mvs/F77RT.xmit fort370-mvs/F77RT.upd fort370-mvs/FORT370.aws > fort370-mvs/SHA256 \
	    && touch -t 20$$(echo $(MVSCLOCK) | sed 's|.*ASMDATE=\([0-9]*\)/\([0-9]*\)/\([0-9]*\).*|\3\1\2|')1200 fort370-mvs/* fort370-mvs \
	    && zip -qX -r fort370-mvs.zip fort370-mvs
	@cat out/mvs/fort370-mvs/SHA256

mvs-zip: out/mvs/fort370-mvs.zip

clean:
	rm -rf out

.PHONY: all check-asm asm test runtime mvs mvs-zip clean manual manual-run
