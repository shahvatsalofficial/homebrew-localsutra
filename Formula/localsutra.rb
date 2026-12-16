# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Vatsal Shah
# Tap formula for tag v0.6.2. Not submitted to homebrew-core.
# Install from a tap only after this file is copied there.
class Localsutra < Formula
  desc "Offline-first local AI readiness CLI"
  homepage "https://github.com/shahvatsalofficial/localsutra-ai"
  url "https://github.com/shahvatsalofficial/localsutra-ai/archive/refs/tags/v0.6.2.tar.gz"
  version "0.6.2"
  sha256 "ea90a224f650f7665655a827da72ea809df6180ab996adeeea24cff2d3a24ead"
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
