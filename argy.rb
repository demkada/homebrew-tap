# typed: false
# frozen_string_literal: true

class Argy < Formula
  desc "The AI coding agent built for the terminal."
  homepage "https://github.com/demkada/argy-code"
  version "2.9.8"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/demkada/argy-code/releases/download/v2.9.8/argy-darwin-x64.zip"
      sha256 "7e17d82a7f0c99c177804ff44523d9f24f5b5ee8bc9fc40517fa7bef177e097b"

      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/demkada/argy-code/releases/download/v2.9.8/argy-darwin-arm64.zip"
      sha256 "15fb3b5087f8f89cce2bbe2e1e9812d61590d31adfb7c5af3eb7d4086b818bf0"

      def install
        bin.install "argy"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v2.9.8/argy-linux-x64.tar.gz"
      sha256 "85352e0e763e45a309a996b913b3317ca733d56e1ac44643cfe04dfd36bf1be9"
      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v2.9.8/argy-linux-arm64.tar.gz"
      sha256 "f809c17f6a1afadb722aa85e902f09d3ea96cc7ae9b43dd797e83f318bf55e24"
      def install
        bin.install "argy"
      end
    end
  end
end
