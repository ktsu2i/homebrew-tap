class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.3.0/fury_0.3.0_darwin_arm64.tar.gz"
      sha256 "b7d711133825d6f9718ee24993a8a1d6305313afa1db65b670cc5b0e4f1140b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.3.0/fury_0.3.0_darwin_amd64.tar.gz"
      sha256 "5a4d28cb1f688fff2d6ac76cded65ba6df5ecc0b422d56d7ab9f7f235321f91d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.3.0/fury_0.3.0_linux_arm64.tar.gz"
      sha256 "59619e7976f204dcfaa13b0ec1118e0d1474cf67939eee49610315a4fd797794"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.3.0/fury_0.3.0_linux_amd64.tar.gz"
      sha256 "8502f7ff11165d02a5b7b4b371038493b2b96ccea50174fddebdb5d567aa62c5"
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
