# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Vatsal Shah
# Tap formula for tag v0.6.0. Not submitted to homebrew-core.
# Install from a tap only after this file is copied there.
class Localsutra < Formula
  desc "Offline-first local AI readiness CLI"
  homepage "https://github.com/shahvatsalofficial/localsutra-ai"
  url "https://github.com/shahvatsalofficial/localsutra-ai/archive/refs/tags/v0.6.0.tar.gz"
  version "0.6.0"
  sha256 "bc996f03363a0ec11a14028edd81285c7112927ae6f646ab5f58f024a8021c7a"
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
