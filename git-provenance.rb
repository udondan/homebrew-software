# typed: false
# frozen_string_literal: true

class GitProvenance < Formula
  desc "Hidden, encrypted provenance stamps for git commits"
  homepage "https://github.com/udondan/git-provenance"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.3/git-provenance-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "5bb6a9dc97a93dc393c82390dc5b96625f7e279b0be66e2eee6f79919de9e583"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.3/git-provenance-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "be983ef55e8767a55b094dff191488a0d4996982076d99b733b386fcf88e7371"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.3/git-provenance-0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "334d10131e1b3c5d3c6cdaf19a899796635dc86a167f5bb9c77862a983c5d4b3"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.3/git-provenance-0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "39ff7351a6cbd639f18115a309bc0d2e789a9cf79ab12f5c743947418ef9ca4b"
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
