Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD18606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EExg58RL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdzt02VbNz3cZy;
	Tue, 01 Dec 2026 22:58:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796126280;
	cv=none; b=VC2IWaJWhp0VMWUfOA3dIqzxJy4c0sNu526SMORNVbZUXKzk/koWpkWsIJfqt4+W9oGxkhLsV/jQcYlY1q5XzWO11jAoWDHhJSAP0On5DpEDk5pULiS8YjeIRAipLHJY9/Dw1tRWoQGwluxsSPn4GOx4ugwrjr/VqSNGVgO8Uhvxbv84W5ipVoOWzsh7k/lCf42j47KSsTHEqH6Med1RRFSdY9pcUmfGb2NDzQLMkUluO34S8ipCUFtHqC1bag37SA8CNPsLUHnsXtGidieCch6HdTzmfRa++cB9Ly1Nd+UHBPNO93LShgSFtKtEkqotOokWcqA+WHFl6WcKRasDdA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796126280; c=relaxed/relaxed;
	bh=mjwA5oPGcASt5Z07nxOBWQUtB+T3AD9hc3horpgGfeY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=k5IcGhKtIOWRaOM9LqkyfZbPJOX/kSI4ygx0IZDksYMbwMtsuaoRafxqMUjXIcrnLKB6mBIALVJ+zEVpSLmn/UBRDuXuPq0d84p/7TGCo541zOKJBSa7rlG5+ggnnFKFw6Borq53xifa++QZnxIg8N8dKKpyVq3cgTL1YQopq6YNIAKjPuP60Io+tl+K8XL9RNdBp5WW8LBzmp7l0Y9o6KQA92DGPRp9MFsb3fdL3uert4WQV3Kz1pVmx/V4Gg1PK183HerFb7rcCvxnVWIfzuLhKZNHN2Wtyb1nKEYPh/6B2L0z6dlbeGxUKZWFc0iEUAxxiPMHEKB6vMA8HwCp+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EExg58RL; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=EExg58RL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com [IPv6:2607:f8b0:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdzsz4FS0z3cTt
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:57:59 +1100 (AEDT)
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f0426a65e0so65902425ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126277; x=1796731077; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjwA5oPGcASt5Z07nxOBWQUtB+T3AD9hc3horpgGfeY=;
        b=EExg58RLHWia4nULPV8c/Z1Razf3nF28ZelF3Tq5/Rnr93iyGXqwnHtU9K+ZgYRK/k
         TKhahTVcVP0QUQ1coLYxKDJkyX6TCwqNEUAn6q+JQJMqS1odpk1i5NbiX8pAjcZPjtyV
         EObDX4m/xQw4pIHZX7kJcvMdaCk1bSc5347aAJI4qdITLsiA8aDtxnMS+CmB9vpEmHds
         Uj1lBB20i5HYCcW8wQhr7XS5vMoNMxYStPlxxMj8SFS4QA8ObRB5qsd5gRr3hC3bwsM9
         Ov0Ih1n5WPjaTjfp6uazgTcGrG/e20uvR6ZQeWLR2pwcc6q03Z6QBpOtEfSiWJB909KO
         Lupg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126277; x=1796731077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mjwA5oPGcASt5Z07nxOBWQUtB+T3AD9hc3horpgGfeY=;
        b=BuJgxdczO0jnMz49LjWlP13CyaIaqT0ZhsG+j0De3KFQFcKd9Xi+Rxq0b8d9qEXHjU
         Jgv/LTaz1kbnm9JycaaE4wyZIpSpPdaUFpmEzRDrVLFRcTF6b9dYX9IAJNAdOusz1azx
         Hf4IS23gEe2XOjcnxZiLKt01/AzM6YwTOWx8++j6PN/DVeFE28u5pX/axsgFTGuqUWMh
         yJBgSARvyXDu3dxX9Dr68HW/nMlShRZtP76DGuIg/ksgqimyA29FlUuiiQjPMnDW9Aod
         FvGzYF7kxEBzdYvjsPx5YB/EYCgGCHhXFXJvJDXuLgwScpkx+MVokAzOwMghv/UbeaQa
         xGsA==
X-Forwarded-Encrypted: i=1; AL+hErEAkybgZKYTq4wS2kuDcORYzKaytaftdMEVzNd4yXlUxEqs6a1V/93IzlTpn6qnI7yhDEbmlMLGnSCT1FM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8ahf6BS/jv9lWzXXzdSc9RExRAzAAF+6AQnKk2Z7MGhUzB/HFr
	rTrywq7Ld8B9bUOkXxvrwKJI7wxMet/dObr8BbIi7XGfku4+Sa7UGHl9NJd6wknHmxc=
X-Gm-Gg: AZFdTZd2opAwBS1ymn+Nr7hv7QgajAkVBo9VjAf+oFGF0NjRQC7wIIMiNewMoTgHQYJ
	yEa/zSgJ7npEDZwx2X/iHApHBhy739E3vmvWYo816/XP4xDnrHOf9XGfzsw0CrsB4zkLHRRu1ME
	HGNb9HoZHStywd52MmWVy0fe2Vkwh5NtPE3H+C8gh9/8a8gKeQDySZ1L9huhq+CGObLxoCs4E6W
	7YX5jJNbumV4ZzflIsbmh4KpdYJ35VP6ihjZQOeKzcbkoClHZzAFBFMmoCd9TnkUT0zrW/VFT+p
	iglfh2PnH7MCCkC/tUjIr9K5INgXV/fjA3UIOjQYNr8sH81iE56ql/zUu6yoVi5kXBJnm0hjPVE
	hs0pcV3qjVRqQ/9+T8GYBD/GvNCbwtzhyQjp+nGJfA+GWddTCWlU4jkCHeWVkJZKyJ0UaUzjsPu
	SQ48HrNa7b0DTXcajyW0TFFTrL1ZpCKEzvvqL4Cqve6xtsA3k/BjC8HhepE4yXcOW0yznby0xIx
	3PEczAHnK9Q6KFj/9+KE+pyr0+Vs73s8P6/pj/HsSZPof2MDblMXqTrSD6KGSAIMZnnctuaypQI
	m3Het7gXpOpozfl36xsXGrdjPq0nVNjAYZXKO44oLd+NvMAAppc=
X-Received: by 2002:a17:902:e542:b0:2ed:12af:13ab with SMTP id d9443c01a7336-2f03f2570admr334896595ad.60.1796126277241;
        Tue, 01 Dec 2026 03:57:57 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:57:56 -0800 (PST)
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
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 2/7] mm/sparse-vmemmap: align page-table helpers with core MM
Date: Tue,  1 Dec 2026 19:56:46 +0800
Message-ID: <20261201115651.3400202-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Core MM page-table allocators take a parent entry and address and return
the next-level entry. The sparse-vmemmap helpers instead return the entry
they just populated, leaving the following helper to derive the next
level.

