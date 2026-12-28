cask "plaintext" do
  version "0.1.26"
  sha256 "282e1208c6a71da290cde7d7f64aebe2d2567fbe65f08c9e386f00690dc55a87"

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
