cask "screencam-cli" do
  version "1.31.3"
  sha256 "a600b5bbe38125e166e4c0dd5b51c09580506c0458903ecc61589f482e20dc0a"

  url "https://download.thescreen.cam/cli/releases/1.31.3/screencam-cli-1.31.3-macos-arm64.zip"
  name "ScreenCam CLI"
  desc "Native command-line client for ScreenCam recording and processing"
  homepage "https://thescreen.cam"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  binary "ScreenCamCLI.app/Contents/MacOS/screencam"

  caveats <<~EOS
    ScreenCam CLI requires the compatible ScreenCam app from the Mac App Store.
    Recording, processing, permissions, and Pro entitlement remain App-owned.
  EOS
end
