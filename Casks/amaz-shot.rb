cask "amaz-shot" do
  version "1.3.0"
  sha256 "15e911645f73244721c69283b14ec7afb2ec79ee6da4c4acf0f895b4468a41dd"

  url "https://github.com/djalmaaraujo/amaz-shot/releases/download/v#{version}/Amazshot.app.zip"
  name "Amazshot"
  desc "Capture, annotate and share screenshots from the menu bar"
  homepage "https://github.com/djalmaaraujo/amaz-shot"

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
