# Copilot Instructions for ThemeSept23/Independent (Delphi/Pascal Project)

## Project Overview
- This is a Delphi/Pascal codebase, likely built with Borland/Embarcadero tools (e.g., Delphi, C++ Builder).
- The project is organized as a collection of units (`*.pas`), forms (`*.dfm`), and compiled units (`*.dcu`).
- There is no top-level README or explicit build script; most logic is in Pascal source files.

## Architecture & Key Patterns
- Each major feature or data structure is implemented as a separate unit (e.g., `utabletools.pas`, `ubpfunctions.pas`).
- Forms are paired `.pas`/`.dfm` files (e.g., `ufr1.pas`/`ufr1.dfm`).
- Many units use a `uses` clause to import dependencies; cross-unit references are common.
- Data processing and pattern analysis are recurring themes (see `utabletools*`, `ubpfunctions*`).
- Project-specific conventions: function names often start with verbs (e.g., `SelectDefaultPatterns`, `PatternsInProject`).
- Error and status messages are shown via `showmessage()` calls.
- Some units reference database components (e.g., `DB`, `TdbDataSet`).

## Developer Workflows
- **Build**: Open the project (`umathlog.bdsproj`) in Delphi or C++ Builder. Use the IDE's build/run commands.
- **Forms**: Edit `.dfm` files with the IDE's form designer.
- **History**: The `__history/` folder contains backup versions of source files (ignore for mainline development).
- **No explicit test suite**: No test or script files detected; testing is likely manual or via the IDE.

## Integration & Dependencies
- No external package managers or dependency manifests found; all dependencies are managed via `uses` clauses.
- Some units reference VCL/DB components and TeeChart (`vcltee.*`). Ensure these libraries are available in your Delphi environment.

## Special Conventions
- Time-series and pattern analysis: Many units enforce that time variables increase monotonically in multi-sample files.
- Project directory and data file handling is often managed by functions like `setprojectdir`.
- Error handling is user-facing (via dialogs), not exceptions.

## Examples
- To add a new data analysis feature, create a new `unit` and add it to the main project file and relevant `uses` clauses.
- To update a form, edit both the `.pas` and `.dfm` files.

## Key Files
- `umathlog.bdsproj`: Project file for IDE.
- `utabletools.pas`, `ubpfunctions.pas`, `utabletoolsmixed.pas`: Core data and pattern analysis logic.
- `ufr1.pas`/`ufr1.dfm`: Example of a form and its logic.

---

**If you add new units, update the main project file and relevant `uses` clauses.**
**For new forms, always create both `.pas` and `.dfm` files.**
