# typed: false
# frozen_string_literal: true

require_relative "../lib/drop_install"

class Bnd < Formula
  include DropInstall

  desc "Utility to work with sigstore bundles and in-toto attestations"
  homepage "https://github.com/carabiner-dev/bnd"
  url "https://github.com/carabiner-dev/bnd/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "3cf988d3060c9d43dbbc91b92a8f055c8d74b40ba11d1328cc8b090df9b880f9"
  license "Apache-2.0"

  head do
    url "https://github.com/carabiner-dev/bnd.git", branch: "main"

    depends_on "go" => :build
  end

  depends_on "carabiner-dev/tap/drop" => :build

  # No darwin/amd64 binaries are published, Intel macs build from source.
  on_macos do
    on_intel do
      depends_on "go" => :build
    end
  end

  def install
    install_release "carabiner-dev/bnd"
  end

  test do
    assert_match "bnd", shell_output("#{bin}/bnd --help")
  end
end
