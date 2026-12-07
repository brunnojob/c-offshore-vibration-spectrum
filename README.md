# Vibration Spectrum | Offshore rotating equipment diagnostics

![Seven simulated bearing captures show a 30 Hz shaft frequency while a seawater lift pump crosses the demonstration RMS alert band.](assets/demo.gif)

[![Build](https://github.com/brunnojob/c-offshore-vibration-spectrum/actions/workflows/release.yml/badge.svg?branch=main)](https://github.com/brunnojob/c-offshore-vibration-spectrum/actions/workflows/release.yml) [![Release](https://img.shields.io/github/v/release/brunnojob/c-offshore-vibration-spectrum)](https://github.com/brunnojob/c-offshore-vibration-spectrum/releases/latest) [![License](https://img.shields.io/github/license/brunnojob/c-offshore-vibration-spectrum)](LICENSE) [![Language](https://img.shields.io/github/languages/top/brunnojob/c-offshore-vibration-spectrum?label=language)](https://github.com/brunnojob/c-offshore-vibration-spectrum)

Extract vibration RMS, crest factor, peak frequency and amplitude from offshore rotating equipment captures with a portable C17 CLI. [Open the project site](https://brunnojob.github.io/c-offshore-vibration-spectrum/)

## Quick Start (Zero Install — 1 Command)

**Linux / macOS (x64 or arm64)**

```sh
curl -fsSL https://raw.githubusercontent.com/brunnojob/c-offshore-vibration-spectrum/main/run.sh | sh
```

**Windows (x64 PowerShell)**

```powershell
irm https://raw.githubusercontent.com/brunnojob/c-offshore-vibration-spectrum/main/run.ps1 | iex
```

Each launcher downloads the platform archive and its SHA-256 checksum, executes in a temporary directory and removes the directory on exit. Linux builds are static. Windows builds statically link the compiler runtime and use Windows system DLLs. macOS builds use the system libraries shipped with macOS.

## Offshore and E&I use cases

- Triage pump and motor vibration captures during condition monitoring.
- Compare rising vibration severity and check dominant frequencies against shaft speed.

The replay uses synthetic records and illustrative thresholds for training and diagnostics.

## CLI reference

| Argument | Behavior |
| --- | --- |
| --demo | Replay the built-in offshore scenario with timed, color-coded terminal output. |
| --demo --fast | Run the same scenario without replay delays. |
| --help | Print command usage. |
| No flags | Read commands or records from stdin. The download launcher defaults to demo mode. |
| --self-test | Run the existing engineering self-tests. |

Run the binary with no flags to read headerless time,acceleration CSV from stdin. Use timestamps in seconds and consistent acceleration units. The parser accepts 8–4,096 samples.

On Linux or macOS, replay your own input through the published binary in one command.

```sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/brunnojob/c-offshore-vibration-spectrum/main/run.sh)" -- --stdin < input.txt
```

## Architecture

A C17 CSV parser validates finite input and uniform sampling. The spectrum kernel removes DC, applies a Hann window and evaluates the one-sided discrete Fourier transform. RMS and crest factor use the centered time-domain samples.

## Build from source

```sh
make test
./app < examples/input.txt
```

## Project notes

[View execution evidence](https://brunnojob.github.io/devstart-lab/proofs/c-offshore-vibration-spectrum/) · [Run browser demo](https://brunnojob.github.io/devstart-lab/proofs/c-offshore-vibration-spectrum/demo/)

Extract RMS, crest factor and dominant vibration frequency from uniformly sampled accelerometer captures.

```sh
make test
./app < examples/input.txt
```

Offline diagnostic tool. Inputs and limits must be validated for each installation; no equipment commands are sent.

MIT. Built by [brunnodev](https://brunnodev.store).

## Execution proof

[![Executable proof](https://github.com/brunnojob/c-offshore-vibration-spectrum/actions/workflows/proof.yml/badge.svg)](https://github.com/brunnojob/c-offshore-vibration-spectrum/actions/workflows/proof.yml)

![Recorded program execution](docs/proof/execution.svg)

[Verified run](https://github.com/brunnojob/c-offshore-vibration-spectrum/actions/runs/38018107474) · [Execution report](docs/proof/evidence.json)

Run `python .proof/record.py` after installing the prerequisites above. The scenarios execute repository code and verify exit codes and expected output. CI publishes `execution-proof` with the transcript, input fingerprints and source commit. The downloadable report identifies the exact tested version; the workflow badge tracks the latest run.

## Co-authorship

Contribution trailer:

```text
Co-authored-by: nyctophile <33561761+ineedfoundmyway@users.noreply.github.com>
```
