# typed: false
# frozen_string_literal: true

require_relative "../lib/drop_install"

class Bnd < Formula
  include DropInstall

  desc "Utility to work with sigstore bundles and in-toto attestations"
  homepage "https://github.com/carabiner-dev/bnd"
  url "https://github.com/carabiner-dev/bnd/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "eec3201931e936725ace5cb27367cc999bfcda38b2df91bace67a710e0d713b7"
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
