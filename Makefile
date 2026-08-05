CC = gcc
CFLAGS = -ffreestanding -nostdinc -nostdlib $(UNI_FLAGS)

CXX = g++
CXXFLAGS = -ffreestanding -nostdinc++ -nostdlib++ $(UNI_FLAGS)

UNI_FLAGS   = $(ERROR_FLAGS) -O$(OPTIMISATION) -Iinclude -mno-red-zone -fno-stack-protector -fno-pic -march=x86_64 -nostartfiles

OPTIMISATION= 0
ERROR_FLAGS = -Wall -Wextra -Wpedantic -Werror


LD = ld
LDSCRIPT = linker.ld
LDFLAGS = -T $(LDSCRIPT)


OUTDIR  = out
OUTFILE = $(OUTDIR)/kernel.elf

SOURCE  = $(wildcard src/*.c) $(wildcard src/*.cpp)
OBJECTS = $(patsubst src/%.c,out/obj/%.o,$(filter %.c,$(SOURCE))) \
          $(patsubst src/%.cpp,out/obj/%.o,$(filter %.cpp,$(SOURCE)))



build: $(OUTFILE)

clean:
	rm -rf out

$(OUTFILE): $(OBJECTS)
	$(LD) $(LDFLAGS) $^ -o $@

out/obj/%.o: src/%.c
	mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

out/obj/%.o: src/%.cpp
	mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@
