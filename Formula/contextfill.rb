class Contextfill < Formula
  desc "Report how full a Claude Code or OpenCode session's context window is"
  homepage "https://github.com/bensyverson/contextfill"
  url "https://github.com/bensyverson/contextfill/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "28d77fc1e562be19700247033ae9451b0b6944d542e701a1b160fd7a0dd8e53f"
  license "MIT"
  head "https://github.com/bensyverson/contextfill.git", branch: "main"

  bottle do
    root_url "https://github.com/bensyverson/contextfill/releases/download/v0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c69e41bd809f413272e0d7cbb3be8c199ef9de0b3e670ce92cd77a0d090966a5"
  end

  depends_on "go" => :build
  depends_on macos: :sequoia

  def install
    system "go", "build", *std_go_args, "./cmd/contextfill"
    pkgshare.install "opencode/plugin/contextfill.js"
  end

  def caveats
    <<~EOS
      To report the fill in OpenCode after each commit, link the plugin into its
      global plugins directory:
        ln -s #{opt_pkgshare}/contextfill.js ~/.config/opencode/plugins/contextfill.js
      If contextfill isn't on the PATH OpenCode runs with, set
        CONTEXTFILL=#{opt_bin}/contextfill

      For Claude Code's hook, see:
        https://github.com/bensyverson/contextfill#after-every-commit
    EOS
  end

  test do
    assert_match "contextfill #{version}", shell_output("#{bin}/contextfill --version")
    assert_match "no session to read", shell_output("#{bin}/contextfill 2>&1", 5)
    assert_path_exists pkgshare/"contextfill.js"
  end
end
