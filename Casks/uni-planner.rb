cask "uni-planner" do
  version "1.0.2"
  sha256 "548eaefc437cf967f02190ac29fc8f41488c0386cea40a060c9601aafef20e65"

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
  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Uni Planner.app"]
  end
end
