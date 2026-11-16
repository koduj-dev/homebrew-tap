class Ccd < Formula
  desc "Shared context and collaboration layer for humans and AI agents"
  homepage "https://github.com/koduj-dev/context-commander"
  version "0.1.0-beta.3"
  license "AGPL-3.0-only"

  on_macos do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.3/ccd-darwin-amd64"
      sha256 "94ee1cbd54d8230fc2f6482915bd324ffcca28115f7074546b3d416b24c858c8"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.3/ccd-darwin-arm64"
      sha256 "3ed23961d18efb8967ee2f8437d55809adabad9a2205c89a9b6501f0a418cd58"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.3/ccd-linux-amd64"
      sha256 "3d580a6a399072ba20a9026b6ed0f936675e0615125dffc2598145b644e52d73"
    end
    on_arm do
      url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.3/ccd-linux-arm64"
      sha256 "b884d31af48d7979ddf74bb731d945c242a58fb7834072ffbe1bea9efa433714"
    end
  end

  # One page per command, generated from --help at release time (make man);
  # the same pages the .deb and .rpm ship.
  resource "man" do
    url "https://github.com/koduj-dev/context-commander/releases/download/v0.1.0-beta.3/ccd-man.tar.gz"
    sha256 "e6a834ffc4d6ce749903eae0d80c872d1887d75b55e954836c88203ac0ebf1a0"
  end

  def install
    # The release asset is the bare binary (ccd-<os>-<arch>); only one is
    # downloaded per platform, so install it under the canonical name.
    bin.install Dir["ccd-*"].first => "ccd"
    resource("man").stage { man1.install Dir["*.1.gz"] }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ccd version")
    assert_path_exists man1/"ccd-serve.1.gz"
  end
end
