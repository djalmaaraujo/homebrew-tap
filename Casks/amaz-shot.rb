cask "amaz-shot" do
  version "1.1.1"
  sha256 "bc39b3927b1b237d241c182cb6623031bfeec163fd39fa603ba5a0a422a78d3c"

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
