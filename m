Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27181606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeH/IV89
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ5138Prz3bVW;
	Fri, 11 Dec 2026 00:56:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796911013;
	cv=none; b=d7Z1RlGkgKLD7cJaHnZ7OP9egCiKb7qDQPmwe3nZH49L6WZSjJAQp4MRepGsePSKcj1xL2V/DAV3M+Wg4mnM5Y4xaK11oCz0U0PbEzhdA7PoyeQonn/T/5o95VETwHIA475kXeP5RtCjuOrMB1xsRAtoEgDnc/Kjm+qHQC1h3LLE1d/WUgf6Qsk8mB5KgeriMfc3UrOkuzaV1N0Az2E8MvQShvIbigPLYQ5rw0nRR1jfA8wGioAVCPIQ20AtS0dPD1HK4oz1tNc2pvISkuH1bRYlRs2XvG7LS4hZ8yilVGIIDgWJpHzv/Jy44FpcJQJwyd/rRMKqB8Q7vglrx9stFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796911013; c=relaxed/relaxed;
	bh=SaS3Ni6gjdXFEqmsyoQhet+LahkXtHY2uLktW6zh/Ak=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QUikv8zrQJsSV0sLfrjAO9I/U0l/Q5dPUvMybj+T9i2GD4rVvDGiwId52EqJP2zF3EUS6Lx1QNlwgI2G2GOB8RBSGccHbYVwr6bNS+P4JSsX7qLNHy9V/w8Ah5R8MqjU+OE52upD5q4GIzVXrTwRQKQvY3oo0GlpvXbhTsKvkEFj6qDXLbEKEWJKGpkAKfGTTPyHzkkgNihBnFm6Per4xqMbC20xtwaHrhhZVhsF0JFLgSPh0OCgkbdo80Tgf7uaXuOcmJ2mlXLKiAhP3YjFKF6hbDQZCdnS1lJ68gdOqKlsiBde6H+HeGPOJ4ia6Fg93re6FYi8ZNiulo8z6C2A8A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeH/IV89; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeH/IV89;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ505fSnz30Vn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E42FB620B7;
	Thu, 10 Dec 2026 13:56:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D781F0092B;
	Thu, 10 Dec 2026 13:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911010;
	bh=SaS3Ni6gjdXFEqmsyoQhet+LahkXtHY2uLktW6zh/Ak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VeH/IV89PjgnqjU0/uDZw/4EJXi6wDCUa4V8kGn7KCCxP60QaqQSBMZKGX0hVFjdK
	 Og3IZ4bg/F9X1oSL/arqS4Jzh62UTQVC/rgSYF9C3sJjBAu1GXhuG7t1IGopj4xOBn
	 LljhUVDvSivUDFPwnC9/mJR4F/OFyaM9bWiowZWpXNQS86u30VhfuD9osH2J1SAthd
	 7vgLELvwq++IZygPBBE9K4soB5gNVMG7KpdI5iUVnW0QWCVf0K6XRUQMbMW59VAmhk
	 +8aZiLHXsALiQuyaqr74Gx852/79n50xz1DJdLlTv3hn6mCZBaEAsUiiu0bhugtPLB
	 kfIu0pPO+T4KA==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Josh Boyer <jwboyer@linux.vnet.ibm.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 10/11] powerpc/44x: Ignore truncated PCI-X bus-range
Date: Thu, 10 Dec 2026 14:55:16 +0100
Message-ID: <20261210135505.4738-23-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210135505.4738-13-blum@kernel.org>
References: <20261210135505.4738-13-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1475; i=blum@kernel.org; h=from:subject; bh=DMkFDl+IW+sqyYjOLGCcm6ATIEPAmLonGC43mOjlNnc=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlS630L+u5wJDdcrWo2E/aQ9TjTLshz8I2qyuUb075rL +e6sGZBRykLgxgXg6yYIsuDWT9m+JbWVG4yidgJM4eVCWQIAxenAEzkzCZGhr9vboft/2q24s6Z nOm/GefkG920TDOaezm27q7bPSONA4sY/lec0d8dpSK72eBoYqTe3ALLM3/795wtXPrj+g65kxY /H3EAAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ppc4xx_probe_pcix_bridge() reads both bus-range cells without checking
the property length. A truncated property can cause an out-of-bounds
read.

Check the length before reading the cells. Warn and use the default bus
range if the property is truncated.

Fixes: 5738ec6d00b7 ("[POWERPC] 4xx: PLB to PCI-X support")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/platforms/44x/pci.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/44x/pci.c b/arch/powerpc/platforms/44x/pci.c
index 05be1497f7cb..34f22d770f8e 100644
--- a/arch/powerpc/platforms/44x/pci.c
+++ b/arch/powerpc/platforms/44x/pci.c
@@ -531,6 +531,7 @@ static void __init ppc4xx_probe_pcix_bridge(struct device_node *np)
 	void __iomem *reg = NULL;
 	const int *bus_range;
 	int big_pim, msi, primary;
+	int len;
 
 	/* Fetch config space registers address */
 	if (of_address_to_resource(np, 0, &rsrc_cfg)) {
@@ -555,7 +556,11 @@ static void __init ppc4xx_probe_pcix_bridge(struct device_node *np)
 	primary = of_property_read_bool(np, "primary");
 
 	/* Get bus range if any */
-	bus_range = of_get_property(np, "bus-range", NULL);
+	bus_range = of_get_property(np, "bus-range", &len);
+	if (bus_range && len < 2 * sizeof(*bus_range)) {
+		pr_warn("%pOF: truncated bus-range, using default\n", np);
+		bus_range = NULL;
+	}
 
 	/* Map registers */
 	reg = ioremap(rsrc_reg.start, resource_size(&rsrc_reg));

