# typed: false
# frozen_string_literal: true

class GegGastro < Formula
  desc "CLI and MCP server for school meal orders on GEG Gastro (unofficial)"
  homepage "https://github.com/udondan/geg-gastro"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.1.0/geg-gastro-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "d37b000c09ac885a1368004edead3e3f934265371363d965cea7e700b8c0b792"
    end
    on_intel do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.1.0/geg-gastro-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "3d59b6191ffa2a90df0608b0b1d5583581972a5cd0517b105684bbcd0979774c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.1.0/geg-gastro-1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d0735eb320616e7fb484cb49d81cf96f664ff1bd24a8f89701a61c6faa2cc93c"
    end
    on_intel do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.1.0/geg-gastro-1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "54f1e20ba30d44c1442bf3e76cd82402539ec1ff254959e1e84cabadbd046cc4"
    end
  end

  def install
    bin.install "geg-gastro"
    bash_completion.install "completions/geg-gastro.bash" => "geg-gastro"
    zsh_completion.install "completions/_geg-gastro"
    fish_completion.install "completions/geg-gastro.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/geg-gastro --version")
  end
end
