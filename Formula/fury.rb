class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.2.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.2/fury_0.2.2_darwin_arm64.tar.gz"
      sha256 "cfb25a2ec270c5d73753045816189c52e1262c4e8b6ba8c869fa8a49bfe85595"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.2/fury_0.2.2_darwin_amd64.tar.gz"
      sha256 "4d773ff9b104e7d8b230c2bfe3ce87848217d9ba3adf57afc5529f25998e148a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.2/fury_0.2.2_linux_arm64.tar.gz"
      sha256 "812d30fb1966a9d1c9dd16180dac2b588fb09f1528cb686587f6cf417a11dd5f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.2/fury_0.2.2_linux_amd64.tar.gz"
      sha256 "236b5fd53ba0f39c17574d7525d5f4f4cce7d50c451f1a0fd384a7c0ba9959ff"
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
