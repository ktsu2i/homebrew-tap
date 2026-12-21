class Fury < Formula
  desc "Task and pull request tracker for AI agents"
  homepage "https://github.com/ktsu2i/fury"
  version "0.6.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.0/fury_0.6.0_darwin_arm64.tar.gz"
      sha256 "d804523d082d9b85ef57bdc9041431ee80e5349c26d3436234023a8b6b48fcda"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.0/fury_0.6.0_darwin_amd64.tar.gz"
      sha256 "372687b39a7887538855156afdec916c15d6a253d9daa40836820e883861f04a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.0/fury_0.6.0_linux_arm64.tar.gz"
      sha256 "5e92b864578d111d63a580f3c49972e96ef42a17be2d2cb0166d0ebd985a9f3c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ktsu2i/fury/releases/download/v0.6.0/fury_0.6.0_linux_amd64.tar.gz"
      sha256 "2e1ec69186e9386cf622cf57331148663b0f6ad52e94ad829b00f24f1adf5ab7"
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
