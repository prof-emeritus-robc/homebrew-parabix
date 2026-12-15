# Homebrew tap for Parabix

[Parabix](https://github.com/prof-emeritus-robc/parabix-devel) tools: `xlit`
(the Unicode CLDR transforms), `icgrep` (Unicode regular expression search),
the CSV tools and the Unicode normalization and conversion tools.

```
brew install prof-emeritus-robc/parabix/parabix
```

This builds the latest release (v0.9.0); `brew install --HEAD …` builds
`master` instead.  The tools compile their kernels with LLVM on first use
and keep them in `~/.parabix/objcache`.

The workflow `brew install` (`.github/workflows/brew-install.yml`) builds the
formula from source, runs its test and uninstalls it: the release on every
change to `Formula/`, the release and `master` weekly; start it by hand with
`gh workflow run brew-install.yml [-f source=head]`.
