class Magicadventure < Formula
  desc "A terminal RPG with slot-based saves, turn-based combat, and optional multiplayer"
  homepage "https://github.com/MaizerGomes/magicadvanture"
  version "8.0.1"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/MaizerGomes/magicadvanture/releases/download/v8.0.1/magicadventure-mac-arm"
      sha256 "feafa00a98717fa77423937bbe9951e1e0cfdb7cd0993dad6579091e63861983"
    else
      url "https://github.com/MaizerGomes/magicadvanture/releases/download/v8.0.1/magicadventure-mac-64"
      sha256 "1d0c961fd1856c95659ac98500000b95155b244610802bc8f72fe14e94e653a6"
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
