# typed: false
# frozen_string_literal: true

class Doctolib < Formula
  desc "CLI and MCP server for Doctolib (unofficial)"
  homepage "https://github.com/udondan/doctolib"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v0.1.1/doctolib-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "397448403d1566b88d164f82d12a4a7b4d3fda7a4e6b7acc003bf75ce5773d75"
    end
    on_intel do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v0.1.1/doctolib-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "338445b33c36c0f9858d38f1d6a0c2f98b095db5b6f9ed2c428e660ca6aaf629"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v0.1.1/doctolib-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "56ca3bedac2205289ec003ea4ff7b6bfa0388045cad3536acf0b3eff778ba6c5"
    end
    on_intel do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v0.1.1/doctolib-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1dedf5d9a6de2951dbc2b0beb1f57b75b84d59610e4656f4b149bf6ff3170b2"
    end
  end

  def install
    bin.install "doctolib"
    bash_completion.install "completions/doctolib.bash" => "doctolib"
    zsh_completion.install "completions/_doctolib"
    fish_completion.install "completions/doctolib.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doctolib --version")
  end
end
