Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAC2606A327
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 09:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyfpuupP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnJNT5t9Fz30DZ;
	Sun, 13 Dec 2026 20:46:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1335"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797155177;
	cv=none; b=adFewKLfWCahUbpgKskxvj0pee+MXJKC0EDYfCk4YGEfCOmdwo1hV1j5qoVKIqpIPhYV/1++qQStedLm7HCnaPBTKo07j0radrwEHwnrOSvwjQfVQK1s1dDqeszN8e6vLtjPuzMhT4gIe8644uXi4a82Oeh6ee+DFYU+zKb+o55VlJOcuhfydp6VyKhQPU9brGcM6hBkdSKhUBn0ID7KxgYSAf1XG2ZdPXgZXN0sXK8KVKpSFgpOny4B4cp652j6JPdPcgYsufNFR56+vI4JjOIwGF5jwKprsB4WARYVqvoStPEneT8AC+FL49i0GDC1RnFWXQbjSHbtQeAndrNMuw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797155177; c=relaxed/relaxed;
	bh=7v0QbBTY8aKDAyVd87XX1D5lPtIYbhLv5EerlbDBkCU=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=jVPgSy+VLYEBNkxTjCHzx6Yg48o+lN+EY6vmYrP8C0fZ3iBILOjINGWPXmUzs2qq/awe0ESysmvWvVt659iyV7CX5wldtMjh3FXUcYGmj543dZE8pvfhkVNCis2qAwBj4L0UUapTmiKg/aOHV2VCGq2QFqhfJcjPiBYTIfs20SxEi9ngOu3bHBjyWSnVpavuZSCnujw3o/CTdayqCNYqUGqOEVsaxEEuePbiDYQEuoG6TOU8v9EcHi5NugB4l/ymQSf5PsPKiIvoCGM9a3UjJg1Xd8iXCE1bGDtBg5yTKVz5WfyqIb2cwH0Uovj9A9vp/3vjaEdIL1pPqDNnDuNEIg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyfpuupP; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyfpuupP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1335.google.com (mail-dy1-x1335.google.com [IPv6:2607:f8b0:4864:20::1335])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnJNS2lShz2yr0
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 20:46:15 +1100 (AEDT)
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-389b2887035so2516470eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 01:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155174; x=1797759974; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7v0QbBTY8aKDAyVd87XX1D5lPtIYbhLv5EerlbDBkCU=;
        b=HyfpuupPZOvtp6anOVOhYFKV8lZnNf6YCgHvwbll5AFt+6kCs3GQMIMoPMYN+EVGov
         CNmMmJQCu2LkVh9G/U4I4YawLHSnP6mrcFgh2Ql9W6npWXg2YNsKLm0o49XLsTXaPxeF
         AswY7t8+pAQmS5L/UJTKgr+511UvqCZTGfj3U4pFYPnQ0Y0RHvWoUayMzFyHwWKyWsq9
         3yi5Y947I+EGoV3tRRMig/hramxHABNoKu7MYRtouub9ziQKRGDA7ejfTDi8OO5Y0S0B
         zhmzFLf91mf3RLbeAVppGkS8HxOwGWbr6H1LlDQd+I2+kX1kjOVuI1dGmRyDEBIaw4eN
         3MQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155174; x=1797759974;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7v0QbBTY8aKDAyVd87XX1D5lPtIYbhLv5EerlbDBkCU=;
        b=dCIoPf/t2BeJ7n5B1QgWG9COA8mShIlnXxn4qJ3O7gdhTq5df1WPSqR54S0bOSHDEc
         XfUfjPXZTVMxANnka/74ue+UKemSc4AAVnYwg+S6QPc6YKX5q5Q3GdQAZ9Q17Cm4hlFo
         LvPRo8vzd2/ugP5N3TgWZDoXdISskJyUsQSAHoFqIaklljHLUruEYcNwvh/onD42cGwb
         sgKKd+PRk+kxNJh28O35IX7ws3VsDcyd9aD0kJx9S/caBRAPpYJBZ39FKK31jJhvnkzQ
         dxXEpxsb7+dKti9qBIS61M6LC7eBSo7YZOTTWmoytPSaTYIDwX0BG4juv6KtQQkBXBEp
         n26Q==
X-Forwarded-Encrypted: i=1; AL+hErFDONBKgCrh3CwBkexzR6ZyKvLnigsPklOysiwdUTqM1f4xhRXWiW5Fs1N7C1ETliEnXu5rVX1aR3sA7AI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9VzrqTAVXYL5KXaMBTVCUGBFe5si9qeHFVAqX+ao8nmK/YsY/b
	oBjaDbWPT7uSzlcYf+BIOjPTRhtWpt4g4be3I66uUxnZVMWH8CM7RvcS
