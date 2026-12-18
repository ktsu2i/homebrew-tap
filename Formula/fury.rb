class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.2.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.1/fury_0.2.1_darwin_arm64.tar.gz"
      sha256 "8f263b2dff7bc691706fc504ddd6d30da0790fa8ab932155d555a02477660955"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.1/fury_0.2.1_darwin_amd64.tar.gz"
      sha256 "1f6f34c3d4f60e4d2abcd9bacfe3c7cbc309717a9b5d468d0699ad7a07438ea0"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.1/fury_0.2.1_linux_arm64.tar.gz"
      sha256 "552a93da8057c6089f84f8316eaebd33c06a7dc999d0beb08430550640ca7653"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.1/fury_0.2.1_linux_amd64.tar.gz"
      sha256 "f9cf5d76bdda8a84b16c3267e15a7498d29927b2ddc49784564facc5c5ec734e"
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
