cask "perch" do
  version "2.4"
  sha256 "80a07e6f85fb6bc2dd3a8797f48dd5b9e9f37bd5d8f1fdd3822fbc15de3ce29d"

  url "https://github.com/abhaymettu/perch/releases/download/v#{version}/Perch-#{version}.zip"
  name "Perch"
  desc "Menu bar owl showing Claude usage per account and when each week resets"
  homepage "https://github.com/abhaymettu/perch"

  depends_on macos: :sonoma

  app "Perch.app"

  # Perch is ad-hoc signed, not notarized, so Gatekeeper would refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Perch.app"]
  end

  uninstall quit: "com.abhaymettu.perch"

  zap trash: "~/Library/Preferences/com.abhaymettu.perch.plist"
end
