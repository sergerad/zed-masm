# Miden Assembly for Zed (MASM)

Zed extension that adds Miden Assembly (MASM) syntax highlighting using the official Tree-sitter grammar.

Features:
- Syntax highlighting powered by the upstream Tree-sitter grammar
- Bracket and keyword matching
- File association for `.masm`
- Line comments recognized: `#` and `#!`
- Tabs: 4 spaces by default (configurable in Zed settings)

Upstream grammar:
- Repository: https://github.com/0xMiden/tree-sitter-masm
- Pinned commit: 86d9e6f3aebbe059902f346d5efb5ca75157f992

Note: This extension currently focuses on syntax highlighting. It does not bundle a language server, formatter, or other language features (see Scope below).

## Dev installation

Prerequisites:
- Rust installed via rustup (required by Zed to build dev extensions)
- A local checkout of this repository

Steps:
1. Open Zed.
2. Open the Extensions panel.
3. Click “Install Dev Extension” (or run the action `zed: install dev extension`).
4. Select the directory: `extensions/miden-masm`.
5. Open a `.masm` file to verify highlighting.

Tips:
- On first install, Zed will fetch and compile the grammar specified in `extension.toml`. An active internet connection is required.
- If you already have a published version installed, Zed will automatically override it with this dev extension during installation.

Troubleshooting:
- Open the log via the action `zed: open log` and look for errors.
- For more verbose logging, launch Zed from a terminal with `zed --foreground`.

## Scope

What’s included:
- Tree-sitter-based syntax highlighting via `languages/masm/highlights.scm`
- Bracket matching via `languages/masm/brackets.scm`
- Language metadata (`languages/masm/config.toml`)

What’s not included (yet):
- Language Server (LSP) integration (completion, diagnostics, go-to-definition, hover, etc.)
- Indentation rules, outline, injections, text objects (additional queries can be added later)
- Formatter or code actions

Potential next steps:
- Add more Tree-sitter queries (indents, outline, injections, textobjects)
- Explore integrating a MASM LSP (e.g., `trailofbits/masm-lsp`) for richer IDE features
- Add tests/examples for MASM files

## Try it with real MASM code

You can find MASM examples here:
- Miden Node: https://github.com/0xMiden/miden-node
- Miden VM: https://github.com/0xMiden/miden-vm
- Example programs: https://github.com/0xMiden/examples/tree/main/examples

MASM language docs:
- https://0xmiden.github.io/miden-vm/user_docs/assembly/main.html

## Updating the grammar

This extension pins the Tree-sitter grammar to a specific commit for reproducibility. To update:
1. Change the `rev` in `extension.toml` under `[grammars.masm]` to the desired commit SHA.
2. Reinstall the dev extension (see steps above).

Developing against a local grammar (optional):
- You can point `repository` in `extension.toml` to a local path using a `file://` URL if you’re iterating on the Tree-sitter grammar itself.

## Project layout

- `extension.toml`: Extension manifest, including the Tree-sitter grammar reference
- `languages/masm/config.toml`: Language config (name, grammar, file suffix, comments)
- `languages/masm/highlights.scm`: Highlighting captures mapped to Zed theme scopes
- `languages/masm/brackets.scm`: Bracket matching/rainbow brackets rules

## Contributing

Contributions are welcome! Ideas that would be especially helpful:
- Additional queries (indents, outline, injections, textobjects)
- Bug fixes for highlighting edge cases
- Documentation improvements and examples

## License

If you plan to publish this extension to the Zed registry, make sure the repository includes one of the accepted licenses (e.g., MIT). See Zed’s extension licensing requirements for details.
