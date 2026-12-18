class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.0/fury_0.2.0_darwin_arm64.tar.gz"
      sha256 "ed1bef3e3f86413f53122f7ca7106102b18c6a7b0da10d4301794983208dc38d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.0/fury_0.2.0_darwin_amd64.tar.gz"
      sha256 "d520f8a2fbfe2690ce996b1085ed35bbd63d96f286d34af8fcc12e48270f4230"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.0/fury_0.2.0_linux_arm64.tar.gz"
      sha256 "569c1a9174dd8e9a9515fe970a430dbae1dd3a6047a020a32fde28d6011d7c01"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.2.0/fury_0.2.0_linux_amd64.tar.gz"
      sha256 "34ebc5ff5ffe5911bd32f382553efee34ca2b97be20f2d419c0e8e0b437d718f"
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
