class Lazyhand < Formula
  desc "Agentic workflows with an embedded Lua workflow runtime"
  homepage "https://lazyhand.ai"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.7.0/lazyhand-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "152ed47965e3f9f18e7616b4c3edc06aca635631c66a6ff14d22d832e34ef46b"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.7.0/lazyhand-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "86dd07e1b1d4ff15af9469606d1ad014a8e773be059a87c6dcafd92818cfc18c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.7.0/lazyhand-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7a4e816f4060b7347e16e6e190e9d030b8e499f406f6e389d0d63de129d58f60"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.7.0/lazyhand-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "811db6060736517ceb9905ab0f28badb8d68c011cbbb436c84e217fc2eff8104"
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
