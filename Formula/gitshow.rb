class Gitshow < Formula
  desc "Cinematic terminal storytelling engine for Git history"
  homepage "https://github.com/dhrupo/gitshow"
  url "https://github.com/dhrupo/gitshow/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "8816195d458be5c98c05cd1408fba0e1c708e12f3aef26b18879972ee66557bc"
  license "MIT"
  head "https://github.com/dhrupo/gitshow.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X main.Version=#{version}
    ]
    system "go", "build", *std_go_args(ldflags: ldflags.join(" ")), "./cmd/gitshow"
  end

  test do
    assert_match "gitshow version #{version}", shell_output("#{bin}/gitshow --version")
    assert_match "replay", shell_output("#{bin}/gitshow --help")
  end
end
