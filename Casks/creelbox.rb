cask "creelbox" do
  version "1.0.0"

  on_arm do
    sha256 "24e201c7c1ca8b66eeee90700c2af19ac57b47adc1c269d07260333a4e13ac63"
    url "https://github.com/MFayizE/Creelbox/releases/download/v#{version}/Creelbox-mac-arm64.dmg"
  end
  on_intel do
    sha256 "56981034076c940a0278b6a06bbd66025e4edce25e536ecf166bb4e7eb2c9b75"
    url "https://github.com/MFayizE/Creelbox/releases/download/v#{version}/Creelbox-mac-x64.dmg"
  end

  name "Creelbox"
  desc "Video and audio downloader for YouTube and 2000+ other sites"
  homepage "https://github.com/MFayizE/Creelbox"

  # Electron 44 requires macOS 13; refuse the install on older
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
    "~/Library/Application Support/Creelbox",
    "~/Library/Preferences/com.creelbox.app.plist",
    "~/Library/Logs/Creelbox",
  ]
end
