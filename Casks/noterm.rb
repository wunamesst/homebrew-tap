cask "noterm" do
  version "0.9.6"
  sha256 "84b864699938de4534131e7fb8aad700259de9b120cb3f836402f247b1c34608"

  url "https://github.com/getnoterm/noterm/releases/download/v#{version}/NoTerm_#{version}_aarch64.dmg"
  name "NoTerm"
  desc "Local-service control panel for the AI-coding era"
  homepage "https://noterm.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Only an Apple Silicon build is published
  depends_on arch: :arm64,
             macos: ">= :ventura"

  app "NoTerm.app"
end
