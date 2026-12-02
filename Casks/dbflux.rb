cask "dbflux" do
  arch arm: "arm64", intel: "amd64"

  version "0.12.0"
  sha256 arm:          "10882aecb47bb18ade2f9dec8505a0f4d224f407207b31940cd60eb4a7eb7c95",
         intel:        "794d1593381fe704aa24d90fcb30e1957176f0de0efdeb9f1b99d32bd4bee51d",
         arm64_linux:  "f46c5bee9765ac32f3d8e35f82afae83483c91ce058c12df020fadbe701414c2",
         x86_64_linux: "38552065b94e226bef76a2ea889625ad44daf943de620a8c06df79d5caa5cac2"

  on_macos do
    url "https://github.com/0xErwin1/dbflux/releases/download/v#{version}/dbflux-macos-#{arch}.dmg"

    app "DBFlux.app"

    zap trash: "~/Library/Application Support/dbflux"
  end
  on_linux do
    url "https://github.com/0xErwin1/dbflux/releases/download/v#{version}/dbflux-linux-#{arch}.tar.gz"

    binary "dbflux"

    zap trash: "~/.local/share/dbflux"
  end

  name "DBFlux"
  desc "Keyboard-first database client"
  homepage "https://dbflux.dev/"

  livecheck do
    url "https://github.com/0xErwin1/dbflux"
    strategy :github_latest
  end

  # The app is not notarized, so Gatekeeper would refuse to open it after
  # every install and upgrade.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/DBFlux.app"]
    end
  end
end
