class Limity < Formula
  desc "Menu bar app that shows how much of your AI tool limits is left"
  homepage "https://github.com/arnabbagxd/Limity"
  url "https://github.com/arnabbagxd/Limity/archive/refs/tags/v2.1.1.tar.gz"
  sha256 "2982024754a5a895dad5d3522172cfce1a9446c6735f9b3c5ad891b6c3ab5188"
  license "MIT"

  # Limity runs on macOS 14, but building it needs Swift 6.2 (Xcode 26 or its
  # Command Line Tools), which Apple only offers for macOS 15.6 or later.
  depends_on macos: :sequoia

  def install
    cd "app" do
      system "./build-app.sh"
      prefix.install "build/Limity.app"
    end
  end

  def caveats
    <<~EOS
      Limity was built on this Mac. To open it:
        open "#{opt_prefix}/Limity.app"

      To list it with your other apps (this does nothing if Limity is already there):
        [ -e /Applications/Limity.app ] || ln -s "#{opt_prefix}/Limity.app" /Applications/Limity.app
      If you installed Limity from the .dmg before, quit it and move it to the Trash first.

      After an upgrade, quit Limity and open it again to use the new version.
    EOS
  end

  test do
    app = prefix/"Limity.app"
    assert_equal version.to_s,
                 shell_output("plutil -extract CFBundleShortVersionString raw #{app}/Contents/Info.plist").strip
    system "codesign", "--verify", "--strict", app
  end
end
