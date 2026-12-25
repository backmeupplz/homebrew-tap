cask "plaintext" do
  version "0.1.19"
  sha256 "927b1347520d55bbd587f6a07b284eefbde707bf9226ddea3178235bffa9eba5"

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
