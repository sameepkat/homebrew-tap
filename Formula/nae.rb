class Nae < Formula
  desc "Dead-simple web server and reverse proxy"
  homepage "https://github.com/sameepkat/nae"
  url "https://github.com/sameepkat/nae/releases/download/v0.1.0/nae-0.1.0.tar.gz"
  sha256 "64b326271fe0c7ad61cfdfa77e3a3c648dc2b17507b27b560022c631e4aa8bc3"
  license "MIT"

  depends_on "openssl@3"

  def install
    system "make", "CC=#{ENV.cxx}",
                   "CFLAGS=-Wall -Werror -std=c++20 -DNAE_VERSION=\\\"#{version}\\\" -I#{Formula["openssl@3"].opt_include}",
                   "LDFLAGS=-L#{Formula["openssl@3"].opt_lib} -lssl -lcrypto"
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match "nae #{version}", shell_output("#{bin}/nae -v")
  end
end
