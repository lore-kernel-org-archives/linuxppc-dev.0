Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632B5606A329
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfveracK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ4w1vM4z3c5J;
	Fri, 11 Dec 2026 00:56:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796911008;
	cv=none; b=e380yhWMQuw607LYIFLpggC0fBcYH9UcuVBPhLFjoOpgC6Wym3qPyTkiAVQPeyWaYV5qLkI+xRGz1bv8UrwQ/S2Vzp5PotaSlmAzQBg52MLcPgIa/BdiF4p1qjidQNkZVzvX3uliDZvlgBrNXW9DaSp2R3paRwh5gI6WXoEOqAlTo9JuHi9Xlbv5rbM5viScrRyDfk42ofbM+PAh9SSaw4onXj7oKEXCJEQlhPuMzqs0SFAZuHIAPSnxj9/4hJX4i2qJTL0EXQr8j+wfsDssbsnZRgEGpndMePUj8RWxzrd/Tc7/Icae5Km4HXYFQBF2+Xjaoxj5HKjEiJyEuzTc5g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796911008; c=relaxed/relaxed;
	bh=9gYVTPOvsBb3q0Cty/YWx4zDp0cm3aryhLQahM2vxuQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ldB15d04Rv/u9nbQW5bWVr0PZwApwUkvuz89X0TrfPLkr4wrMPEw5Vr8hpqUqotK/IrnvwsQalAd8bw9/ScSxsCDFOhFxmN62XlGM6JaKOlY+swc9NUBILq5e63dLf/acbkuObRdhAra9GNQGBKtpNtfni8i3Dz81fAU3MmaFkM8wEzytZtxhtrOJy6JhC4Sx/kx7dw2o8NRZY82XWBYBiF/0dL9W6tyjDdukCIvkP+8TfNCei3IE7pp4MvVrwRQPYFvkeyxWm+naYfdAjvc+2xKQH9XBhBEdEHOi5puxgZb5QsdZoVZg3egfBpbheYSwvEmGkvVc505mXguT5r01g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfveracK; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfveracK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ4v50qQz30Vn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 341CF41FD3;
	Thu, 10 Dec 2026 13:56:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE171F00A04;
	Thu, 10 Dec 2026 13:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911006;
	bh=9gYVTPOvsBb3q0Cty/YWx4zDp0cm3aryhLQahM2vxuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PfveracKAsCCl8avfh1PDcC5WjnVOgc1SZeMMcjpWygEdEQiD/SQawtED5kDmt6vW
	 PAwi51ZPxUAbh61o5avpvL1svnZuvdTOqdIAdX5VByEYKhJhRnuKc/QUOon1zjuCyt
	 s+Me029Opf1bjOE6Wmt1RKR/BouqiKryuYWecvlS1evfVHXOxd3WX8nOS6c8XXb/pB
	 qVIdyVW46JojtAgDu7Ihuqy+ZNGDrKQh/LVFelvBEEnA1x4Vz8MM+8JSxhtjdBNIQG
	 nIAZStWuAMwB+nMp1xdu0OVVLmnPHm7gtQRuCdN7no3Wly6Vs237zFsSvZTcQYkzrU
	 MKr0EQN9vXbEA==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Josh Boyer <jwboyer@linux.vnet.ibm.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 09/11] powerpc/44x: Ignore truncated PCI bus-range
Date: Thu, 10 Dec 2026 14:55:15 +0100
Message-ID: <20261210135505.4738-22-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1407; i=blum@kernel.org; h=from:subject; bh=jvdGQzNeOJljEghgU2+3numnHvfmGuaoUAriKFM4gKg=; b=kA0DAAoWXqtxINjMdS4ByyZiAGsar0ujS/kvT7fIOFDdbTv6e7eAzE/GJbfGR4/DBiQbCDj19 Yh1BAAWCgAdFiEE4Jr4mE11fHmyNFi5XqtxINjMdS4FAmsar0sACgkQXqtxINjMdS6DxAEA2nri eJb7vNvhX53OFW3EEekFL1mp3D92i8gC1vm+zgYBAPOncq5wCCwXXBfuG50iWV6+XtrpuXasWHk BPUTb3CkJ
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ppc4xx_probe_pci_bridge() reads both bus-range cells without checking
the property length. A truncated property can cause an out-of-bounds
read.

Check the length before reading the cells. Warn and use the default bus
range if the property is truncated.

Fixes: c839e0eff500 ("[POWERPC] 4xx: PLB to PCI 2.x support")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/platforms/44x/pci.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/44x/pci.c b/arch/powerpc/platforms/44x/pci.c
index e454b48fa9db..05be1497f7cb 100644
--- a/arch/powerpc/platforms/44x/pci.c
+++ b/arch/powerpc/platforms/44x/pci.c
@@ -322,6 +322,7 @@ static void __init ppc4xx_probe_pci_bridge(struct device_node *np)
 	void __iomem *reg = NULL;
 	const int *bus_range;
 	int primary = 0;
+	int len;
 
 	/* Check if device is enabled */
 	if (!of_device_is_available(np)) {
@@ -347,7 +348,11 @@ static void __init ppc4xx_probe_pci_bridge(struct device_node *np)
 		primary = 1;
 
 	/* Get bus range if any */
-	bus_range = of_get_property(np, "bus-range", NULL);
+	bus_range = of_get_property(np, "bus-range", &len);
+	if (bus_range && len < 2 * sizeof(*bus_range)) {
+		pr_warn("%pOF: truncated bus-range, using default\n", np);
+		bus_range = NULL;
+	}
 
 	/* Map registers */
 	reg = ioremap(rsrc_reg.start, resource_size(&rsrc_reg));

