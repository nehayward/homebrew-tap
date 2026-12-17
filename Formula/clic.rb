# Written by Scripts/build-clic-command.sh in Clic's repository.
class Clic < Formula
  desc "Control your Sonos speakers, with a live player for the terminal"
  homepage "https://clic.dance/cli"
  url "https://github.com/nehayward/homebrew-tap/releases/download/clic-1.0.0/clic-macos.tar.gz"
  version "1.0.0"
  sha256 "8c98733efdb74012b6d6eac7d0e579b012702a92b37f8aa0d0f3d1b2e0ad2bae"
  license :cannot_represent

  bottle do
    root_url "https://github.com/nehayward/homebrew-tap/releases/download/clic-1.0.0"
    sha256 cellar: :any_skip_relocation, all: "02bbf177867a40a73ba47ca4f29331b6b06e17b58f823c9d016a411774d81d67"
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
