class Ldh < Formula
  desc "High-level language and compiler for making Game Boy games"
  homepage "https://github.com/bensyverson/loadhigh"
  url "https://github.com/bensyverson/loadhigh/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "b4fb9302660f881663412877332c405825310f50c9974ff7c66c902514a223d0"
  license "MIT"
  head "https://github.com/bensyverson/loadhigh.git", branch: "main"

  bottle do
    root_url "https://github.com/bensyverson/loadhigh/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8a9d738690d24cbeabbe750a0a8f290e40dd209bf6ea4b658274681c6ab4a50d"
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
