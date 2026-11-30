cask "lusca" do
  version "0.2.10"
  sha256 "a788f24a5c2bdb36036dc0511b3eb5ff4c3b4ede2d10fa07cb0d1c5cfe19a34e"

  url "https://github.com/john-crossley/lusca-releases/releases/download/v#{version}/Lusca-#{version}-arm64.zip"
  name "Lusca"
  desc "Native Git client with visual image diffs and Git LFS support"
  homepage "https://github.com/john-crossley/lusca-releases"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Lusca.app"
  binary "#{appdir}/Lusca.app/Contents/MacOS/lusca"
end
