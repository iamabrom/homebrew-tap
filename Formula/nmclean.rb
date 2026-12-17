class Nmclean < Formula
  desc "Find, review and delete node_modules folders to free disk space"
  homepage "https://github.com/iamabrom/nmclean"
  url "https://github.com/iamabrom/nmclean/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "f3eef5b022cb15c6f7f090e028ec472bf3bc28ec41a0663e370fb37c08b59771"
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
