class Pb < Formula
  desc "Pure-Go Protocol Buffers compiler, Git module manager, linter, and codegen"
  homepage "https://github.com/greatliontech/pb"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-darwin-arm64", using: :nounzip
      sha256 "c41cddc7e620631017109db71ab6272e9859145ee5aa9aee7567243b95144562"
    end

    on_intel do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-darwin-amd64", using: :nounzip
      sha256 "57ddae34c5da8d78d5a3a5a65e330982104d9d19573cef8eb7120a44a4edfc2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-linux-arm64", using: :nounzip
      sha256 "fc5087c7afb2a97c1a15a208d128d8e5465e0b614a5bfeaabeec4eaf2a11f434"
    end

    on_intel do
      url "https://github.com/greatliontech/pb/releases/download/v#{version}/pb-linux-amd64", using: :nounzip
      sha256 "d9721dc13618020e9055cb3a02f940aacf2a501e2b9f9410ff1c2b17aeb61ee1"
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
