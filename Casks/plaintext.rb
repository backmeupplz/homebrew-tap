cask "plaintext" do
  version "0.1.31"
  sha256 "e9da1e9fedc197e12e6f8cf0e187b2d6708c7d64c8de91c03e7cc9d6b0fe44d8"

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
