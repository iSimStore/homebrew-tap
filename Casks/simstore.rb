cask "simstore" do
  version "1.3.1"
  sha256 "e5b215c3873b7d7e6bb3fe8322e477bc6c929747e09bfddbe4fa614fa3a5bfa9"

  url "https://github.com/iSimStore/simstore/releases/download/#{version}/SimStore.app.tar.bz2"
  name "SimStore"
  desc "Discover and manage open-source iOS Simulator apps"
  homepage "https://github.com/iSimStore/simstore"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SimStore.app", target: "~/Applications/SimStore.app"

  postflight_steps do
    # Homebrew links the staged app to its installed target after moving it.
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{staged_path}}/SimStore.app/"],
        writable_paths: ["Applications/SimStore.app"],
        writable_base:  :home
  end

  uninstall quit: "io.simstore.SimStore"

  zap trash: [
    "~/Library/Application Support/io.simstore.SimStore",
    "~/Library/Caches/io.simstore.SimStore",
    "~/Library/HTTPStorages/io.simstore.SimStore",
    "~/Library/HTTPStorages/io.simstore.SimStore.binarycookies",
    "~/Library/Logs/io.simstore.SimStore",
    "~/Library/Preferences/ByHost/io.simstore.SimStore.*.plist",
    "~/Library/Preferences/io.simstore.SimStore.plist",
    "~/Library/Saved Application State/io.simstore.SimStore.savedState",
    "~/Library/WebKit/io.simstore.SimStore",
  ]

  caveats <<~EOS
    Requires Xcode with an iOS Simulator runtime.
  EOS
end
