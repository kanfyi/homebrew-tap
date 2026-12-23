# The onkan CLI, released at github.com/kanfyi/kan-publish-action. Each
# sha256 is the line for that file in the release's checksums.txt, which the
# action repo pins at the same tag. Written by kanfyi-web's
# scripts/release-onkan.sh; edit it there.
class Onkan < Formula
  desc "Publish a folder of static files to a kan.fyi site, and preview it locally"
  homepage "https://docs.kan.fyi/agents/onkan-cli/"

  on_macos do
    on_arm do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.9.0/onkan-darwin-arm64"
      sha256 "067afadef5e474adf8b376f77a397628bf9962442b66ca91a4b371088e461eb7"
    end
    on_intel do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.9.0/onkan-darwin-amd64"
      sha256 "a8c62421356318464e41b30fdb0a994a3be4abda6a6742076d477272f8a37f4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.9.0/onkan-linux-arm64"
      sha256 "156b1bf915ccdeef713db30ba57d5fe8c8f2cac489464636a520b068df053802"
    end
    on_intel do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.9.0/onkan-linux-amd64"
      sha256 "fa6ab83c57c00f4cbbe052818f0c553ce1303c6bdffd737ec9ba528c2c502c05"
    end
  end

  def install
    bin.install Dir["onkan-*"].first => "onkan"
  end

  test do
    ENV["DO_NOT_TRACK"] = "1"
    assert_match "v#{version}", shell_output("#{bin}/onkan version")
  end
end
