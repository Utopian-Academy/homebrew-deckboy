cask "deckboy" do
  arch arm: "arm64", intel: "x86_64"

  version "0.99.427"
  sha256 arm:   "cfc0c9904bb91748047dd12577cbc5e4ba46402adf8bae848109afb170c2a1b2",
         intel: "5c484c3c1f92155fb9c769488e2a8552ca05a7f235b135771cd71beb66716265"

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
