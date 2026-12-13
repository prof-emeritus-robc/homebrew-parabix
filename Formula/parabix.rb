# Homebrew formula for the Parabix tools, in the tap
# prof-emeritus-robc/homebrew-parabix:
#   brew install prof-emeritus-robc/parabix/parabix
#   brew install --HEAD prof-emeritus-robc/parabix/parabix     (from master)
# Until the release v0.9.0 is tagged, only --HEAD works (the sha256 below is
# a placeholder).
#
# Built like doc/install.md's "Installing for your own use": one shared
# library (ARTIFACT_MODE=Single) and the tools of the default set, with no
# system-wide object cache (the Cellar is not root-owned); each user's
# kernels are compiled into ~/.parabix/objcache on first use.
class Parabix < Formula
  desc "CLDR transforms (xlit), Unicode regex search (icgrep) and other text tools"
  homepage "https://github.com/prof-emeritus-robc/parabix-devel"
  # Fill in when the tag exists:
  #   curl -sL <url> | shasum -a 256
  url "https://github.com/prof-emeritus-robc/parabix-devel/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "OSL-3.0"
  head "https://github.com/prof-emeritus-robc/parabix-devel.git", branch: "master"

  # Boost is used for its headers only, so it is needed only to build.
  depends_on "boost" => :build
  depends_on "cmake" => :build
  # Homebrew's LLVM is linked as libLLVM.dylib: revise (rebuild) this
  # formula when llvm moves to a new major version.
  depends_on "llvm"
  # LLVM's own link dependencies, which libparabix links directly.
  depends_on "zstd"

  uses_from_macos "zlib"

  conflicts_with "csvkit", because: "both install `csvcut` and `csvgrep`"

  # The default set of cmake/ParabixInstall.cmake without wc, which would
  # hide the system's wc for everyone with Homebrew's bin first on PATH.
  TOOLS = %w[
    icgrep csvcut csvgrep csv2json xlit hexlines
    gb18030 nfc nfd nfkd u32u16 u32u8 u8u16 x8u16
  ].freeze

  def install
    args = %W[
      -DARTIFACT_MODE=Single
      -DPARABIX_INSTALL_SCOPE=User
      -DPARABIX_BUILD_TESTS=OFF
      -DPARABIX_INSTALL_TOOLS=#{TOOLS.join(";")}
      -DLLVM_PATH=#{formula_opt_prefix("llvm")}
    ]
    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args
    system "cmake", "--build", "build", "--target", "install-tools", "-j", ENV.make_jobs.to_s
  end

  def caveats
    <<~EOS
      The tools compile their kernels with LLVM when first used and keep them in
      ~/.parabix/objcache, so a tool's first run on a new kind of input is slower.
      The CLDR transforms xlit applies are in:
        #{opt_share}/parabix/cldr/common/transforms
    EOS
  end

  test do
    ENV["PARABIX_OBJECT_CACHE_DIR"] = (testpath/"objcache").to_s
    assert_match "xlit version #{version}", shell_output("#{bin}/xlit --version") unless version.head?
    assert_equal "Moskva", pipe_output("#{bin}/xlit Russian-Latin/BGN", "Москва\n").strip
    assert_equal "abg", pipe_output("#{bin}/xlit Greek-Latin", "αβγ\n").strip
    assert_equal "1", pipe_output("#{bin}/icgrep -c Parabix", "one\ntwo Parabix\n").strip
  end
end
