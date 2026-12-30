class Lazyhand < Formula
  desc "Agentic workflows with an embedded Lua workflow runtime"
  homepage "https://lazyhand.ai"
  version "0.8.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.8.1/lazyhand-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "84c7f9d19d38d34a2d45820a6d2cdf4d1f7020e982d1b1de7e7998e1b90f5dcb"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.8.1/lazyhand-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "cd07b8d9c82f2a6bc02d7bf762744b2649e7e25a292404cab8f4a8ea25ba2a53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.8.1/lazyhand-v0.8.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6dd999fb696d2386ff184897f1484f9a5ae166715401586bd167b6070fa5d4cc"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.8.1/lazyhand-v0.8.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c2fb5b148a6b7bcf49556d220d590f1787b20e3ec2c8d7c78a75935ee76a20b3"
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
