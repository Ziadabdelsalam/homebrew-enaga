cask "enaga-companion" do
  version "0.1.0"
  sha256 "460165b67a2d71a1c01401499bf81056dfcd5be76fa3b9912bea2e4da45929ef"

  url "https://github.com/Ziadabdelsalam/homebrew-enaga/releases/download/companion-v#{version}/EnagaCompanion-#{version}-arm64.tar.gz"
  name "Enaga Companion"
  desc "Floating desktop bubble that puts your Enaga agent above every app"
  homepage "https://github.com/Ziadabdelsalam/homebrew-enaga"

  depends_on arch: :arm64
  # The symbol form, not ">= :catalina" - Homebrew 6 deprecated the string
  # comparison and warns on every load of the tap. A bare symbol already means
  # "this version or newer".
  depends_on macos: :catalina

  app "Enaga Companion.app"

  # Only on `brew uninstall --zap`. A plain uninstall leaves the config file
  # and the keychain entry alone, which is what somebody reinstalling wants.
  zap trash: [
    "~/Library/Application Support/ai.enaga.companion",
    "~/Library/Saved Application State/ai.enaga.companion.savedState",
  ]

  caveats <<~CAVEATS
    Enaga Companion is ad-hoc signed, not notarised by Apple, so macOS blocks
    the first launch:

      1. Open the app. macOS refuses and offers to move it to the Bin - don't.
      2. System Settings -> Privacy & Security, scroll to Security. The blocked
         app is named there, with an "Open Anyway" button.
      3. Click it and confirm. That approval is remembered.

    (Homebrew 6 removed --no-quarantine, so there is no install-time bypass.
    Advanced alternative, if you would rather not use System Settings:
    xattr -dr com.apple.quarantine "/Applications/Enaga Companion.app")

    Settings live in one TOML file, written on first launch:

      ~/Library/Application Support/ai.enaga.companion/config.toml

    It holds base_url (the dashboard) and api_url (the API that signs this
    device in). This build defaults to:

      base_url = "http://localhost:3000"
      api_url  = "http://localhost:8000"

    The app reads the file once, at startup - restart it after editing.

    The app is a menu-bar app with no Dock icon: look for the bubble, or the
    tray icon. Summon the popover with Cmd+Shift+Space.
  CAVEATS
end