Make each intermediate helper take the entry it populates and return the
next-level entry, matching the core MM convention. No functional change
is intended.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/sparse-vmemmap.c | 80 +++++++++++++++++++++------------------------
 1 file changed, 37 insertions(+), 43 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 5224eb4d8cf0..4ac4c09b1bf8 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -282,10 +282,9 @@ static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
 	return page_address(page);
 }
 
-static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, int node,
-		struct vmem_altmap *altmap)
+static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
+		int node, struct vmem_altmap *altmap)
 {
-	pte_t *pte = pte_offset_kernel(pmd, addr);
 	unsigned long pfn = page_to_pfn((struct page *)addr);
 	const unsigned int order = pfn_to_section_compound_order(pfn);
 
@@ -294,7 +293,7 @@ static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
 		void *p = vmemmap_alloc_pte(pfn, node, altmap);
 
 		if (!p)
-			return NULL;
+			return -ENOMEM;
 
 		entry = pfn_pte(PHYS_PFN(__pa(p)), PAGE_KERNEL);
 		/* Map the shared tail page as read-only to catch illegal writes. */
@@ -302,8 +301,8 @@ static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
 			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
 	} else if (WARN_ON_ONCE(vmemmap_optimizable_pfn(pfn, order)))
-		return NULL;
-	return pte;
+		return -ENOMEM;
+	return 0;
 }
 
 static __ref void *vmemmap_pgtable_alloc(int node)
@@ -319,26 +318,23 @@ static __ref void *vmemmap_pgtable_alloc(int node)
 	return pgtable;
 }
 
-static pmd_t * __meminit vmemmap_pmd_populate(pud_t *pud, unsigned long addr, int node)
+static __meminit pte_t *vmemmap_pmd_populate(pmd_t *pmd, unsigned long addr, int node)
 {
-	pmd_t *pmd = pmd_offset(pud, addr);
+	if (slab_is_available())
+		return pte_alloc_kernel(pmd, addr);
+
 	if (pmd_none(*pmd)) {
-		if (slab_is_available()) {
-			if (!pte_alloc_kernel(pmd, addr))
-				return NULL;
-		} else {
-			pte_t *pte = vmemmap_pgtable_alloc(node);
+		pte_t *pte = vmemmap_pgtable_alloc(node);
 
-			kernel_pte_init(pte);
-			pmd_populate_kernel(&init_mm, pmd, pte);
-		}
+		kernel_pte_init(pte);
+		pmd_populate_kernel(&init_mm, pmd, pte);
 	}
-	return pmd;
+
+	return pte_offset_kernel(pmd, addr);
 }
 
