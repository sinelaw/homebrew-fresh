class Fresh < Formula
  desc "A modern terminal-based text editor with plugin support"
  homepage "https://github.com/sinelaw/fresh"
  version "0.5.10"
  license "GPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/sinelaw/fresh/releases/download/v0.5.10/fresh-editor-x86_64-apple-darwin.tar.xz"
      sha256 "2b810a5be63c00e938193471703a27ace61d4c60060e3ca7dee0566fd5350be4"
    end
    on_arm do
      url "https://github.com/sinelaw/fresh/releases/download/v0.5.10/fresh-editor-aarch64-apple-darwin.tar.xz"
      sha256 "d52c1a5b5792d38c4f7ec5c19422717f979671cfe3d5e053805815ed0a2a3141"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sinelaw/fresh/releases/download/v0.5.10/fresh-editor-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7ea741b73b2a6b606cdc28f117030d145a13ead9c7538b0993891c6b6044af5c"
    end
    on_arm do
      url "https://github.com/sinelaw/fresh/releases/download/v0.5.10/fresh-editor-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2d57ed147cd48a883189397b4b0f6b2954aabbcbddb623bba60e7c4673bf4a3b"
    end
  end

  def install
    # Plugins and themes are compiled into the binary; the tarball
    # ships only the binary + docs.
    bin.install "fresh"
    # Provenance receipt so the editor knows Homebrew installed it and
    # defers updates to `brew upgrade`. Overrides the generic tarball
    # receipt that ships inside the archive.
    (prefix/"share/fresh").mkpath
    (prefix/"share/fresh/install-receipt.toml").write <<~RECEIPT
      schema = 1
      channel = "homebrew"
      version = "#{version}"
      package_name = "fresh-editor"
      managed = true
      self_update = false

      [hints]
      formula = "fresh"
      tap = "sinelaw/homebrew-fresh"
    RECEIPT
  end

  test do
    system "#{bin}/fresh", "--version"
  end
end
