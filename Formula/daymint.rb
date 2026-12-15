class Daymint < Formula
  desc "macOS menu bar tracker for scheduled earnings and paid time"
  homepage "https://daymint.huib.in/"
  url "https://daymint.huib.in/source/Daymint-1.0.tar.gz"
  sha256 "ce108b6e3e79dfc08bdf62b6cd5af4cb77bff44db86960223e4c607592020b1e"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    system "/bin/bash", "build.sh", "--app-only", buildpath/"日进.app"
    libexec.install "日进.app"
    bin.install "packaging/daymint"
  end

  def caveats
    "Run daymint to open the app in your menu bar."
  end

  test do
    app = libexec/"日进.app"
    assert_path_exists app/"Contents/MacOS/Daymint"
    system "/usr/bin/codesign", "--verify", "--strict", app
    assert_equal "1.0", shell_output("/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' #{(app/"Contents/Info.plist").to_s.shellescape}").strip
  end
end
