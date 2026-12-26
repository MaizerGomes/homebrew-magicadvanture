class Magicadventure < Formula
  desc "A terminal RPG with slot-based saves, turn-based combat, and optional multiplayer"
  homepage "https://github.com/MaizerGomes/magicadvanture"
  version "8.0.2"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MaizerGomes/magicadvanture/releases/download/v8.0.2/magicadventure-mac-arm"
      sha256 "42dd25ed91143bdc47c844fa2069425da5c9e63e9aeb3e30ea270a008df7d795"
    else
      url "https://github.com/MaizerGomes/magicadvanture/releases/download/v8.0.2/magicadventure-mac-64"
      sha256 "ecad172b732ec900e2e3446510eff14f8522f6fe964feb30993addf1798cf0fe"
    end
  end

  def install
    binary = Dir["magicadventure-*"]
      .reject { |path| File.directory?(path) }
      .first
    raise "magicadventure binary not found in buildpath" unless binary

    bin.install binary => "magicadventure"
  end

  test do
    assert shell_output("#{bin}/magicadventure").include?("Magic Adventure")
  end
end
