class Magicadventure < Formula
  desc "A terminal RPG with slot-based saves, turn-based combat, and optional multiplayer"
  homepage "https://github.com/MaizerGomes/magicadvanture"
  version "8.0.3"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MaizerGomes/magicadvanture/releases/download/v8.0.3/magicadventure-mac-arm"
      sha256 "df4bdebbe21227093c8d87d69c122324894fae4f926b747d595ff46cfd9c9957"
    else
      url "https://github.com/MaizerGomes/magicadvanture/releases/download/v8.0.3/magicadventure-mac-64"
      sha256 "4bc196ae9d4ed8e290ecf0414139c01b933a09a731b15ecfc40d15748bf8db97"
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
