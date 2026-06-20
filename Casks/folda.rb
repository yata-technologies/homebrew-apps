cask "folda" do
  version "0.4.1"
  sha256 "702dc0ee35dbacae61aea8ecc5057290fcf3c7222165bb91211235ae9729d421"

  url "https://pub-33dd39159ed040fda36fa3c2635272bd.r2.dev/Folda-#{version}.dmg"
  name "Folda"
  desc "Dual-pane macOS file manager"
  homepage "https://folda.pages.dev/"

  app "Folda.app"

  zap trash: [
    "~/Library/Preferences/jp.yatatechnologies.multifiler.plist",
  ]
end
