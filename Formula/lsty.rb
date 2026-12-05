class Lsty < Formula
  desc "Terminal lists for Humans and Agents"
  homepage "https://github.com/skaragianis/lsty"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/skaragianis/lsty/releases/download/v0.12.0/lsty-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "b4e805bdf092364ee66ab3969a9e247c099fa6342fcaecee19dea42a2b0f7704"
    end
    on_intel do
      url "https://github.com/skaragianis/lsty/releases/download/v0.12.0/lsty-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "a59edc883298c8b1eaa5a3a86489ffbeeb5c5eb388020d1c4d24c383fb9178db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/skaragianis/lsty/releases/download/v0.12.0/lsty-v0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "43c94e7df19988d66734370b357456e9ec395fcde6f0cde45b7ebcc5b889b3c0"
    end
    on_intel do
      url "https://github.com/skaragianis/lsty/releases/download/v0.12.0/lsty-v0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "24e12fef1bb614588896af081796e05ce17fa6707ffca3d207ef4523b735be8f"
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
