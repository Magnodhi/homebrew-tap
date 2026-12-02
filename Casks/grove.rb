cask "grove" do
  version "0.2.1"
  sha256 "fff630216bb4138779b8c6a0d118f131cea780d8e42458b5ffe9b762491e2496"

  url "https://github.com/Magnodhi/grove/releases/download/v#{version}/grove-darwin-universal.zip"
  name "grove"
  desc "Git-worktree switcher"
  homepage "https://github.com/Magnodhi/grove"

  app "grove.app"
  binary "#{appdir}/grove.app/Contents/MacOS/grove"

  # Signed with a self-signed identity, not notarized: strip the
  # quarantine bit so the app opens after install.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/grove.app"]
  end
end
