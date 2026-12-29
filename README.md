# minishell

A small x86-64 Linux prompt written in NASM using raw syscalls.

## Build

Requires nasm and ld.

```sh
nasm -f elf64 main.asm -o main.o
ld main.o -o minishell
./minishell
```

## Usage

- `buka`: prints `TERBUKA!` and exits with status 0
- `log`: prints the saved log bytes from the stack (still buggy)
- anything else: prints `SALAH` and counts as a failed attempt

On the 3rd failed attempt, it prints `TERKUNCI` and exits with status 2.
