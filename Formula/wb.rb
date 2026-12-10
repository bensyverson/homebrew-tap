class Wb < Formula
  desc "Build a small language with its editor and live views as one web page"
  homepage "https://github.com/bensyverson/wb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bensyverson/wb/releases/download/v0.2.0/wb-darwin-arm64"
      sha256 "810cf9e6dfdde13d9dc51ac3a6bc4a6afc0ceb4f081a293384d4124f8bba7e79"
    end
    on_intel do
      url "https://github.com/bensyverson/wb/releases/download/v0.2.0/wb-darwin-x86_64"
      sha256 "1a03227b5204f8e476376bd85e447103d79bdf9c713d40d3af7878e827ceb4cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bensyverson/wb/releases/download/v0.2.0/wb-linux-arm64"
      sha256 "78b68534459efed589e12e07cba1a9c1554d0e63f838d7be04c11d68d6a4d30c"
    end
    on_intel do
      url "https://github.com/bensyverson/wb/releases/download/v0.2.0/wb-linux-x86_64"
      sha256 "22ea4d006eaf2d010802277cad3aa021281af37ebfa12a44011de453bdd393e0"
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
