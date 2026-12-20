class Lazyhand < Formula
  desc "Agentic workflows with an embedded Lua harness runtime"
  homepage "https://lazyhand.ai"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.2.1/lazyhand-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "23d597c5eb85e03f34ef2c372c1f268eddfa6e9f7c0980e4065e453c91434408"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.2.1/lazyhand-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "561fa2c77ea21617fbee40b427b5339d9d46f4eb0d2c7c81746b9c959d8bf973"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.2.1/lazyhand-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5fa90433c7c0ae6941e1389192c854f269ef2644b294de26ed505bf00a011bd0"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.2.1/lazyhand-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6ec69070d895ad92c609726ada4b002e00df836da728ae70d49126efa820eaa4"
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
