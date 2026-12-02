<div align="center">

# Advent of Code 2026 in Jai

</div>

These are my solutions to [Advent of Code](https://adventofcode.com/) 2026.

![snowy image](resources/pexels-sven-pieren-12653574-6326264.jpg)

## Info

This year, I use Jai beta 0.2.031, built on 25 November 2026.
Jai is in closed beta at the time of writing. If you are interested in using
Jai, get in contact with Jonathan Blow.

I am fairly new to this language. Do not expect excellent code.

## Usage

If you are not familiar, Jai is its own build system language.
There is no Makefile, Cargo, etc.

This repo has a metaprogram `build.jai` that will `build` or `run` a particular
day and part.

Example usage:

```
jai build.jai - run day01 part1
```

I assume Linux file paths. (I am too lazy to check other OS's.)

The Advent of Code input is under a restricted license and isn't saved to this
repository. Populate `input` with files named `day01.txt`, etc.

## License

Licensed under either of

- [Apache License, Version 2.0](LICENSE-APACHE)
- [MIT License](LICENSE-MIT)

at your option.
