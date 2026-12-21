# typed: false
# frozen_string_literal: true

class CfnTeleport < Formula
  desc "A command line-tool which can move CloudFormation resources between stacks"
  homepage "https://github.com/udondan/cfn-teleport"
  version "0.52.13"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.13/cfn-teleport-x86_64-apple-darwin-v0.52.13.dmg"
      sha256 "48f210825f907062e303de7fe3bd42ad64a18cb176d15e9929e67c5d212a12f0"
    elsif Hardware::CPU.arm?
      url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.13/cfn-teleport-aarch64-apple-darwin-v0.52.13.dmg"
      sha256 "25326ea465f50af4e1f0378a2a7a66bdcfa4d01e9e64415dabf28a8485b17e8f"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.13/cfn-teleport-aarch64-unknown-linux-musl-v0.52.13.tar.gz"
        sha256 "a917090871ff69de56fc7a60fb5306c953042fe4e1d6e41dba5609e24aaf24f7"
      elsif Hardware::CPU.is_32_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.13/cfn-teleport-arm-unknown-linux-musleabihf-v0.52.13.tar.gz"
        sha256 "4b1c50fe50462311692b79c012698ca3a2266defbecca873628304e6fa7edbeb"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.is_64_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.13/cfn-teleport-x86_64-unknown-linux-musl-v0.52.13.tar.gz"
        sha256 "5f716443e45ee647f594259242c5e91a64d3be2684ba7792f683b4c53a39b338"
      elsif Hardware::CPU.is_32_bit?
        url "https://github.com/udondan/cfn-teleport/releases/download/v0.52.13/cfn-teleport-i686-unknown-linux-musl-v0.52.13.tar.gz"
        sha256 "2a1d67c575d23030f12000e9452572cd58729cd29ca0d6a66c92e0c76daf5933"
      end
    end
  end

  def install
    bin.install "cfn-teleport"
  end
end

