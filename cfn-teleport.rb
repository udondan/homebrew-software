# typed: false
# frozen_string_literal: true

class CfnTeleport < Formula
  desc "A command line-tool which can move CloudFormation resources between stacks"
  homepage "https://github.com/udondan/cfn-teleport"
  version "0.52.12"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.12/cfn-teleport-x86_64-apple-darwin-v0.52.12.dmg"
      sha256 "36e7f8174adfc2b3ae9b6d278a81b6a5d521cfd67c89213d8cbe46cdaa8559df"
    elsif Hardware::CPU.arm?
      url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.12/cfn-teleport-aarch64-apple-darwin-v0.52.12.dmg"
      sha256 "79243e7587fe4ea1d6eea19471ae0d1b55100d13c8f8a91a50dbcc6960572595"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.12/cfn-teleport-aarch64-unknown-linux-musl-v0.52.12.tar.gz"
        sha256 "1a9cd90c480a77c0880b5805620b5022c2890341860da430d8c85dd87bc0152e"
      elsif Hardware::CPU.is_32_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.12/cfn-teleport-arm-unknown-linux-musleabihf-v0.52.12.tar.gz"
        sha256 "d58e62cf55415b2cd32a34e626a5739de6b36bb90fb82c408704ed203296a331"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.12/cfn-teleport-x86_64-unknown-linux-musl-v0.52.12.tar.gz"
        sha256 "c41af778efe3310d273aa211f6761e24519476e09f57a34631d8e812ff185146"
      elsif Hardware::CPU.is_32_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.12/cfn-teleport-i686-unknown-linux-musl-v0.52.12.tar.gz"
        sha256 "a6f1805e546901237920871938f882e78e2884fb621fd6bc71405d7ca166a150"
      end
    end
  end

  def install
    bin.install "cfn-teleport"
  end
end

