Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AC4606A330
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MMjBZREj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhDLV0dW7z2yS0;
	Sat, 05 Dec 2026 14:26:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796441218;
	cv=none; b=MINWPPHngxeOVG31PdWNU9lYeBYpq9bAfPWqvpSxVTsaA2xGJSL5G7QPkdQ3I9nge0D5OfTHpaBYZRt1Dk+Fkpunm9pAbMjMjMe2ULRch1FTP05+bayc9g2LNYrXe48xvmFc1qQqBTIUjak/ExF1Ko/aTApkn8YqCJ46pAuQ4y4YPWmSIPxYfNYFulEJF4+4PDJGwJQ6wV8NtMBqYxMl35BIz6f9XVXDXI1IdJh+waZi/T/ef21IezgYCCG+hXlTa71XuYhlHS+xu+KaTaPsYnvZ4fgyslwDnUjGL1kRg5QSyNt//KgmKKd6nve26BWLLocLYrRFX8IPWPxBAsAppw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796441218; c=relaxed/relaxed;
	bh=NeQFaCOsxsmmdFiLlF2BMPdMf5AJDOVaKWOivgkf9SI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=gZFt6G4+uFHfuCqKnrNj4tf7BNpqTVc2JHV3CaAKuDkmemyUpgurokzOOS/zBe2tXS7JMsVA1XMg55LwiAUfR97FY46vOibMdeegBTWlOEdS7qhk9dfyDiJNggm9ASIrBEX6v7JjyyrR3YDd5G1fyquulgPdZiqmZq3zUuN38nbTJUBDAjqXoMmR2K7BG6YyUy9wGlXvEzAfi+vtL7JcFM8mt5J5xe75kMu5oExBTZqrF4O/7PABKLbBYaj0Zx5195O576qt4AD1nji5c3FNvj5pdCKic1SbVaRqd8iK6pp24fnJ0lt4uFv4Th5KlJ5tt/YalrOmRTMjAUQwqyQD1A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MMjBZREj; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MMjBZREj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x434.google.com (mail-pf1-x434.google.com [IPv6:2607:f8b0:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhDLS3jvbz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 14:26:56 +1100 (AEDT)
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8a05b210703so838822b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 19:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441214; x=1797046014; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NeQFaCOsxsmmdFiLlF2BMPdMf5AJDOVaKWOivgkf9SI=;
        b=MMjBZREj8tK6kACMJjilzUQGeqoIKAHGevVvLrMqTHDGYUkiWn2U6AgJA11QEJOcPL
         aNDDc4i4mTbR8A0cMd92HPYBQamu10ooESxuf+crUEbImv2DtOVS2CXZBNwOAPrURYZX
         sghR7zDF5q4i/nNd1JdK470QDnIsneqk13IF29iMz2DbHJDBUOCnxgrXpe0eX0NczYEm
         aCge2jZvUpft3V31Bc+DDr05u0RiXqURo9vSukw5yLor3ktlWMpJdGwdz9UeV2hVMEND
         J3rjmltEVFUJLHaUt7rnMB5rrIPmWu0odcKWxP9gGYuN/DKuGVNB6XeqfwecRgCVdt/4
         PXWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441214; x=1797046014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NeQFaCOsxsmmdFiLlF2BMPdMf5AJDOVaKWOivgkf9SI=;
        b=Zr0vFbHWDW5oEUJ8h5q8wbuYw/oS0kPW1GtFT8nv8NRnv2ULbhokjBuFR+XrBNGbqH
         ICEPCWez0EdAaqeUMSmzc8sF4kX0fdwPabwTcXYjY/X3bHW+gScLrmulYefkR0kaumk3
         t17o5jbx+cSBUk9J36tIXeTR6T4mxx85cpq4l1hn+KPuE2Dw8HeDvTxv/hXtraXJHudB
         InsWrhh1ti15oULxU7NUeBeJLHk75GnZhjBuQfN+Wnt/76QSFNxrnCuY56DuXhvDME7a
         VOQIFviJqlYvu7Y7/V1p+SjjNbOfhlpP3yiBiotaaBjpxbGzTehgrpM6jbWU4l6J9ZKb
         veig==
X-Forwarded-Encrypted: i=1; AL+hErHTLPqZwUx8q6qMclKSNwKUtXVoNiNTXJ92OW+WHdzeuGoyYEqbkC8+AWZ86F0T/4427vrlz/4uKVbt1Nw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHxKY0Crr+ar7bUwDtXQGcQvTvvq4xVgzlO3LJoH3Fa1EDdV8Yb
	PeUOyhBZHJQqcCv1Vmj0WErU9skNmw4me0CFraglguVqf2jmlclPzI0AIcJHEE9opJE=
X-Gm-Gg: AZFdTZchF2Vqr9M4z9x5rqT5Eq4SO7FrX8jPGY7du9G/eIlegU7aoXrdL88YchBL4o7
	jcVq0p6GPEUXxwDBwGU0Atf97D1abSqSFuf+hTzXdA0+Aj+OHKOfx2ZkzTne5lUuhjQ0xf4MWIY
	JRphG+CVtINdK8v3qLxaBAM2F/dRn1m7RvilZsS9ZjsuZgneMBEbMWKzJ5jm+37Yo/Ibc1Zw9bN
	M+C/21JAygmzwDT6gnbqiAR/RjJIPnmGp1nE3fGi+3Zdq5SSp0chaZAk5ZX7Md3yipg2M9EXm58
	i2HQ/eF1D6IC9qqeBNLyOsozEHnSXV8XhHLCOsq5m7bWSZGEcg04hBDRF1rQTFAirc4oW+rB6RS
	yau7JlTeMZb1R4dCovgw3H7KcEKzIUjVzjtABX8Fitd0BDJPJvRyn1lrvgDoWtynPJeFQ7NNjQH
	fGCizvRSymO4V8NV1iWG84fjPGA1IWkmC17z1cOZE8TZZe92zjdLMh7fdlB9yhRyZz4y7d4KdQZ
	8T/W9D+wNhT19TvC8StZJBsoPuvVhFTAgb6kqd/SSKDMXXq0owU4qxZaRFtTeaTKb++xB5++xNQ
	2R05XcFU7rFklz8/ouIAFsY1oSanqF6Sw4cqnRxFFv0M7hTI+SHeST8=
X-Received: by 2002:a17:90b:3886:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b5e054f181mr3493997a91.4.1796441213914;
        Fri, 04 Dec 2026 19:26:53 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.26.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:26:53 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/7] mm/sparse-vmemmap: use page-table constructors for runtime tables
Date: Sat,  5 Dec 2026 11:26:21 +0800
Message-ID: <20261205032627.4745-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Runtime page-table pages are expected to pass through matching
constructors and destructors. The generic sparse-vmemmap path instead
allocates intermediate tables with vmemmap_alloc_block(), leaving even
runtime tables constructor-free.

This mixed lifecycle has already required NR_PAGETABLE teardown fixes on
x86-64, arm64, and RISC-V. Use the standard page-table allocators once
slab is available, while retaining memblock allocation for early tables.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
v2:
- Use memblock_alloc_try_nid() to zero the page table and drop the
  explicit memset() (suggested by Lance Yang)
- Collect Reviewed-by from Lance Yang and Chris Down
- Collect Tested-by from Chris Down
---
 mm/sparse-vmemmap.c | 89 ++++++++++++++++++++++++++++++---------------
 1 file changed, 59 insertions(+), 30 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 51fa77982ca5..0c53c5bfc8b6 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -150,17 +150,6 @@ int __meminit section_nr_vmemmap_pages(unsigned long pfn, unsigned long nr_pages
 	return 0;
 }
 
-static void * __meminit vmemmap_alloc_block_zero(unsigned long size, int node)
-{
-	void *p = vmemmap_alloc_block(size, node);
-
-	if (!p)
-		return NULL;
-	memset(p, 0, size);
-
-	return p;
-}
-
 #ifdef CONFIG_VMEMMAP_OPTIMIZATION
 #define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
 
@@ -317,15 +306,31 @@ static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
 	return pte;
 }
 
