# The onkan CLI, released at github.com/kanfyi/kan-publish-action. Each
# sha256 is the line for that file in the release's checksums.txt, which the
# action repo pins at the same tag. Edits happen in this file only.
class Onkan < Formula
  desc "Publish a folder of static files to a kan.fyi site, and preview it locally"
  homepage "https://docs.kan.fyi/agents/onkan-cli/"

  on_macos do
    on_arm do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.7.0/onkan-darwin-arm64"
      sha256 "70ccefbdf6f8e6cf75af98582cc595234d2b5ab947c58f12326f332095e6ff23"
    end
    on_intel do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.7.0/onkan-darwin-amd64"
      sha256 "bcf0f687f7e572f14236b2f3ff7a557a6c5bdaffd252eb03375ad9f74cc17f80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.7.0/onkan-linux-arm64"
      sha256 "fde5be3626662a22c1f953e43204bcb4dca15114d4cee10d6807272ec731c94c"
    end
    on_intel do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.7.0/onkan-linux-amd64"
      sha256 "7c6fa05c74d2504da4356f2477cb8d26602ae4aade047708200873654e54778a"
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
