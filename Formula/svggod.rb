class Svggod < Formula
  desc "Compile declarative diagram descriptions to SVG and check any SVG"
  homepage "https://github.com/kKEo/svggod"
  url "https://static.crates.io/crates/svggod/svggod-1.1.2.crate"
  sha256 "2e6fc71915b95db77d7fa8b8cbddc30dfe94682525fa52400d53c29cb3d3eb07"
  license "MPL-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/svggod --version")
  end
end
