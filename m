Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA13606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlyxOWY7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ4F5Pv5z3bcy;
	Fri, 11 Dec 2026 00:56:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910973;
	cv=none; b=Ip8ukQGe44C2u5zUnc/+zuZ+GHorf0GogR5skMGGIlEABvG9Z4CXme9zIQNE55MIMrOreNUgvRL0BJlrgFpgDoA24kxzzb+/EQlWj/T+6R7WwG0TgwzNGBWl/7FXTlE3FrIa+ktiEw6lKErW/QsKpvKUN3wD8VdBjIgRiwDN1OxrZTMDzKBrVOLGMgNSMhUU9n5MgKJ3SThpTt0Mcaui2QKzsHMLba+ugF2Y8Xi405m/tgSN7jR/WdN4YuPbtOU450ceaHPa6RKcubvfCOzgtuZ6elQdy9beUcj3GclXSafVQvV2xLOl4uoR6Y2ZasjLUo6lkFdCTj+L996OFumqFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910973; c=relaxed/relaxed;
	bh=lATZjgLxmCaRvJIuFBXjYdbxIH49q7jmALNh7FvVNF0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WkNfcuDf2PWC4TYTWHd3YpdCjSJ25wUzf7YEseWck9FwCUTlqnPG5gYy9t2EOh+Jps5MqGMD5YGAHtqyLeI7mFNpFRiSNg9Elt9Ndg5uGR9VJ5VOK9f/fDyrRZFP41cpiFwDNZUZk235EPk8nvaoAo4eGBT1obQ8vY9iVmG3gaV2C1OiaDpTt7TU4HJyfA6orP+Jl7K6WNcaUxB1LtSv9woQK+UT3Z0hxLqoU3ummgpsBDY8LiKZaiSd5qkLF8Zce7TeVIO3/VXA8TofWZgTohWDbvsCDAxTzbg/61zssTMM3Dtan/DpOj6l4zwNOIuOyY7OK3qsSH9/yTN0cFCgDg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlyxOWY7; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlyxOWY7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ4D6NdKz30Vf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FF87628D7;
	Thu, 10 Dec 2026 13:56:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6A81F00936;
	Thu, 10 Dec 2026 13:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910970;
	bh=lATZjgLxmCaRvJIuFBXjYdbxIH49q7jmALNh7FvVNF0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WlyxOWY7YwvbPx2AfIrCTLS3ucMhIk+ctoZOR9FdkRTNillyq319mpFNW6tmKagQM
	 mirNFt3/+qTQt5kZdp8ucJqjUvXgSihLNuLMCN2B6/+x9iNkZkmrf1UQw0iVSk3hZy
	 6et0r/+SEqV/1UWSZGCzfPPEKr6UMrKuxuiCr/ETnQjnskqIV5iZOdcBm3ZNaaVN1n
	 0Z48jwvMWuZmAuNPEjUtm/zCCt0DW3oYkQycut/04iBhWIsqXo6wlh0SAJ+IJCRSn4
	 iET4GxMjIBl8tpbDx/O4UPNciD4Fw4rnBTDV6JYeMgnt9HbGlgtcmGHlirPaDQyHkD
	 WwQcWVKG75DwQ==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Paul Mackerras <paulus@ozlabs.org>,
	Kumar Gala <galak@kernel.crashing.org>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 02/11] powerpc/embedded6xx/linkstation: Ignore truncated PCI bus-range
Date: Thu, 10 Dec 2026 14:55:08 +0100
Message-ID: <20261210135505.4738-15-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1228; i=blum@kernel.org; h=from:subject; bh=dCg6WSwGmnEGwAikhsQy5haRu7ZbBr1gAqwL8jmBMis=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlS6225FPRkdZMZrU7rZkYteDVh7b7PR9/NXa8ZtVXSt /DMmrMMHaUsDGJcDLJiiiwPZv2Y4VtaU7nJJGInzBxWJpAhDFycAjCRhiCG/zHCVuf9VwkbqPZ5 SLulOIbXV8zMZJWffDJCzG/fd+8zIgy/mKLuTBPZ1nrvYG19R/yUP4vMuWaU313+TmqOZ1VTK1s 3LwA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

linkstation_add_bridge() reads both bus-range cells even after warning
that the property is too short. A truncated property can cause an
out-of-bounds read.

Clear bus_range if the length check fails so the host bridge uses the
default bus range.

Fixes: 04d76b937bdf ("[POWERPC] Linkstation / kurobox support")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/platforms/embedded6xx/linkstation.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/embedded6xx/linkstation.c b/arch/powerpc/platforms/embedded6xx/linkstation.c
index 4012f206ec63..985d3ca43601 100644
--- a/arch/powerpc/platforms/embedded6xx/linkstation.c
+++ b/arch/powerpc/platforms/embedded6xx/linkstation.c
@@ -44,9 +44,11 @@ static int __init linkstation_add_bridge(struct device_node *dev)
 	printk("Adding PCI host bridge %pOF\n", dev);
 
 	bus_range = of_get_property(dev, "bus-range", &len);
-	if (bus_range == NULL || len < 2 * sizeof(int))
+	if (!bus_range || len < 2 * sizeof(*bus_range)) {
 		printk(KERN_WARNING "Can't get bus-range for %pOF, assume"
 				" bus 0\n", dev);
+		bus_range = NULL;
+	}
 
 	hose = pcibios_alloc_controller(dev);
 	if (hose == NULL)

