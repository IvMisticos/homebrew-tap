# typed: false
# frozen_string_literal: true

# This file mirrors the upstream GoReleaser-generated formula, pinned to a
# release-candidate build. Kept up to date by .github/workflows/bump-netbird.yml.
class Netbird < Formula
  desc "Netbird project."
  homepage "https://netbird.io/"
  version "0.75.0-rc.6"
  license "BSD3"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird_#{version}_darwin_amd64.tar.gz", using: CurlDownloadStrategy
      sha256 "a6df4c1f1fe3c58c7b586787918c0d8506feb9206cc96b601fec9a46feb31a97"

      define_method(:install) do
        bin.install "netbird"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird_#{version}_darwin_arm64.tar.gz", using: CurlDownloadStrategy
      sha256 "6a7e9bfeb28f053087b7857f128032cc8e298b4f13d01397f790209de8fd63a9"

      define_method(:install) do
        bin.install "netbird"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird_#{version}_linux_amd64.tar.gz", using: CurlDownloadStrategy
      sha256 "097fb4ce8ba3a7d557b54767cffae94f965e2abab6c50b5bed2f556798dd0310"
      define_method(:install) do
        bin.install "netbird"
      end
    end
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird_#{version}_linux_armv6.tar.gz", using: CurlDownloadStrategy
      sha256 "b6b4c10f8803428bb37ce9240e205d7ae18b4635379687388249f2bd9a7f0f1b"
      define_method(:install) do
        bin.install "netbird"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird_#{version}_linux_arm64.tar.gz", using: CurlDownloadStrategy
      sha256 "7a221d6c42eea7f330d4ac3ad62f7b8d4d2009d47bfdd044a2990037389d81a4"
      define_method(:install) do
        bin.install "netbird"
      end
    end
  end

  test do
    system "#{bin}/netbird version"
  end
end
