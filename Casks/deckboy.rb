cask "deckboy" do
  arch arm: "arm64", intel: "x86_64"

  version "0.99.435"
  sha256 arm:   "90cefbada6d99c165148b22c5f3f32ec10c2ad8658a6eec841d19b4348b11030",
         intel: "b9ae77a99bcf0ea7cddb805394a812425b2fa530f85c74863c989f3be1ad434c"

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
