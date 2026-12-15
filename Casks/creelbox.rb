cask "creelbox" do
  version "1.0.0"

  on_arm do
    sha256 "d1f0c9ecfd9845994393ac4dc0dfab372d319718ce4eb6e0e66f2d5e72b83cf0"
    url "https://github.com/MFayizE/Creelbox/releases/download/v#{version}/Creelbox-mac-arm64.dmg"
  end
  on_intel do
    sha256 "bd1a22da5239c2bab823c4e33067e7698930031abe2916e0fbcb4b4c74501627"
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
