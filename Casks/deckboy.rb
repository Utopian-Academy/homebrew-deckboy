cask "deckboy" do
  arch arm: "arm64", intel: "x86_64"

  version "0.99.436"
  sha256 arm:   "e8b6f9f377869af59a10d378becd7579a301c1e9a5c20fc8fbbf000f73d0ebde",
         intel: "5d640692b00ad9af062d4e1776a9cd684cd31e05f76333dfcc1f13ef31baf816"

  url "https://github.com/Utopian-Academy/Deckboy/releases/download/v#{version}/Deckboy-#{version}-macos-#{arch}.dmg"
  name "Deckboy"
  desc "Free, open-source cue-based media playback and show control for live video"
  homepage "https://utopian-academy.github.io/Deckboy/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Deckboy.app"

  caveats <<~EOS
    Deckboy is free software and is not code-signed. If macOS says the app is
    damaged when you first open it, run this once:
      xattr -dr com.apple.quarantine "#{appdir}/Deckboy.app"
  EOS
end
