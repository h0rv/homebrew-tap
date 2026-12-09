class Phase8 < Formula
  desc "Lua toolchain for PICO-8"
  homepage "https://horv.co/phase8/"
  url "https://github.com/h0rv/phase8/archive/b6e9118d7f6ead6ed4428ed7a5bb761339a37990.tar.gz"
  version "2026.12.09.2"
  sha256 "8a65d3c434b22482c7c42e35c9ee159b8eeeb65e7b63e6dcdea1f5f879f20d46"

  depends_on "lua"
  depends_on "tmux"

  def install
    libexec.install "dist/phase8.lua" => "phase8"
    libexec.install "bin/phase8-dev", "bin/phase8-run", "scripts/phase8-project",
                    "scripts/phase8-assets.py", "scripts/phase8-cart.lua", "scripts/phase8-native.py"
    libexec.install "scripts/dev-reload.lua" => "phase8-dev-reload.lua"
    (bin/"phase8").write_env_script libexec/"phase8", PATH: "#{libexec}:#{Formula["lua"].opt_bin}:$PATH"
    bash_completion.install "completions/phase8.bash" => "phase8"
    zsh_completion.install "completions/_phase8"
    fish_completion.install "completions/phase8.fish"
  end

  test do
    system bin/"phase8", "init", "lua"
    system bin/"phase8", "build"
    assert_match "circfill", (testpath/"game.p8").read
    assert_equal (zsh_completion/"_phase8").read, shell_output("#{bin}/phase8 completions zsh")
  end
end
