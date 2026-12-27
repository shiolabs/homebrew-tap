# Made by nami's packaging/homebrew-cask.sh for each release: changes go there.
cask "nami" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.47.0"
  sha256 arm:   "0926b5366ad6a43ce811c55fa85947578d7e00d360274465b0f4e9266bf16b94",
         intel: "02f85933886f98c41e90ee97bdf25754187d208c69207baeb42265b0c14390b3"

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