+static __ref void *vmemmap_pgtable_alloc(int node)
+{
+	void *pgtable = memblock_alloc_try_nid(PAGE_SIZE, PAGE_SIZE,
+					       __pa(MAX_DMA_ADDRESS),
+					       MEMBLOCK_ALLOC_NOLEAKTRACE,
+					       node);
+	if (!pgtable)
+		panic("Failed to allocate page table for vmemmap\n");
+
+	return pgtable;
+}
+
 static pmd_t * __meminit vmemmap_pmd_populate(pud_t *pud, unsigned long addr, int node)
 {
 	pmd_t *pmd = pmd_offset(pud, addr);
 	if (pmd_none(*pmd)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		kernel_pte_init(p);
-		pmd_populate_kernel(&init_mm, pmd, p);
+		if (slab_is_available()) {
+			if (!pte_alloc_kernel(pmd, addr))
+				return NULL;
+		} else {
+			pte_t *pte = vmemmap_pgtable_alloc(node);
+
+			kernel_pte_init(pte);
+			pmd_populate_kernel(&init_mm, pmd, pte);
+		}
 	}
 	return pmd;
 }
@@ -334,11 +339,19 @@ static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, in
 {
 	pud_t *pud = pud_offset(p4d, addr);
 	if (pud_none(*pud)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pmd_init(p);
-		pud_populate(&init_mm, pud, p);
+		pmd_t *pmd;
+
+		if (slab_is_available()) {
+			pmd = pmd_alloc_one(&init_mm, addr);
+			if (!pmd)
+				return NULL;
+		} else {
+			pmd = vmemmap_pgtable_alloc(node);
+			pmd_init(pmd);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		pud_populate(&init_mm, pud, pmd);
 	}
 	return pud;
 }
@@ -347,11 +360,19 @@ static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, in
 {
 	p4d_t *p4d = p4d_offset(pgd, addr);
 	if (p4d_none(*p4d)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pud_init(p);
-		p4d_populate_kernel(addr, p4d, p);
+		pud_t *pud;
+
+		if (slab_is_available()) {
+			pud = pud_alloc_one(&init_mm, addr);
+			if (!pud)
+				return NULL;
+		} else {
+			pud = vmemmap_pgtable_alloc(node);
+			pud_init(pud);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		p4d_populate_kernel(addr, p4d, pud);
 	}
 	return p4d;
 }
@@ -360,10 +381,18 @@ static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
 {
 	pgd_t *pgd = pgd_offset_k(addr);
 	if (pgd_none(*pgd)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pgd_populate_kernel(addr, pgd, p);
+		p4d_t *p4d;
+
+		if (slab_is_available()) {
+			p4d = p4d_alloc_one(&init_mm, addr);
+			if (!p4d)
+				return NULL;
+		} else {
+			p4d = vmemmap_pgtable_alloc(node);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		pgd_populate_kernel(addr, pgd, p4d);
 	}
 	return pgd;
 }
-- 
2.54.0


