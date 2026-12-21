cask "tablex" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6"
  sha256 arm:   "d5c69bf32e0dd0196a57c991503959adf93a7c95798ac7e8aa613a285a6d813d",
         intel: "04b0250cd7a6e6836ae85fd83b1866cf821ba9c81f798b829cb6a27dd108f538"

  url "https://github.com/niko0xdev/tablex/releases/download/v#{version}/TableX-#{version}-#{arch}.dmg"
  name "TableX"
  desc "Local-first macOS SQL client with an integrated local AI agent workflow"
  homepage "https://github.com/niko0xdev/tablex"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "TableX.app"

  zap trash: [
    "~/Library/Application Support/dev.tablex.app",
    "~/Library/Logs/dev.tablex.app",
  ]
end