X-Gm-Gg: AZFdTZdOf9t4fjPezW4xRN8/JnMJ2JVJC9/3wy4Y7tmAjYArQpiFncGFthS8jIF6Pyd
	WNU6arpt5rnPUFMnN5pSAgt1L9hnl7emq8J6FrHS+H8Kr2S1Z5q0vARzYY3uZ0T7hmHX8GvE8/Q
	URfDLCtW3df+IjFH/RkY3eM5GRUuw7ilYcOE5bQuvWhnLt0QRXTlEt0VHY1vkma/YweTHxC8RCx
	bekELloCNDO5+iFQNVAooqE5r3FGCQWPQysFMNPg42EC5xKBy1PrGpUcnzlg1j+NAtoDkbHRqoC
	FTiHQda5iZ721CNFSNZ0PAR+w/LofoNHeE3ZWFwdlbsv8NWCGcEswGPr8ziubCZdrHdD/O9pXhv
	suXcFzI4FEJt5Fn8irg7kT8WrlpNfwlt9pUNePxWUxhg28oT843uD/q61lW0BGxY7mEoFWbMjha
	IezzA14X2gJxsa3atRKWfJkuLW6bTO2FE1Nf78/BYJ4so2hR5opsCqEMPHRbB7BDWRXtsG6KiKB
	gSk2jxtG4W+JBcffdBtE6vcbka5UBPhKXFrJTc9CXNK/oQj9iARpbZs0AMAEhMJ1wooF68A/80y
	VAy9jGQ/IuCDsEr94FQ7cCikg+A=
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr4197185eec.21.1797155173575;
        Sun, 13 Dec 2026 01:46:13 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm18322095eec.26.2026.12.13.01.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:46:12 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <qzfluc4f.ritesh.list@gmail.com>
Date: Sun, 13 Dec 2026 13:54:21 +0530
Message-ID: <pkv5twp6.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org> <5wx1v9aj.ritesh.list@gmail.com> <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev> <qzfluc4f.ritesh.list@gmail.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

Ritesh Harjani (IBM) <ritesh.list@gmail.com> writes:

>
> BTW, the only remaining part as I see of this series on powerpc is, to
> find an appropriate backport fix for patch-6 for <=7.3 kernels.
>
> I am working on that backportable fix as we discussed.

Hi Muchun,

If this looks to you - I will share an official patch for the same for
only stable kernels to pick this up. Could you please take a look?



[PATCH 7.3] powerpc/64s/radix: don't optimise vmemmap that is already mapped by a PMD leaf

This is a stable-only fix. The same problem is fixed in upstream by

  commit e8845fa4230f ("powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs")

which cannot be backported because it clears the per-section compound
order and that only exists since the section based vmemmap optimisation
rework in 7.4. This patch gets the same result without that state.

On radix one vmemmap PMD leaf holds the struct pages for 2G of memory
with 64K base pagesize i.e.

vmemmap entry  vmemmap size  struct pages  memory described  sections
-------------  ------------  ------------  ----------------  --------
1 PTE          64 KiB        1024          64 MiB            4
1 PMD leaf     2 MiB         32768         2 GiB             128

This means say for a RAM of size 0-3G, a pmd leaf would cover memory
range for 2G-4G, even though there is nothing yet in the region from
3G-4G. So, when when a 1G aligned device DAX namespace is added in such
a range, the populate step and the later struct page initialisation step
both assume its vmemmap is optimised, because that decision only looks
at the altmap and the compound page size. Populate finds the leaf, skips
it and reports success, so the head/tail layout is never built. The
initialisation step then sets up only the first few struct pages of each
compound page and leaves the rest of the tail struct pages untouched.

With CONFIG_DEBUG_VM those struct pages still hold the poison pattern
and the namespace probe crashes in the pageblock initialisation. For
e.g. this is reproducible even on v7.3 kernels with -m 3G:

