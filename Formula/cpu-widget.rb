class CpuWidget < Formula
  desc "macOS desktop widget that shows the processes using the most CPU"
  homepage "https://github.com/morrid0/cpu-widget"
  url "https://github.com/morrid0/cpu-widget/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c648c4ed173d0406e3e51d6ace545a4a6f2c92ede46d6629263d4d4c47b8cc2c"

  depends_on :macos

  def install
    system "swiftc", "-O", "CpuWidget.swift", "-o", "cpu-widget"
    bin.install "cpu-widget"
  end

  service do
    run opt_bin/"cpu-widget"
    keep_alive true
    process_type :interactive
  end

  test do
    assert_predicate bin/"cpu-widget", :executable?
  end
end
