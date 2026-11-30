# typed: false
# frozen_string_literal: true

class CfnTeleport < Formula
  desc "A command line-tool which can move CloudFormation resources between stacks"
  homepage "https://github.com/udondan/cfn-teleport"
  version "0.52.10"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.10/cfn-teleport-x86_64-apple-darwin-v0.52.10.dmg"
      sha256 "9705bafd6ff7e733b7282c7ca5516dc8f0a81386774b79b701e2240e87a66655"
    elsif Hardware::CPU.arm?
      url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.10/cfn-teleport-aarch64-apple-darwin-v0.52.10.dmg"
      sha256 "73281083f3b73b97f059260d648453e958c4567cba16f2452e576e9b775883c4"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.10/cfn-teleport-aarch64-unknown-linux-musl-v0.52.10.tar.gz"
        sha256 "956162ab638ffb0ce784bcb8b2cfbef68e8fe30f7178417fa83eb122f625b060"
      elsif Hardware::CPU.is_32_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.10/cfn-teleport-arm-unknown-linux-musleabihf-v0.52.10.tar.gz"
        sha256 "fcf22b370553f7c81df072a8ce616043c99b5503515ebf79b2bca915fb75bca1"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.10/cfn-teleport-x86_64-unknown-linux-musl-v0.52.10.tar.gz"
        sha256 "f6822ae968ebf14ff8be8ab7eae7223b09a00b99dbe775c8fc9b52a43ce775a4"
      elsif Hardware::CPU.is_32_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.10/cfn-teleport-i686-unknown-linux-musl-v0.52.10.tar.gz"
        sha256 "f6bf1ae516d08d5eb737f4bfeebe72c7f03623a66bdc3ed6e17fdbdcff59eb1c"
      end
    end
  end

  def install
    bin.install "cfn-teleport"
  end
end

