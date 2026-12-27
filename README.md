# Steganography Project (C++)

This is the C++ port of the original C steganography project. The implementation retains the original command-line interface, encoding/decoding sequence, LSB data format, status handling, and console messages. The implementation continues to use the C file I/O API (`FILE*`, `fopen`, `fread`, and `fwrite`) so the processing behavior remains aligned with the original project.

## Build

```bash
make
```

Or compile directly:

```bash
g++ -std=c++17 -Wall -Wextra -O2 main.cpp encode.cpp decode.cpp -o steganography
```

## Usage

Encode a secret file into a BMP image:

```bash
./steganography -e beautiful.bmp secret.txt [output.bmp]
```

Decode a hidden file from a stego image:

```bash
./steganography -d output.bmp [decoded_output]
```

Supported secret file extensions remain `.txt`, `.c`, and `.sh`.

## Porting notes

- All implementation source files have been moved from `.c` to `.cpp`.
- Existing headers and public function interfaces are retained.
- The variable-length buffer used while reading secret data was replaced with `std::vector<char>`, which is standard C++ and preserves the byte sequence being encoded.
- The decoded magic-string buffer is now a fixed-size array derived from `MAGIC_STRING`.
- No algorithm, LSB layout, filename convention, or user-facing message was intentionally changed.
