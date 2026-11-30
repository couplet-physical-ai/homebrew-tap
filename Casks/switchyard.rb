cask "switchyard" do
  version "0.1.9"
  sha256 "45ca539926af5f3263da6fee1a3f550ab2e4fdee8c8193f684d88931fe226ab6"

  url "https://github.com/couplet-physical-ai/switchyard/releases/download/v#{version}/Switchyard-#{version}-arm64.zip"
  name "Switchyard"
  desc "Live control room for a whole CI/CD fleet: commits, pipelines, PRs, deploys, health"
  homepage "https://github.com/couplet-physical-ai/switchyard"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself in place (Update button, latest.json feed), so `brew upgrade`
  # leaves it alone unless asked with --greedy; brew still installs the newest on a fresh install.
  auto_updates true

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Switchyard.app"

  zap trash: [
    "~/Library/Application Support/com.exowatt.switchyard",
    "~/Library/Caches/com.exowatt.switchyard",
    "~/Library/Preferences/com.exowatt.switchyard.plist",
    "~/Library/Saved Application State/com.exowatt.switchyard.savedState",
  ]

  caveats <<~CAVEATS
    Switchyard connects to your team's Switchyard server (single sign-on).
    It updates itself (Update in the app); `brew upgrade --cask --greedy switchyard` also works.
  CAVEATS
end
