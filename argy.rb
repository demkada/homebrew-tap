# typed: false
# frozen_string_literal: true

class Argy < Formula
  desc "The AI coding agent built for the terminal."
  homepage "https://github.com/demkada/argy-code"
  version "2.10.1"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/demkada/argy-code/releases/download/v2.10.1/argy-darwin-x64.zip"
      sha256 "e38be4582bf97413cf8e1d4a29cdb1fea598389f43545482bf6cb0c2aef0aa51"

      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/demkada/argy-code/releases/download/v2.10.1/argy-darwin-arm64.zip"
      sha256 "5ac251ab47f6438a5951afe53270de7697ca77ce9d895cb09646746efe825769"

      def install
        bin.install "argy"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v2.10.1/argy-linux-x64.tar.gz"
      sha256 "4ad76b4af853a69070eeee42d63d12d160acaed2c0c9e83174727c3432a01969"
      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v2.10.1/argy-linux-arm64.tar.gz"
      sha256 "43ce360241eb2bddcbeba7616ba77b5c9e46af5fa71dba893aea59f8dd9ad990"
      def install
        bin.install "argy"
      end
    end
  end
end
