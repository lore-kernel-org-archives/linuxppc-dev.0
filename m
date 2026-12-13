Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451DB606A327
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 16:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bg7OX+Zj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnTGT3nkmz3bjN;
	Mon, 14 Dec 2026 03:26:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797179201;
	cv=none; b=Y65N1ZdwQqwtuV87nPYjbN+XpGMKp8bfPSl+t+G9VmlvLrHPnbBeAEPkPyilm57Ws9xPQ191p3pv+gRLnXUQccXFofbqJaAgT/icfhN8T1mAS1ITVtqMKy2ybfg/aSKXxIqmGxC/Ry+sCMNlw03Z06hakTKidJ+RhXv6JoJcXlXMf2fqfoLdxG1D9nxO4TLKjblRcBTD+X/WITFQEGsh+QimpR2iWK8r+cVd9rUWtDDRLT+KjIaoGdZuVsnaN98xpe/FbpwNwbpXreNT6GUpMF0wnAvtT8rcs0US0LbwE15oPbCD2OSPMEiRxfhMsMH3Tv62j/fR/Q47VBDAHs5Bew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797179201; c=relaxed/relaxed;
	bh=Pu9kcNlQ55o5/8brccg7+yaa5yfXnrwNO4BlEbjdvo8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=LcI3xUHcGZihSIDlBdvZRliyV1DTXqYBU+JUHg72IQxS+xx47rEP60jFsm+2IzFgvn+xrkgvA0oU6SWav5kuLhYnk2GrdNHTk5ndCgo17DDw4IgwL3XU0TNTkv5iJZN5Q1ITpQ2tgj/K/naAwwa0iVxTnZjMxBZRjBGjbysmnA9ghu79d4aiEcLdNlcfC5i7O2+8YwnPfAgR+eN9+5gDCEBM09E16FgYY70MUUjMkAl9DkT52SyDFy70hzSqQ9g9NxvSrHbjZv0p2CMSRjHFqSHtSdWj1ERsq9puPXNo6lth4wtua6UKP920UplZ8mXNIosudOkk0DpfWV5wRuEjbQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bg7OX+Zj; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bg7OX+Zj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnTGS3D6Qz30WF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 03:26:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 82CB94002D;
	Sun, 13 Dec 2026 16:26:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABF5A1F01562;
	Sun, 13 Dec 2026 16:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179197;
	bh=Pu9kcNlQ55o5/8brccg7+yaa5yfXnrwNO4BlEbjdvo8=;
	h=From:To:Cc:Subject:Date;
	b=Bg7OX+ZjSVswHEbGWjiWN2qrnXmQjtifNCAvktWCditz7KYN5VvdhtY5vXE9KHN3g
	 ZWOyg5BTTulRGIeSKSehlmW2M11QB7kxL2gA032ekEMFfMVkaezgHbd29QyeyBdGuQ
	 39kw/xxnKyGEXSqxFalZLU0UDFxZxRnuOg29VxKQ6dKWzS3MmDb1/TMDn1hK8EzH68
	 gpfAP/ujXpKyqrfMaxjB7/Nq30WiFN+QVeiljr+PborEBKxHv7jEnU3r5dxV3VjAyZ
	 H19ZLQiMMGf+Q/ldKbzGURz0UzIF/YnFDx2rYtjf/wEYMrnnn0IruFEzgVRAPrr5hg
	 iaXvADeKywrUQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Allen Hubbe <allenbh@gmail.com>,
	Alyssa Rosenzweig <alyssa@rosenzweig.io>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Dexuan Cui <decui@microsoft.com>,
	Frank Li <Frank.Li@kernel.org>,
	Gustavo Pimentel <gustavo.pimentel@synopsys.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Honghui Zhang <honghui.zhang@mediatek.com>,
	imx@lists.linux.dev,
	Jake Oshins <jakeo@microsoft.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Jon Derrick <jonathan.derrick@intel.com>,
	Jon Mason <jdmason@kudzu.us>,
	Jonathan Derrick <jonathan.derrick@linux.dev>,
	Keith Busch <kbusch@kernel.org>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Koichiro Den <den@valinux.co.jp>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-hyperv@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Mark Kettenis <kettenis@openbsd.org>,
	Michael Kelley <mhklinux@outlook.com>,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	ntb@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Roy Zang <roy.zang@nxp.com>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Sunil Muthuswamy <sunilmut@microsoft.com>,
	Szymon Durawa <szymon.durawa@linux.intel.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Wei Liu <wei.liu@kernel.org>,
	Ye Bin <yebin10@huawei.com>
