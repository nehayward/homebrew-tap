# Written by Scripts/build-clic-command.sh in Clic's repository.
class Clic < Formula
  desc "Control your Sonos speakers, with a live player for the terminal"
  homepage "https://clic.dance/cli"
  url "https://github.com/nehayward/homebrew-tap/releases/download/clic-1.0.1/clic-macos.tar.gz"
  version "1.0.1"
  sha256 "f71f5437890a85ab81547c5c6c4ab116ca94c8397bc1bf20bda6dd05a81523e6"
  license :cannot_represent

  bottle do
    root_url "https://github.com/nehayward/homebrew-tap/releases/download/clic-1.0.1"
    sha256 cellar: :any_skip_relocation, all: "a2b88cd4edee87a1221a7998f0aab57954bbe1a0073474e605107ed3196cfaa1"
  end

  depends_on macos: :sonoma

  def install
    bin.install "clic"
    generate_completions_from_executable(bin/"clic", "completions", shells: [:bash, :zsh])
  end

  test do
    assert_match "clic #{version}", shell_output("#{bin}/clic version")
  end
end
