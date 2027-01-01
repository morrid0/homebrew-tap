class TransmissionWidget < Formula
  desc "Desktop widget and Transmission daemon that only downloads media through Proton VPN"
  homepage "https://github.com/morrid0/transmission-widget"
  # The repository is private, so it is cloned with your SSH key.
  url "git@github.com:morrid0/transmission-widget.git",
      using:    :git,
      tag:      "v1.0.0",
      revision: "d7931eaaa70be5d40433bca65cd35c60ccec3e52"

  depends_on "cmake" => :build
  depends_on "ninja" => :build
  depends_on :macos

  resource "transmission" do
    url "https://github.com/transmission/transmission.git",
        tag:      "4.1.5",
        revision: "004527f8d1e96dd853a041fa56a88f699201ed79"
  end

  def install
    resource("transmission").stage do
      system "patch", "-p1", "-i", buildpath/"block-unsafe-files.patch"
      system "cmake", "-S", ".", "-B", "build", "-G", "Ninja", "-DENABLE_GTK=OFF", "-DENABLE_QT=OFF",
             "-DENABLE_MAC=OFF", "-DENABLE_TESTS=OFF", "-DINSTALL_DOC=OFF", "-DREBUILD_WEB=OFF", *std_cmake_args
      system "cmake", "--build", "build"
      libexec.install "build/daemon/transmission-daemon"
      (libexec/"web").install Dir["web/public_html/*"]
    end
    system "swiftc", "-O", "TorrentWidget.swift", "-o", "torrent-widget"
    libexec.install "torrent-widget", "start.sh", "vpn-guard.sh"
    bin.write_exec_script libexec/"start.sh"
    mv bin/"start.sh", bin/"transmission-widget"
  end

  service do
    run opt_libexec/"start.sh"
    keep_alive true
    process_type :interactive
  end

  test do
    assert_match "4.1.5", shell_output("#{libexec}/transmission-daemon --version 2>&1")
  end
end
