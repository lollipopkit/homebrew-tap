class ExedevCli < Formula
  desc "Unofficial CLI for exe.dev"
  homepage "https://github.com/lollipopkit/exedev-cli"
  license "OSL-3.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/lollipopkit/exedev-cli/releases/download/v0.1.22/exedev-clis-v0.1.22-macos-arm64.tar.gz"
      sha256 "0ae6f4fa1de967c5369aa3f2753c2704edb7e884df472224d46456f9b3c1cc38"
    end
    on_intel do
      url "https://github.com/lollipopkit/exedev-cli/releases/download/v0.1.22/exedev-clis-v0.1.22-macos-amd64.tar.gz"
      sha256 "fa0e707a01aa4fe7f55dfe8aa751411d38868dc27f05261c6f3a1acd91ed2c87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lollipopkit/exedev-cli/releases/download/v0.1.22/exedev-clis-v0.1.22-linux-arm64.tar.gz"
      sha256 "2a59e8d50d4c43ab2fff039db35a327466d2eb6f005a82c1a89acfa91935f5f0"
    end
    on_intel do
      url "https://github.com/lollipopkit/exedev-cli/releases/download/v0.1.22/exedev-clis-v0.1.22-linux-amd64.tar.gz"
      sha256 "a75169d0c33d789c57bc7d10a691bb32f6cf837ba5219963f57970cec0be19c3"
    end
  end

  def install
    bin.install "exedev-ctl", "exedev-k8s"
    doc.install "README.md", "README.zh-CN.md", "fleet.example.yaml", ".env.example"
  end

  test do
    assert_match "Usage: exedev-ctl", shell_output("#{bin}/exedev-ctl --help")
    assert_match "Usage: exedev-k8s", shell_output("#{bin}/exedev-k8s --help")
  end
end
