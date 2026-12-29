# Homebrew Formula for wkhtmltopdf-rust (`wkrs`)
#
# Note: After the GitHub Release for v0.7.7 finishes publishing, populate each
# `sha256` line below from the published `SHA256SUMS.txt` asset (or grab the
# pre-populated `wkrs.rb` asset attached directly to the GitHub Release):
#   https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v0.7.7/SHA256SUMS.txt

class Wkrs < Formula
  desc "Pure-Rust HTML/CSS to vector PDF & PNG/JPEG rendering engine (zero headless browser)"
  homepage "https://github.com/strugglerx/wkhtmltopdf-rust"
  version "0.7.7"
  license :cannot_represent # MIT + NO CLAUDE License (LicenseRef-MITNC-1.0)

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-macos-arm64.tar.gz"
      sha256 "335e522a2ee233ec0beab8141bb5e8a97b3455b5785d48d08f9f30a3b5c1544e"
    else
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-macos-amd64.tar.gz"
      sha256 "056b0e15e3584b9aa1b9f988033645b2797051a74face98b66bf1779d37ade45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-linux-arm64.tar.gz"
      sha256 "55bc7df2a15eed95cdf44776c4508849b3c7b132645a1a44697aa8044449da0a"
    else
      url "https://github.com/strugglerx/wkhtmltopdf-rust/releases/download/v#{version}/wkrs-v#{version}-linux-amd64.tar.gz"
      sha256 "17f314d6a4c0631563fcf86c13a98c2ab9fd66f4f0497e4262dbfbadddf9e45d"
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
