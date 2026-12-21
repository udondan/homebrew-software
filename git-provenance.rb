# typed: false
# frozen_string_literal: true

class GitProvenance < Formula
  desc "Hidden, encrypted provenance stamps for git commits"
  homepage "https://github.com/udondan/git-provenance"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.0/git-provenance-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c45c13d8e1d67c8c1e6fa4cb7f281f366ef7616ca36c5cb0c873b1f24dae640"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.0/git-provenance-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "204335da69abfebf5acd7b6d936c07facdc43b3d3ef493b14786f3589ecdd1f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.0/git-provenance-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e0e9002c9254c8590541996a38c11a40eccb71bba8dad238e7c313b25838ac9d"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.0/git-provenance-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e88414edbc612c2a0da7a88c177d1728406cf00872d6861d85153b705f77a17f"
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
