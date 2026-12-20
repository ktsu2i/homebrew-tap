class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.5.0/fury_0.5.0_darwin_arm64.tar.gz"
      sha256 "a76318d54d33748fec1583c6f15c43b0a678887601de946b41c940a7cc19be4c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.5.0/fury_0.5.0_darwin_amd64.tar.gz"
      sha256 "2044a431f9b42e0facc5f999953deabe0f2c9a029b74df99e0a293851f18efdc"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.5.0/fury_0.5.0_linux_arm64.tar.gz"
      sha256 "f5e2071dd4a1929e90cb136051c26f78a823bd35f5c2f9b9fded5bc82b41ce35"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.5.0/fury_0.5.0_linux_amd64.tar.gz"
      sha256 "ca206c162abfc225337b569feebb22c183fff15deed44b7b13d4cafb7e1a2136"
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
