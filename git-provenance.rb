# typed: false
# frozen_string_literal: true

class GitProvenance < Formula
  desc "Hidden, encrypted provenance stamps for git commits"
  homepage "https://github.com/udondan/git-provenance"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.1/git-provenance-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "a3c421f55025e1293f616ed7523c73d566cc404a21cef9cd09371ec6f2e3516f"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.1/git-provenance-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "31fe57fe431646a8a9054d03cfc1e99640f86ea193b8f3131b2f2e20f99c6f94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.1/git-provenance-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7dcc5961a0cfb01820dca2a8a0d40ec3846279e4d57af9c85f5e67353dd82ea7"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.1/git-provenance-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5eccdf2976fcab04d04aee029e11ec81f960857a2e63a76a7fca9703dccd77f4"
    end
  end

  def install
    bin.install "git-provenance"
    bash_completion.install "completions/git-provenance.bash" => "git-provenance"
    zsh_completion.install "completions/_git-provenance"
    # The completion of git for zsh looks for this name.
    zsh_completion.install_symlink "_git-provenance" => "_git_provenance"
    fish_completion.install "completions/git-provenance.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-provenance --version")
  end
end
