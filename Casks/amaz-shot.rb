cask "amaz-shot" do
  version "1.5.0"
  sha256 "caf9f5bea70ee4e14942255d6f54a9d218710d89b401b95f34b1ff22eb4af9ba"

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
