use zed_extension_api as zed;

struct MustExtension;

impl zed::Extension for MustExtension {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        _language_server_id: &zed::LanguageServerId,
        worktree: &zed::Worktree,
    ) -> zed::Result<zed::Command> {
        let command = find_must_binary(worktree)?;
        Ok(zed::Command {
            command,
            args: vec!["lsp".to_string()],
            env: Vec::new(),
        })
    }
}

/// Finds the `must` executable: an explicit `MUST_LSP_PATH` override wins,
/// otherwise `must` is looked up on `$PATH`.
fn find_must_binary(worktree: &zed::Worktree) -> zed::Result<String> {
    if let Some(path) = worktree
        .shell_env()
        .into_iter()
        .find_map(|(key, value)| (key == "MUST_LSP_PATH").then_some(value))
        .filter(|value| !value.is_empty())
    {
        return Ok(path);
    }
    if let Some(path) = worktree.which("must") {
        return Ok(path);
    }
    Err(
        "could not find the `must` binary. Install it with `cargo install must-cli`, \
         or set MUST_LSP_PATH to the path of a `must` executable."
            .to_string(),
    )
}

zed::register_extension!(MustExtension);
