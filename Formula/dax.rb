class Dax < Formula
  desc "Customizable Unix shell with interactive features and Janet scripting"
  homepage "https://dax.nascentlab.dev/"
  url "https://github.com/sameepkat/Dax/archive/refs/tags/v2.4.1.tar.gz"
  sha256 "b7edbc8ff811a56ab10ea921526891a884fdf839c5f72ef263836ddbb7b13337"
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
