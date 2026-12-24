class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.6.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.3/fury_0.6.3_darwin_arm64.tar.gz"
      sha256 "ed78eac2d754a0ea432e0c7c32319f51a77f1b8b6e3e14cd6ed6d77dc0c5b2a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.3/fury_0.6.3_darwin_amd64.tar.gz"
      sha256 "4f9cc4efd875dde2f1bcba75fd4da5ad99780b6ea893c0854647bc7b66b818ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.3/fury_0.6.3_linux_arm64.tar.gz"
      sha256 "1f60f52601a0e254492805be5a015ec52829e1f22f77462da2228d3cc78cfca8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.3/fury_0.6.3_linux_amd64.tar.gz"
      sha256 "195b2ea064f587602ea9133ba35d2d3eacb520c4ca3c8a931d0ca1cd5a75807e"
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
