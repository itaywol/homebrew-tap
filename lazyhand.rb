class Lazyhand < Formula
  desc "Agentic workflows with an embedded Lua workflow runtime"
  homepage "https://lazyhand.ai"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.8.0/lazyhand-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "2533c0e8d4a263920dc9cd1968f1f747a95a8de5f5a8c6a162a2ce9d097ef6e1"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.8.0/lazyhand-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "e9ef9d7b0a429e70a8c0de8cb5e260e1b915568fae5be867c76fe029edf28b6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.8.0/lazyhand-v0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "04ef03d94beec87fa05eb7ef96ea21fdbe453b749cedf9641de562e621ce1865"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.8.0/lazyhand-v0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e737146e066d7bf67fe5315eff61686c49ef5496963d515066604ba5426d1dea"
    end
  end

  def install
    bin.install "lazyhand"
    generate_completions_from_executable(bin/"lazyhand", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazyhand --version")
  end
end
