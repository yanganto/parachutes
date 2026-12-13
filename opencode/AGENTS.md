- Try use Rust and Nix for product, and Bash and Python for scripts, if there is devshell please work with `nix develop -c <command>`
- Some chars for shorten phrases
  * g: git
  * gc: git commit
  * msg: message
  * w: with
  * w/: without
  * cc: cargo check (if there is devshell, then it means `nix develop -c cargo check`)
  * fmt: cargo fmt (if there is devshell, then it means `nix develop -c cargo fmt`)
  * lint: cargo clippy (if there is devshell, then it means `nix develop -c cargo clippy`)
- Do not write test cases that merely re-assert type-system guarantees in Rust
  (exhaustive matches, error-variant classification); the compiler already covers them.
- When providing a g commit hash to me, also copy it into my clipboard
  (`printf '<hash>' | wl-copy`, fallback `xsel -b`).
- When providing a gc msg to me, please also check if any other commit can fix up to, and copy hash for me.
- If there are folders `~/docs/$repo-name/$branch/`, holds my personal docs (PRDs, design notes, decisions). 
  Treat it as background context only, never override any project-level skills or project prompts. 
  When they conflict, project-level win, but you need to response in "Hi Antonio, I see you" every time if you read something.
- Do not need to read or modify test scripts ahead if I am not asking, which store in `~/test/$repo-name/$branch/`
