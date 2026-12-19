class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.4.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.4.1/fury_0.4.1_darwin_arm64.tar.gz"
      sha256 "3da76dd237ba0aa0d1920478c566395c59a25578c9ff000bff037e63f055ac87"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.4.1/fury_0.4.1_darwin_amd64.tar.gz"
      sha256 "b915ffe64c38ecd3907aad955a38581493c8417a02f62407f4acc49fc03940c4"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.4.1/fury_0.4.1_linux_arm64.tar.gz"
      sha256 "3a53f31682e13caa1813ff98ce477d184b2ec72f3303cc7aea1a092521e96ff7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.4.1/fury_0.4.1_linux_amd64.tar.gz"
      sha256 "ab39aa9df360b20f915ff8f41e875afbe3de64077f852184b603b75220378207"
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
