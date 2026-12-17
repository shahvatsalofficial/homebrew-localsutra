# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Vatsal Shah
# Tap formula for tag v0.8.0. Not submitted to homebrew-core.
# Install from a tap only after this file is copied there.
class Localsutra < Formula
  desc "Offline-first local AI readiness CLI"
  homepage "https://github.com/shahvatsalofficial/localsutra-ai"
  url "https://github.com/shahvatsalofficial/localsutra-ai/archive/refs/tags/v0.8.0.tar.gz"
  version "0.8.0"
  sha256 "2ba515a5e977eb0e2683a9047fa8a1e55ab9c8dd0453ee49fbe204b9cf1c9065"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install "packages"
    (bin/"localsutra").write <<~SH
      #!/bin/sh
      exec node "#{libexec}/packages/cli/index.mjs" "$@"
    SH
  end
end
