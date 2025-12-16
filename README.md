# Random CLI Tools

A collection of fun or useful shell scripts and tools.

## Contents

| File | Description |
|------|-------------|
| `snow_function.sh` | A terminal snow animation with falling snowflakes |
| `png2jpg_function.sh` | Convert all PNG images in the current directory to JPG format |

## How to Use

To make these functions available in your terminal, add them to your shell configuration file (e.g., `~/.zshrc` or `~/.bashrc`).

1. Clone this repository or copy the function files to a location on your machine
2. Add a source line to your shell rc file for each function you want to use:

```bash
# Add to ~/.zshrc or ~/.bashrc
source /path/to/random-cli-tools/snow_function.sh
source /path/to/random-cli-tools/png2jpg_function.sh
```

3. Reload your shell configuration:

```bash
source ~/.zshrc  # or ~/.bashrc
```

4. Now you can run the functions directly by typing their name in your terminal:

```bash
snow      # Start the snow animation (Ctrl+C to exit)
png2jpg   # Convert all PNGs in current directory to JPG
```
