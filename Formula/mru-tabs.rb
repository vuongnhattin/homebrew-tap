class MruTabs < Formula
  desc "Native macOS Ctrl+Tab MRU tab switcher for Brave & Chrome"
  homepage "https://github.com/vuongnhattin/mru-tabs"
  head "https://github.com/vuongnhattin/mru-tabs.git", branch: "main"

  depends_on :macos
  depends_on macos: :ventura

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox", "--package-path", "native", "--product", "MRUTabs"
    system "swift", "build", "-c", "release", "--disable-sandbox", "--package-path", "native", "--product", "mrutabs-relay"

    bin_dir = Utils.safe_popen_read(
      "swift", "build", "-c", "release", "--disable-sandbox", "--package-path", "native", "--show-bin-path"
    ).strip

    app_bundle = prefix/"MRUTabs.app"
    (app_bundle/"Contents/MacOS").mkpath
    (app_bundle/"Contents/Resources").mkpath

    cp "#{bin_dir}/MRUTabs", app_bundle/"Contents/MacOS/MRUTabs"
    cp "#{bin_dir}/mrutabs-relay", app_bundle/"Contents/MacOS/mrutabs-relay"
    cp "native/Resources/Info.plist", app_bundle/"Contents/Info.plist"

    chmod 0755, app_bundle/"Contents/MacOS/MRUTabs"
    chmod 0755, app_bundle/"Contents/MacOS/mrutabs-relay"

    system "codesign", "--force", "--options", "runtime", "--sign", "-", (app_bundle/"Contents/MacOS/mrutabs-relay").to_s
    system "codesign", "--force", "--options", "runtime", "--sign", "-", app_bundle.to_s
  end

  def caveats
    <<~EOS
      To add MRUTabs.app to /Applications and launch it:
        ln -sfn "#{opt_prefix}/MRUTabs.app" /Applications/MRUTabs.app
        open /Applications/MRUTabs.app

      Then:
      1. Grant Accessibility permission to MRU Tabs in:
         System Settings -> Privacy & Security -> Accessibility
      2. Install the Chrome/Brave extension from Chrome Web Store:
         https://chromewebstore.google.com/detail/kbphindbgliclgmhkiebmdlfnofhkjdj
    EOS
  end
end
