# Made by nami's packaging/homebrew-cask.sh for each release: changes go there.
cask "nami" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.49.0"
  sha256 arm:   "dc1ff7a8e258098d872d3d6c34b5d4b4f8e89adb5ea3344d814eb0b5f869b5a2",
         intel: "891185046ca3ca8a0aec2923700ec6843510bbc9653a8670cd83c5cd908dc78e"

  url "https://namios.dev/releases/#{version}/nami-#{version}-#{arch}-darwin.tar.gz"
  name "nami"
  desc "Package manager that keeps your packages and projects in one file"
  homepage "https://namios.dev/"

  livecheck do
    url "https://namios.dev/releases/latest"
    regex(/^(\d+(?:\.\d+)+)$/)
  end

  auto_updates true
  depends_on macos: :sonoma

  # As the web installer runs it (https://namios.dev/install): as root, with the catalog's channel,
  # the keys this release and the catalog are signed with, and nami.app for /Applications.
  installer script: {
    executable: "/usr/bin/env",
    args:       [
      "-i",
      "HOME=/var/root",
      "PATH=/usr/bin:/bin:/usr/sbin:/sbin",
      "NAMI_CHANNEL=https://namios.dev/menu/nixos-unstable",
      "NAMI_KEY=tray-3:2mdy3XffXu9eaNi6oBseLBb0/wLipqSmsWduhkaaU84=",
      "NAMI_RELEASE_KEY=tray-3:2mdy3XffXu9eaNi6oBseLBb0/wLipqSmsWduhkaaU84=",
      "NAMI_APP=1",
      "/bin/sh",
      "#{staged_path}/nami-#{version}/setup.sh",
    ],
    sudo:       true,
  }

  # nami's uninstaller, what sudo nami self-uninstall runs. (brew reinstall and brew upgrade
  # --greedy run it too: Homebrew keeps this as it was at install, so it can't tell them apart.)
  uninstall script: {
              executable: "/bin/sh",
              args:       ["-c", "[ ! -e /nix/var/nami/uninstall.sh ] || exec /bin/sh /nix/var/nami/uninstall.sh"],
              sudo:       true,
            },
            delete: "/Applications/nami.app"

  zap trash: [
    "~/.cache/nami",
    "~/.local/state/nami",
    "~/Library/Caches/dev.namios.nami",
    "~/Library/Preferences/dev.namios.nami.plist",
    "~/Library/Saved Application State/dev.namios.nami.savedState",
  ]

  caveats "nami updates itself every day; brew upgrade leaves it alone."
end
