class Pb < Formula
  desc "Pure-Go Protocol Buffers compiler, Git module manager, linter, and codegen"
  homepage "https://github.com/greatliontech/pb"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-darwin-arm64", using: :nounzip
      sha256 "5eb1752e36d391e1a35f40c8ae1e173637a430a4648af3e26a284f4046e5478a"
    end

    on_intel do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-darwin-amd64", using: :nounzip
      sha256 "e35c91f64af270064eb5d25a17897077f50447fb6610d056a06753a65ff98c7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-linux-arm64", using: :nounzip
      sha256 "a4f60cd7194870359891288498cb8c31daba72bed82baf57dfab6844002fa49b"
    end

    on_intel do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-linux-amd64", using: :nounzip
      sha256 "c96cf50165797b88bcfea8e076a694b2f44b20d581a2ac38ee4085abfd1a36e7"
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
