class Dockercmd < Formula
  desc "Monitor and control Docker from one self-contained binary"
  homepage "https://github.com/koduj-dev/docker-commander"
  version "1.7.5"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/koduj-dev/docker-commander/releases/download/v1.7.5/dockercmd-darwin-amd64"
      sha256 "5d2ac8278fefe7ec1ed751359636b15df64d0da333a82346a12edb45f1ea761f"
    end
    on_arm do
      url "https://github.com/koduj-dev/docker-commander/releases/download/v1.7.5/dockercmd-darwin-arm64"
      sha256 "6b29cec520c115a0bb4380234cf5e138fa90bbbc2d389b4046b478963d732ede"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/koduj-dev/docker-commander/releases/download/v1.7.5/dockercmd-linux-amd64"
      sha256 "9b0e76de98e0724f7c6350496e9b5c6d39446e9d47e50202ab70de29551eb6ff"
    end
    on_arm do
      url "https://github.com/koduj-dev/docker-commander/releases/download/v1.7.5/dockercmd-linux-arm64"
      sha256 "699f9d15e76a8a588b5c53c8922ce56e75de8de5d49c67e1dfe89724bfc81262"
    end
  end

  def install
    # The release asset is the bare binary (dockercmd-<os>-<arch>); only one is
    # downloaded per platform, so install it under the canonical name.
    bin.install Dir["dockercmd-*"].first => "dockercmd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dockercmd --version")
  end
end
