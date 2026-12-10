cask "uni-planner" do
  version "1.0.5"
  sha256 "e45b1a5df547cb1e050e9ac05aef6ecf08ba12f86b810a0bd5afbc95bb6fa0f3"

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
