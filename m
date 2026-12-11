Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C66606A325
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 16:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo7VrT2J
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmFPx2Nvbz2ygJ;
	Sat, 12 Dec 2026 03:28:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797006533;
	cv=none; b=drLof3qQ99JTfVKZZX3R5SFgAtO8RQ1i/pI6IiABaJt5xCy7TGqsTbnwF/BkcpOWLPqbjnCcGH5WEvNvJMCq8gHlpgTPF1ZRYOn5THi+r83cjIOYmILrP3JjT6BnOvP6tzimc+B5/u8UwuEfaIjNTefVKXrhGzBPJiDg8AAYDKfOteGSy189UKQRBrZz00k1+Ej1a3PBuBMKGZJdUgpXqmlOuq1aGWrwaAlXCDEPyEvCv8kyswN81jZ9ccvXSbEOYzGuZtUac47i2IscHNEserKMZi7lq6q8ue/r9jcIvcWlxKCVRrm+Du2+Hp/UzdGV7ZUrILOyNlrkQrrfyg1n3A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797006533; c=relaxed/relaxed;
	bh=W4yA3UFOf2ROIMbVRYFu4ZRsm9dboUXXViVuidm+1Ig=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dJTun+caYewM4tTuHk0YuPz3D4zFr12Tfaw29h+8VFKEx0uIcfL79ThOpHQ1uH1kMuLAqz4WeKwFRSI8yd7jc5XypY8EENgknShVWrkQNGbP+oywSK73KHxBa3UBcdfgT5lS7fwwgz6XogaN3r8ECwIDtrCm3CeOvJ+aTlgLvkwMQxY3cX8Cfj709DY/P6YVX6RHHoBw0lAsTn+I+VsCI27xzF3zxDiMV+frI9i5CxgbR480HYBX7Ueoqdvc3qFofmQE1Hb+dZ1TBeNqHuBsQqtnQUt9Oe4y4FCe5BJCi45k+HNgVI7msu4nmceFU2Xak9srr5XZbiCoLurapyuSjQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo7VrT2J; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo7VrT2J;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmFPw13sZz2yVF
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 03:28:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2D32E45F60;
	Fri, 11 Dec 2026 16:28:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2504A1F01563;
	Fri, 11 Dec 2026 16:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006530;
	bh=W4yA3UFOf2ROIMbVRYFu4ZRsm9dboUXXViVuidm+1Ig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fo7VrT2JdpyssfDCkYu4SEnJZ3MZzH7XAJGklmwAFOYfhYVlRrJMrADsBE/KXafR+
	 pzbr8rCeZkDKMwlbfMeHXSyxxsXWe9fkXhnFN9eCn0WFWtooEf9na0PjH1NV6hg5cH
	 RfPGApm0hJGCp13g4/hmDUq/vb6wW3DBftCtKrK5bvA2hHlEuHmUYBgTSIgSg90mDL
	 lxgQfvUXj2p29M2Nf/Q7klBomgm+BipmYSQhEMVAHHEs6aUGZL58SRnm2hvA2gxOJM
	 mpOkfS7VTvOqv21GUeeuWLnHIkwhNYcY7DG7NijUtn5bFpB/O1/w4OBvRp7vHiF/S7
	 kMgkpj7UTCf6w==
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
	Sascha Hauer <s.hauer@pengutronix.de>,
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/12] PCI: layerscape: Read populated phandle argument instead of uninitialised stack slot
Date: Fri, 11 Dec 2026 16:26:16 +0000
Message-ID: <20261211162734.32596-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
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
 drivers/pci/controller/dwc/pci-layerscape.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
index b3ffd6a765d3..d1b905b10a00 100644
--- a/drivers/pci/controller/dwc/pci-layerscape.c
+++ b/drivers/pci/controller/dwc/pci-layerscape.c
@@ -317,7 +317,7 @@ static int ls_pcie_probe(struct platform_device *pdev)
 	struct dw_pcie *pci;
 	struct ls_pcie *pcie;
 	struct resource *dbi_base;
-	u32 index[2];
+	u32 index;
 
 	pcie = devm_kzalloc_obj(dev, *pcie);
 	if (!pcie)
@@ -346,13 +346,13 @@ static int ls_pcie_probe(struct platform_device *pdev)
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


