{pkgs, ...}: {
  programs.nixvim = {
    extraPackages = with pkgs; [
      checkmake
      commitlint
      cppcheck
      deadnix
      dotenv-linter
      eslint
      # hadolint: off while nixpkgs 2026-11-27 fails to build it (spdx,
      # language-docker); bring back with dockerfile below once it builds.
      markdownlint-cli
      ruff
      shellcheck
      sqlfluff
      statix
      tombi
      yamllint
      luaPackages.luacheck
    ];

    plugins.lint = {
      enable = true;
      lintersByFt = {
        c = ["cppcheck"];
        cpp = ["cppcheck"];
        bash = ["shellcheck"];
        dotenv = ["dotenv_linter"];
        gitcommit = ["commitlint"];
        go = ["golangcilint"];
        javascript = ["eslint"];
        javascriptreact = ["eslint"];
        typescript = ["eslint"];
        typescriptreact = ["eslint"];
        json = ["eslint"];
        jsonc = ["eslint"];
        lua = ["luacheck"];
        make = ["checkmake"];
        markdown = ["markdownlint"];
        nix = ["statix" "deadnix"];
        python = ["ruff"];
        sh = ["shellcheck"];
        sql = ["sqlfluff"];
        toml = ["tombi"];
        yaml = ["yamllint"];
        "yaml.openapi" = ["spectral"];
        zsh = ["shellcheck"];
      };
    };
  };
}
