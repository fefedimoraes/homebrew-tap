cask "centerd" do
  version "0.2.0"
  sha256 "0b4632888679976717e096deb5f8cc05474a211f69aef48d0e4a220b41d7001d"

  url "https://github.com/fefedimoraes/centerd/releases/download/v#{version}/centerd-#{version}.zip"
  name "centerd"
  desc "Jump to apps and windows with keyboard shortcuts, centering the mouse cursor"
  homepage "https://github.com/fefedimoraes/centerd"

  depends_on macos: :sonoma

  app "centerd.app"

  # The app is self-signed, not notarized, so Gatekeeper would otherwise block it.
  # Strip the quarantine attribute on install so it launches without the "damaged /
  # cannot be opened" prompt. Users who prefer to vet it themselves can instead run
  # `brew install --cask --no-quarantine centerd`.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/centerd.app"],
                   sudo: false
  end

  uninstall quit: "com.fefedimoraes.centerd"

  zap trash: [
    "~/.config/centerd/config.json",
    "~/Library/Preferences/com.fefedimoraes.centerd.plist",
  ]
end
