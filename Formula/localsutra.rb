# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Vatsal Shah
# Tap formula for tag v0.7.0. Not submitted to homebrew-core.
# Install from a tap only after this file is copied there.
class Localsutra < Formula
  desc "Offline-first local AI readiness CLI"
  homepage "https://github.com/shahvatsalofficial/localsutra-ai"
  url "https://github.com/shahvatsalofficial/localsutra-ai/archive/refs/tags/v0.7.0.tar.gz"
  version "0.7.0"
  sha256 "9cf83063e9d88963764275bcb99491c9500fd714187ca6ee6ced5db55e290e6b"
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
