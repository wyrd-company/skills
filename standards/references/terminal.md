# Terminal

Read this when building or reviewing a command-line tool or terminal interface.

A command line is a contract written as a `specification` ([designing](../../designing/references/interface.md#by-platform)). Its output is held to these rules.

- **Help is built in:** `--help` and `-h` on every command, with a usage line, the options, and an example. With no arguments, a command that needs them prints its usage.
- **Data to standard output, messages to standard error.** Progress, warnings and errors go to standard error, so the output can be piped.
- **Exit codes mean something:** 0 for success, non-zero for failure, and the meaning of each one documented.
- **Machine-readable output on request,** as `--json`, stable across versions like any contract.
- **Colour only on a terminal:** none when output is not a terminal, when `NO_COLOR` is set, or with `--no-color`. Colours are few, each with one meaning, readable on light and dark backgrounds, and never the only carrier of meaning.
- **Interactive only on a terminal.** Every prompt has a flag that answers it, so a script never waits. A destructive command asks, and `--yes` answers for it.
- **Errors say what to do:** what failed, the input that caused it, and the fix, without a stack trace unless asked for.
- **Long work shows progress** on standard error, and Ctrl-C stops it cleanly.
- **Terminal interfaces** work from the keyboard alone, show their keys on screen, redraw when the window is resized, and fit 80 columns.
