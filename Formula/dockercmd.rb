class Dockercmd < Formula
  desc "Monitor and control Docker from one self-contained binary"
  homepage "https://github.com/koduj-dev/docker-commander"
  version "1.7.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/koduj-dev/docker-commander/releases/download/v1.7.4/dockercmd-darwin-amd64"
      sha256 "1df756a64d832cd52435c207caee7b282c98d6e590aaa386bdb3b47a682cfc77"
    end
    on_arm do
      url "https://github.com/koduj-dev/docker-commander/releases/download/v1.7.4/dockercmd-darwin-arm64"
      sha256 "e1022e2f58b5c28211257255277902c4e65ba231e32f0db2f8f0c7480678baa3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/koduj-dev/docker-commander/releases/download/v1.7.4/dockercmd-linux-amd64"
      sha256 "91366ea17c1a22026698cdd36dc1323a40936d90709f1b41594850a0626df0e1"
    end
    on_arm do
      url "https://github.com/koduj-dev/docker-commander/releases/download/v1.7.4/dockercmd-linux-arm64"
      sha256 "7a3aad974334a0ab9afd6049f4de42a4c53c22ad002f157f262e6416e16c799b"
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
