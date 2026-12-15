# First try in Assembly

A few lines of code that print `Hello World!` to the terminal.

Written in NASM for Linux x86-64, using the `sys_write` and `sys_exit` system calls.

## Requirements

```bash
sudo apt install nasm binutils
```

## Build and Run

```bash
nasm -f elf64 hello.asm -o hello.o && ld hello.o -o hello && ./hello
```

- `nasm` assembles `hello.asm` into the object file `hello.o`
- `ld` links it into the `hello` executable
- `./hello` runs the program

## Output

```
Hello World!
```