[   14.180930][    T1] radix-mmu: Mapped 0x00000000c0000000-0x00000001c0000000 with 2.00 MiB pages
[   14.203965][    T1] BUG: Kernel NULL pointer dereference on read at 0x00001580
[   14.204530][    T1] Faulting instruction address: 0xc00000000069266c
cpu 0x3: Vector: 300 (Data Access) at [c0000000077b6ae0]
    pc: c00000000069266c: __set_pfnblock_flags_mask.constprop.0+0x34/0x180
    lr: c00000000060f44c: pageblock_migratetype_init_range.constprop.0+0xc8/0x128
    sp: c0000000077b6d80
   msr: 8000000002009033
   dar: 1580
 dsisr: 80000
  current = 0xc00000000777cc00
  paca    = 0xc0000000bfffcb00   irqmask: 0x03   irq_happened: 0x09
    pid   = 1, comm = swapper/0
Linux version 7.3.0 (powerpc64le-linux-gnu-gcc (Debian 12.2.0-14) 12.2.0, GNU ld (GNU Binutils for Debian) 2.40) #144 SMP PREEMPT Sun Dec 13 11:41:12 IST 2026
enter ? for help
 pageblock_migratetype_init_range.constprop.0+0xc8/0x128
 pageblock_migratetype_init_range.constprop.0+0xec/0x128 (unreliable)
 memmap_init_zone_device+0x220/0x31c
 memremap_pages+0x434/0x9f4
 devm_memremap_pages+0x3c/0xa4
 dev_dax_probe+0x264/0x3d0
 dax_bus_probe+0xcc/0x13c
<...>

Upstream fixes this by clearing a per-section compound order when a leaf
is reused and the initialization step read this later. Older kernels
have no such per-section state, so the upstream fix cannot be backported
as is.

Since both steps (populate and page initialization) already ask the same
"can this be optimised?" question by calling vmemmap_can_optimize(), so
make that helper take the pfn range and let powerpc answer it from the
page table i.e. if a PMD leaf already maps the vmemmap of the compound
pages in the range, do not optimise.
With that, both steps get the same answer for the same range. Under
a leaf, populate takes the ordinary path and reuses the leaf as for any
other section and for page initialisation, seeing the range as not
optimised, it also initialises every struct page of the compound page.

Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
Cc: stable@vger.kernel.org # 6.6+
Reported-by: Pavithra <pavrampu@linux.ibm.com>
Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

diff --git a/arch/powerpc/include/asm/book3s/64/radix.h b/arch/powerpc/include/asm/book3s/64/radix.h
index da954e779744..669e88bc4f67 100644
--- a/arch/powerpc/include/asm/book3s/64/radix.h
+++ b/arch/powerpc/include/asm/book3s/64/radix.h
@@ -354,7 +354,8 @@ int radix__remove_section_mapping(unsigned long start, unsigned long end);
 
 #ifdef CONFIG_ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 #define vmemmap_can_optimize vmemmap_can_optimize
-bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct dev_pagemap *pgmap);
+bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct dev_pagemap *pgmap,
+			  unsigned long pfn, unsigned long nr_pages);
 #endif
 
 #define vmemmap_populate_compound_pages vmemmap_populate_compound_pages
diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index bea62546a8c7..84d99825cd2d 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -978,13 +978,51 @@ int __meminit radix__vmemmap_create_mapping(unsigned long start,
 }
 
 #ifdef CONFIG_ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
-bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct dev_pagemap *pgmap)
+/*
+ * Without an altmap, radix__vmemmap_populate() backs the vmemmap with PMD
+ * leaves. A leaf holds the struct pages of many sections and stays until the
+ * last of them is removed. Return true if one maps any part of [start, end).
+ */
+static bool vmemmap_has_pmd_leaf(unsigned long start, unsigned long end)
 {
-	if (radix_enabled())
-		return __vmemmap_can_optimize(altmap, pgmap);
+	unsigned long addr, next;
+	p4d_t *p4d;
+	pud_t *pud;
 
+	for (addr = start; addr < end; addr = next) {
+		next = pmd_addr_end(addr, end);
+
+		p4d = p4d_offset(pgd_offset_k(addr), addr);
+		if (p4d_none(READ_ONCE(*p4d)))
+			continue;
+		pud = pud_offset(p4d, addr);
+		if (pud_none(READ_ONCE(*pud)))
+			continue;
+		if (pmd_leaf(READ_ONCE(*pmd_offset(pud, addr))))
+			return true;
+	}
 	return false;
 }
