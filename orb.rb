class Orb < Formula
  version "1.7.2"
  sha256 "4d8e5c8a322851dbe05a912dfff41da81d40773d081063b7fd05e3dc0b0ec4a6"

  desc "Network performance monitor"
  homepage "https://orb.net"
  url "https://pkgs.orb.net/stable/macos/orb-#{version}.zip"
  
  def install
    bin.install "orb"
  end

  service do
    run [opt_bin/"orb", "sensor"]
    keep_alive true
    error_log_path var/"log/orb.log"
  end
  
  test do
    system "#{bin}/orb", "version"
  end
end
