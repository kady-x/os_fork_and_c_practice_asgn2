# CSE 233 - Operating Systems (Assignment 2)

| Student Name | ID |
| :-: | :-: |
| Mohamed Tarek ElKady | 24100623 |

## Description

This repository contains the code examples, theoretical answers, and build configuration for **CSE233 Assignment 2: Basic Forks and C Style Development**. It demonstrates:

- **Process Creation (`fork()`):** Spawning a child process from a parent process in C.
- **Linker:** Compiling multiple C source files into object files and linking them into one executable.
- **Loader:** Inspecting dynamic shared libraries required to load and execute a compiled C program in memory.

## Prerequisites / Installation

These examples require a POSIX/Linux environment (such as Ubuntu, WSL2, or GitHub Codespaces) with `gcc`, `make`, and `ldd` installed:

```bash
sudo apt update
sudo apt install -y build-essential
```

## Usage

Clone the repository and build all programs using the `Makefile`:

```bash
make
```

Run each compiled program:

```bash
./fork_in_c/process_creation
./linker/combined_program
./loader/simple_program
```

Inspect dynamically loaded shared libraries for the loader example:

```bash
ldd ./loader/simple_program
```

Remove all compiled binaries and object files:

```bash
make clean
```

## Visuals

Screenshots of compiling and running each example on Linux can be placed in `screenshots/`.

![Make running](./screenshots/running_make.png)

![CMDs Running](./screenshots/running_commands.png)

## Code Structure

- `fork_in_c/` - Contains `process_creation.c` demonstrating `fork()` and `getpid()`.
- `linker/` - Contains `file1.c` and `file2.c` demonstrating multi-file compilation and linking.
- `loader/` - Contains `simple_program.c` used to inspect dynamic dependencies with `ldd`.
- `answers/` - Contains `answers.txt` with explanations of the Linker, Loader, C files, and `Makefile`.
- `Makefile` - Automates compiling and cleaning all C programs.
- `LICENSE` - Open-source license for the project.

## Authors and Acknowledgment

- **Mohamed Tarek ElKady** (ID: `24100623`) - Coursework based on CSE233 Lab 5 (Alamein International University).

## License

This project is licensed under the MIT License - see the [LICENSE](./LICENSE) file for details.

## Project Status

Active coursework submission for CSE233 Operating Systems.
