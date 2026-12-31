# LSP 和 语言支持配置
{ pkgs, ... }:

{
  # LSP 服务器和工具
  extraPackages = with pkgs; [
    # Lua
    lua-language-server
    stylua

    # C/C++
    clang-tools

    # C#
    csharp-ls
    dotnet-sdk_10
    dotnet-runtime_10

    # Bash
    bash-language-server
    shfmt

    # Latex
    ltex-ls-plus
    icu

    markdownlint-cli2

    # Python
    pyright
    ruff

    # TypeScript/JavaScript
    vtsls
    prettier

    # Dart
    dart

    # Java
    jdt-language-server
    jdk
    lombok

    # Kotlin
    ktlint

    # Nix
    nil

    # 通用工具
    ripgrep
    fd
    fzf
    lazygit
    tree-sitter
  ];

  extraConfigLua =
    let
      luaConfig = builtins.readFile ./lua/lsp.lua;
    in
    builtins.replaceStrings
      [
        "@JDTLS_PATH@"
        "@LOMBOK_JAR@"
      ]
      [
        "${pkgs.jdt-language-server}/bin/jdtls"
        "${pkgs.lombok.out}/share/java/lombok.jar"
      ]
      luaConfig;
}
