# Made by nami's packaging/homebrew-cask.sh for each release: changes go there.
cask "nami" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.26.5"
  sha256 arm:   "4a92cd78d08e1f76746e5701c36ef863e0112c151eb843aa8ba4b66955918f20",
         intel: "eb99f89531f14f3c6c6030385666a7ea09c9a29071b149931bf30b4517283de1"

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

  # brew upgrade and brew reinstall uninstall the old version first, then the new version's
  # setup.sh installs over nami: nami and everything installed with it stay then. Only brew
  # uninstall runs nami's uninstaller (what sudo nami self-uninstall runs).
  uninstall script: {
              executable: "/bin/sh",
              args:       [
                "-c",
                if Homebrew.running_command == "uninstall"
                  "[ ! -e /nix/var/nami/uninstall.sh ] || exec /bin/sh /nix/var/nami/uninstall.sh"
                else
                  "true"
                end,
              ],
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
