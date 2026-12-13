cask "noterm" do
  version "0.9.7"
  sha256 "4bf1bfca8c491a27363fd6eda5522a25925393afd5bc613ae5ab42a1cbce3463"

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
             macos: :ventura

  app "NoTerm.app"
end
