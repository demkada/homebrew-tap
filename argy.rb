# typed: false
# frozen_string_literal: true

class Argy < Formula
  desc "The AI coding agent built for the terminal."
  homepage "https://github.com/demkada/argy-code"
  version "2.10.0"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/demkada/argy-code/releases/download/v2.10.0/argy-darwin-x64.zip"
      sha256 "027fcba0ae4e1b98187ed98c2190e631c7631dc5463953a960895b3e4250dcd2"

      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/demkada/argy-code/releases/download/v2.10.0/argy-darwin-arm64.zip"
      sha256 "0e162a6aa7f88df68e59def293964506731d723ab7d786e34943579893a5dcdb"

      def install
        bin.install "argy"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v2.10.0/argy-linux-x64.tar.gz"
      sha256 "49440d94f85792dea35215acbfdec0fadaf86dff42139ad6eae3254336b1a73c"
      def install
        bin.install "argy"
      end
    end
    if Hardware::CPU.arm? and Hardware::CPU.is_64_bit?
      url "https://github.com/demkada/argy-code/releases/download/v2.10.0/argy-linux-arm64.tar.gz"
      sha256 "acd93d6a762d098d9237ea6e19f76233f0096004910147f870eb8bf9e7ed52f0"
      def install
        bin.install "argy"
      end
    end
  end
end
