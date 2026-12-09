class Pb < Formula
  desc "Pure-Go Protocol Buffers compiler, Git module manager, linter, and codegen"
  homepage "https://github.com/greatliontech/pb"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-darwin-arm64", using: :nounzip
      sha256 "0efc8328c88fa75c63fa45136e77472d5657d9108236eb48121ba6fefadd61fd"
    end

    on_intel do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-darwin-amd64", using: :nounzip
      sha256 "7b062a08d94f0bba67b3212bcfca816ae62592a2d895c499907780c9743c5abe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-linux-arm64", using: :nounzip
      sha256 "5cc2c9ba71d7bbdebac98c056ed778129bb954ecb95a4a4e61c6450464160fe0"
    end

    on_intel do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-linux-amd64", using: :nounzip
      sha256 "7c4f82bd487684bc1dd7fd2bca7da670f2b782150b35c09713ec165fd97580b6"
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
