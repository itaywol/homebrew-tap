class Lazyhand < Formula
  desc "Agentic workflows with an embedded Lua workflow runtime"
  homepage "https://lazyhand.ai"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.6.0/lazyhand-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "1530f369da6dee781b03dcffce2d4c83c1ee6565f34f27ad7be51462eae703a0"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.6.0/lazyhand-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "61dfa708be620a4262419cea47ad01b65273297fbaeafdcfe8711fa004bf49e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.6.0/lazyhand-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b4a7a25fe115b3c25bad4a5500c73a1693aa390eef1d8aa6a8373544606c52b6"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.6.0/lazyhand-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "80ceb019a8fed6ae1cf70ab166f266fde11f3822895721a03079d0dcd26b9ee2"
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
