cask "photos-cleanup" do
  version "0.13.0"
  sha256 "8749ca167f953501e348cc6d8388aeeef76f9e00e54007caa36dd8a4451b8a30"

  url "https://github.com/khivi/photos-cleanup/releases/download/v#{version}/Photos-Cleanup-#{version}.zip"
  name "Photos Cleanup"
  desc "Review and clear unwanted photos in the Photos library"
  homepage "https://photos.khivi.com/"

  disable! date: "2026-12-08", because: "is now sold in the Mac App Store"

  depends_on macos: :sequoia

  app "Photos Cleanup.app"

  zap trash: [
    "~/Library/Application Support/photos-cleanup",
    "~/Library/Caches/photos-cleanup",
    "~/Library/Containers/com.khivi.photos-cleanup",
  ]
end
