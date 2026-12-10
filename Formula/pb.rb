class Pb < Formula
  desc "Pure-Go Protocol Buffers compiler, Git module manager, linter, and codegen"
  homepage "https://github.com/greatliontech/pb"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-darwin-arm64", using: :nounzip
      sha256 "62143777cbb6ed0c68bb4a1f972e7bf8f19d68e18c32b1c83f66f8c37f6b5f48"
    end

    on_intel do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-darwin-amd64", using: :nounzip
      sha256 "fcafedafb3e9bf70a1424d05e90294ccdc5c378d452dbe11bcb068f33bbde352"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-linux-arm64", using: :nounzip
      sha256 "37091951e294912b4394d11e45704f1be3a68eb4cd3f4ccebc78dee54c42e02d"
    end

    on_intel do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-linux-amd64", using: :nounzip
      sha256 "04fae1ad817f3348fef26f1ba712c0c868cc4255717e42b5a92868c538deb386"
    end
  end

  def install
    binary = if OS.mac?
      Hardware::CPU.arm? ? "pb-darwin-arm64" : "pb-darwin-amd64"
    else
      Hardware::CPU.arm? ? "pb-linux-arm64" : "pb-linux-amd64"
    end
    bin.install binary => "pb"
    chmod 0755, bin/"pb"
    generate_completions_from_executable(bin/"pb", "completion")
  end

  test do
    assert_match "pb v#{version}", shell_output("#{bin}/pb version")
  end
end
