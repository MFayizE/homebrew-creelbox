cask "creelbox" do
  version "1.0.2"

  on_arm do
    sha256 "a4445dbd8f64540ae4773a53dc1eb16fe6494b02631c6d5d36883889f2be5aa1"
    url "https://github.com/MFayizE/creelbox/releases/download/v#{version}/Creelbox-mac-arm64.dmg"
  end
  on_intel do
    sha256 "7acf7dcd694b986d4d71e9e648bde444f5a57b50a42a3020ad7316770d8dd130"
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
