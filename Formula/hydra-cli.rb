class HydraCli < Formula
  desc "Transfer files over many connections and mirrors at once"
  homepage "https://github.com/Sensifai-BV/hydra"
  url "https://github.com/Sensifai-BV/hydra/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "261a8fb608bded19697f1310603be5e54435aba9787bedd971a2bcb30d78b2eb"
  license "GPL-3.0-or-later"
  head "https://github.com/Sensifai-BV/hydra.git", branch: "main"

  depends_on "rust" => :build

  conflicts_with "hydra", because: "both install `hydra` binaries"

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/hydra-cli")

    man1.install Dir["docs/man/*.1"] if Dir.exist?("docs/man")

    generate_completions_from_executable(bin/"hydra", "completions")

    # "hydra" is also THC-Hydra, which Homebrew ships as hydra too, and three
    # letters types better for a command run as often as a download. A
    # symlink, so it follows whatever "hydra" this keg has.
    bin.install_symlink bin/"hydra" => "hya"
    # A completion script names the command it completes, so the short name
    # needs its own set.
    generate_completions_from_executable(bin/"hydra", "completions", "--bin-name", "hya",
                                         base_name: "hya")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hydra --version")
    assert_match version.to_s, shell_output("#{bin}/hya --version")
  end
end
