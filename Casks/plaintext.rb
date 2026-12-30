cask "plaintext" do
  version "0.1.34"
  sha256 "1a3196d64d63af8ab9216b6ba6e00ffb308ced99c45003d6145de19e94b1dddd"

  url "https://github.com/backmeupplz/plaintext/releases/download/v#{version}/plaintext-macos.dmg"
  name "Plaintext"
  desc "Post-quantum, end-to-end encrypted password manager"
  homepage "https://getplaintext.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Plaintext.app"

  zap trash: [
    "~/Library/Application Scripts/com.borodutch.plaintext*",
    "~/Library/Application Scripts/group.com.borodutch.plaintext",
    "~/Library/Application Support/*/*/NativeMessagingHosts/com.borodutch.plaintext.json",
    "~/Library/Application Support/*/NativeMessagingHosts/com.borodutch.plaintext.json",
    "~/Library/Containers/com.borodutch.plaintext*",
    "~/Library/Group Containers/ACWP4F58HZ.com.borodutch.plaintext",
    "~/Library/Group Containers/group.com.borodutch.plaintext",
  ]
end
