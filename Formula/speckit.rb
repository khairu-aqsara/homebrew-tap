class Speckit < Formula
  desc "A two-pane terminal dashboard for GitHub Spec Kit projects"
  homepage "https://github.com/khairu-aqsara/speckit-viewer"
  version "0.1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/khairu-aqsara/speckit-viewer/releases/download/v0.1.1/speckit_0.1.1_darwin_arm64.tar.gz"
      sha256 "7218b63db9c8236407472087af26824283985c5af372fef627e41d1a6df0917d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/khairu-aqsara/speckit-viewer/releases/download/v0.1.1/speckit_0.1.1_darwin_amd64.tar.gz"
      sha256 "18eddd20b268e1fdb0257b4d173237f18a4c2e140d8caa6fa1d32e53a9057995"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/khairu-aqsara/speckit-viewer/releases/download/v0.1.1/speckit_0.1.1_linux_arm64.tar.gz"
      sha256 "84b34eb9af33edfad9767da076d25371e690aed52625073e30b8715b22038fb7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/khairu-aqsara/speckit-viewer/releases/download/v0.1.1/speckit_0.1.1_linux_amd64.tar.gz"
      sha256 "7ed91c8eb35066bb96f6cc66817b4c5521d4d242c817e1a014d5b360d2d92d24"
    end
  end

  def install
    bin.install "speckit"
  end

  test do
    system "#{bin}/speckit", "--version"
  end
end
