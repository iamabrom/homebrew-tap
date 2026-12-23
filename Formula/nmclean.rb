class Nmclean < Formula
  desc "Find, review and delete node_modules folders to free disk space"
  homepage "https://github.com/iamabrom/nmclean"
  url "https://github.com/iamabrom/nmclean/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "c0e9829337af7c854412cf5028bdb2f6b0bf7671cf47e3f2cbf79afaa14ef245"
  license "MIT"
  head "https://github.com/iamabrom/nmclean.git", branch: "main"

  def install
    bin.install "bin/nmclean"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nmclean --version")

    (testpath/"code/demo/node_modules/dep").mkpath
    (testpath/"code/demo/package.json").write "{}"
    output = shell_output("#{bin}/nmclean #{testpath}/code")
    assert_match "demo", output
    assert_path_exists testpath/"code/nmclean-review.txt"
    assert_path_exists testpath/"code/demo/node_modules"
  end
end
