# typed: false
# frozen_string_literal: true

class Argy < Formula
  desc "The AI coding agent built for the terminal."
  homepage "https://github.com/demkada/argy-code"
  version "3.0.0"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/demkada/argy-code/releases/download/v3.0.0/argy-darwin-x64.zip"
      sha256 "6bdab79fc903541314d12e78a0a65341c7caede94627e71e42d408ff03230085"

      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/demkada/argy-code/releases/download/v3.0.0/argy-darwin-arm64.zip"
      sha256 "f9727175e7f0153ff9e4ff1b3b9e27e2c29c37f2c37ed91ab754cd0214249b83"

      def install
        bin.install "argy"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v3.0.0/argy-linux-x64.tar.gz"
      sha256 "6861b7de4dc26e7d39555601061c514ef56d2c5c9df223129a634c861ab68717"
      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v3.0.0/argy-linux-arm64.tar.gz"
      sha256 "bc86a1a3afe9e5bb876f5e01527a60fca2e8aef011702713384b097974dc055b"
      def install
        bin.install "argy"
      end
    end
  end
end
