class CpaUsageKeeper < Formula
  desc "Usage history and dashboard for CLIProxyAPI"
  homepage "https://github.com/Willxup/cpa-usage-keeper"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/Willxup/cpa-usage-keeper/releases/download/v2.2.0/cpa-usage-keeper_v2.2.0_darwin_arm64.tar.gz"
      sha256 "2f9254a53aab1a955d04ee4a195a306269e6d534b43b2c652229eb3f3c92ed8d"
    end

    on_intel do
      url "https://github.com/Willxup/cpa-usage-keeper/releases/download/v2.2.0/cpa-usage-keeper_v2.2.0_darwin_amd64.tar.gz"
      sha256 "2fcb2f36bde2d1be7263b0c64dd437724195b974e11e245c17935d8e88e473fb"
    end
  end

  def install
    inreplace ".env.example", "WORK_DIR=./data", "WORK_DIR=#{var}/cpa-usage-keeper"

    bin.install "cpa-usage-keeper"
    etc.install ".env.example" => "cpa-usage-keeper.env.example"
    doc.install "README.md", "README.zh.md", "docs"
  end

  post_install_steps do
    mkdir_p "cpa-usage-keeper", base: :var
    unless_path_exists "cpa-usage-keeper.env", base: :etc do
      copy "cpa-usage-keeper.env.example", "cpa-usage-keeper.env", source_base: :etc, target_base: :etc
    end
  end

  def caveats
    <<~EOS
      Set CPA_BASE_URL and CPA_MANAGEMENT_KEY in #{etc}/cpa-usage-keeper.env.
      Set LOGIN_PASSWORD if authentication is enabled (the default).

      Then run `brew services start #{full_name}`.
    EOS
  end

  service do
    run [opt_bin/"cpa-usage-keeper", "--env", etc/"cpa-usage-keeper.env"]
    keep_alive true
    working_dir var/"cpa-usage-keeper"
    log_path var/"log/cpa-usage-keeper.log"
    error_log_path var/"log/cpa-usage-keeper.err.log"
  end

  test do
    assert_match "Usage of", shell_output("#{bin}/cpa-usage-keeper --help 2>&1")
  end
end
