cask "amaz-shot" do
  version "1.1.0"
  sha256 "75e1b8ca3bdf0f0ee0ee6e84747889f948d5a73791c8eccef3cc7eaa7b20b5ed"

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
