# typed: false
# frozen_string_literal: true

class CfnTeleport < Formula
  desc "A command line-tool which can move CloudFormation resources between stacks"
  homepage "https://github.com/udondan/cfn-teleport"
  version "0.52.14"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.14/cfn-teleport-x86_64-apple-darwin-v0.52.14.dmg"
      sha256 "78300ac635eb99f2adc81da70ad52516170a36e1e5bb47ea1020db788231d871"
    elsif Hardware::CPU.arm?
      url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.14/cfn-teleport-aarch64-apple-darwin-v0.52.14.dmg"
      sha256 "a0960a948c4717936928b5beb81717a1b2dbd2289b6b53ea0b1563ced02da1d3"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.14/cfn-teleport-aarch64-unknown-linux-musl-v0.52.14.tar.gz"
        sha256 "aecbdc1244852050c3e2c0c7352dc7160237c47a7e8025999240e87d08c2f809"
      elsif Hardware::CPU.is_32_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.14/cfn-teleport-arm-unknown-linux-musleabihf-v0.52.14.tar.gz"
        sha256 "72294cd24c74c0c77a4db16ec2f53b8c3baee2e4921bb9e3eec33568e2ddffe6"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.14/cfn-teleport-x86_64-unknown-linux-musl-v0.52.14.tar.gz"
        sha256 "35fecd99aff7127ace86ab906741bc33a6454f09cb9ffabd74f3e547f7b2ede1"
      elsif Hardware::CPU.is_32_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.14/cfn-teleport-i686-unknown-linux-musl-v0.52.14.tar.gz"
        sha256 "99fcacfacdd2a3567130ae601c5c3838e882a98db7660576f7d7076913fbbf9a"
      end
    end
  end

  def install
    bin.install "cfn-teleport"
  end
end

