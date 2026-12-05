Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F9F606A335
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CK3a8IU0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhDM817gbz2yR1;
	Sat, 05 Dec 2026 14:27:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::530"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796441252;
	cv=none; b=UHzQYRzH2WcuByzzMC7B8aUsu8UPJ4aKXYjVlaQzzjeNfs6gDrGyyPS9xSQqGflDeKlNfXT2fzcg/xS4ZGtPTL8KzCMZQYgGl5QxAGVEHqAi69WGU5BKfKDzVdWjjiJPX5Lm3pPGIe4R6UgmLX9m3PWOYPU+X7stO99/2GKxEuS2dNpFsGSztmROj2hlQ4x9HEcgWWAd2kxs74lE+BTeGR0YaOnHaJu2lHKhZ5wztf1yfbWdqmmsnG+ckL8DxmP+Sm4xvyvWhItSzPp90lJY20N9wXnF/08C4fC4pCdwDIt9g/6VjSFInJdKLLIJXuWhT5fX+0zm5DhdoVYe+dyEBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796441252; c=relaxed/relaxed;
	bh=+E2DxdVIQeN8DgKWszkq0vzkMLyMEV/Qln2moLPgZA8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WEusUTuFAhIvIcatwzPyYnMz8p5/sfkVYiz/03/dLRwTIHsvboSweToGXF8Sp6mwWGPFlUeEj6KRgrV/SHnmAvDdi9UfxXsY4qjOcAWi5+ulsFLsGVXFfTi2V+/g8qJXS74R74QSSZ3N6xaM7IDXLElNDhIVljkFjoXRu5NoTpr6Ihrb3q1+AjrCVCgkimcs8KPp8wlOBNOaPIDmgvzvIW3lfREHUcpR+3KNi2G1iZyV0lRj7caviE5DXgR9nR0fXwQ1DEb6+fO18ryoEoaR9x624UA6BlntdGRGB5p6PiG5oOlS4X8pcO+X2wi7FzTOLkH5bbC3BIed5VJQM3nMsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CK3a8IU0; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CK3a8IU0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x530.google.com (mail-pg1-x530.google.com [IPv6:2607:f8b0:4864:20::530])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhDM66x3dz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 14:27:30 +1100 (AEDT)
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-cde827b7b95so739564a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 19:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441249; x=1797046049; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+E2DxdVIQeN8DgKWszkq0vzkMLyMEV/Qln2moLPgZA8=;
        b=CK3a8IU0qg3jmyMrZO21LIYfV8PXqMNQeI8A4oGfsKuA7LvpvB1ppYGKnxNZouRDkJ
         zs7Iw2oLblGIh2XRZ/9Tr2dmUswCfksBCtyFMb2byw6Jmo1MmHKA0jvqveZnoWgTzMUz
         ylaDjiMpZstU9XYyGMasZhcWtae1UhpXScJJs1cnFzSCZ/eJ+1Ki7i9++UI4DNSVr2Pg
         G9AvQTYDqaoYiZjasBmAxVz7gRGS+sevb/gsNShZhC61LRgu1DqPlZu2jUZrEFM+3Hvu
         hIheVUhz9CusTmsUCh7ogtYDJZxti+FtvzKsr6zUYyEiBMQERnojYwDG/ZFLjf1zX4KQ
         sysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441249; x=1797046049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+E2DxdVIQeN8DgKWszkq0vzkMLyMEV/Qln2moLPgZA8=;
        b=kPlIo/Fcb1pIOab4aIa6W/mHlyVHuJrChD25JYO+wzlCj3B0A8yvZfCmdvFGKgEZ99
         3+YwmyLlpll6QAxcujQ3fYEq7ttHgpxTyGIXJejw85yZeDaYJPVI+p52LXfjwt0UFj1f
         zsfRRaNHaHbW3jxG+UWBKinV7snEPMWVlbllPog+dIECochqkNCChJt5S+8f5WHbm8fO
         hG+EkPEhhtF/c3+pMi0VwDqhfK+uH3f2lkRFgBDf9miIMysPQKBg9uXPx9/syCAZCFhc
         mQj2JmZM4H2HZOJMq3XVTVhHYwBGpekdtQ+xassIh3Ghkbrm2EYVqbuNHi2FmEIJdz6p
         6z1g==
X-Forwarded-Encrypted: i=1; AL+hErGrlcaNhAgvKC9VHO0uQ73ylDohS2/dCpVqwCi4xw2lh0b2ta0350txeWGE3t3x4mPRTJqXUDqFDAnJ11E=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFPHgiw5Bp4XPQq483NHJ4a/EtEsgRQPGz9HhonpeGKQ741LNlv
	62unI1nRDbal/dzFJYgzF36l0BRjeV4k8lkV/mzrr5gGEYq+CNrUlrUNblysBVigBvg=
X-Gm-Gg: AZFdTZfzQSDmvkx66x7MIrJ9AwRWMfL3riog6CLRtYdL4wX1fbkjWzLDqoPGkYa/GLf
	lIDz9KmXMjCAHuMrtyp27HGjXbzJTDT/7ScvJbaXosLSnTWOQQ7JIVh2bNop3VrejWrEX0yMMVY
	VG05TOIYeJtE15pSPOjZFI0XEKGE6iNWCF8GECG4dPTZLnaaTKvG5J6OEhGEn2LmSrsDg259qa8
	uWBPRkp/G9nxBgxDlq6MKVhbudQkgtoNMRNnNR9q+SiaqzbLI5n/Vlevm5/6VLa/oed9CzizP7T
	VyGq1oRXgQLU6yd/6aFBn0E37EhcMTAHgCYHn/VzHgO6Glk4ctUD0FpMie1hyV466/6Juu0BbA/
	Zg3HqTXd4DfDTk5RycLA0HOJSgiXssrUxTCm1VxCaCqv2Nexs6BaNmQd5/vgdzy02bDVLISnHaE
	2jm/2viryBFzbDOcV2EDflsdK4V5dCk2iAzobQAI2BW0FP1P0pi4QuuVA1QkZDB/dV86GR5N3td
	gMPMo14YVAFWWg18KhwQ7P2KN5RAEkpjFQfeJcCj2TvZoCyvs1+H87C3aR1FtNnNPRaIiReQHHC
	yVt1GtN9mhr/zar/Nlt7DbNzFbZlmAtEvo/V/iRVYbMEnPR2ezPI6TY=
X-Received: by 2002:a17:90b:3811:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b5e069986cmr2944659a91.52.1796441248598;
        Fri, 04 Dec 2026 19:27:28 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:28 -0800 (PST)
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
Subject: [PATCH v2 7/7] powerpc/mm: reuse generic HVO vmemmap population
Date: Sat,  5 Dec 2026 11:26:27 +0800
Message-ID: <20261205032627.4745-8-songmuchun@bytedance.com>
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

PowerPC radix has a PMD-sized vmemmap mapping that can cover more than
one sparsemem section, so its HVO populate path handled preexisting
ordinary PMD mappings while populating an HVO-capable range.

Now that the generic sparse-vmemmap helper supports that case, switch the
PowerPC HVO path to vmemmap_populate_hugepages() and remove the duplicate
local page-table walk.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
---
v2:
- Collect Reviewed-by from Chris Down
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


