cask "farshelf" do
  version "1.0.0"
  sha256 "69ccfee0e886438a6f26db8a2465d97603df246af93294b7aff41ae757c21d78"

  url "https://github.com/coshe/farshelf/releases/download/macos-v#{version}/FarShelf-#{version}-universal.dmg"
  name "FarShelf"
  desc "Native macOS Finder cloud drive for Azure Blob Storage and Amazon S3"
  homepage "https://farshelf.hayworth.dev"

  livecheck do
    url :url
    regex(/^macos-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: ">= :sonoma"

  app "FarShelf.app"

  uninstall quit: "io.github.coshe.farshelf.macos"

  zap trash: [
    "~/Library/Application Scripts/*.io.github.coshe.farshelf.macos",
    "~/Library/Application Scripts/io.github.coshe.farshelf.macos*",
    "~/Library/Containers/io.github.coshe.farshelf.macos*",
    "~/Library/Group Containers/*.io.github.coshe.farshelf.macos",
    "~/Library/Preferences/io.github.coshe.farshelf.macos.plist",
    "~/Library/Saved Application State/io.github.coshe.farshelf.macos.savedState",
  ]
end
