# typed: strict
# frozen_string_literal: true

cask "grock" do
  version "1.1.1"
  sha256 "a3273aac5e7073b8fee8e1e33c4ec1363fa94b6db799ec9bff4869350a8f117c"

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