-static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, int node)
+static __meminit pmd_t *vmemmap_pud_populate(pud_t *pud, unsigned long addr, int node)
 {
-	pud_t *pud = pud_offset(p4d, addr);
 	if (pud_none(*pud)) {
 		pmd_t *pmd;
 
@@ -354,12 +350,12 @@ static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, in
 		smp_wmb(); /* See comment in pmd_install(). */
 		pud_populate(&init_mm, pud, pmd);
 	}
-	return pud;
+
+	return pmd_offset(pud, addr);
 }
 
-static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, int node)
+static __meminit pud_t *vmemmap_p4d_populate(p4d_t *p4d, unsigned long addr, int node)
 {
-	p4d_t *p4d = p4d_offset(pgd, addr);
 	if (p4d_none(*p4d)) {
 		pud_t *pud;
 
@@ -375,12 +371,12 @@ static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, in
 		smp_wmb(); /* See comment in pmd_install(). */
 		p4d_populate_kernel(addr, p4d, pud);
 	}
-	return p4d;
+
+	return pud_offset(p4d, addr);
 }
 
-static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
+static __meminit p4d_t *vmemmap_pgd_populate(pgd_t *pgd, unsigned long addr, int node)
 {
-	pgd_t *pgd = pgd_offset_k(addr);
 	if (pgd_none(*pgd)) {
 		p4d_t *p4d;
 
@@ -395,7 +391,8 @@ static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
 		smp_wmb(); /* See comment in pmd_install(). */
 		pgd_populate_kernel(addr, pgd, p4d);
 	}
-	return pgd;
+
+	return p4d_offset(pgd, addr);
 }
 
 int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
@@ -408,21 +405,21 @@ int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
 	pte_t *pte;
 
 	for (unsigned long addr = start; addr < end; addr += PAGE_SIZE) {
-		pgd = vmemmap_pgd_populate(addr, node);
-		if (!pgd)
-			return -ENOMEM;
-		p4d = vmemmap_p4d_populate(pgd, addr, node);
+		pgd = pgd_offset_k(addr);
+		p4d = vmemmap_pgd_populate(pgd, addr, node);
 		if (!p4d)
 			return -ENOMEM;
-		pud = vmemmap_pud_populate(p4d, addr, node);
+		pud = vmemmap_p4d_populate(p4d, addr, node);
 		if (!pud)
 			return -ENOMEM;
-		pmd = vmemmap_pmd_populate(pud, addr, node);
+		pmd = vmemmap_pud_populate(pud, addr, node);
 		if (!pmd)
 			return -ENOMEM;
-		pte = vmemmap_pte_populate(pmd, addr, node, altmap);
+		pte = vmemmap_pmd_populate(pmd, addr, node);
 		if (!pte)
 			return -ENOMEM;
+		if (vmemmap_pte_populate(pte, addr, node, altmap))
+			return -ENOMEM;
 		vmemmap_verify(pte, node, addr, addr + PAGE_SIZE);
 	}
 
@@ -459,21 +456,18 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 		unsigned long pfn = page_to_pfn((struct page *)addr);
 		const struct mem_section *ms = __pfn_to_section(pfn);
 
-		next = pmd_addr_end(addr, end);
-
-		pgd = vmemmap_pgd_populate(addr, node);
-		if (!pgd)
-			return -ENOMEM;
-
-		p4d = vmemmap_p4d_populate(pgd, addr, node);
+		pgd = pgd_offset_k(addr);
+		p4d = vmemmap_pgd_populate(pgd, addr, node);
 		if (!p4d)
 			return -ENOMEM;
-
-		pud = vmemmap_pud_populate(p4d, addr, node);
+		pud = vmemmap_p4d_populate(p4d, addr, node);
 		if (!pud)
 			return -ENOMEM;
+		pmd = vmemmap_pud_populate(pud, addr, node);
+		if (!pmd)
+			return -ENOMEM;
 
-		pmd = pmd_offset(pud, addr);
+		next = pmd_addr_end(addr, end);
 		if (pmd_none(pmdp_get(pmd)) && !section_vmemmap_optimizable(ms)) {
 			void *p;
 
-- 
2.54.0


