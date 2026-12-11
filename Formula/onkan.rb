# The onkan CLI, released at github.com/kanfyi/kan-publish-action. Each
# sha256 is the line for that file in the release's checksums.txt, which the
# action repo pins at the same tag. Written by kanfyi-web's
# scripts/release-onkan.sh; edit it there.
class Onkan < Formula
  desc "Publish a folder of static files to a kan.fyi site, and preview it locally"
  homepage "https://docs.kan.fyi/agents/onkan-cli/"

  on_macos do
    on_arm do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.8.0/onkan-darwin-arm64"
      sha256 "259e01765d962a8f70daa96a77ba38820405f10f6b9ea30f1060ef9b41891075"
    end
    on_intel do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.8.0/onkan-darwin-amd64"
      sha256 "b3653ddefabdfec9eb5f0674a8eae5119bb9977b1ec03bb457e9beff099b03aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.8.0/onkan-linux-arm64"
      sha256 "11da437a749c31532d0c6b2f4141b8e11a1b55ecf86ef192049ce601db10aad1"
    end
    on_intel do
      url "https://github.com/kanfyi/kan-publish-action/releases/download/v0.8.0/onkan-linux-amd64"
      sha256 "618603ba91dbef401604517d3b225e08ff72bad5737a01a3cfa900fab1cb525f"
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
