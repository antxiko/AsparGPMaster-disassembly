# Aspar GP Master - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Aspar GP Master** (Dinamic, 1988) for the MSX, a tape with the loading screen and the game in two parts.

- **100 %** of the binary explained: 17,983 bytes of code and 28,594 of named data; not one byte unassigned.
- **54.9 %** of the instructions commented, 993 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The seven circuits, with their maps and races: [THE CIRCUITS](docs/THE-CIRCUITS.md). Why they overtake you: [THE RULES](docs/THE-RULES.md).
- The code for the last race, the champion's one that does not work and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/AsparGPMaster-disassembly/>
(in Spanish: <https://antxiko.github.io/AsparGPMaster-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `aspar.tsx` (sha1 `5af899ad...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
