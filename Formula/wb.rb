class Wb < Formula
  desc "Build a small language with its editor and live views as one web page"
  homepage "https://github.com/bensyverson/wb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bensyverson/wb/releases/download/v0.1.1/wb-darwin-arm64"
      sha256 "380644f2d4514dff018874e3f27bd6cf0ae7da7763cb4480fd972c8a094a7e8a"
    end
    on_intel do
      url "https://github.com/bensyverson/wb/releases/download/v0.1.1/wb-darwin-x86_64"
      sha256 "de8447c3d849f1e6ce69f4a90e30ddd1bea2ae0accfab9ffb8342042f7e76d66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bensyverson/wb/releases/download/v0.1.1/wb-linux-arm64"
      sha256 "88da53805adcc1a4a6a1e8dfdae9e417010d3dd8116e6c803d4fd1f7f3cb98b2"
    end
    on_intel do
      url "https://github.com/bensyverson/wb/releases/download/v0.1.1/wb-linux-x86_64"
      sha256 "70d489d7e08bc9c76c273c97260b3dde02d63d151441c7b94f0321387d1d6f16"
    end
  end

  def install
    bin.install Dir["wb-*"].fetch(0) => "wb"
  end

  test do
    assert_match "wb #{version}", shell_output("#{bin}/wb --version")
    (testpath/"program.bench").write "bench 1\n"
    system bin/"wb", "bench", "check", "program.bench"
  end
end
