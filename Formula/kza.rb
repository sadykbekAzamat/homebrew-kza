class Kza < Formula
  desc "Programming language with Kazakh syntax: interpreter and native compiler"
  homepage "https://github.com/sadykbekAzamat/kza"
  url "https://github.com/sadykbekAzamat/kza/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "d51707a3fa38f18b705fb376f6841c58e02b9e0c2c1080fddf47e4f8343fab18"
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
