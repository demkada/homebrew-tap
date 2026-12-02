# typed: false
# frozen_string_literal: true

class Argy < Formula
  desc "The AI coding agent built for the terminal."
  homepage "https://github.com/demkada/argy-code"
  version "3.0.1"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/demkada/argy-code/releases/download/v3.0.1/argy-darwin-x64.zip"
      sha256 "398f3224297162aee100ca163b35304bb2fd333d9abc0a24665b78d6562dd1e5"

      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/demkada/argy-code/releases/download/v3.0.1/argy-darwin-arm64.zip"
      sha256 "89272e49ffa331cece0ab49a7b44dddb674c167869b893e16210ff82df3973d1"

      def install
        bin.install "argy"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v3.0.1/argy-linux-x64.tar.gz"
      sha256 "f09e764aa9372c6b13e67ae44d96621f1382aaa9c20378ce60967f9f75347b49"
      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v3.0.1/argy-linux-arm64.tar.gz"
      sha256 "3ab5efc78d1fe81933f7a16b23cd1d3a4a634d7ee64927f9af2b09e076da6347"
      def install
        bin.install "argy"
      end
    end
  end
end
