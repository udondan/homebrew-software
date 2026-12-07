# typed: false
# frozen_string_literal: true

class Transitous < Formula
  desc "CLI and MCP server for public transport on Transitous, with realtime status (unofficial)"
  homepage "https://github.com/udondan/transitous"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/transitous/releases/download/transitous-v1.3.0/transitous-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "927cdebdb605b4044a99a883ced8c59844630f98833f31aa15dd590009c21400"
    end
    on_intel do
      url "https://github.com/udondan/transitous/releases/download/transitous-v1.3.0/transitous-1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "7eebdfe8838f3317e98b74cd05df01dad26e12df320163f44c21c5e461649ce6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/transitous/releases/download/transitous-v1.3.0/transitous-1.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "30e10f768ccf48544e6a11f08a5b7250f7b6e8108d1e5d0649326265951b6747"
    end
    on_intel do
      url "https://github.com/udondan/transitous/releases/download/transitous-v1.3.0/transitous-1.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3fa1e33b92c3be729b34bba69db42a2c7059c22d90a8f81ac7901fbd382f5353"
    end
  end

  def install
    bin.install "transitous"
    bash_completion.install "completions/transitous.bash" => "transitous"
    zsh_completion.install "completions/_transitous"
    fish_completion.install "completions/transitous.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/transitous --version")
  end
end
