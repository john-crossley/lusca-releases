cask "lusca" do
  version "0.2.14"
  sha256 "2babbe76988b526ad4f2e123be04242e258dcf9580df0af4e8a730689d943f75"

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
