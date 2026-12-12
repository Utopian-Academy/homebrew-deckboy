cask "deckboy" do
  arch arm: "arm64", intel: "x86_64"

  version "0.99.432"
  sha256 arm:   "e1e6c0ecebe584c7b26e78f762d252c3526e99ec0f272b8b71ffda76dd820d2a",
         intel: "280416743d2a7fbfac2628e5af37dda2a9a8cf26a319407c4edfef5ec46bcd28"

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
