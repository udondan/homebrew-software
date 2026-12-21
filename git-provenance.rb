# typed: false
# frozen_string_literal: true

class GitProvenance < Formula
  desc "Hidden, encrypted provenance stamps for git commits"
  homepage "https://github.com/udondan/git-provenance"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.2/git-provenance-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "894db13898872759b7ede18005ff4d20e15da8bf7544c0bc210aa23a906af2b8"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.2/git-provenance-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "74d7d29d8cffca2861830f5f077c06bf0fc2a6c9fe12bb5bda6ee5f9b24bd8b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.2/git-provenance-0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "43acea8ee22f87841240db46437652e94dea74919e3ae9b0b0787ee1769b3c58"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.2/git-provenance-0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "01d5b24b624ee3d0f62767c27c076616d1e6dab6dc115e1d22328441e15c08e9"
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
