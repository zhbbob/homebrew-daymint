class Daymint < Formula
  desc "macOS menu bar tracker for scheduled earnings and paid time"
  homepage "https://daymint.huib.in/"
  url "https://daymint.huib.in/source/Daymint-1.1.tar.gz"
  sha256 "f6a2c99bf0812adbb556bdb21db187bb86ead4c0eb470cdf82317f54b3d03cdc"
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
    assert_equal "1.1", shell_output("/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' #{(app/"Contents/Info.plist").to_s.shellescape}").strip
  end
end
