cask "lusca" do
  version "0.2.15"
  sha256 "5e61dcf01ced0e1ddf9231efec86ab2b0bb3095ab83e6afe3c9d0a23cece862e"

  url "https://github.com/john-crossley/lusca-releases/releases/download/v#{version}/Lusca-#{version}-arm64.zip"
  name "Lusca"
  desc "Native Git client with visual image diffs and Git LFS support"
  homepage "https://github.com/john-crossley/lusca-releases"

  auto_updates true
  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "Lusca.app"
  binary "#{appdir}/Lusca.app/Contents/MacOS/lusca"
end
