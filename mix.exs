defmodule RenovateMixGitDepRepro.MixProject do
  use Mix.Project

  def project do
    [
      app: :renovate_mix_git_dep_repro,
      version: "0.1.0",
      elixir: "~> 1.14",
      deps: deps()
    ]
  end

  defp deps do
    [
      {:renovate_mix_git_dep_lib,
       git: "git@github.com:ottramst/renovate-mix-git-dep-lib.git",
       ref: "8a12f51ef9f16980c2002af76dc9bbd1a622f738",
       depth: 1}
    ]
  end
end
