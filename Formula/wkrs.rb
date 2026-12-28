# Homebrew Formula for wkhtmltopdf-rust (`wkrs`)
#
# Install:
#   brew install strugglerx/tap/wkrs

class Wkrs < Formula
  desc "Pure-Rust HTML/CSS to vector PDF & PNG/JPEG rendering engine (zero headless browser)"
  homepage "https://github.com/strugglerx/wkhtmltopdf-rust"
  version "0.7.5"
  license :cannot_represent # MIT + NO CLAUDE License (LicenseRef-MITNC-1.0)

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-macos-arm64.tar.gz"
      sha256 "1771beb8e2c562d567507a1aa12dd5ce2edf8c7bdf60d54d2c93e04aa0183e69"
    else
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-macos-amd64.tar.gz"
      sha256 "acdf0c45536ab90f648c4a4d5cc79c201cbdc0d7e15469e7c381906baf823072"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-linux-arm64.tar.gz"
      sha256 "3cc06dde6d3c36052bad350a679da67194ef1e6cdf84988aafbd19f908e57cf6"
    else
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-linux-amd64.tar.gz"
      sha256 "d996b99a18001bb47a798afce92dff17d14909b13cb7e30d864ff852190195e7"
    end
  end

  def install
    bin.install "wkrs"
    doc.install "README.md", "README_ZH.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wkrs --version")
    (testpath/"hello.html").write("<!DOCTYPE html><html><body><h1>Hello wkrs</h1></body></html>")
    system bin/"wkrs", testpath/"hello.html", testpath/"hello.pdf"
    assert_predicate testpath/"hello.pdf", :exist?
  end
end