+
+bool vmemmap_can_optimize(struct vmem_altmap *altmap, struct dev_pagemap *pgmap,
+			  unsigned long pfn, unsigned long nr_pages)
+{
+	unsigned long nr, start, end;
+
+	if (!radix_enabled() || !__vmemmap_can_optimize(altmap, pgmap))
+		return false;
+
+	/*
+	 * check whole compoung pages so that populate
+	 * (__populate_section_memmap) and memmap init (compound_nr_pages())
+	 * agrees.
+	 */
+	nr = pgmap_vmemmap_nr(pgmap);
+	start = (unsigned long)pfn_to_page(ALIGN_DOWN(pfn, nr));
+	end = (unsigned long)pfn_to_page(ALIGN(pfn + nr_pages, nr));
+
+	return !vmemmap_has_pmd_leaf(start, end);
+}
 #endif
 
 int __meminit vmemmap_check_pmd(pmd_t *pmdp, int node,
@@ -1341,11 +1379,9 @@ int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
 		if (!pmd)
 			return -ENOMEM;
 
-		if (pmd_leaf(READ_ONCE(*pmd))) {
-			/* existing huge mapping. Skip the range */
-			next = pmd_addr_end(addr, end);
-			continue;
-		}
+		/* vmemmap_can_optimize() refuses a range mapped by a leaf */
+		if (WARN_ON_ONCE(pmd_leaf(READ_ONCE(*pmd))))
+			return -EEXIST;
 		pte = vmemmap_pte_alloc(pmd, node, addr);
 		if (!pte)
 			return -ENOMEM;
diff --git a/include/linux/mm.h b/include/linux/mm.h
index dd09c438fa23..e8ef568cb078 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5216,15 +5216,25 @@ static inline bool __vmemmap_can_optimize(struct vmem_altmap *altmap,
 	return !altmap && (nr_vmemmap_pages > VMEMMAP_RESERVE_NR);
 }
 /*
- * If we don't have an architecture override, use the generic rule
+ * If we don't have an architecture override, use the generic rule. An
+ * architecture can also refuse the optimization for the struct pages of
+ * [pfn, pfn + nr_pages), e.g. when their vmemmap is already mapped.
  */
 #ifndef vmemmap_can_optimize
-#define vmemmap_can_optimize __vmemmap_can_optimize
+static inline bool vmemmap_can_optimize(struct vmem_altmap *altmap,
+					struct dev_pagemap *pgmap,
+					unsigned long pfn,
+					unsigned long nr_pages)
+{
+	return __vmemmap_can_optimize(altmap, pgmap);
+}
 #endif
 
 #else
 static inline bool vmemmap_can_optimize(struct vmem_altmap *altmap,
-					   struct dev_pagemap *pgmap)
+					struct dev_pagemap *pgmap,
+					unsigned long pfn,
+					unsigned long nr_pages)
 {
 	return false;
 }
diff --git a/mm/mm_init.c b/mm/mm_init.c
index 1533aebafb68..5f5f97a39df0 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -1039,7 +1039,7 @@ static inline unsigned long compound_nr_pages(unsigned long pfn,
 	 * See section_activate().
 	 */
 	if (early_section(__pfn_to_section(pfn)) ||
-	    !vmemmap_can_optimize(altmap, pgmap))
+	    !vmemmap_can_optimize(altmap, pgmap, pfn, pgmap_vmemmap_nr(pgmap)))
 		return pgmap_vmemmap_nr(pgmap);
 
 	return VMEMMAP_RESERVE_NR * (PAGE_SIZE / sizeof(struct page));
diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 5a2469fb1838..c234600b4179 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -558,7 +558,7 @@ struct page * __meminit __populate_section_memmap(unsigned long pfn,
 		!IS_ALIGNED(nr_pages, PAGES_PER_SUBSECTION)))
 		return NULL;
 
-	if (vmemmap_can_optimize(altmap, pgmap))
+	if (vmemmap_can_optimize(altmap, pgmap, pfn, nr_pages))
 		r = vmemmap_populate_compound_pages(pfn, start, end, nid, pgmap);
 	else
 		r = vmemmap_populate(start, end, nid, altmap);
@@ -663,7 +663,7 @@ static int __meminit section_nr_vmemmap_pages(unsigned long pfn, unsigned long n
 	VM_WARN_ON_ONCE(!IS_ALIGNED(pfn | nr_pages, PAGES_PER_SUBSECTION));
 	VM_WARN_ON_ONCE(nr_pages > PAGES_PER_SECTION);
 
-	if (!vmemmap_can_optimize(altmap, pgmap))
+	if (!vmemmap_can_optimize(altmap, pgmap, pfn, nr_pages))
 		return DIV_ROUND_UP(nr_pages * sizeof(struct page), PAGE_SIZE);
 
 	if (order < PFN_SECTION_SHIFT) {

