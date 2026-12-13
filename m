Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552A4606A32E
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 16:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBWe4bnF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnTHn0MWNz3bjN;
	Mon, 14 Dec 2026 03:27:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797179269;
	cv=none; b=Zf2dWSQQ0MAI+snKyCJgY7IKl+jYOJzJYPmKoin1QW1xlldlFrghIcBGGLKC5ph482/HtZlgnCB/kQL1ZFhhQumh+JjfRJMfIBxVP8Ar3s1Glfaz2JYpM+aqdhSy9QVJzd9UcrOWwggw4Tq0a1IucVcBzBEP5a4Jg7qBVv6jy/2r0vg5BRd+GVTZBVrbMKo/kJC6ShsIae35ntKWhcAxQwfCmnG0ps8xIbAjy0lKN0numVwSOVZ6R5BnEZko2/VMI123CiBAfO6No0Oxju5lwx08iQIXrnybpKQGX0/HZCvFMw5NsRzGw0cKLiIB325+sU4KzCeAiepjs2kG9Do9bw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797179269; c=relaxed/relaxed;
	bh=g2YR+TThvlmiriKu3P3SQh/uEHzqOtVbJh2SoR0qUqM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=K0UIoYSYqqscXl67rG9M1gHShwkoB4NaLQEmHU1PIapl+zsH9fzfHbNh7/WNC9pudLj60Nq6bH4s+5o2rpL79d+GJ7bwg6A2cMcdce9xONRJ3J21ay1TOhSVwMAv5+1LlpILapBb0l+xuIyj1Pc4K44cqQnvCamOMBWcO/3Hv0UlVEpU1vlh381hHcTQ3pwJxFEZl0WPEGdrf7O38EeabeEMMeIyxDwOyby7ZEAfKfdv6bDOYS7Jt/PDA68L1RIPHi9Awp7iYRquRt/tEHN2Q7YzubCFN3W55GFxmsywoUhKsbdwjT2KF6QE2AdpVgoz4yMHyMyfbHK1dD+Gx4DkQw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBWe4bnF; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBWe4bnF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnTHm2Jwvz30WF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 03:27:48 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 513EE43F30;
	Sun, 13 Dec 2026 16:27:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876D91F01565;
	Sun, 13 Dec 2026 16:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179266;
	bh=g2YR+TThvlmiriKu3P3SQh/uEHzqOtVbJh2SoR0qUqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iBWe4bnFYFKrfgBYPtu6UBpLx7zFnrcB8fYtyJAPoXkmhjivu9mYBCG1FUVjnlcHx
	 WodLNv/wkkNZFz+tXzlUswOn4zTRRQzmyRk6x89zR0j7aF9TV9r1sHW9VCymtnjqwp
	 +TDH2e/05OqvJIo3KXU12RL6K+hueqbLMtgNlUiO9q6BJpJyvSTCwAIfnxGnkPVDAa
	 KGVdHPWTnJePT+DW8OXWlfCq6NWDUCA/5nMxe5izJ79BKPj5dUBnxzbgHOSALuTo4p
	 QV1HUwdVaLfySlSbGRf8t/dF/+j7rT8luao/t3/7qmzaA852HKbIBAIVt+NpYKoYxg
	 k4qD3eLoluFng==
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
	Krzysztof Kozlowski <krzk@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 07/11] PCI: layerscape: Read populated phandle argument instead of uninitialised stack slot
Date: Sun, 13 Dec 2026 16:25:03 +0000
Message-ID: <20261213162627.3282537-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213162627.3282537-1-lee@kernel.org>
References: <20261213162627.3282537-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Fixes: 149fc35734e5 ("PCI: layerscape: Use syscon_regmap_lookup_by_phandle_args")
Closes: https://sashiko.dev/#/bug/linux-8ffdafa5-5a21-45d2-be37-1b51f2bf47a8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/controller/dwc/pci-layerscape.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
index ddc1868b7f0e..8b2e9d819768 100644
--- a/drivers/pci/controller/dwc/pci-layerscape.c
+++ b/drivers/pci/controller/dwc/pci-layerscape.c
@@ -325,7 +325,7 @@ static int ls_pcie_probe(struct platform_device *pdev)
 	struct dw_pcie *pci;
 	struct ls_pcie *pcie;
 	struct resource *dbi_base;
-	u32 index[2];
+	u32 index;
 
 	pcie = devm_kzalloc_obj(dev, *pcie);
 	if (!pcie)
@@ -354,13 +354,13 @@ static int ls_pcie_probe(struct platform_device *pdev)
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
2.56.1.987.g2ec0ab4260-goog


