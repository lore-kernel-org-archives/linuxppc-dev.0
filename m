Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BD9606A6AB
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Nk9UHRXf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhDLZ5wwVz2xwP;
	Sat, 05 Dec 2026 14:27:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796441222;
	cv=none; b=CDMFH6/4eZAtawC2NrRyl9vP49bDkWmhbnEVk5aE1yVF87856BTM9UhJOLuHVkBaj0mrhhCqjieZHvOQmhfMHZQjlAdLU7PbPv9dVqucWDIVfrv4buHch9SVA7BjsgtlLhfbAaldBZK7v4oWqe14jtfev+al8RDy/pUfopVi1dv2MH11Mu2c0IfvcXIYK14rRyTvXty8Yok436NisJFZrVAwzcLk9Qxf7AiUKcOflRBv1IP8Bs9nZoVO5L1I8XXaVKqVtuVkcK8k/Ok73tlI3VeBoAu0212eB+3CsGkNXUEfnCyFCzUieGnLb/Ej8JVQ+0Q1+LGeiirVNxhtWXnr6w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796441222; c=relaxed/relaxed;
	bh=CTUpAEYU6YKPDmc1ZrYfNRbcnrDx0x5YQ9V8qeMs5jQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=KYRwaYgMzbNn5JZc++cLGfbb3FraPT7aLgRtEY7nQ362mrdPz/oNV2YJEBB6SBFggQhSDJUyFdVP6rZNuELPwSv0zj5uU16sc/R/zPrKayvs+6JioLIl7fyuEabk7xn9OF99rUDlVugWokJBbztj2kmCybt5SqnfngTxOGMNg/o9h4YgCBlHo5QOKy0kapv26XBY2202DNH44HK4g72aQzipxsK1TBVQDGmH35zM4TPEnkq3Smau9btk+s9h06BX6bhIEz9/UvU+vQkE8/JyP9pkTGqe2u82E/2Ljo9cD0FpeMpi6ELLWdhtSeBgSgPEHtNH5oKAczT9fJNH+XViww==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Nk9UHRXf; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Nk9UHRXf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com [IPv6:2607:f8b0:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhDLZ12qHz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 14:27:02 +1100 (AEDT)
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso1594957b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 19:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441220; x=1797046020; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CTUpAEYU6YKPDmc1ZrYfNRbcnrDx0x5YQ9V8qeMs5jQ=;
        b=Nk9UHRXfEdZPbcIiSdP7vjNQSdLmrlNSeusFx230EdEn8eIvWiK9y8H5uNUQGNEksE
         08IVqVXNBdgqIcijoo+Q1R82aLCYV0jR55AbeVDEo3/a60FYhlaEyAq04RHjtNYXEgQi
         ViYV/dPErSuSyW3arhsuRIv0nO/rBCOdn058bp1gHBmAbas4B4ViHnoMmGnIoFPZgIg6
         EOJn+gGMIKFlQ3k5UmmKqapvTzjpadrrrAZLIAHmfK9RXr9H/lNnwmpWtVUdCGrWTVXq
         GbaBvatIw+Vp/9TisbtQReRQ6GHlOMNg9AHldEhz/LLYrle7Hcn2JAA3g1dhaR/kVDUQ
         a1LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441220; x=1797046020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CTUpAEYU6YKPDmc1ZrYfNRbcnrDx0x5YQ9V8qeMs5jQ=;
        b=oW8fzD9gCuDSC/9vKhiP1oZI4/X5xr4LYDTGlXNoCxbKtZwrRyjRRNDk5G2im4R7+z
         r6g24kJwEH0BnlM5i0vFTRd3J80c7u6556Z3Ve0dAbC6MdlCfTEpEHNvd2XrqurrNQY7
         MZeQBYW+Xe9DpAYlDzvGn00P9DdscQmquQ8x7TFe+BWkyVrzytDM5JT5iEl0pXoNCSoU
         II/9Q0xo0VHL/1tk4ALI1nyp0iOjAiYxa6QijA9dDUnlDoQg1QNeJ4NA5zq/8ZQeTjZw
         iJ74sBmulQUGgdelBzccNCncQcwbwaIvWnXBaYB3o8AzKEqLBpGaTA2NGtN4MuHvNP6V
         gGOg==
X-Forwarded-Encrypted: i=1; AL+hErEMJOOUM5ZekmtDhLofM0C7sMg9b7bICU8AHVp82Hn56TJDl3fTcRjNISQJyamj52aE255CrXq997k9uXI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEjeOosYUebTkc+bCXzyJVEIudbpF6I0HM2g7Yl857Ot0rtY7fA
	YMpaydWCYwS6+g1+8cDdZ5heidosI0xp7DE23cdfSm9Wbf6rTfQk5XDJG0IjAH+EpSA=
X-Gm-Gg: AZFdTZeHvsW6PUqLp8MRDrg9CmpBriwhKbikPClgStamGkZH86eB38LAdtGVnyIGJIi
	Ol51kTHVjPo4WSuNEKLEv4v6btVgADbNip5t3aFdswh5RTx+0DCAB6A24M8LXINTArYJaX0Znng
	PmhiZgnxXJ6fzyuRnUBqZO2uasPNHUHAY/f/vf8WgnLEiY7Tuw+XaE7CtIeAhNUdKJ/X5CvEoug
	Kam7QYnt174ObnzBBpKwKaxPn0XZH2p9hsLJOU/6pGw1TGwcsfhynwgDyVTjQyaQ0Qy+7Lg59c3
	dSXYkWdBidOJhWIDNuy+UWdX9FtEXqVK3XhRHGo7CavdylRv594lx20xZPajVVZZ521nWNGOno1
	nmNZL6tX4ibsqXte0gKQs7CSGeE3DAyjO5Jg9n/LDsCOz6A+NPmtAWY4Z5/TFwwEvONjxNnrSXl
	qxMuxNqlJyuE6uENu1jhNNU32CEbJ5hoZTuxYD0tDoKx0U7tuAgYLTZ3JWLL7FOJsy+c2x/anJu
	8g1Xw/PSj48LchBWhngLHmU0/L28x7mXROKhssyYpUXAhDnZuus7W01nc131mpihnWzBUMGbKF6
	P1wivxguq/ks4pl2kqW58Q49x7gj4cbu7jAzf4eZUI+4ZoSXMenfdhg=
X-Received: by 2002:a17:90b:4c02:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b5e0619bd3mr2203088a91.13.1796441219795;
        Fri, 04 Dec 2026 19:26:59 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.26.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:26:59 -0800 (PST)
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
Subject: [PATCH v2 2/7] mm/sparse-vmemmap: align page-table helpers with core MM
Date: Sat,  5 Dec 2026 11:26:22 +0800
Message-ID: <20261205032627.4745-3-songmuchun@bytedance.com>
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

Core MM page-table allocators take a parent entry and address and return
the next-level entry. The sparse-vmemmap helpers instead return the entry
they just populated, leaving the following helper to derive the next
level.

Make each intermediate helper take the entry it populates and return the
next-level entry, matching the core MM convention. No functional change
is intended.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
v2:
- Collect Reviewed-by from Lance Yang and Chris Down
- Collect Tested-by from Chris Down
---
 mm/sparse-vmemmap.c | 80 +++++++++++++++++++++------------------------
 1 file changed, 37 insertions(+), 43 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 0c53c5bfc8b6..a82e88a22757 100644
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
@@ -318,26 +317,23 @@ static __ref void *vmemmap_pgtable_alloc(int node)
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
 
@@ -353,12 +349,12 @@ static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, in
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
 
@@ -374,12 +370,12 @@ static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, in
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
 
@@ -394,7 +390,8 @@ static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
 		smp_wmb(); /* See comment in pmd_install(). */
 		pgd_populate_kernel(addr, pgd, p4d);
 	}
-	return pgd;
+
+	return p4d_offset(pgd, addr);
 }
 
 int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
@@ -407,21 +404,21 @@ int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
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
 
@@ -458,21 +455,18 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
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


