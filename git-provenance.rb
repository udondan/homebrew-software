# typed: false
# frozen_string_literal: true

class GitProvenance < Formula
  desc "Hidden, encrypted provenance stamps for git commits"
  homepage "https://github.com/udondan/git-provenance"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v1.0.0/git-provenance-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "3eb5a85be721ab1f3cf2cd60bbfcf39f15731082c906efea37ccfa2df5696de0"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v1.0.0/git-provenance-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "3a315bd424d8f2053a55ffc2ceebd3ab2d23d8d54540ed0ec49d4b512235e7fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v1.0.0/git-provenance-1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a449f5cb2f19f8b0b54dcf3755ee7a68806d44d3ddc094c4305c255ab18ae411"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v1.0.0/git-provenance-1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ebdd0097fb365a5688e53e11fb75363e720c438a5e2750719af7bd34de657a8a"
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
