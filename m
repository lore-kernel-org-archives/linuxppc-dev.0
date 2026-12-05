Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF11606A68C
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DahZcfud
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhDLh6Kpcz2xmV;
	Sat, 05 Dec 2026 14:27:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796441228;
	cv=none; b=KXW10gkEup8vtpiH6u1SQxvOqnnZOY47YcjDWb5XIY1Jox/gq24x4omsDS2ZWjb1OySQdFULtM7+Chk/NGWgGi4u/mj8IaHWLHbzlwwpZ7O6bYid75JzcrryY5QnvqoWCe6dmuD/I6Qyk0dxZlEFDvnp7Zz52rnlODAq266mvB/KM1hrTMgBV6mztebSsSvFL0nC8fAHQtI5aBWw7Me8pCL+dN+LsBW83U8Gsa4Fxy6pkbIfbFfNyhu8gyVetEcLqusgAbXM61O4iTGBkwTU8GHNUWq6WaRhS9c4XHbj4HdnUhanOoH/cCiApDtL8NU8rtHNs3/T4hiihp8MxSbyhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796441228; c=relaxed/relaxed;
	bh=sQ0ir2q9q0gE6rq7dMcOeyFsViV9DsHxUQzQXOkyLiA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=AxyA43ef146TYpCsgnA4eRD02RPgibZfGc+Yi+9G8UK5AdSiNExrsyulE/s86JJYE1ZjyGvCREGSh4m2wkNnsPe3P/j56k0p9n+/2zyMzrDfp14QYhtp1paHeIoF4pDSkV0we5iVYkoalg2NnsoFJNlPM7Nivkd9T1qar3CSsr93VqWTwfMNL2H7XwnpNCihV3DUeuiQwpTRORqcQfCdNuUqLcOQP+ysZsWRBB7m/7tYP693RA0+X3ZaaFZ7E8XdNqvxw/Fm9GAR3lchml0Np/tu3YXQfHK0Scl5pp8Ie4Rqi5/r5HJ2vz3h8BsYn54X+Vxzeoycm6etS9UfbuwQ7w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DahZcfud; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DahZcfud;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com [IPv6:2607:f8b0:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhDLh0JLTz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 14:27:08 +1100 (AEDT)
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f11330e550so10010515ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 19:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441226; x=1797046026; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQ0ir2q9q0gE6rq7dMcOeyFsViV9DsHxUQzQXOkyLiA=;
        b=DahZcfud0Pd4cxgSnl/6PgWbsVs8Zg9rfIeU4LiNzl5qcy2gogAeBKDHBfiXhy0Wi9
         MHEuxjLz3KnlzlgWCh/MXmd+7azB2iWajTnpH7soPhAryOJlLZpA1ZhyetazNyYB4qcC
         tyNQkndGbJl86Y/lLupQTHpcTxgKQCLjqPD9X7Nc8N7U4vNiy5d305fxisUiGJIE8TUX
         hOoXA+jucEwA2iB88ZkkOodwoYSyFKXNejOILqHtbCGgxnKHf94l6ZbAH0GhJ6eTQ3CF
         L1Zt/NxqCdbF3LnMdgLE4AfauigIEd2WLV8rn+bDuON9wwi52EQeJI2HXPoJv0nryLVc
         JA1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441226; x=1797046026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQ0ir2q9q0gE6rq7dMcOeyFsViV9DsHxUQzQXOkyLiA=;
        b=shLa0mgdzFSZC/w5XCu1ubiJN+oMDXnlMZCEhp57XJ4ewDb1Wltw29uHMBpGEWFbKU
         D7lEAT6frzHIaCltXfMLR2CsdxF9cP3EXxfv3XCpNzH1CW84VRza6/sRX+Td0JHIp3HC
         svVreNfqFHxbGu9meCzlxDIIMV9fmPgO6LVlj87UCS3bMuU2fagGgFasxm4F1ycR4K2Y
         Dp7hJL3Nglefhp1wF1QEphAT5gBM52+FAExD5xdwph7kXbWueZjrdSmNn3YOcNh09+zX
         kkl+n3tSAWRGMY25aiAmoyNbQXo81uh2JjyPwJ2ZxLjMsmz/pGSo+A+bElJShcZyX0Pr
         1+YA==
X-Forwarded-Encrypted: i=1; AL+hErGxNh3Z4I0IC9PBNSP76g89g+WJpim/n7vDWuKrY31wmsXxbm2ApsaslSkxf5qKtHM8XxroP7aeXO36JNI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHfq0gUDf6lb9e0x++OKIr0Xmej/BzO3FbUchAxofsfICjJN1qH
	eqo0H6niWhefL/syX6AIlSbQOYjs2/XTTUM9xDKpZJXeB93Yzu5BGlaJmmUcu4JAxXA=
X-Gm-Gg: AZFdTZe+6tWZkowTr3E/JVvaRBy7XO8ljocU8q+c9vrS+teNn0GcNgXwaDcX7xQ4goU
	rcDbXv71H5Q5tR+lnMFZFSlwpGJrgYonO1B5wCZLimNbW6b9iwPpF+f0PtcaXY9ZF02ObInO7Rd
	E2UQGsdM+fgVXY2qbYpeuxcV0qu13QTvmRsoxdyEO1ah0yJp8oqV+CWuSIYAs5uIVHoWqo3ZZkf
	MuQffvWOmBJDeIRBPsjj7hb4bfFTMzVBAo9CIxiJcK3MHjbBJAmXW2GqF/pPLXAGKAXalSL4zTT
	rDroy48RZExXEXH5l1843UNxTsM+EPVv7XrTQhPHX7io707A4vSvtpjLuBclnjuMjzyhiIMgpQz
	UOyOOWFuqmh0ou6EzZ3Ubq+T6i1s7KG52g7e9ZrHwP71P7zj6gnheMtMtKYbHgvfC/BZW5JRbHL
	3BsNtzPZu0l9dpANtx22YrIG5GIZF3gTtKNquJiIXPpG2+L8vucpakC0hibC/eeH8VogxNb+PYz
	ilk6riwW4hGAACjS8yUjhc1t+Z5j4T5KJftf4WMuOS3I0sd+mnxZEdkxBC8aJFwdkO0JjTuFr34
	7QBCywVXD0esDod+W3V7lQ5Mq9An/Qjcg+NoC8wkhWGzK508jfYqZlk=
X-Received: by 2002:a17:90b:1c12:b0:3b5:b11d:c9fe with SMTP id 98e67ed59e1d1-3b5e06f9b01mr3488261a91.65.1796441225622;
        Fri, 04 Dec 2026 19:27:05 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:05 -0800 (PST)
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
Subject: [PATCH v2 3/7] mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
Date: Sat,  5 Dec 2026 11:26:23 +0800
Message-ID: <20261205032627.4745-4-songmuchun@bytedance.com>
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

Generic vmemmap population rejects existing PTEs in optimized tail
ranges, even when they already map the expected shared tail page.
On PowerPC with 64 KiB pages, multiple sparsemem sections can share
one vmemmap PTE, so successive section population may encounter an
existing shared tail mapping.

Allow an existing optimized PTE to be reused only when it maps the
expected shared tail page, without acquiring another reference.
This is needed before PowerPC radix can switch to the generic HVO
vmemmap population path.

Factor this handling into a separate helper to ease a later move of
the generic vmemmap optimization code into a dedicated source file.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Tested-by: Chris Down <chris@chrisdown.name>
---
v2:
- Warn once when an existing PTE maps a page other than the expected
  shared tail page (suggested by Chris Down)
- Collect Reviewed-by from Chris Down and Lance Yang
- Collect Tested-by from Chris Down
---
 mm/sparse-vmemmap.c | 48 +++++++++++++++++++++++++--------------------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index a82e88a22757..9bcde4f69523 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -235,15 +235,14 @@ void __meminit section_vmemmap_optimization_disable(unsigned long start,
 }
 #endif
 
-static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
-		struct vmem_altmap *altmap)
+static int __meminit vmemmap_optimizable_pte_populate(pte_t *pte,
+		unsigned long addr, int node)
 {
+	const unsigned long pfn = page_to_pfn((struct page *)addr);
+	const unsigned int order = pfn_to_section_compound_order(pfn);
+	pte_t entry = ptep_get(pte);
 	struct zone *zone;
 	struct page *page;
-	const unsigned int order = pfn_to_section_compound_order(pfn);
-
-	if (!vmemmap_optimizable_pfn(pfn, order))
-		return vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
 
 	/*
 	 * Before slab is available, vmemmap optimization is used for early
@@ -257,7 +256,10 @@ static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
 	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
 	page = vmemmap_shared_tail_page(order, zone);
 	if (!page)
-		return NULL;
+		return -ENOMEM;
+
+	if (!pte_none(entry))
+		return WARN_ON_ONCE(pte_page(entry) != page) ? -EOPNOTSUPP : 0;
 
 	/*
 	 * During early vmemmap population, the shared tail vmemmap backing
@@ -277,31 +279,35 @@ static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
 	 * vmemmap if another reference cannot be acquired.
 	 */
 	if (slab_is_available() && !try_get_page(page))
-		return NULL;
+		return -EOVERFLOW;
+
+	/* Map the shared tail page as read-only to catch illegal writes. */
+	entry = pfn_pte(page_to_pfn(page), PAGE_KERNEL_RO);
+	set_pte_at(&init_mm, addr, pte, entry);
 
-	return page_address(page);
+	return 0;
 }
 
 static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 		int node, struct vmem_altmap *altmap)
 {
-	unsigned long pfn = page_to_pfn((struct page *)addr);
+	const unsigned long pfn = page_to_pfn((struct page *)addr);
 	const unsigned int order = pfn_to_section_compound_order(pfn);
+	pte_t entry;
+	void *vaddr;
 
-	if (pte_none(ptep_get(pte))) {
-		pte_t entry;
-		void *p = vmemmap_alloc_pte(pfn, node, altmap);
+	if (vmemmap_optimizable_pfn(pfn, order))
+		return vmemmap_optimizable_pte_populate(pte, addr, node);
 
-		if (!p)
-			return -ENOMEM;
+	if (!pte_none(ptep_get(pte)))
+		return 0;
 
-		entry = pfn_pte(PHYS_PFN(__pa(p)), PAGE_KERNEL);
-		/* Map the shared tail page as read-only to catch illegal writes. */
-		if (vmemmap_optimizable_pfn(pfn, order))
-			entry = pte_wrprotect(entry);
-		set_pte_at(&init_mm, addr, pte, entry);
-	} else if (WARN_ON_ONCE(vmemmap_optimizable_pfn(pfn, order)))
+	vaddr = vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
+	if (!vaddr)
 		return -ENOMEM;
+	entry = pfn_pte(PHYS_PFN(__pa(vaddr)), PAGE_KERNEL);
+	set_pte_at(&init_mm, addr, pte, entry);
+
 	return 0;
 }
 
-- 
2.54.0


