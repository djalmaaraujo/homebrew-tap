cask "amaz-shot" do
  version "1.0.0"
  sha256 "a1b133313a1a046c976a2b80a3043cd48bd8e7836b1e2bbe8590cb636e4a5cd1"

  url "https://github.com/djalmaaraujo/amaz-shot/releases/download/v#{version}/Amazshot.app.zip"
  name "Amazshot"
  desc "Capture, annotate and share screenshots from the menu bar"
  homepage "https://github.com/djalmaaraujo/amaz-shot"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Amazshot.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}/Amazshot.app"]
  end

  zap trash: [
    "~/Library/Application Support/Amazshot",
    "~/Library/Preferences/com.djalma.amazshot.plist",
  ]
end
