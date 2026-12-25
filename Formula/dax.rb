class Dax < Formula
  desc "Customizable Unix shell with interactive features and Janet scripting"
  homepage "https://dax.nascentlab.dev/"
  url "https://github.com/sameepkat/Dax/archive/refs/tags/v2.2.0.tar.gz"
  sha256 "acdba111a961804ba9e4cb9e0af5ace6c814591598704925fcade8d35e08ac02"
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
