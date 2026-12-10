Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064D8606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX2yhDXp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ4K0ls2z30W9;
	Fri, 11 Dec 2026 00:56:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910977;
	cv=none; b=Ya89CYjurdFLeu2lJ0P5wQLA198sORR9uktd3G+6+duFg7TYORg2RzrQzjOk7AHpQ10t1MA71QbEVYg6DW6PhzXvxlNXpZplPdJAuGXleW0IZymLui2uCR6b9HBUoM37m1nnRj3/SHwhPKsJ4P5OBkz1GOnfpq2AGm3+SxD08HDek82EsET5yOD1mUPq0Gf6oQOSqXfyfGQg8y16X1Dwn2ot3873+kJVJYyAaIBkuc6RvNJ2otvrkER1MCwjZZQE3N56jSF9aNfmeyxgK1Dq7Tdxm8iDj0ZJbeIQDOWYwjOIDeivKikz8MsqN0rnPfxb/XVt540GG3DwUyizM6snOw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910977; c=relaxed/relaxed;
	bh=xaxejyDP4xeA6Q2IcFkkeOW/vMLuWJQiql8rNlZFRZw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bZWamgtosMWQV+EbvP8rjU3PQOudjY8bl3DyWb07+Zbxp56Pr918ph/ZlAUtuDR15pUp2VefWs2rVRYTVvpPYmj21C2DlXpP9m2fcJg1GX2C1eXsNNSaZfYeT7qC4zZxyoy632+zRzM5YRHJCKcxYgKap8u5kW9Ti+nxWBkne3jZXBOp2nllnJV8BHQEvYDuHiChsdcgEXa+u4HPneJesaTeSo9YfJLYKxGx7R3k9DQV8bS2sZDScxzASxjAKXA2bhe/ThTYH1nnOtl1hwZnA889S7QvEv8XRG54RLMsmO5XMX9RHQfxiI+FqwqqZW6/oXc3jsqLOuLqsgT3LARzeQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX2yhDXp; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX2yhDXp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ4J3zLwz30Vf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:16 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12A0345964;
	Thu, 10 Dec 2026 13:56:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7481D1F00A15;
	Thu, 10 Dec 2026 13:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910975;
	bh=xaxejyDP4xeA6Q2IcFkkeOW/vMLuWJQiql8rNlZFRZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FX2yhDXpcsqpHZlruTbalytvP5lqYDBbT/Pe4D4e17Zc98kOApgGW+P327zBgKSis
	 NjpQ7o04HlgdxRHu2DvDNnVUNRlweXCSFmKvIxoZAcekQL5Ik/ASvUBWfqLoBahB2v
	 jeBwjd71FLZGKqi/s+PUGEtMLOqLBmnW9XuKDHtFtADoFBrl9lz4MH9Qn9/p84EhdR
	 qptKW8EmlidGG+pcdp0o130iNAX1kr8vn6aKJU0T2yPrpzvRMRgTnF8W1rvrwFiSkY
	 TL/iXXYKhwzmbsThBB8Jl5jgP00mhhwxfIa9Niy/ocykDeZWoefz4qcB58FV6EXSMO
	 odQKlI8YeSyzg==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Scott Wood <scottwood@freescale.com>,
	Stephen Chivers <schivers@mandarin.aust.csc.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 03/11] powerpc/embedded6xx/mvme5100: Ignore truncated PCI bus-range
Date: Thu, 10 Dec 2026 14:55:09 +0100
Message-ID: <20261210135505.4738-16-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1148; i=blum@kernel.org; h=from:subject; bh=9DLiX4ypscIzLW3HMo7U/zyVg7MrkyjqNIIwPb4m/L0=; b=kA0DAAoWXqtxINjMdS4ByyZiAGsarz6hEGDJv37Q8kpEgzWKJy13ugFgyZ0QyY5HLUa8Fx5V6 oh1BAAWCgAdFiEE4Jr4mE11fHmyNFi5XqtxINjMdS4FAmsarz4ACgkQXqtxINjMdS5JfgD+KcSs DduKWycOf48ssgIaVPoUgQS5RGoh2vMkTsjgUxsA/3CjmSSvIRb02bZqJ3Z4R/4ezsvi5mTgy0n tvD49b20I
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mvme5100_add_bridge() reads both bus-range cells without checking the
property length. A truncated property can cause an out-of-bounds read.

Check the length before reading the cells. Warn and use the default bus
range if the property is truncated.

Fixes: be2019816e4d ("powerpc/embedded6xx: Add support for Motorola/Emerson MVME5100")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/platforms/embedded6xx/mvme5100.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/powerpc/platforms/embedded6xx/mvme5100.c b/arch/powerpc/platforms/embedded6xx/mvme5100.c
index 5ca41972ef22..f5ec0346b1ea 100644
--- a/arch/powerpc/platforms/embedded6xx/mvme5100.c
+++ b/arch/powerpc/platforms/embedded6xx/mvme5100.c
@@ -114,6 +114,10 @@ static int __init mvme5100_add_bridge(struct device_node *dev)
 	pr_info("Adding PCI host bridge %pOF\n", dev);
 
 	bus_range = of_get_property(dev, "bus-range", &len);
+	if (bus_range && len < 2 * sizeof(*bus_range)) {
+		pr_warn("%pOF: truncated bus-range, using default\n", dev);
+		bus_range = NULL;
+	}
 
 	hose = pcibios_alloc_controller(dev);
 	if (hose == NULL)

