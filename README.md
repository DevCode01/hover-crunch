# Hover Crunch

**Zig** · **v0.1.0**

_Palindrome checker for command line words_

---

## Features

- Case-insensitive, ignores punctuation
- Checks multiple words at once
- Zero external dependencies

## Installation

```bash
git clone https://github.com/DevCode01/hover-crunch.git
cd hover-crunch
```

## Usage

```bash
zig build run -- racecar hello
```

## How it works

Checks whether each given word is a palindrome (reads the same forwards and backwards). Non-alphanumeric characters are ignored and case is folded before comparing from both ends.

## Options

- `word ...` - one or more words to test
- run with `zig build run -- <word> [word...]`

## Example

```bash
$ zig build run -- racecar hello
racecar: yes
hello: no
```

## License

MIT
