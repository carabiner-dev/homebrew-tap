# typed: false
# frozen_string_literal: true

# drop is the bootstrap of this tap: the other formulae use it to download
# and verify their binaries, so it cannot verify itself. Its release binaries
# are pinned here by sha256 instead, which Homebrew checks before installing
# them. The hashes are written by hack/update-drop.sh, which only takes them
# from binaries that passed drop's own release policy.
class Drop < Formula
  desc "Secure-first installer for GitHub releases, verified with AMPEL policies"
  homepage "https://github.com/carabiner-dev/drop"
  license "Apache-2.0"

  head do
    url "https://github.com/carabiner-dev/drop.git", branch: "main"

    depends_on "go" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/carabiner-dev/drop/releases/download/v0.2.2/drop-v0.2.2-darwin-arm64"
      sha256 "8cc1f1f8988fe3e75ff0ec19eaf893dd47712861ec07c49677cfb97118374384"
    end

    # No darwin/amd64 binary is published, Intel macs build from source.
    on_intel do
      url "https://github.com/carabiner-dev/drop/archive/refs/tags/v0.2.2.tar.gz"
      sha256 "91a394b63e4f5166f426c09123ac51202b722c6bc31bd878bec8d4bfa547b9cc"

      depends_on "go" => :build
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carabiner-dev/drop/releases/download/v0.2.2/drop-v0.2.2-linux-arm64"
      sha256 "a054ae7217eb327dddb81400f41b0f04234eb800db2d1c9fabb69f4667a74fc1"
    end

    on_intel do
      url "https://github.com/carabiner-dev/drop/releases/download/v0.2.2/drop-v0.2.2-linux-amd64"
      sha256 "e5f1d45a90e1592bdb0b9fda16ae7e23deea5e1c74de66143950dc6e2a1e1c3d"
    end
  end

  def install
    if build.head? || (OS.mac? && Hardware::CPU.intel?)
      ldflags = "-s -w -X sigs.k8s.io/release-utils/version.gitVersion=v#{version}"
      system "go", "build", *std_go_args(ldflags: ldflags)
    else
      # The download is the bare binary, named after its tag and platform.
      # It comes without the executable bit.
      binary = Dir["drop-v*"].first
      chmod 0755, binary
      bin.install binary => "drop"
    end
    generate_completions_from_executable(bin/"drop", "completion")
  end

  test do
    assert_match "drop", shell_output("#{bin}/drop --help")
  end
end
