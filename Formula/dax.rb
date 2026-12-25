class Dax < Formula
  desc "Customizable Unix shell with interactive features and Janet scripting"
  homepage "https://dax.nascentlab.dev/"
  url "https://github.com/sameepkat/Dax/archive/refs/tags/v2.3.0.tar.gz"
  sha256 "e62c54af014c84d66863eca0c76654c1da26b0d88ea109f1eeaa66b92dbb90be"
  license any_of: ["GPL-3.0-or-later", "MIT"]
  head "https://github.com/sameepkat/Dax.git", branch: "master"

  depends_on "ncurses"

  def install
    system "make", "PREFIX=#{prefix}"
    system "make", "PREFIX=#{prefix}", "install"
  end

  def caveats
    <<~EOS
      To use Dax as your default login shell:
        echo "#{opt_bin}/dax" | sudo tee -a /etc/shells
        chsh -s "#{opt_bin}/dax"
    EOS
  end

  test do
    assert_match "dax #{version}", shell_output("#{bin}/dax --version")
    assert_equal "brew-ok\n", shell_output("#{bin}/dax -c 'echo brew-ok'")
  end
end
