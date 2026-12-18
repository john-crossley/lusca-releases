cask "lusca" do
  version "0.2.13"
  sha256 "279dcdbf51f6e66756d35c47c1cc63393778298a39d47c07f33b32860470c183"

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
