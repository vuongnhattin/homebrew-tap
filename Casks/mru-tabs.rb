cask "mru-tabs" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/vuongnhattin/mru-tabs/releases/download/v#{version}/MRUTabs-#{version}.zip"
  name "MRU Tabs"
  desc "Native macOS Ctrl+Tab MRU tab switcher for Brave & Chrome"
  homepage "https://github.com/vuongnhattin/mru-tabs"

  depends_on macos: ">= :ventura"

  app "MRUTabs.app"

  zap trash: [
    "~/Library/Application Support/MRUTabs",
    "~/Library/Application Support/BraveSoftware/Brave-Browser/NativeMessagingHosts/com.mrutabs.relay.json",
    "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/com.mrutabs.relay.json",
  ]

  caveats <<~EOS
    1. Grant Accessibility permission to MRU Tabs in:
       System Settings -> Privacy & Security -> Accessibility
    2. Install the companion browser extension from Chrome Web Store:
       https://chromewebstore.google.com/detail/kbphindbgliclgmhkiebmdlfnofhkjdj
  EOS
end
