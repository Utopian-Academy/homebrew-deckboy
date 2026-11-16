cask "deckboy" do
  arch arm: "arm64", intel: "x86_64"

  version "0.99.428"
  sha256 arm:   "b155e57f10a04074e7b7f1e994a221247eafce7afdbee115fd8c49e788ed10b5",
         intel: "f93bfad8df550f253b7fdf6cbee06c5373986a636305fcea37d24718258c6fdf"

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
