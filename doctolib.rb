# typed: false
# frozen_string_literal: true

class Doctolib < Formula
  desc "CLI and MCP server for Doctolib (unofficial)"
  homepage "https://github.com/udondan/doctolib"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v1.0.0/doctolib-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "830cd3169a0ba9b1dc835e74aec46fb74c7509fe5eaa20ee02b5fe42bfe980c8"
    end
    on_intel do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v1.0.0/doctolib-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "f89d627ae15fbd9b4d10d6f809b397ec409d4d9ee61735820191312567e0e4bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v1.0.0/doctolib-1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a2696fc96d27496621ab3151c5e7a796fd2889dbfcb4a84ac5c52587724ccb58"
    end
    on_intel do
      url "https://github.com/udondan/doctolib/releases/download/doctolib-v1.0.0/doctolib-1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "360218cf603cd50ac17fcdae3eac675bbd4c62f332bdf48b1746f47e9b345bf7"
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
