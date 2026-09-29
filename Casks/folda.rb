cask "folda" do
  version "0.4.2"
  sha256 "99d234f8297672ed4bf998655ac76a96639d77e4bd6f2f9b1316dd4fc5c89a71"

  url "https://pub-33dd39159ed040fda36fa3c2635272bd.r2.dev/Folda-#{version}.dmg"
  name "Folda"
  desc "Dual-pane macOS file manager"
  homepage "https://folda.pages.dev/"

  app "Folda.app"

  zap trash: [
    "~/Library/Preferences/jp.yatatechnologies.multifiler.plist",
  ]
end
