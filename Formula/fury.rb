class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.1.0/fury_0.1.0_darwin_arm64.tar.gz"
      sha256 "7916ee6c591d78ddcf1dc5ed285ce3a038e13769e1fff80b9dd388fabd15d129"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.1.0/fury_0.1.0_darwin_amd64.tar.gz"
      sha256 "cb25e32677e18d29b0e06023e54b91692236184803d79c07b900c16f06a5d89f"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.1.0/fury_0.1.0_linux_arm64.tar.gz"
      sha256 "77767b11a2c44ea50e75dd38980ad8cff2bacc1ada2102719afc7248aed315f8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.1.0/fury_0.1.0_linux_amd64.tar.gz"
      sha256 "14ec1445cd272fc037379ac43a7f4f1e3d42dbd1fd1a8f25f431f69d5a81f6b0"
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
