CC = gcc
CFLAGS = -Wall -Wextra -g

# File Locations
TARGET1 = loader/simple_program
TARGET2 = linker/combined_program
TARGET3 = fork_in_c/process_creation

TARGETS = $(TARGET1) $(TARGET2) $(TARGET3)

all: $(TARGETS)

$(TARGET1): loader/simple_program.c
	$(CC) $(CFLAGS) -o $@ $<

$(TARGET2): linker/file1.o linker/file2.o
	$(CC) $(CFLAGS) -o $@ $^

$(TARGET3): fork_in_c/process_creation.c
	$(CC) $(CFLAGS) -o $@ $<

linker/%.o: linker/%.c
	$(CC) $(CFLAGS) -c $< -o $@

.PHONY: all clean
clean:
	rm -f $(TARGETS) linker/*.o