# Must for Zed

Zed extension for the [Must](https://github.com/must-sh/must) programming
language.

## Language server

The extension starts `must lsp` for Must files. Install the compiler with:

```bash
cargo install must-cli
```

The extension looks for `must` on `$PATH`. For local development, set
`MUST_LSP_PATH` to the path of a `must` executable, or install a local build:

```bash
cargo install --path ../must --force
```

## Development

Install this directory as a dev extension in Zed (`zed: install dev extension`).
