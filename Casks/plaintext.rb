cask "plaintext" do
  version "0.1.15"
  sha256 "fa2a8326c2d6ef3ff5708020f7a7078f0468a1f2f222f4c77315df38f0af2530"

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
