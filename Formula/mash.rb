class Mash < Formula
  desc "Search past coding-agent chats from your browser, terminal, or agents"
  homepage "https://github.com/mashhq/mash"
  version "0.3.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mashhq/mash/releases/download/v#{version}/mash-aarch64-apple-darwin.tar.gz"
      sha256 "30bcbb2acc577304eef12efc31f99a756b42380d49e63dbecd40c7afca7300a1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mashhq/mash/releases/download/v#{version}/mash-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6a394eb461059e3202f01420473b1164afeee5078abec1e66b67c06eba02a96"
    end
    on_arm do
      url "https://github.com/mashhq/mash/releases/download/v#{version}/mash-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24c515a15562471d3713a585e370f529756b2b104eba410cac6cc5126873bfba"
    end
  end

  def install
    bin.install "mash", "mash-server"
  end

  def caveats
    <<~EOS
      Start local search and choose which histories to read.
        mash qdrant install
        mash init
      Open the browser dashboard.
        mash dash
      Visit the address it prints. The setup guide is at https://getmash.io/installation/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mash --version")
  end
end
