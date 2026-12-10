class Kza < Formula
  desc "Programming language with Kazakh syntax: interpreter and native compiler"
  homepage "https://github.com/sadykbekAzamat/kza"
  url "https://github.com/sadykbekAzamat/kza/archive/refs/tags/v0.10.1.tar.gz"
  sha256 "0d5b8e2d7d01a60861283162e6e877fcd2fbc6e2ebc38010fcf9186020491e2a"
  license "MIT"
  head "https://github.com/sadykbekAzamat/kza.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      To build programs for other systems (kzrunb build --target windows),
      download Zig once:
        kzrunb setup
    EOS
  end

  test do
    (testpath/"fib.kza").write <<~KZA
      функция фиб(н: бүтін): бүтін {
          егер н < 2 { қайтар н; }
          қайтар фиб(н - 1) + фиб(н - 2);
      }
      жаз(фиб(20));
    KZA
    assert_equal "6765", shell_output("#{bin}/kzrunb run fib.kza").chomp

    system bin/"kzrunb", "build", "fib.kza", "-o", "fib"
    assert_equal "6765", shell_output("./fib").chomp

    (testpath/"wrong.kza").write <<~KZA
      тұрақты х: бүтін = "мәтін";
    KZA
    shell_output("#{bin}/kzrunb check wrong.kza 2>&1", 1)
  end
end
