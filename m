Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30649606A329
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VFmBSW2r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdztR1Lr0z3cjX;
	Tue, 01 Dec 2026 22:58:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796126303;
	cv=none; b=MdJKxKG4YrzAQzZ34+r7oMRqe5TX1w1vEObI6IZGKlcwBXzXKdt8rV/Q/gmarA4/BI+p9tMTAyAyomuUjb03XgvOTunsP0C93XpVTyJobXhrR89yomorH1qmqMiqle7+wJj58T5t01hxNhZdojaadnq7WY0a14wHVx4foXsiKPhju3YpXdTrVAZ2ApUItNV7H287P9DPW7tXXftd8lR+IrZ8Lw7uflDmiN3vjY9i5ZLWOu06Bi2w3bylcwc0CZNJISK5yakjmVXi7Wp/q/5aO15MjsYo/MO595NVTvXo0a1qHmyPuH9Crdxy8Nv5FdTdgLZahYxUpVVCQPVwUnvs8w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796126303; c=relaxed/relaxed;
	bh=fxIaVZL+Fqup1SdIyevr6adPgJZjhLdLD3+s+q3bqrg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mCCpHVQHK/jdj6FHHuX2hA99bngeai9Blj6kLfizEkc8q2gung37qc8+3OHrX5A3DyanqAP9j50gWcQqw+BXqjR6n2zKNawsMgoBj6VMPh0Tyi9u+S7oc/j7xEh0xbaMTfD48wH8WH5X9J+0zOGZ2tsOCXO1Ht1c5TAZBRnKyBveFqY/ja5iOiKt2vIHUMxnj7qjtb7hoA2YTtt8N6JCdzykWNMP+WyPgFpt2+X9GZGKvwpOyfiea1oOntscoORjh3/kFrnzNsrF7eheCSWlgU4ba3KPAooo/EDWEDp2Ph73Ik/rUGGElIbIKm2IsyPaRNjWp+/jsxcWzARkmT1Crg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VFmBSW2r; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VFmBSW2r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com [IPv6:2607:f8b0:4864:20::62a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdztQ3K8Wz3cZV
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:58:22 +1100 (AEDT)
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f0481b35c9so67947415ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126300; x=1796731100; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fxIaVZL+Fqup1SdIyevr6adPgJZjhLdLD3+s+q3bqrg=;
        b=VFmBSW2rXizf6Gy8TN54IEqRydjY6Lvy/tNxVdfZHH1yGU2xA0yArT4iv2aciS1L3F
         jkUEG1eZBjTvt6Mp77sf35lDUtT3vRBuA34SgkyTfoFe5HTfnNZcukGEKQZUUBP1KxQJ
         OU0vfRenuR/zdmwA8Ywoj6RuPjODNi4kk8FRo0t+arHx3BlDHiBu9V5hWnj0sgoXcvEf
         5jH39fFNdc4J68/qeQYMs2XWGXbgoLQTZ4QzqB3elT49sLcpAakGKKTLIMEb4ZwODmIh
         HW12Dk59mIyKr44UWm+sB3uVsg/HqwRuiyg/dau2eLpATXtM6ZHqi53xXfFTi7qeavTR
         WrAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126300; x=1796731100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fxIaVZL+Fqup1SdIyevr6adPgJZjhLdLD3+s+q3bqrg=;
        b=MIu00YKym4zo6C5tH/X3PrAEHpujP9yTIf/KQwGxjgIC1uxDbTavLa2cnol+xyQcYf
         i1GQ64PRAZL1qXIZgJiIvQtYwXLB74F28HJDE5vMmwBo82RWp06BX88NuD6g6g+rerog
         SAOsgioq+NsEtbFRxI3h91FhSYcSBPi2GYvOkuSX1nztryKLUC9t1Lv8Q4xWVP037nwS
         BMHtl0c+YX9YfyeOug8kphCCZGKvl6vgTB9whGfodGjIO/eZoun55qB/DOUI6P0ckW1o
         BjPOyBTh3o8Y5RIr4P66Q5c/4ouJbDDvPj7LdBOla/D5UoFqf5KjILiMQXY5+87m+cpq
         zcbw==
X-Forwarded-Encrypted: i=1; AL+hErGBxYeOiC/ewGYeKNZo2syzdaKN2U1Pn/qgHjsj+LdTYzb1q8Oc/wRFo7Un+sdPuMcwQWiS6a5Rm9dODPM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+RssKQN6eNUmcuQ25DyR1wS2NnAtPHJuZBfqyq+Ns64kx1rQcG
	+IiSTS9h056THpUlqrQqYiXhILpIbwyr2OSSuoVXzIEyymWrFnNyT65ClJoUyb3FpYM=
X-Gm-Gg: AZFdTZdX7Be4EbSDS2rANAf1hOFgGpxrMGJpiI0JbkxRlUn9DYqXdWZM8SLFI8IxP6A
	vGaT8wtu5tw0QITjiDFen1ZutPG0aKh5QiAE3LjDc7MQ8n3UYy91ItUGR4SD/G0Fwb5+69C6FNx
	Mtnr66d76fbGjTzXiDRcPtny8jn3loWjxMEoKkiqcZESaPIQ6TrdtLmdkauEvDv6HJQVsKE5xD6
	ksK8me6p52OdPfsHTPBWt6GvXr0iBlWwb4SglLNB3KYQXY3uODGmFAXKV8VXu2BSQjXlo948hOf
	FNLLXJqM8nc4y202NElMcfv/Y5saS7JDnGitoHwIm4d05LAIqgAGxj/7zY1h7BvwnAQc27v2sX5
	x9IGdEYb63Crkeq3nrWwfRPDPll3eE6PEQCYFURTyIL7du4aJncBFe5uqVqJ8Zj85C/wDBAGpsL
	rB4ODt8BfBjxOs13WZWYrYMYRw5bxfthh5L9rZ5QCuP8x4/R/BF5F/JPKFxSeLQ/RHbOQKSegS3
	1SiHRevffu7NBmakAvpI1p066NuWAl1YfrmfPROdpZlW3T3UPTKtCw9YyfDCOhKZyS8C0eZD2PU
	LdCBJ0JZKarGSL3BhjtkwGzTJtBFnphXWAfIpH48PAjMzVclM40=
X-Received: by 2002:a17:902:e847:b0:2ed:294c:2b9c with SMTP id d9443c01a7336-2f03f242559mr319240475ad.51.1796126300202;
        Tue, 01 Dec 2026 03:58:20 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:19 -0800 (PST)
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
Subject: [PATCH 7/7] powerpc/mm: reuse generic HVO vmemmap population
Date: Tue,  1 Dec 2026 19:56:51 +0800
Message-ID: <20261201115651.3400202-8-songmuchun@bytedance.com>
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

PowerPC radix has a PMD-sized vmemmap mapping that can cover more than
one sparsemem section, so its HVO populate path handled preexisting
ordinary PMD mappings while populating an HVO-capable range.

Now that the generic sparse-vmemmap helper supports that case, switch the
PowerPC HVO path to vmemmap_populate_hugepages() and remove the duplicate
local page-table walk.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 150 +++--------------------
 1 file changed, 16 insertions(+), 134 deletions(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 6558fc74483f..4dc1e0940e7b 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -980,8 +980,7 @@ int __meminit radix__vmemmap_create_mapping(unsigned long start,
 
 static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long addr,
 						     int node,
-						     struct vmem_altmap *altmap,
-						     struct page *reuse)
+						     struct vmem_altmap *altmap)
 {
 	pte_t *pte = pte_offset_kernel(pmdp, addr);
 
@@ -989,44 +988,22 @@ static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long
 		pte_t entry;
 		void *p;
 
-		if (!reuse) {
-			/*
-			 * make sure we don't create altmap mappings
-			 * covering things outside the device.
-			 */
-			if (altmap && altmap_cross_boundary(altmap, addr, PAGE_SIZE))
-				altmap = NULL;
-
-			p = vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
-			if (!p && altmap)
-				p = vmemmap_alloc_block_buf(PAGE_SIZE, node, NULL);
-			if (!p)
-				return NULL;
-			pr_debug("PAGE_SIZE vmemmap mapping\n");
-		} else {
-			/*
-			 * When a PTE/PMD entry is freed from the init_mm
-			 * there's a free_pages() call to this page allocated
-			 * above. Thus this try_get_page() is paired with the
-			 * put_page_testzero() on the freeing path.
-			 * This can only called by certain ZONE_DEVICE path,
-			 * and through vmemmap_populate_compound_pages() when
-			 * slab is available.
-			 *
-			 * Use try_get_page() to prevent the shared page refcount
-			 * from overflowing.
-			 */
-			if (!try_get_page(reuse))
-				return NULL;
-			p = page_to_virt(reuse);
-			pr_debug("Tail page reuse vmemmap mapping\n");
-		}
+		/*
+		 * make sure we don't create altmap mappings
+		 * covering things outside the device.
+		 */
+		if (altmap && altmap_cross_boundary(altmap, addr, PAGE_SIZE))
+			altmap = NULL;
+
+		p = vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
+		if (!p && altmap)
+			p = vmemmap_alloc_block_buf(PAGE_SIZE, node, NULL);
+		if (!p)
+			return NULL;
+		pr_debug("PAGE_SIZE vmemmap mapping\n");
 
 		VM_BUG_ON(!PAGE_ALIGNED(addr));
 		entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
-		/* Map the shared tail page as read-only to catch illegal writes. */
-		if (reuse)
-			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
 	}
 	return pte;
@@ -1081,10 +1058,6 @@ static inline pte_t *vmemmap_pte_alloc(pmd_t *pmdp, int node,
 	return pte_offset_kernel(pmdp, address);
 }
 
-static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
-						     unsigned long start,
-						     unsigned long end, int node);
-
 int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, int node,
 				      struct vmem_altmap *altmap)
 {
@@ -1098,7 +1071,7 @@ int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, in
 	unsigned long pfn = page_to_pfn((struct page *)start);
 
 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
-		return vmemmap_populate_compound_pages(pfn, start, end, node);
+		return vmemmap_populate_hugepages(start, end, node, NULL);
 	/*
 	 * If altmap is present, Make sure we align the start vmemmap addr
 	 * to PAGE_SIZE so that we calculate the correct start_pfn in
@@ -1184,7 +1157,7 @@ int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, in
 		if (!pte)
 			return -ENOMEM;
 
-		pte = radix__vmemmap_pte_populate(pmd, addr, node, altmap, NULL);
+		pte = radix__vmemmap_pte_populate(pmd, addr, node, altmap);
 		if (!pte)
 			return -ENOMEM;
 
@@ -1194,97 +1167,6 @@ int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, in
 	return 0;
 }
 
-static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
-						     unsigned long start,
-						     unsigned long end, int node)
-{
-	/*
-	 * we want to map things as base page size mapping so that
-	 * we can save space in vmemmap. We could have huge mapping
-	 * covering out both edges.
-	 */
-	unsigned long addr;
-	unsigned long next;
-	pgd_t *pgd;
-	p4d_t *p4d;
-	pud_t *pud;
-	pmd_t *pmd;
-	pte_t *pte;
-	struct page *tail_page;
-	unsigned int order = pfn_to_section_compound_order(start_pfn);
-
-	tail_page = vmemmap_shared_tail_page(order, device_zone(node));
-	if (!tail_page)
-		return -ENOMEM;
-
-	for (addr = start; addr < end; addr = next) {
-
-		pgd = pgd_offset_k(addr);
-		p4d = p4d_offset(pgd, addr);
-		pud = vmemmap_pud_alloc(p4d, node, addr);
-		if (!pud)
-			return -ENOMEM;
-		pmd = vmemmap_pmd_alloc(pud, node, addr);
-		if (!pmd)
-			return -ENOMEM;
-
-		if (pmd_leaf(READ_ONCE(*pmd))) {
-			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
-			struct mem_section *ms = __pfn_to_section(addr_pfn);
-
-			/*
-			 * Existing PMD mappings can cover the edges of a valid
-			 * HVO populate range. They are ordinary vmemmap mappings,
-			 * so the current section must not be treated as HVO-backed
-			 * when its struct pages are initialized later.
-			 */
-			section_set_compound_order(ms, 0);
-			next = pmd_addr_end(addr, end);
-			continue;
-		}
-		pte = vmemmap_pte_alloc(pmd, node, addr);
-		if (!pte)
-			return -ENOMEM;
-		if (!pte_none(*pte)) {
-			/*
-			 * This could be because we already have a compound
-			 * page whose retained vmemmap page was mapped and
-			 * this request fall in those pages.
-			 */
-			next = addr + PAGE_SIZE;
-			continue;
-		} else {
-			unsigned long nr_pages = 1UL << order;
-			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
-			unsigned long pfn_offset = addr_pfn - ALIGN_DOWN(addr_pfn, nr_pages);
-
-			/*
-			 * if the address is aligned to huge page size it is the
-			 * head mapping.
-			 */
-			if (pfn_offset == 0) {
-				/* Populate the head page vmemmap page */
-				pte = radix__vmemmap_pte_populate(pmd, addr, node, NULL, NULL);
-				if (!pte)
-					return -ENOMEM;
-				vmemmap_verify(pte, node, addr, addr + PAGE_SIZE);
-
-				next = addr + PAGE_SIZE;
-				continue;
-			}
-
-			pte = radix__vmemmap_pte_populate(pmd, addr, node, NULL, tail_page);
-			if (!pte)
-				return -ENOMEM;
-			vmemmap_verify(pte, node, addr, addr + PAGE_SIZE);
-
-			next = addr + PAGE_SIZE;
-			continue;
-		}
-	}
-	return 0;
-}
-
 
 #ifdef CONFIG_MEMORY_HOTPLUG
 void __meminit radix__vmemmap_remove_mapping(unsigned long start, unsigned long page_size)
-- 
2.54.0


