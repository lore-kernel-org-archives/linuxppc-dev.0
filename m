Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3B3606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jog74Bvu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ553zFBz3bVh;
	Fri, 11 Dec 2026 00:56:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796911017;
	cv=none; b=mChrmcV5sW89tfr0IVuwszjv5/b+knX5p4YcOXzR3S7tyQ6CJzcX1BsT/k9Huzqe6cwXhtid8wGKgITr9PuZv6lsnK9/SNHm/mpgVJEfTzNPyhRdymOsVfOT7Ou8MJIwcsgXjRkIKO7a6b36Tf5XR8yu+6SOo2G3zuPIgkqW+uUMBXoSq654S9Xui2SjNHOnCAGs0HTAB2HD1c/CFJ148L3YfotodcWPL3Qv3cAZFq5hciobGrFgOipFd9VKSwCgYNn3PMZu+BnKAENvjvF4rJnOYWfNMI4J6gB8arcdQWQnnKJVl7J4k+gb7s3oDgnwbpcDTzInutBgO4x4d5e/Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796911017; c=relaxed/relaxed;
	bh=77hULErqUXTKZNVGl9zbIM8OQfFo5tFRMFFOYWx367Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IHj/7lePj2K/CyaUn4LmHGAKv3W8E6lptcQd1VMjToloV3v2ZXsqMTQn6OwYtQB+FK2K7TDOBJI0m0x+Vrr/gteT1F+G3eLqLdJc5XjT67smNnd7fhafcD/y77nwdQlv7lX4i/K0PQcoQy6c6zAQ04qL6AUNMhJz0vG3RYxVadUpFemcTEsOqJUIFopK/mqXZRviVXgumm43d60aMtYcno7CGdMvFZjQIC6bk0fbWF8xzORBblyj0JFH/hLoWLWZtBQKpoz7xF/IMiZK8Ob0ois+8Wzmy/7LnjciIVBraenMQvVrV6mFgvPXdpdfwfSdsLxqCxXFTTYEMnsiflSiiQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jog74Bvu; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jog74Bvu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ5505Jtz30Vn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 817E441E7C;
	Thu, 10 Dec 2026 13:56:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24031F00936;
	Thu, 10 Dec 2026 13:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911015;
	bh=77hULErqUXTKZNVGl9zbIM8OQfFo5tFRMFFOYWx367Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jog74Bvu9Rw+J199qDE0AcaJ+Afo4Kbzh8FMG51ETtBg9e7SOqAf2M74DIYmpmZJ7
	 YZrFTdpbZiYyZZm5ADIV4tAefnNw6brIaPUY1VV3l8/RhMSOOEs32syi3kZ5H9kZEU
	 oOpYWGjlYGUpkfKZoiUc/yxgaol4NL5RKkyrdivTNb+4XD+s96hbu6O7RifzZx2+8s
	 fDAzrUVO6FUcSyNq0yI5dF86B0Aw3WEjZqJgh2c/Cqp0ih4e7EvnSx9NhP00skZGif
	 YKadH6P9MYt+xJxO5yEUWp9Znu5v2+e86BjcycGoL8xqYCV4a9ShbdBmArRN4SfKc8
	 WrhnQo/o4em2A==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Roese <sr@denx.de>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Josh Boyer <jwboyer@linux.vnet.ibm.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 11/11] powerpc/44x: Ignore truncated PCIe bus-range
Date: Thu, 10 Dec 2026 14:55:17 +0100
Message-ID: <20261210135505.4738-24-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1548; i=blum@kernel.org; h=from:subject; bh=ypcjKLCUMBD9wr5ZXzo9o1uuxae/zher1TkN7Zg3rVg=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlS6/1tE9w9KnjaQl4GT+5I/eiqsmV6bVGr4+8Poi11f qXTBF90lLIwiHExyIopsjyY9WOGb2lN5SaTiJ0wc1iZQIYwcHEKwES4vzH8Zp8dc+BI60T+pe7r rk4X2Mj57nrgiZB814WZWVkxcX4nNjD8s9jxpoGvXaNSk6GRRyHvYJZVNx+PvrnDjqN+i+ZMKzr ICwA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ppc4xx_pciex_port_setup_hose() reads both bus-range cells without
checking the property length. A truncated property can cause an
out-of-bounds read.

Check the length before reading the cells. Warn and use the default bus
range if the property is truncated.

Fixes: a2d2e1ec07a8 ("[POWERPC] 4xx: PLB to PCI Express support")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/platforms/44x/pci.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/44x/pci.c b/arch/powerpc/platforms/44x/pci.c
index 34f22d770f8e..66a100c4da52 100644
--- a/arch/powerpc/platforms/44x/pci.c
+++ b/arch/powerpc/platforms/44x/pci.c
@@ -1817,6 +1817,7 @@ static void __init ppc4xx_pciex_port_setup_hose(struct ppc4xx_pciex_port *port)
 	struct pci_controller *hose = NULL;
 	const int *bus_range;
 	int primary, busses;
+	int len;
 	void __iomem *mbase = NULL, *cfg_data = NULL;
 	const u32 *pval;
 	u32 val;
@@ -1825,7 +1826,11 @@ static void __init ppc4xx_pciex_port_setup_hose(struct ppc4xx_pciex_port *port)
 	primary = of_property_read_bool(port->node, "primary");
 
 	/* Get bus range if any */
-	bus_range = of_get_property(port->node, "bus-range", NULL);
+	bus_range = of_get_property(port->node, "bus-range", &len);
+	if (bus_range && len < 2 * sizeof(*bus_range)) {
+		pr_warn("%pOF: truncated bus-range, using default\n", port->node);
+		bus_range = NULL;
+	}
 
 	/* Allocate the host controller data structure */
 	hose = pcibios_alloc_controller(port->node);

