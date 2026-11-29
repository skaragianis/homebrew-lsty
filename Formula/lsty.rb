class Lsty < Formula
  desc "Terminal lists for Humans and Agents"
  homepage "https://github.com/skaragianis/lsty"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/skaragianis/lsty/releases/download/v0.11.0/lsty-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "4b6456e43d7b858de0086b249d9b54197d5f3f9a96c9c6b509e714d470427524"
    end
    on_intel do
      url "https://github.com/skaragianis/lsty/releases/download/v0.11.0/lsty-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "8d4d9ad2e81d85eeccc3eec9bb51006cf20ae21e30e309636048495f286d8881"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/skaragianis/lsty/releases/download/v0.11.0/lsty-v0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3478381fd4da85a3950066c67d018230d1db543b47d6489570fd54dc06f374ee"
    end
    on_intel do
      url "https://github.com/skaragianis/lsty/releases/download/v0.11.0/lsty-v0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "69b4bc4c328539798218d2d87eb2db2f1cda78c947f4b9e701d4fa8cb5ae53f7"
    end
  end

  def install
    bin.install "lsty"
    generate_completions_from_executable(bin/"lsty", "completions")
    doc.install Dir["THIRD-PARTY-LICENSES*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lsty --version")
    assert_path_exists bash_completion/"lsty"
    assert_path_exists zsh_completion/"_lsty"
    assert_path_exists fish_completion/"lsty.fish"
    (testpath/"todo.txt").write ""
    system bin/"lsty", "--no-config", "--file", "todo.txt", "add", "Brewed +lsty", "--human"
    assert_match "Brewed +lsty", (testpath/"todo.txt").read
  end
end
