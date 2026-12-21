# typed: false
# frozen_string_literal: true

class GitProvenance < Formula
  desc "Hidden, encrypted provenance stamps for git commits"
  homepage "https://github.com/udondan/git-provenance"
  version "0.3.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.3/git-provenance-0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "d2c952866fcebc0e9e570c9a64f32ef4e7c9ca4bf95c97a36fb5ea647226fd1f"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.3/git-provenance-0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "f2a53c69f64cf106851c1b8d84640edc94dca30399bb928842d99cac436796b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.3/git-provenance-0.3.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5188a7c650db97bb674f1b3889d3a97c05532b8ee76bc74e1a16838fc615fb1e"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.3.3/git-provenance-0.3.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8176474a16b3f87e95a007feedb9ae6c647aad62ee3eb254c4c7d2d1e92e053d"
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
