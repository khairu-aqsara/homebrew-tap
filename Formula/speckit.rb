class Speckit < Formula
  desc "A two-pane terminal dashboard for GitHub Spec Kit projects"
  homepage "https://github.com/khairu-aqsara/speckit-viewer"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/khairu-aqsara/speckit-viewer/releases/download/v0.1.0/speckit_0.1.0_darwin_arm64.tar.gz"
      sha256 "c6a056d97b2f164303c66c6af82e0e3d0e68e78ddc5d3883d17d3d8f5fecbd5c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/khairu-aqsara/speckit-viewer/releases/download/v0.1.0/speckit_0.1.0_darwin_amd64.tar.gz"
      sha256 "c811685b1e887d036d01e423e9bbbd28b79e5732bf8d0bf27e4a385d4612ffeb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/khairu-aqsara/speckit-viewer/releases/download/v0.1.0/speckit_0.1.0_linux_arm64.tar.gz"
      sha256 "71df17243a2dc1f6e39ea519ad85da10493e47a2626e8e7ebb2dd53e6c4386b0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/khairu-aqsara/speckit-viewer/releases/download/v0.1.0/speckit_0.1.0_linux_amd64.tar.gz"
      sha256 "8ca7188e9095a8e26042300607346c45300bbc0a32236c58ea39410bb85cfea2"
    end
  end

  def install
    bin.install "speckit"
  end

  test do
    system "#{bin}/speckit", "--version"
  end
end
