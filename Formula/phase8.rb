class Phase8 < Formula
  desc "Lua toolchain for PICO-8"
  homepage "https://horv.co/phase8/"
  url "https://github.com/h0rv/phase8/archive/6e2cbf2130b6978b237af66365c11a174d60f9bd.tar.gz"
  version "2026.12.09.3"
  sha256 "7e9e0aad3c3f90a27e9f2dce31545cbee89d8b532c54aaf7f89f7bbee7758886"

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
