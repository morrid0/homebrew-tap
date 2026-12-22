class CpuWidget < Formula
  desc "macOS desktop widget that shows the processes using the most CPU"
  homepage "https://github.com/morrid0/cpu-widget"
  url "https://github.com/morrid0/cpu-widget/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "d80e2f65a0ca601fed6688b507e3c42ad79e11069dbb8b66f5c4876dd1ce6db0"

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
