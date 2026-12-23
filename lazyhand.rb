class Lazyhand < Formula
  desc "Agentic workflows with an embedded Lua workflow runtime"
  homepage "https://lazyhand.ai"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.4.0/lazyhand-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "746caf9d13b4d80a251434145444117fdcb2d88b97be6126a495945055c9a4a0"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.4.0/lazyhand-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "46082749669f62246097ccf3024dbf4c681624491e2bb0782709a475c534d858"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.4.0/lazyhand-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ae3ea4cc1096f1bec3903bddfb45cf60ceb58b641de6f8bc3f5731c949775ab8"
    end
    on_intel do
      url "https://github.com/itaywol/lazyhand/releases/download/v0.4.0/lazyhand-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5dada7fff2ea69e3636cc222c010e56dac2a2ad8eba010697b7f7b8afb8811c3"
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
