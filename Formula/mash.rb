class Mash < Formula
  desc "Search past coding-agent chats from your browser, terminal, or agents"
  homepage "https://github.com/mashhq/mash"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mashhq/mash/releases/download/v#{version}/mash-aarch64-apple-darwin.tar.gz"
      sha256 "39b29f27f1b4065051bb5ceb95420f162c826663e944f79d73fdbf567a32de58"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mashhq/mash/releases/download/v#{version}/mash-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab604520d6eabb13c77c175e7b2fce459d42c63c1758e63f2ddd93d36b2bbb98"
    end
    on_arm do
      url "https://github.com/mashhq/mash/releases/download/v#{version}/mash-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b36ed885e8700ffe18fe5f331b849e1f143940be46ba407b142122a057cc14ba"
    end
  end

  def install
    bin.install "mash", "mash-server"
  end

  def caveats
    <<~EOS
      Start the Mash service (it needs Docker or Podman), then choose which
      histories to read.
        mash services start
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
