class Phase8 < Formula
  desc "Lua toolchain for PICO-8"
  homepage "https://horv.co/phase8/"
  url "https://github.com/h0rv/phase8/archive/60b20ccebdc7e4f974c4c1a2adaebec86b39e5e5.tar.gz"
  version "2026.12.09.4"
  sha256 "7f443439748047bdcb3f7ed9e8776831a0b57061c631c4317ffc6f6ebd8eb47d"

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
