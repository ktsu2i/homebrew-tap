class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.6.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.2/fury_0.6.2_darwin_arm64.tar.gz"
      sha256 "27cfdcab7554fa0596ff3bd39d90bf786bce741fad9e0fcdcde95f3ce4a9222e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.2/fury_0.6.2_darwin_amd64.tar.gz"
      sha256 "568817fb5240ecbe6e6ba26d1f24d0b043a74b33ebbc070be86bcb9e0e927e94"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.2/fury_0.6.2_linux_arm64.tar.gz"
      sha256 "e1ac66406043a03d99d04fb339e734d90ac86a00bd8c3ab0971f56d75b6051b4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.2/fury_0.6.2_linux_amd64.tar.gz"
      sha256 "bb25d1191cba27511d6c0d609297c1c537047e15700078a04bdfa5052be41115"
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
