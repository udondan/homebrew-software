# typed: false
# frozen_string_literal: true

class GegGastro < Formula
  desc "CLI and MCP server for school meal orders on GEG Gastro (unofficial)"
  homepage "https://github.com/udondan/geg-gastro"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.2.0/geg-gastro-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "aaf6063cbb0e8dff91733bfc8f4e623791f5435975333338cb2da879f13c54f1"
    end
    on_intel do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.2.0/geg-gastro-1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "60a3116bf278808ae6c0a7c6ed8f9111faf029d971689fe0536bd9dde24f8f28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.2.0/geg-gastro-1.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bd68c1580dad1856eaebc049167abf1edb20a31ba66496ac4032385b7e75ffe7"
    end
    on_intel do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.2.0/geg-gastro-1.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63e343e6275a467c0b3fe6eefa852f778748d83e68c58552673693f2616d1a10"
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
