cask "grove" do
  version "0.1.0"
  sha256 "f872c9d0d7a8982e9eb25ddd3b5d4939e463e5fdbef43610d950e4c138ce74a2"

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
