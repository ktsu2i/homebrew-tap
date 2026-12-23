class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.6.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.1/fury_0.6.1_darwin_arm64.tar.gz"
      sha256 "c72acbc445bc1821b42c864097652eb570a183f4bc9a3f45078c9694f7fa5a6c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.1/fury_0.6.1_darwin_amd64.tar.gz"
      sha256 "c9b150e8eb2db0b3b8919ca9cc67907dabde2c59320ff9bee727d9e82eff8e64"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.1/fury_0.6.1_linux_arm64.tar.gz"
      sha256 "2054ac25ce57f145fc426567aa3ef5dcdd655f736a1ac5bd91e810d296fcc4e7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.1/fury_0.6.1_linux_amd64.tar.gz"
      sha256 "c3a980ed6eeff0cf1641c8c96d9a23bab3e1fea5e8f0c36fae4cc5def4ac7529"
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
