class Docwarp < Formula
  desc "Bidirectional Markdown <-> DOCX converter"
  homepage "https://github.com/N10ELabs/docwarp"
  license "Apache-2.0"
  version "0.1.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/N10ELabs/docwarp/releases/download/v#{version}/docwarp-macos-aarch64"
      sha256 "45166e66bc63c73d892ac155bc8fef555787b0bfdca178a43f39d2d17895eca4"
    else
      url "https://github.com/N10ELabs/docwarp/releases/download/v#{version}/docwarp-macos-x86_64"
      sha256 "eaf981f25473d21c8e55fcd43bac8bea1e14dd043eb3908c6680c536fead4ee9"
    end
  end

  on_linux do
    url "https://github.com/N10ELabs/docwarp/releases/download/v#{version}/docwarp-linux-x86_64"
    sha256 "1f97bb1262735740f739f6b35244d6775d59abc1a6d61e845488a39f01b8cfe3"
  end

  def install
    artifact = Dir["*"].find { |f| File.file?(f) }
    raise "expected a single release artifact" if artifact.nil?

    bin.install artifact => "docwarp"
  end

  test do
    assert_match "Convert documentation", shell_output("#{bin}/docwarp --help")
  end
end
