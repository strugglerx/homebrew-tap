# Homebrew Formula for wkhtmltopdf-rust (`wkrs`)
#
# Note: After the GitHub Release for v0.7.6 finishes publishing, populate each
# `sha256` line below from the published `SHA256SUMS.txt` asset (or grab the
# pre-populated `wkrs.rb` asset attached directly to the GitHub Release):
#   https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v0.7.6/SHA256SUMS.txt

class Wkrs < Formula
  desc "Pure-Rust HTML/CSS to vector PDF & PNG/JPEG rendering engine (zero headless browser)"
  homepage "https://github.com/strugglerx/wkhtmltopdf-rust"
  version "0.7.6"
  license :cannot_represent # MIT + NO CLAUDE License (LicenseRef-MITNC-1.0)

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-macos-arm64.tar.gz"
      sha256 "d6f59dc1e052a600f83d7bd6f4375ef767429a4882e80fdd15f2de9aee00d477"
    else
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-macos-amd64.tar.gz"
      sha256 "c01cf2c1962b0b25b347a58ddf2c60862db3e7a01c372114825296f1cd226d3b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-linux-arm64.tar.gz"
      sha256 "499ca2d72b65bf246ffe014f3df54e9a29d38cd5cc7808f114ece14efb25b46e"
    else
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-linux-amd64.tar.gz"
      sha256 "b22580d96b29fe11748049bb6a276c1a94afbb0dd03a1d88d076641356241c9c"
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
