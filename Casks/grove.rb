cask "grove" do
  version "0.2.0"
  sha256 "7cad98ecb6625e9ee50441409e0b45a280e7c8b187590ea4c0d46767d25aaa8f"

  url "https://github.com/Magnodhi/grove/releases/download/v#{version}/grove-darwin-universal.zip"
  name "grove"
  desc "Git-worktree switcher"
  homepage "https://github.com/Magnodhi/grove"

  app "grove.app"
  binary "#{appdir}/grove.app/Contents/MacOS/grove"

  # Ad-hoc signed, not notarized: strip the quarantine bit so the app
  # opens after install.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/grove.app"]
  end
end
