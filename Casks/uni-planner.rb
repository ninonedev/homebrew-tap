cask "uni-planner" do
  version "1.0.3"
  sha256 "81ca7027db9f373beb361737345ec1125bdaf7ddb6f8b58f16e7ff4ee1bffc07"

  url "https://github.com/ninonedev/University-Planner/releases/download/v#{version}/Uni-Planner-macOS.tar.gz"
  name "Uni Planner"
  desc "Local-first academic workspace, timetable, and PDF reader for university students"
  homepage "https://github.com/ninonedev/University-Planner"

  app "Uni Planner.app"


  zap trash: [
    "~/Library/Application Support/dev.ninone.uniplanner",
    "~/Library/Caches/dev.ninone.uniplanner",
    "~/Library/WebKit/dev.ninone.uniplanner",
  ]
  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Uni Planner.app"]
  end
  uninstall quit: "dev.ninone.uniplanner"
end
