cask "amaz-shot" do
  version "1.6.3"
  sha256 "13550dc7e9f222e9c6760f8958b596834933ec00d22598521d20f1f1378697d7"

  url "https://github.com/djalmaaraujo/amaz-shot/releases/download/v#{version}/Amazshot.app.zip"
  name "Amazshot"
  desc "Capture, annotate and share screenshots from the menu bar"
  homepage "https://github.com/djalmaaraujo/amaz-shot"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Amazshot.app"
  binary "#{appdir}/Amazshot.app/Contents/MacOS/Amazshot", target: "amazshot"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}/Amazshot.app"]
  end

  zap trash: [
    "~/Library/Application Support/Amazshot",
    "~/Library/Preferences/com.djalma.amazshot.plist",
  ]
end
