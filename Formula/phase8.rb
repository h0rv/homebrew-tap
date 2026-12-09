class Phase8 < Formula
  desc "Lua toolchain for PICO-8"
  homepage "https://horv.co/phase8/"
  url "https://github.com/h0rv/phase8/archive/68f9aa6f0982082d341455e9633a375285ed03ab.tar.gz"
  version "2026.12.09"
  sha256 "415a50123df8deed1d1df213d435de0095c6d437262300ea3b6a6fcfaad92f62"

  depends_on "lua"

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
