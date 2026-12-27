Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AB5606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 22:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=sJzcS99D;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=k0170Ws8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyD7h0Jdfz2yST;
	Mon, 28 Dec 2026 09:06:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798382665;
	cv=none; b=PQOiKYI1MvBq+DFMdAMiqaDtp6cPNAZlOK3+xn2ouB1H/NKmR3uUQDCKdKBZqUtX5rWOOYqjGTPyi2yO1k82TkcKfNaSKRWA6ZlegkCJtya5QqF0RaF37TbEgA8KMfyaYM6Q7FBm/4d6PtMwGS2PRGmriOw3AbgQa8mExWEUxOQVKKoQF+ce/18OysG45ruKyXOBj23BaypjfKwBnS40/As9VdJLMYZziH3jfIJtr52iEjlzeYUFno1WFHXki/AkZBLZeOpW0iDOUg4YTjMo7Ppf8QLqiYWWvvhgoUxgvBq+PPXoN5l0TYR9ACx/WOtwW07oE3FXg7uon4rW0B2r5A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798382665; c=relaxed/relaxed;
	bh=bO5R69E5WKDx8N2TV16D72E+yPqLaEA8+OXUrFkRcMM=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=eW1n3EDJqxyQb8IX6lwdiET/R1Rhxvg6oISELZP8ALWNC0pbMcPdi4Ei5nVX5Em2K6GsZmFpmr/Mpaq5PYIVndnpkyCbIzO32ZkY/HDevG2e4q2HpWWkkZx3inLbQHq/MdjeYNDoT7pkYlld8wUF3s0ZD5Uw7+OYGYbtsD70FSvphGPh0aYsR2w8zW2gXRrrikEcvt5vTMyga/gnVnXLu/lCk/+fM/aiDERMxG2u/ttb93Rttlus4b4cD0Jdd/W2PfWjk1N7Q2G00ute7XAjfgXzlR4d6dibE57eXR4/EqmyN5jAv8HtZAWu7GSqZG3xfhmSjbfqeRmIF0ZqhWws/A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org; dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=sJzcS99D; dkim=pass (2048-bit key; unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=k0170Ws8; dkim-atps=neutral; spf=pass (client-ip=5.75.144.95; helo=mail.mainlining.org; envelope-from=setotau@mainlining.org; receiver=lists.ozlabs.org) smtp.mailfrom=mainlining.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=sJzcS99D;
	dkim=pass (2048-bit key; unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=k0170Ws8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mainlining.org (client-ip=5.75.144.95; helo=mail.mainlining.org; envelope-from=setotau@mainlining.org; receiver=lists.ozlabs.org)
X-Greylist: delayed 76 seconds by postgrey-1.37 at boromir; Mon, 28 Dec 2026 01:44:23 AEDT
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy2Kz2RCTz2xKv
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 01:44:23 +1100 (AEDT)
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798382575; bh=bO5R69E5WKDx8N2TV16D72E
	+yPqLaEA8+OXUrFkRcMM=; b=sJzcS99DWunxLg9VDlUDWo78l9HQIABSgW8zM96WCmQQg9qZ15
	nQSdiORUIahU23nG8eHrAKtlSjhA7qVne5Bw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798382575; bh=bO5R69E5WKDx8N2TV16D72E
	+yPqLaEA8+OXUrFkRcMM=; b=k0170Ws89vG9Q6DLFkKBcvdEweKzLbqwcKubXa46M3C3EQjsb7
	ebi1Vp5qS6kyMAFqVZ6fd0Oa46/JrIegS1H03Bw3S71hPcQggzLEFWr83NXtveQltyeE+qOO32J
	2S0m2SQU79cO+96yopUh4Rbv1HjGSjg8USM38WPnQvU3NCV3/QsA2eX6FKTpPEe1ZYfYgqkxdyj
	6UmhSbQNiyTVi29XInRjdysmCUAFPQl5oMXStbik5ffbv1nOBva+tKMng1rF6IRTQPKK5UPNBlc
	lPwe4teEjmV7xnqT5n2Iu6n0ioTE9fY3YrfbyyIpM/d5LNzexwKLCm32QQ4RGnTpnNw==;
Message-Instance: m=1; h=sha256:hnkrH9+dGI3qTHqpWXBYlGcEapUkhl3WU+TINLU7
	X7E=:0ps6M4hvScf9VlmQ2l+5RoQ81FczC9Yz2ozLdNJ+xIU=;
DKIM2-Signature: i=1; m=1; t=1798382575; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGpvcm9AOGJ5dGVzLm9yZz4=,PHRzYm9nZW5kQGFscGhhLmZy
	YW5rZW4uZGU+,PGNhdGFsaW4ubWFyaW5hc0Bhcm0uY29tPg==,PG1hcmsucnV0bGFuZEBhcm0u
	Y29tPg==,PHJvYmluLm11cnBoeUBhcm0uY29tPg==,PHBhbG1lckBkYWJiZWx0LmNvbT4=,PGFv
	dUBlZWNzLmJlcmtlbGV5LmVkdT4=,PG1wZUBlbGxlcm1hbi5pZC5hdT4=,PGFsZXhAZ2hpdGku
	ZnI+,PG5waWdnaW5AZ21haWwuY29tPg==,PHJpdGVzaC5saXN0QGdtYWlsLmNvbT4=,PGNobGVy
	b3lAa2VybmVsLm9yZz4=,PGRpbmd1eWVuQGtlcm5lbC5vcmc+,PGd1b3JlbkBrZXJuZWwub3Jn
	Pg==,PHBqd0BrZXJuZWwub3JnPg==,PHZndXB0YUBrZXJuZWwub3JnPg==,PHdpbGxAa2VybmVs
	Lm9yZz4=,PG1hZGR5QGxpbnV4LmlibS5jb20+,PHNzaGVnZGVAbGludXguaWJtLmNvbT4=,PGxp
	bnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=,PGxpbnV4LXJpc2N2QGxpc3Rz
	LmluZnJhZGVhZC5vcmc+,PGxpbnV4LXNucHMtYXJjQGxpc3RzLmluZnJhZGVhZC5vcmc+,PGlv
	bW11QGxpc3RzLmxpbnV4LmRldj4=,PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==,
	PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PG1vbnN0ckBtb25zdHIuZXU+,PHJvYmluLmNsYXJr
	QG9zcy5xdWFsY29tbS5jb20+,PHNjaHVzdGVyLnNpbW9uQHNpZW1lbnMtZW5lcmd5LmNvbT4=,
	PGpyb2VkZWxAc3VzZS5kZT4=,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxp
	bnV4LWNza3lAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+,PGxpbnV4LW1pcHNAdmdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:
	ed25519-sha256:gEHP/5qnaG/T7tlboAyMgADMsKGG7McnYBsFIzca/K3cud09KTrBBLTQNNlO
	gAtKU3QA4ffRInHDyRf0wcjhCA==|v2-mldsa44-20261206:mldsa44:+uAdjHn2RlWzS4D8
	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|v2-rsa-20261206:rsa-sha256:
	DEnfck1rCs6RHx0dtxCLUjrlPUHaz6RH0tvDib7gw6KNa+2iyFmDE41+/dUUw6yrDdjnTbM+
	3+Zakpf+9fnWNRay+2h4yPGaEbFtKcprAc6FOnXEuk3LCWRYLjCIvvxT2FcoXHoNPjBYKaC7
	OPrAqUt/guHY2mlNUwpJPlj3Ws6IVfQe8v94uSZwkbPXH16n1iqHlFhZ8rNiv/cGoHRj6EjP
	cK6J/m+q+yR4V4dtLzGSl45fy7cJcjsFyp7Vhxin00h3OrydL7yWUUcgLH16w9h/jrDfgUu+
	MlIiZilDPWq5vAQ4BoQS5z048Gp5Fl8ZDCgbHgSgIaFf+vJQnv1Ptg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Sun, 27 Dec 2026 17:42:50 +0300
Subject: [PATCH 1/3] arch: export arch_dma_prep_coherent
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-qcom-iommu-dma-for-ipa2-v1-1-43b3a124f7bd@mainlining.org>
References: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
In-Reply-To: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
To: Vineet Gupta <vgupta@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Guo Ren <guoren@kernel.org>, 
 Michal Simek <monstr@monstr.eu>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Dinh Nguyen <dinguyen@kernel.org>, 
 Simon Schuster <schuster.simon@siemens-energy.com>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Joerg Roedel <jroedel@suse.de>
Cc: linux-snps-arc@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
 iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 Nickolay Goppen <setotau@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798382571; l=4108;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=0ps6M4hvScf9VlmQ2l+5RoQ81FczC9Yz2ozLdNJ+xIU=;
 b=bElRNtqFhEp2un7G+eODLnV2hr5lv3peUp39Qa+ga9DNBz2Euldhmp/mqBFW6Jni/lUCAkffZ
 czAsWI2ZjEBBakmL7tnsfTIJTxjZeRdCe6Z5w6YPbotP2tVbRVeNvbM
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ipa.ko calls arch_dma_prep_coherent() for non-coherent DMA pages,
but the symbol was not exported, so modpost fails for modular
drivers, so add an export for this symbol.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 arch/arc/mm/dma.c                 | 1 +
 arch/arm64/mm/dma-mapping.c       | 1 +
 arch/csky/mm/dma-mapping.c        | 1 +
 arch/microblaze/mm/consistent.c   | 1 +
 arch/mips/mm/dma-noncoherent.c    | 1 +
 arch/nios2/mm/dma-mapping.c       | 1 +
 arch/powerpc/mm/dma-noncoherent.c | 1 +
 arch/riscv/mm/dma-noncoherent.c   | 1 +
 8 files changed, 8 insertions(+)

diff --git a/arch/arc/mm/dma.c b/arch/arc/mm/dma.c
index 9b9adb02b4c5..c728b5b88643 100644
--- a/arch/arc/mm/dma.c
+++ b/arch/arc/mm/dma.c
@@ -29,6 +29,7 @@ void arch_dma_prep_coherent(struct page *page, size_t size)
 	 */
 	dma_cache_wback_inv(page_to_phys(page), size);
 }
+EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
 
 /*
  * Cache operations depending on function and direction argument, inspired by
diff --git a/arch/arm64/mm/dma-mapping.c b/arch/arm64/mm/dma-mapping.c
index 7f6f2f40dba2..e83247efc126 100644
--- a/arch/arm64/mm/dma-mapping.c
+++ b/arch/arm64/mm/dma-mapping.c
@@ -37,6 +37,7 @@ void arch_dma_prep_coherent(struct page *page, size_t size)
 
 	dcache_clean_poc(start, start + size);
 }
+EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
 
 void arch_setup_dma_ops(struct device *dev, bool coherent)
 {
diff --git a/arch/csky/mm/dma-mapping.c b/arch/csky/mm/dma-mapping.c
index 82447029feb4..8ae5fa4bd6f1 100644
--- a/arch/csky/mm/dma-mapping.c
+++ b/arch/csky/mm/dma-mapping.c
@@ -54,6 +54,7 @@ void arch_dma_prep_coherent(struct page *page, size_t size)
 {
 	cache_op(page_to_phys(page), size, dma_wbinv_set_zero_range);
 }
+EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
 
 void arch_sync_dma_for_device(phys_addr_t paddr, size_t size,
 		enum dma_data_direction dir)
diff --git a/arch/microblaze/mm/consistent.c b/arch/microblaze/mm/consistent.c
index b7ad4a98636d..bd089e036153 100644
--- a/arch/microblaze/mm/consistent.c
+++ b/arch/microblaze/mm/consistent.c
@@ -21,3 +21,4 @@ void arch_dma_prep_coherent(struct page *page, size_t size)
 
 	flush_dcache_range(paddr, paddr + size);
 }
+EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
diff --git a/arch/mips/mm/dma-noncoherent.c b/arch/mips/mm/dma-noncoherent.c
index 97b366041a6c..a7392aced268 100644
--- a/arch/mips/mm/dma-noncoherent.c
+++ b/arch/mips/mm/dma-noncoherent.c
@@ -127,6 +127,7 @@ void arch_dma_prep_coherent(struct page *page, size_t size)
 {
 	dma_sync_phys(page_to_phys(page), size, DMA_BIDIRECTIONAL, true);
 }
+EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
 
 #ifdef CONFIG_ARCH_HAS_SYNC_DMA_FOR_CPU
 void arch_sync_dma_for_cpu(phys_addr_t paddr, size_t size,
diff --git a/arch/nios2/mm/dma-mapping.c b/arch/nios2/mm/dma-mapping.c
index fd887d5f3f9a..35c620536b74 100644
--- a/arch/nios2/mm/dma-mapping.c
+++ b/arch/nios2/mm/dma-mapping.c
@@ -66,6 +66,7 @@ void arch_dma_prep_coherent(struct page *page, size_t size)
 
 	flush_dcache_range(start, start + size);
 }
+EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
 
 void *arch_dma_set_uncached(void *ptr, size_t size)
 {
diff --git a/arch/powerpc/mm/dma-noncoherent.c b/arch/powerpc/mm/dma-noncoherent.c
index af2a42e47016..beb2b925304b 100644
--- a/arch/powerpc/mm/dma-noncoherent.c
+++ b/arch/powerpc/mm/dma-noncoherent.c
@@ -124,3 +124,4 @@ void arch_dma_prep_coherent(struct page *page, size_t size)
 {
 	__dma_sync_page(page_to_phys(page), size, DMA_BIDIRECTIONAL);
 }
+EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
diff --git a/arch/riscv/mm/dma-noncoherent.c b/arch/riscv/mm/dma-noncoherent.c
index a1ec2d71d1c9..d5d658e51611 100644
--- a/arch/riscv/mm/dma-noncoherent.c
+++ b/arch/riscv/mm/dma-noncoherent.c
@@ -127,6 +127,7 @@ void arch_dma_prep_coherent(struct page *page, size_t size)
 
 	ALT_CMO_OP(FLUSH, flush_addr, size, riscv_cbom_block_size);
 }
+EXPORT_SYMBOL_GPL(arch_dma_prep_coherent);
 
 void arch_setup_dma_ops(struct device *dev, bool coherent)
 {

-- 
2.98.0



