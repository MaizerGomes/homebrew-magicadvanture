class Magicadventure < Formula
  desc "A terminal RPG with slot-based saves, turn-based combat, and optional multiplayer"
  homepage "https://github.com/MaizerGomes/magicadvanture"
  version "8.1.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MaizerGomes/magicadvanture/releases/download/v8.1.0/magicadventure-mac-arm"
      sha256 "705866a3fe352f44175c7d15e4ec233ce1c977eec3691a7c30f93e5964fc77e8"
    else
      url "https://github.com/MaizerGomes/magicadvanture/releases/download/v8.1.0/magicadventure-mac-64"
      sha256 "c49e510f13de1677d10f9a82c0c5ec298475c5d7d85fe0260ed9fa0d52302b33"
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
