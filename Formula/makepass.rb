class Makepass < Formula
  desc "Generate random passwords"
  homepage "https://github.com/jqshuv/makepass"
  license "MIT"
  version "1.3.3"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jqshuv/makepass/releases/download/v1.3.3/makepass-darwin-arm64"
      sha256 "a720b8f35b2801ae7336a808268d2ce01fda994776bf2084871886ca3f6c0499"
    else
      url "https://github.com/jqshuv/makepass/releases/download/v1.3.3/makepass-darwin-x64"
      sha256 "683809395e0abefc25d7d2326d794d741d6f4913d2bea143bc00b202dd28992c"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jqshuv/makepass/releases/download/v1.3.3/makepass-linux-arm64"
      sha256 "f6e3434c100390e862b7ee4003c932fc7cd111bc880442dc7ceb5b09369b652c"
    else
      url "https://github.com/jqshuv/makepass/releases/download/v1.3.3/makepass-linux-x64"
      sha256 "282c2cee0843607db94f455d41554997cca0ec41c5ac313601a7ff662abb4f46"
    end
  end

  def install
    # Erkennt, welches OS/Architektur aktiv ist, und installiert das spezifische Binary als "simple-password-gen"
    if OS.mac?
      binary_name = Hardware::CPU.arm? ? "makepass-darwin-arm64" : "makepass-darwin-x64"
    elsif OS.linux?
      binary_name = Hardware::CPU.arm? ? "makepass-linux-arm64" : "makepass-linux-x64"
    end

    # Installiert das plattformspezifische File und benennt es für den User in "simple-password-gen" um
    bin.install binary_name => "makepass"
  end

  test do
    assert_match "Passwort", shell_output("#{bin}/makepass --help")
  end
end
