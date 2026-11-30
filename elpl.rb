class Elpl < Formula
  desc "ELPL programming language compiler"
  homepage "https://github.com/mujtabaishaq5/ELPL-Official/"
  url "https://github.com/mujtabaishaq5/homebrew-elpl/releases/download/programminglanguage/elpl-compiler-v7.9.9-17.zip"
  sha256 "7230254b8b862b5271e7d1973a697dc76888628aa1812e3546c7564fc2484f43"
  license "MIT"

  def install
    # Installs the bin and lib directories into Homebrew's private libexec
    libexec.install "bin", "lib"

    # Symlinks your 'elplc' wrapper script into the global system path
    bin.install_symlink libexec/"bin/elplc"
  end

  test do
    # Validates that the compiler command executes successfully
    assert_match "ELPL version", shell_output("#{bin}/elplc --v")
  end
end
