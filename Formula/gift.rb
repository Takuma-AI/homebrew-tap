class Gift < Formula
  desc "Push markdown files as beautiful shareable web pages"
  homepage "https://github.com/Takuma-AI/gifts"
  url "https://raw.githubusercontent.com/Takuma-AI/gifts/main/bin/gift"
  version "0.1.0"
  sha256 "0e462e37f71fe9c58ddebd421e9d1ceb0fd7cf3862aa58a724b9b04479208b5c"
  license "MIT"

  def install
    bin.install "gift"
  end

  def caveats
    <<~EOS
      Add these to your shell profile (~/.zshrc):

        export GIFTS_TOKEN="your-token-here"
        export GIFTS_HOST="https://gifts-production.onrender.com"

      Ask your team lead for the token.
    EOS
  end

  test do
    assert_match "gift v", shell_output("#{bin}/gift version")
  end
end
