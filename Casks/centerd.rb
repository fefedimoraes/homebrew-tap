cask "centerd" do
  version "0.2.0"
  sha256 "0b4632888679976717e096deb5f8cc05474a211f69aef48d0e4a220b41d7001d"

  url "https://github.com/fefedimoraes/centerd/releases/download/v#{version}/centerd-#{version}.zip"
  name "centerd"
  desc "Jump to apps and windows with keyboard shortcuts, centering the mouse cursor"
  homepage "https://github.com/fefedimoraes/centerd"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "centerd.app"

  # The app is self-signed rather than Apple-notarized, so Gatekeeper would otherwise
  # block launch with a "damaged / cannot be opened" prompt. Strip the quarantine
  # attribute on install.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/centerd.app"]
  end

  uninstall quit: "com.fefedimoraes.centerd"

  zap trash: [
        "~/.config/centerd/centerd.toml",
        "~/.config/centerd/config.json",
        "~/Library/Caches/com.fefedimoraes.centerd",
        "~/Library/Preferences/com.fefedimoraes.centerd.plist",
        "~/Library/Saved Application State/com.fefedimoraes.centerd.savedState",
      ],
      rmdir: "~/.config/centerd"
end
