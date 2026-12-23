Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1104A606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 12:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg/Oq0J0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvW725cHMz30P3;
	Wed, 23 Dec 2026 23:11:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798027870;
	cv=none; b=kEuRTa/1sipnPSZoXI7GaBqXrD7/H3EDJGGW9nUbhKlsYvr69s5ln+jbryzNPF4Gad0CJWapXZIgnaEv0Lb0yA4FAHmZBs0Z/GhwEP60p8iVpTZsG051VLmkusFjDq9XH+Axjb1t8gbrnPnTKoVEvaiLuZg9Nfc2MUT8N3rpxuI6xH9VZtWwUMiH1GUNjpFvryfO+zVL25smgwIpDlTCovSAaSZeHmaq+FOXv+BlDWybGGw133EW+NzB9/rBeIlQrPB+RtGQ0v48bCKzXTxZHhkv2aB4EsOToY3cItCDsrkRzIvS+X5mZd12np0d5OAD5KJ+g++SqGbAisGp5ZUtKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798027870; c=relaxed/relaxed;
	bh=cK4BELJjYDp8r/2HWGt91jhbosnsLbzAOySGIZ3Dq2E=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=dokerEkcPg+2OEtRbMV99fxzUkjyPP8E0rmRdsH7wmcs03kBi6TLJGELzS9uQabFZsqSZgFmyuPgeB8BC9E8sqQypFXGT0TiuUbFNQZItc6c6hkVhvxeCAezJYxNlQdx7mUoiXq4EXNk6wUIKQfbUzfL3+fiSV0y05iu9Qz9E9Fa0B2U09vp1OJdMHJlX7rjMEjdjqrIHLMrCHXk1hHgw0vax98qjaiJW8FCh/9gZOeoJ8Tuw13i/0Q5b7ZKMAlNcmgVRmTFUh0ZXiBzxXCsm2mp6p10fLVZD2+2TZL0W1WhW+wXza03CYpxWIsbwosLdt/8/Us7w3Wtk7M6YwMyug==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg/Oq0J0; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg/Oq0J0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvW712f5mz30MY
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 23:11:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 06A6641448;
	Wed, 23 Dec 2026 12:11:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571631F000DA;
	Wed, 23 Dec 2026 12:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027865;
	bh=cK4BELJjYDp8r/2HWGt91jhbosnsLbzAOySGIZ3Dq2E=;
	h=From:To:Cc:Subject:Date;
	b=Fg/Oq0J0zm978G0g3sCvhM7xbP6aYeCVtL+Qg0QRZuBygdWB7ip46dcTfVcsMqqEj
	 CDpms+6xVOQ2nOHhavkVYKKXLZ/6brYs6LmZr9BDMVuJl7zA4PC84ty+ru58uFEtgu
	 t+Wu+mHfOKhT6fznPQaPFqLIMaHgpxV5SuwmTEYxTARG9x4aUKuQVJ7sLi2tZgSLPH
	 OiewXoTKWy3JJx8ryoO/V0nKNbY/Or3J4Yoe9cjgEA5Ir+oE0/VkH+HEaYmsNvfyz4
	 qcKmEVYmVKtoRvAVnuv3n+wrn6KH3wR/L05asbBbXGn1Jvl4PoZ04KhQmZNRggvjiJ
	 4280SkCOKJVSA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	imx@lists.linux.dev,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Jon Mason <jdmason@kudzu.us>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Koichiro Den <den@valinux.co.jp>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	ntb@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Roy Zang <roy.zang@nxp.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Ye Bin <yebin10@huawei.com>
Subject: [PATCH v3 0/4] PCI: Fix endpoint lifecycle, scratchpad bounds, TPH, and layerscape bugs
Date: Wed, 23 Dec 2026 12:10:15 +0000
Message-ID: <20261223121058.1406652-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series resolves the four remaining issues across PCI endpoint NTB
drivers, PCI/TPH, and PCI/layerscape after the other seven patches from
v2 were applied.

v2 => v3:
 - Rebase onto latest linux-next
 - Drop the seven patches already applied from v2 (pci-epf-vntb
   pci_epf_alloc_space(), pci-epf-ntb memory window overflow, PCI: hv,
   PCI: armada8k, PCI: apple, PCI: mobiveil, and PCI: brcmstb)
 - pci-epf-vntb (patch 1): also cache immutable reg_spad_count in
   struct epf_ntb alongside spad_offset to avoid racing with concurrent
   configfs writes to ntb->spad_count
 - PCI: layerscape (patch 4): collect Reviewed-by tag from Frank Li

v1 => v2:
 - Rebase onto latest linux-next
 - Drop pcie-dw-rockchip patch (already fixed upstream in commit
   cc744aa829fa ("PCI: rockchip-dw: Fix potential stale INTx handler on
   probe failure"))
 - pci-epf-ntb (patch 3): remove redundant cancel_delayed_work_sync() in
   epf_ntb_epc_cleanup_interface() and update stale kernel-doc on
   epf_ntb_epc_init_interface()
 - PCI: hv (patch 5): fold Reviewed-by and Tested-by from Michael Kelley
 - pcie-apple (patch 9): store msi_domain in struct apple_pcie and call
   irq_domain_remove() explicitly only on pci_host_common_init() failure
   rather than via devm, keeping older Stable trees safe from unload UAF

Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
Cc: Ajit Khaparde <ajit.khaparde@broadcom.com>
Cc: Allen Hubbe <allenbh@gmail.com>
Cc: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Dave Jiang <dave.jiang@intel.com>
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: imx@lists.linux.dev
Cc: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Jon Mason <jdmason@kudzu.us>
Cc: Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Koichiro Den <den@valinux.co.jp>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-pci@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Minghuan Lian <minghuan.Lian@nxp.com>
Cc: Mingkai Hu <mingkai.hu@nxp.com>
Cc: ntb@lists.linux.dev
Cc: Rob Herring <robh@kernel.org>
Cc: Roy Zang <roy.zang@nxp.com>
Cc: Somnath Kotur <somnath.kotur@broadcom.com>
Cc: Van Tassell <Eric.VanTassell@amd.com>
Cc: Wei Huang <wei.huang2@amd.com>
Cc: Ye Bin <yebin10@huawei.com>

Lee Jones (4):
  PCI: endpoint: pci-epf-vntb: Cache spad_offset in epf_ntb and
    bounds-check scratchpad index
  PCI: endpoint: pci-epf-ntb: Order cmd_handler start and stop across
    both EPC interfaces
  PCI/TPH: Use unsigned index in write_tag_to_st_table()
  PCI: layerscape: Read populated phandle argument instead of
    uninitialised stack slot

 drivers/pci/controller/dwc/pci-layerscape.c   |  6 +--
 drivers/pci/endpoint/functions/pci-epf-ntb.c  | 15 ++++---
 drivers/pci/endpoint/functions/pci-epf-vntb.c | 39 ++++++++++++-------
 drivers/pci/tph.c                             |  5 ++-
 4 files changed, 42 insertions(+), 23 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog


