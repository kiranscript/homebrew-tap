# Written by kiranscript/kman's release workflow for v0.3.1, from the release's
# signed checksums.txt. The next release replaces it; do not edit.
class Kman < Formula
  desc "Key manager and proxy for LLM API keys"
  homepage "https://github.com/kiranscript/kman"
  license "Apache-2.0"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/kiranscript/kman/releases/download/v0.3.1/kman_0.3.1_darwin_arm64.tar.gz"
      sha256 "6f283518f9327349b5a1e45e2c408b2124abff0cfeeff778f6b663a0be1e7824"
    end
    on_intel do
      url "https://github.com/kiranscript/kman/releases/download/v0.3.1/kman_0.3.1_darwin_amd64.tar.gz"
      sha256 "2e6019bb1fda9575af478d580b2bcfd242f02a9b15490ab4dc38229a07a090d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kiranscript/kman/releases/download/v0.3.1/kman_0.3.1_linux_arm64.tar.gz"
      sha256 "c644e96eb7b32033baa5092ccb041dc4780d1f211fb8a12b586c01d2dee5f8db"
    end
    on_intel do
      url "https://github.com/kiranscript/kman/releases/download/v0.3.1/kman_0.3.1_linux_amd64.tar.gz"
      sha256 "4eb04f2cfee9f902e2b2fe79ec74c84de32c1d4bfb33741db7f1ed914f185799"
    end
  end

  def install
    bin.install "kman"
  end

  test do
    assert_equal "kman v#{version}", shell_output("#{bin}/kman version").lines.first.chomp
  end
end
