# Compiler
CC = gcc

# Compiler flags
CFLAGS = -Wall -Wextra -std=c11

# Source files
SRC = main.c utils.c

# Object files
OBJ = $(SRC:.c=.o)

# Executable name
TARGET = program

# Default target
all: $(TARGET)

# Build executable
$(TARGET): $(OBJ)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJ)

# Compile C files into object files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Debug build
debug:
	$(CC) $(CFLAGS) -g $(SRC) -o program_debug

# Release build
release:
	$(CC) $(CFLAGS) -O2 $(SRC) -o program_release

# Clean generated files
clean:
	rm -f $(OBJ) $(TARGET) program_debug program_release

# Prevent conflicts with filenames
.PHONY: all debug release clean