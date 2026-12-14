# Homebrew tap for Parabix

[Parabix](https://github.com/prof-emeritus-robc/parabix-devel) tools: `xlit`
(the Unicode CLDR transforms), `icgrep` (Unicode regular expression search),
the CSV tools and the Unicode normalization and conversion tools.

```
brew install --HEAD prof-emeritus-robc/parabix/parabix
```

`--HEAD` builds from `master`; it will not be needed once v0.9.0 is released.
The tools compile their kernels with LLVM on first use and keep them in
`~/.parabix/objcache`.

The workflow `brew install` (`.github/workflows/brew-install.yml`) builds the
formula from source, runs its test and uninstalls it, on every change to
`Formula/` and weekly; start it by hand with
`gh workflow run brew-install.yml [-f source=stable]`.
