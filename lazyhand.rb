class Lazyhand < Formula
  desc "Agentic workflows with an embedded Lua harness runtime"
  homepage "https://lazyhand.ai"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.3.0/lazyhand-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "f81fac755558ef32ebb2746659c8303310810fa2feba32fa37434b43a9492d5b"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.3.0/lazyhand-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "c596b0176edf047e83fbff245da09e9995d8ceed4f1be60b6757535d76da3a3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.3.0/lazyhand-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bdd4f27eb20f0f31a87968121df940bf3e597b9d5db3202498f9f7bc1f010af4"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.3.0/lazyhand-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7bcac99a9d8e9153d2ff32cd9d8bc8bb42e7d581e5dfefd7b6290648ecef7801"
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
