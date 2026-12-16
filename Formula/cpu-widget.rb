class CpuWidget < Formula
  desc "macOS desktop widget that shows the processes using the most CPU"
  homepage "https://github.com/morrid0/cpu-widget"
  url "https://github.com/morrid0/cpu-widget/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "dd0368352e0888dd198157d9a1e9e1ffc3ce0b39bb6e2485201f890c9aac5efc"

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
