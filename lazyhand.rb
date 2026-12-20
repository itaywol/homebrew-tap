class Lazyhand < Formula
  desc "Agentic workflows with an embedded Lua harness runtime"
  homepage "https://lazyhand.ai"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.2.2/lazyhand-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "68d69bf0a3ffe9407c85a2d4f3858e392eec7be4a9d9c02d5f9348671b02720c"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.2.2/lazyhand-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "34c6ecdafac063c9b805a9c96b02caf197f572ae55a30ee32bd5375deed595d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.2.2/lazyhand-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f61948a2ab0c8e1f5e1d36014b7f77709fac459eea101c932b432c4848ec6e7f"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.2.2/lazyhand-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4c8dffaafd00541fdb7e237d4fc05a6261b460aa70ba9832959815495197eb37"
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
