cask "creelbox" do
  version "1.0.1"

  on_arm do
    sha256 "9920e87f0a5959ba6ee2dfd6535a9d9ba3dcbd083aa58b04c4f06a0111264658"
    url "https://github.com/MFayizE/creelbox/releases/download/v#{version}/Creelbox-mac-arm64.dmg"
  end
  on_intel do
    sha256 "f42a61624ee9d8c8670c635f61174409fe2259b48ed5b79f6e2187721bd3308d"
    url "https://github.com/MFayizE/creelbox/releases/download/v#{version}/Creelbox-mac-x64.dmg"
  end

  name "Creelbox"
  desc "Video and audio downloader for YouTube and 2000+ other sites"
  homepage "https://github.com/MFayizE/creelbox"

  # Electron 45 requires macOS 13; refuse the install on older
  # systems instead of shipping an app that cannot launch. A bare
  # symbol is a minimum; the ">= :x" string form is deprecated.
  depends_on macos: :ventura

  app "Creelbox.app"

  # The macOS builds are ad-hoc signed, not notarized, so Homebrew's
  # unconditional quarantine would make first launch fail with
  # "Apple could not verify Creelbox.app is free of malware". Homebrew
  # removed --no-quarantine in 4.7, so a tap that ships unsigned apps
  # has to strip the attribute itself; upstream tells tap maintainers
  # this post-processing is theirs to do. Drop this stanza once the
  # app is notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Creelbox.app"]
  end

  zap trash: [
    "~/Library/Application Support/creelbox",
    "~/Library/Preferences/com.creelbox.app.plist",
    "~/Library/Logs/Creelbox",
  ]
end
