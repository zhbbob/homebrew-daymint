class Daymint < Formula
  desc "macOS menu bar tracker for scheduled earnings and paid time"
  homepage "https://daymint.huib.in/"
  url "https://github.com/zhbbob/daymint/releases/download/v1.3.0/Daymint-1.3.tar.gz"
  sha256 "e333f774fb48b26ddd769b683b155ec8fb3d9293d68b0113193d39554ba4a75f"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    ENV["DAYMINT_HOMEBREW"] = "1"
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
    assert_equal "1.3", shell_output("/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' #{(app/"Contents/Info.plist").to_s.shellescape}").strip
  end
end
