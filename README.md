# renovatebot/renovate#48734: mix Git dependencies with SSH URLs fail to update `mix.lock`

First, read the [Renovate minimal reproduction instructions](https://github.com/renovatebot/renovate/blob/main/docs/development/minimal-reproductions.md).

`mix.exs` has one Git dependency with an SSH URL and `depth: 1`:

```elixir
{:renovate_mix_git_dep_lib,
 git: "git@github.com:ottramst/renovate-mix-git-dep-lib.git",
 ref: "8a12f51ef9f16980c2002af76dc9bbd1a622f738",
 depth: 1}
```

The dependency repository, [ottramst/renovate-mix-git-dep-lib](https://github.com/ottramst/renovate-mix-git-dep-lib), is public and has a newer commit.

## Current behavior

Renovate finds the new commit and opens a digest PR ([#1](https://github.com/ottramst/renovate-mix-git-dep-repro/pull/1)), but it can't update `mix.lock`.
The PR gets an "Artifact update problem" comment:

```
** (Mix) Command "git --git-dir=.git fetch --force --quiet --progress --depth=1 origin e4259aba72bb1f862c64fc9ed91bb4ade028c8a9" failed
```

The comment doesn't show git's own reason, because mix sends git's output to stdout.
Running the same `mix deps.get` without an SSH key or known hosts shows it:

```
Host key verification failed.
fatal: Could not read from remote repository.
```

Renovate's lookup works, because it rewrites the SSH URL to HTTPS with the platform token.
The `mix` command doesn't get that rewrite, so `mix` tries SSH.

## Expected behavior

`mix` gets the same `GIT_CONFIG_*` `insteadOf` rewrites as other managers that use `withGitEnvironment` (for example cargo, gomod, poetry and copier), so the fetch goes over HTTPS with the token and `mix.lock` is updated.

## Link to the Renovate issue or Discussion

Fix PR: https://github.com/renovatebot/renovate/pull/48734
