# Identicon

## Requirements

- [Erlang/OTP](https://www.erlang.org/) version 28
- [Elixir](https://elixir-lang.org/) version 1.18+
- [ImageMagick](https://imagemagick.org/#gsc.tab=0) (CLI tool `magick` must be available in PATH)

## Quickstart

Clone repository

```bash
git clone https://github.com/GeorgStrassberger/iex_identicon.git
```

Go into the project folder

```bash
cd ./iex_identicon
```

Run REPL to execute the programm functions

```bash
iex -S mix # for bash
iex.bat -S mix # for powershell
```

Create Identicon with a input as argument, afer calling the main function in Modul Identicon

Example:

```bash
iex> Identicon.main "banana"
:ok
```

Exit REPL with double `ctrl + c`.

Open your Identicon

```bash
open ./output/banana.png
```

![Identicon "banana"](output/banana.png)
