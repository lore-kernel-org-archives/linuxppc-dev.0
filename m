Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D069606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 12:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyvQPA1o
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvW7z0lcTz30WX;
	Wed, 23 Dec 2026 23:11:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798027919;
	cv=none; b=hHxPtqT7c4ryKScF1v9OH/V9su8hiUNElUDqPKEZYFgg4BxqrLG9zhY5ZGf3PBcI6cJFi3CGuuV90EKdxiLq5aPzVkukxo1lxVnF1PxTk8VDhY1vzhkDegDPd/15iNfezJqhKEgGgw6k7tvHWc8kB7G9CtadI7m4/UAj6N+E/VsfLU4/iT4OspENpOR3We3VX4NxYcEkqsoB2LvQUOGdKZ56blVYlhcBjXlLZsFUsxOXI7W7mdCMgm1RHqFUhpzPE786/LuD1bPF+6Jpzmi32Snn8OPyHtNnqhF19BBBx43bbZ7l+wx7INsfYxZlZIrD8kjjkWMJk8jDFO621xi0nw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798027919; c=relaxed/relaxed;
	bh=PJd3Tz2ZFuxfQytR7PUgECLOlUmvsdWE7Z5KyGoAzDo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lknvyB4qkhG4GP1qcWTAawYlVRLCHgoI3uaRva5n51bY/o8F8Sw3fPwiUV7msGMpuIAJ7pi8fDyHjUitpinnm6Ti6WrgkLtNgXduyinWQJdi1+atSId3l4AdjbQ8ErNQOfqqxQaa+/DtTfqtTRlZu7KDuge0eyihyhimYui0BPa/kuPyHFwY8h+A9PqSKRgVdvLPGMaKzmK3uHgp1SVbHKFVjzbd55bV0G++4Ad2hTQ5PwX59EA/8/sppLNfVZecshtdEBZErmwVNS42AXnQrizL5mmByYQzbvMNGv/A2taApXKHxdt+4eWR7vpc3UNxNf7qmDuT8d61bbTQ3pRFKw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyvQPA1o; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyvQPA1o;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvW7y1bwCz30VX
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 23:11:58 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F75561F34;
	Wed, 23 Dec 2026 12:11:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38E0D1F000DB;
	Wed, 23 Dec 2026 12:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027914;
	bh=PJd3Tz2ZFuxfQytR7PUgECLOlUmvsdWE7Z5KyGoAzDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KyvQPA1omqIeYHST/QY71d0/b3swcY4mJDzrdefvB6u4RIFf0guwdkEocPUbCr3PJ
	 HqupLVh/76k7E0gK5TbTBhw8arYJ1pKKbMigaXUVzpAB88naVyzYc+Bgw84tRDhkdZ
	 g8eRPhX5CTB3+6C6yushHtKPbnqXweuIMYgy2IfQU0WHLXiauFQlbmZgPhnNATksbl
	 wz5voL8jYM8TB9jM+ySpsa5L0qABMlEfG5CEWzcmns0Grke/fmUvYmIdKsu9NX2Ovb
	 2yP27TzXZRQPS0E2W3IPlp13oRknYG2uvTYgLPvWe4TTsRfLJayu0fGwz8LIu5qSn9
	 Dtb18KqILb0Vw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	Roy Zang <roy.zang@nxp.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/4] PCI: layerscape: Read populated phandle argument instead of uninitialised stack slot
Date: Wed, 23 Dec 2026 12:10:19 +0000
Message-ID: <20261223121058.1406652-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223121058.1406652-1-lee@kernel.org>
References: <20261223121058.1406652-1-lee@kernel.org>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ls_pcie_probe() passes arg_count == 1 to
syscon_regmap_lookup_by_phandle_args(), which populates only index[0],
and then assigns pcie->index from the uninitialised stack element
index[1].

Replace u32 index[2] with a single u32 index and assign pcie->index
from it.

Fixes: 4c8c0ffd41d1 ("PCI: layerscape: Fix arg_count to syscon_regmap_lookup_by_phandle_args()")
Closes: https://sashiko.dev/#/bug/linux-8ffdafa5-5a21-45d2-be37-1b51f2bf47a8
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Collect Reviewed-by tag from Frank Li
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/controller/dwc/pci-layerscape.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
index 9dffcceafe56..35243ba26674 100644
--- a/drivers/pci/controller/dwc/pci-layerscape.c
+++ b/drivers/pci/controller/dwc/pci-layerscape.c
@@ -323,7 +323,7 @@ static int ls_pcie_probe(struct platform_device *pdev)
 	struct dw_pcie *pci;
 	struct ls_pcie *pcie;
 	struct resource *dbi_base;
-	u32 index[2];
+	u32 index;
 
 	pcie = devm_kzalloc_obj(dev, *pcie);
 	if (!pcie)
@@ -352,13 +352,13 @@ static int ls_pcie_probe(struct platform_device *pdev)
 		pcie->scfg =
 			syscon_regmap_lookup_by_phandle_args(dev->of_node,
 							     "fsl,pcie-scfg", 1,
-							     index);
+							     &index);
 		if (IS_ERR(pcie->scfg)) {
 			dev_err(dev, "No syscfg phandle specified\n");
 			return PTR_ERR(pcie->scfg);
 		}
 
-		pcie->index = index[1];
+		pcie->index = index;
 	}
 
 	if (!ls_pcie_is_bridge(pcie))
-- 
2.98.0.rc2.307.g244b56dba8-goog


