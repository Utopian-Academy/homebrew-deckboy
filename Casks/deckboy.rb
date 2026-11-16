cask "deckboy" do
  arch arm: "arm64", intel: "x86_64"

  version "0.99.429"
  sha256 arm:   "62f7caed30af065cba810cd063aa874eded12e2a6c3f16807f28a419cc41ae2e",
         intel: "e1f9ee6e0664cc72402052c600c5918fd79fb322a20b3e9a5b00a2f806eff099"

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
