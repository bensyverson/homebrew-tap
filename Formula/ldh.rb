class Ldh < Formula
  desc "High-level language and compiler for making Game Boy games"
  homepage "https://github.com/bensyverson/loadhigh"
  url "https://github.com/bensyverson/loadhigh/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ac62fd36d516d76560903d5c68b8ae0bb9ff537a3b0e4f540fbdb4844c66a27d"
  license "MIT"
  head "https://github.com/bensyverson/loadhigh.git", branch: "main"

  bottle do
    root_url "https://github.com/bensyverson/loadhigh/releases/download/v0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2f3eb4561a151c1ce6ea3a22bf0de947f66d1f68e8c6006df198b8f27783dd3b"
  end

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
