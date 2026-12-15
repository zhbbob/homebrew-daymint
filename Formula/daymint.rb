class Daymint < Formula
  desc "macOS menu bar tracker for scheduled earnings and paid time"
  homepage "https://daymint.huib.in/"
  url "https://github.com/zhbbob/daymint/releases/download/v1.2.0/Daymint-1.2.tar.gz"
  sha256 "f9c32df576df425132e02c47ce7c7869799f0513435f0306db91457e7fdde02c"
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
    assert_equal "1.2", shell_output("/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' #{(app/"Contents/Info.plist").to_s.shellescape}").strip
  end
end
