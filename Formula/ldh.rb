class Ldh < Formula
  desc "High-level language and compiler for making Game Boy games"
  homepage "https://github.com/bensyverson/loadhigh"
  url "https://github.com/bensyverson/loadhigh/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "6790f840a4e311c9dd278b6f0df47c8e3db1ddc5fd7822d674533dd7424d62e0"
  license "MIT"
  head "https://github.com/bensyverson/loadhigh.git", branch: "main"

  depends_on "rust" => :build
  depends_on "bensyverson/tap/gbcli"

  on_macos do
    depends_on macos: :sequoia
  end

  def install
    # The bottle is tagged for the oldest macOS above, so the code must target
    # it rather than the build machine's release.
    ENV["MACOSX_DEPLOYMENT_TARGET"] = "15.0" if OS.mac?
    system "cargo", "install", *std_cargo_args(path: "crates/ldh")
  end

  test do
    assert_match "ldh #{version}", shell_output("#{bin}/ldh --version")
    (testpath/"hello.ldh").write <<~LDH
      game Hello { target: dmg, edition: 1 }

      scene Title {
        center("HELLO", 6)
        loop { yield }
      }

      start Title
    LDH
    system bin/"ldh", "check", "hello.ldh"
    system bin/"ldh", "build", "hello.ldh", "--out", testpath/"hello.gb"
    assert_path_exists testpath/"hello.gb"
  end
end
