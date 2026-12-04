# typed: false
# frozen_string_literal: true

class Argy < Formula
  desc "The AI coding agent built for the terminal."
  homepage "https://github.com/demkada/argy-code"
  version "3.1.0"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/demkada/argy-code/releases/download/v3.1.0/argy-darwin-x64.zip"
      sha256 "d5204e443766912a99ca4bb05abdf723a4b60a0a6f323dea54f19640b6867d00"

      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/demkada/argy-code/releases/download/v3.1.0/argy-darwin-arm64.zip"
      sha256 "41600c81e851fb25ebad04d1e8def5ca0c5404bd2e03b27dcf0676f2d4c82a21"

      def install
        bin.install "argy"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v3.1.0/argy-linux-x64.tar.gz"
      sha256 "c0aba141a8563b4eb2d168e91322e5d9c380f7bef5ccb488cdee474d15afcfef"
      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v3.1.0/argy-linux-arm64.tar.gz"
      sha256 "ec8751353d6e716238ac92ed7abcb5ec2d19b2c8cc11cdf5df5b1e18cb0bd5ff"
      def install
        bin.install "argy"
      end
    end
  end
end
