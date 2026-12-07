# typed: false
# frozen_string_literal: true

class Rmv < Formula
  desc "CLI and MCP server for connections and departures of the RMV, with realtime status (unofficial)"
  homepage "https://github.com/udondan/rmv"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/rmv/releases/download/rmv-v1.1.0/rmv-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "6e901141e7f574437dafa66fffbd5095018b6f97ec936ada7636b13338838e3c"
    end
    on_intel do
      url "https://github.com/udondan/rmv/releases/download/rmv-v1.1.0/rmv-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "a1b7d195a3ca57b69935886404f7fc16d4a2859d6bf92a7a4ad6483791d52060"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/rmv/releases/download/rmv-v1.1.0/rmv-1.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c8549cd1832ea99008453e39a60676ba7b4908bbc4dfd68fcae14b44137e2721"
    end
    on_intel do
      url "https://github.com/udondan/rmv/releases/download/rmv-v1.1.0/rmv-1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "30bcd2e2f5d8309c373f45a60d122ceacf743a13b407759db48812a9686b65b7"
    end
  end

  def install
    bin.install "rmv"
    bash_completion.install "completions/rmv.bash" => "rmv"
    zsh_completion.install "completions/_rmv"
    fish_completion.install "completions/rmv.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rmv --version")
  end
end
