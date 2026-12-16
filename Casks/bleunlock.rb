cask "bleunlock" do
  version :latest
  sha256 :no_check

  url "https://github.com/7onnie/BLEUnlock/releases/latest/download/BLEUnlock.zip"
  name "BLEUnlock"
  desc "Lock/unlock the Mac by BLE proximity (7onnie fork, self-updating)"
  homepage "https://github.com/7onnie/BLEUnlock"

  # Die App updatet sich selbst (In-App-Zip-Updater). auto_updates + version :latest
  # sorgen dafür, dass plain 'brew upgrade' (BrewUpdater) den Cask NIE anfasst —
  # Ab 1.16.0 ist die App Developer-ID-signiert und notarisiert (kein xattr-Workaround nötig);
  # Updates laufen trotzdem über den In-App-Updater, damit Einstellungen und Grants unangetastet bleiben.
  auto_updates true

  app "BLEUnlock.app"

  uninstall quit: "com.github.7onnie.BLEUnlock"

  zap trash: "~/Library/Preferences/com.github.7onnie.BLEUnlock.plist"
end
