# toka-regex

A pure Toka regular expression engine based on **Thompson NFA construction** — linear-time matching with zero external dependencies.

> Built for and tested with the [Toka](https://github.com/lumicore-dev/tokalang) programming language.

## Features

| Feature | Status | Example |
|---------|--------|---------|
| Literal characters | ✅ | `abc` |
| `.` any character | ✅ | `a.c` |
| `*` zero or more | ✅ | `a*` |
| `+` one or more | ✅ | `a+` |
| `?` optional | ✅ | `a?` |
| `\|` alternation | ✅ | `a\|b` |
| `()` grouping | ✅ | `(ab)*` |
| `[...]` character classes | ✅ | `[a-z0-9]` |
| `[^...]` negated classes | ✅ | `[^0-9]` |
| `\d`, `\w`, `\s` | ✅ | `\d+` |
| `\D`, `\W`, `\S` | ✅ | `\D` |
| Escape sequences | ✅ | `\n`, `\t`, `\r`, `\0` |

## Quick Start

```bash
git clone https://github.com/lumicore-dev/toka-regex.git
cd toka-regex

# Compile (requires toka-source lib path):
tokac -I /path/to/toka-source/lib regex.tk
```

## Usage

```toka
import toka-regex/regex::Regex

fn main() -> i32 {
    // Compile a pattern
    auto re = Regex::new("he[l]+o")

    // Test against strings
    println("{}", re.is_match(s"hello"))     // true
    println("{}", re.is_match(s"helo"))      // true
    println("{}", re.is_match(s"heeeeelo"))  // true
    println("{}", re.is_match(s"world"))     // false

    return 0
}
```

## API Reference

### `Regex`

```toka
pub shape Regex(compiler: Compiler, start_state: i32)
```

| Method | Signature | Description |
|--------|-----------|-------------|
| `new` | `fn new(pattern: String) -> Regex` | Compile a regex pattern into an NFA |
| `is_match` | `fn is_match(self, text: view_str) -> bool` | Check if the pattern matches anywhere in the text |

## How It Works

Toka-regex uses **Thompson's construction** to convert a regex pattern into a **Non-deterministic Finite Automaton (NFA)**, then simulates the NFA in linear time using the **epsilon-closure** algorithm.

1. **Parse** — Recursive descent parser builds an AST
2. **Compile** — Thompson construction converts AST → NFA states
3. **Simulate** — Track all possible active states simultaneously

This guarantees **O(m × n)** worst-case time (pattern length × text length), avoiding the catastrophic backtracking seen in naive regex implementations.

## Project Structure

```
toka-regex/
├── regex.tk       # Library source
├── README.md      # This file
├── LICENSE         # Apache-2.0
└── .gitignore
```

## License

Apache-2.0