Subject: [PATCH v2 00/11] PCI: Fix IRQ domain, endpoint lifecycle, overflow, and teardown bugs
Date: Sun, 13 Dec 2026 16:24:56 +0000
Message-ID: <20261213162627.3282537-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series addresses eleven Critical and High severity reports across
PCI core, host controller, and endpoint function drivers, rebased onto
linux-next.  The fixes cover scratchpad bounds and BAR allocation
overflow in pci-epf-vntb, cmd_handler ordering and unbind guards in
pci-epf-ntb, hwirq teardown in pci-hyperv, unsigned index checks in
PCI/TPH, OF phandle parsing in layerscape, MSI chained handler
synchronisation in pcie-designware-host, MSI parent IRQ domain error
unwind in pcie-apple, port IRQ teardown in pcie-mediatek, and MSI-X/SRCU
teardown order in vmd.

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
Cc: Allen Hubbe <allenbh@gmail.com>
Cc: Alyssa Rosenzweig <alyssa@rosenzweig.io>
Cc: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Dave Jiang <dave.jiang@intel.com>
Cc: Dexuan Cui <decui@microsoft.com>
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Gustavo Pimentel <gustavo.pimentel@synopsys.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>
Cc: Honghui Zhang <honghui.zhang@mediatek.com>
Cc: imx@lists.linux.dev
Cc: Jake Oshins <jakeo@microsoft.com>
Cc: Jingoo Han <jingoohan1@gmail.com>
Cc: Jon Derrick <jonathan.derrick@intel.com>
Cc: Jon Mason <jdmason@kudzu.us>
Cc: Jonathan Derrick <jonathan.derrick@linux.dev>
Cc: Keith Busch <kbusch@kernel.org>
Cc: Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Koichiro Den <den@valinux.co.jp>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-hyperv@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org
Cc: linux-pci@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>
Cc: Mark Kettenis <kettenis@openbsd.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Michael Kelley <mhklinux@outlook.com>
Cc: Minghuan Lian <minghuan.Lian@nxp.com>
Cc: Mingkai Hu <mingkai.hu@nxp.com>
Cc: Nirmal Patel <nirmal.patel@linux.intel.com>
Cc: ntb@lists.linux.dev
Cc: Rob Herring <robh@kernel.org>
Cc: Roy Zang <roy.zang@nxp.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>
Cc: Somnath Kotur <somnath.kotur@broadcom.com>
Cc: Sunil Muthuswamy <sunilmut@microsoft.com>
Cc: Szymon Durawa <szymon.durawa@linux.intel.com>
Cc: Van Tassell <Eric.VanTassell@amd.com>
Cc: Wei Huang <wei.huang2@amd.com>
Cc: Wei Liu <wei.liu@kernel.org>
Cc: Ye Bin <yebin10@huawei.com>

Lee Jones (11):
  PCI: endpoint: pci-epf-vntb: Cache spad_offset in epf_ntb and
    bounds-check scratchpad index
  PCI: endpoint: pci-epf-vntb: Prevent integer overflow in scratchpad
    BAR allocation
  PCI: endpoint: pci-epf-ntb: Order cmd_handler start and stop across
    both EPC interfaces
  PCI: endpoint: pci-epf-ntb: Guard epf_ntb_unbind() against partial or
    duplicate unbinds
  PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and unwind parent IRQ on
    error
  PCI/TPH: Use unsigned index in write_tag_to_st_table()
  PCI: layerscape: Read populated phandle argument instead of
    uninitialised stack slot
  PCI: dwc: Synchronise in-flight MSI handlers after clearing chained
    handlers
  PCI: apple: Remove MSI parent IRQ domain on probe failure
  PCI: mediatek: Tear down port IRQs and domains on probe failure
  PCI: vmd: Free MSI-X IRQs before cleaning up SRCU in vmd_remove()

 drivers/pci/controller/dwc/pci-layerscape.c   |  6 +--
 .../pci/controller/dwc/pcie-designware-host.c | 13 +++++-
 drivers/pci/controller/pci-hyperv.c           | 23 ++++++----
 drivers/pci/controller/pcie-apple.c           | 11 ++++-
 drivers/pci/controller/pcie-mediatek.c        | 41 ++++++++++++------
 drivers/pci/controller/vmd.c                  | 20 +++++++--
 drivers/pci/endpoint/functions/pci-epf-ntb.c  | 28 +++++++++---
 drivers/pci/endpoint/functions/pci-epf-vntb.c | 43 ++++++++++++-------
 drivers/pci/tph.c                             |  5 ++-
 9 files changed, 136 insertions(+), 54 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


