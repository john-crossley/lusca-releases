cask "lusca" do
  version "0.2.11"
  sha256 "5407477dac4bda632d1dedea02db0996db5f64d61d1a510c70e573fee99d4141"

  url "https://github.com/john-crossley/lusca-releases/releases/download/v#{version}/Lusca-#{version}-arm64.zip"
  name "Lusca"
  desc "Native Git client with visual image diffs and Git LFS support"
  homepage "https://github.com/john-crossley/lusca-releases"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Lusca.app"
  binary "#{appdir}/Lusca.app/Contents/MacOS/lusca"
end
