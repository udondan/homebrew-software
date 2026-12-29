# typed: false
# frozen_string_literal: true

class Doctolib < Formula
  desc "CLI and MCP server for Doctolib (unofficial)"
  homepage "https://github.com/udondan/doctolib"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v0.1.0/doctolib-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c6dfe9edd44fd5777f063b0aa241d9c9b4bce232f0e9c8f4405cd00643ec79ac"
    end
    on_intel do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v0.1.0/doctolib-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9f5f84bbd8f79d2f475bc9c3aad242e7bd2c84933c17f0abe3339c5d611cb22d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v0.1.0/doctolib-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ddee8e8c132a42b7d7809f3ce617f444cd57066eefd4f5ba34846d19c47a250b"
    end
    on_intel do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v0.1.0/doctolib-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "47b9f5eac63bed789a5c391575d2958c2422d7d8d43f36fdd60d6caa345e26de"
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
