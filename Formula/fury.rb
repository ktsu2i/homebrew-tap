class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.4.0/fury_0.4.0_darwin_arm64.tar.gz"
      sha256 "cea4cbe956b944a70ee34f2e5cceab153232fcdcf02d26139318c12a3b70a72b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.4.0/fury_0.4.0_darwin_amd64.tar.gz"
      sha256 "0d23d6559777082171fdaa5cafab36f1c21a31f794126e47a4e583659bfbf195"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.4.0/fury_0.4.0_linux_arm64.tar.gz"
      sha256 "9a209a6710c8862747f1639b2a4ccb019a55c457767f608c022763f43401cf35"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.4.0/fury_0.4.0_linux_amd64.tar.gz"
      sha256 "bb749cc9ef4f0e2ab7525b5a9ecbdfdad6a941c4d854f07c577ba0c15c5ccd53"
    end
  end

  head do
    url "https://github.com/ktsu2i/fury.git", branch: "main"
    depends_on "go" => :build
    depends_on "node" => :build
    depends_on "pnpm" => :build
  end

  def install
    if build.head?
      cd "web" do
        system "pnpm", "install", "--frozen-lockfile"
        system "pnpm", "build"
      end
      ldflags = "-s -w -X github.com/ktsu2i/fury/internal/cli.Version=#{version}"
      system "go", "build", *std_go_args(ldflags:), "./cmd/fury"
    else
      bin.install "fury"
    end
  end

  test do
    assert_match "fury version #{version}", shell_output("#{bin}/fury --version")
    assert_match "Usage:", shell_output("#{bin}/fury --help")
  end
end
