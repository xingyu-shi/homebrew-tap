class KbDigest < Formula
  desc "Unified, model-agnostic, stdlib-only autonomous KB digest & search core"
  homepage "https://github.com/xingyu-shi/kb-digest-core"
  url "https://github.com/xingyu-shi/kb-digest-core.git",
      tag:      "v0.2.1",
      revision: "0aa12b38ef39b9e9a1834f8e3e0525f6efdccb13"
  head "https://github.com/xingyu-shi/kb-digest-core.git", branch: "main"

  depends_on "python@3.14"

  def install
    libexec.install "kb_digest_core", "skills"
    python = Formula["python@3.14"].opt_bin/"python3.14"
    (bin/"kb-digest").write <<~SH
      #!/bin/sh
      exec "#{python}" -B -c "import sys; sys.path.insert(0, '#{opt_libexec}'); from kb_digest_core.cli import main; raise SystemExit(main())" "$@"
    SH
    chmod 0755, bin/"kb-digest"
  end

  def caveats
    <<~EOS
      First-time setup:
        kb-digest setup

      Migrating from a local checkout:
        kb-digest install
        kb-digest agents install <agent> --force
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kb-digest --version")
    assert_match "usage:", shell_output("#{bin}/kb-digest --help").downcase
    assert_predicate opt_libexec/"skills/kb/SKILL.md", :exist?
    assert_predicate opt_libexec/"skills/kb-digest/SKILL.md", :exist?
  end
end
