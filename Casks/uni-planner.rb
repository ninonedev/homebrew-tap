cask "uni-planner" do
  version "1.0.6"
  sha256 "5d727ea5830b0ee3611449e6cae2e2aa43623e4752b103d6d483ea5c299cd732"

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
end
