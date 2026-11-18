# typed: strict
# frozen_string_literal: true

cask "grock" do
  version "1.1.0"
  sha256 "267a58d15d0ea31823e2cc081f63e38aae3b2be769fc59fd69083dbf59df0c92"

  url "https://github.com/jaredatch/grock/releases/download/v#{version}/Grock-#{version}-arm64.zip"
  name "Grock"
  desc "Desktop app for grok.com with a global hotkey and Quick Chat"
  homepage "https://github.com/jaredatch/grock"

  livecheck do
    url "https://raw.githubusercontent.com/jaredatch/grock/master/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Grock.app"
  binary "#{appdir}/Grock.app/Contents/SharedSupport/grock"

  zap trash: [
    "~/Library/Application Scripts/com.jaredatch.Grock",
    "~/Library/Containers/com.jaredatch.Grock",
  ]
end
