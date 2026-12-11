cask "lusca" do
  version "0.2.12"
  sha256 "49c97fa958ee24f580ef78150dbce413334e1e94fd01509557f413b07af50dfb"

  url "https://github.com/john-crossley/lusca-releases/releases/download/v#{version}/Lusca-#{version}-arm64.zip"
  name "Lusca"
  desc "Native Git client with visual image diffs and Git LFS support"
  homepage "https://github.com/john-crossley/lusca-releases"

  auto_updates true
  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Lusca.app"
  binary "#{appdir}/Lusca.app/Contents/MacOS/lusca"
end
