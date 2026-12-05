class Rea < Formula
  desc "Reverse engineering CLI and MCP server for agents"
  homepage "https://github.com/morluto/rea"
  url "https://registry.npmjs.org/rea-agents/-/rea-agents-7.0.0.tgz"
  sha256 "a416261db3116c5c2b8c6696562d12477afd76dc0ff33fb75a5a46284355d5ea"
  license "MIT"

  depends_on "ghidra"
  depends_on "kurefm/tap/jadx-headless-mcp"
  depends_on "node"
  depends_on "openjdk@25"

  def install
    system "npm", "install", *std_npm_args

    # The npm tarball bundles native addons for several platforms.
    node_modules = libexec/"lib/node_modules/rea-agents/node_modules"
    platform = "#{OS.mac? ? "darwin" : "linux"}-#{Hardware::CPU.arm? ? "arm64" : "x64"}"
    rm_r node_modules.glob("@lydell/node-pty-*").reject { |package| package.basename.to_s == "node-pty-#{platform}" }
    lzma_packages = node_modules.glob("{@napi-rs,@napi-rs/lzma/node_modules/@napi-rs}/lzma-*")
    rm_r lzma_packages.reject { |package| package.basename.to_s.start_with?("lzma-#{platform}") }

    bin.install libexec.glob("bin/*")
    bin.env_script_all_files libexec/"bin", Language::Java.overridable_java_home_env("25").merge(
      GHIDRA_INSTALL_DIR: "${GHIDRA_INSTALL_DIR:-#{formula_opt_libexec("ghidra")}}",
      REA_JADX_MCP_JAR:   "${REA_JADX_MCP_JAR:-" \
                          "#{formula_opt_libexec("kurefm/tap/jadx-headless-mcp")}/jadx-headless-mcp.jar}",
    )
  end

  test do
    (testpath/"app/package.json").write('{"name":"rea-test","version":"1.0.0","main":"index.js"}')
    (testpath/"app/index.js").write("module.exports = function greet() { return 'hello'; };\n")
    output = shell_output("#{bin}/rea analyze-javascript-application #{testpath}/app --detail complete --json")
    assert_match "greet", output
  end
end
