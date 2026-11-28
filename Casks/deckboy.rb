cask "deckboy" do
  arch arm: "arm64", intel: "x86_64"

  version "0.99.431"
  sha256 arm:   "4297a512ef91b40ee4f43640601283045b1793489cd8472b8ffde84145f8e920",
         intel: "066b17c5957996054ec7954ef987c7f0dea1f09c7356146658ec178e9870412f"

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
