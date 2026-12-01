Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7279B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PIq22KS7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdzt45Tqfz3ccL;
	Tue, 01 Dec 2026 22:58:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::635"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796126284;
	cv=none; b=nPcK3kxFABXqLehy9QlWxv3tp2bkmKttVIJJ4XzCLqBWqHHxsHqhgqZh/rZmuDHaQHRrgLDi0ZJlQ702Zvti107ELwIAbLMcau0x8nRePN67IKPcVRdpLaNl8ypY8Y506QPXBmu2boSdyhYWhzgU3CXnLFsWoREWd4Xc+jfgrgh7ai1RFVChOw2TOmIetZvKtp83QVsbpleCFSEb8zh4jEVZXNenmQ98VjBIrmdVbgGdUPSGOz99I/Y1ObkNfqdP06g97AuW5JVgN0yvmaTsGfv3zTfOEMc7Xd0Hb93E4nZwRT8G6eD9XVByhvk3CPiNB8028TZWEl5cXvjCcOVPqA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796126284; c=relaxed/relaxed;
	bh=DJ1dVGAQU4uBRla9cOTXWCKGURUGc6yjdCv7Z+hKr1Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=AD/zfKlfH18eQJh4VAltgGjv5OGsGID5ILCez+5ik8GDNqP1rsk3EPuAYSe7DLsWpsazgOZkw3peycQYmjVbgVZuRMEYB2CgSHwuLX3RgxQlGLXEUbdsvbc1ItJcIo5MioBBQx6cDrXINiWB8ujfS2NkAGp4p+2t2mRj1dvUJ1wXXNBTizQuXeWRZn0saRDUQU0h7HDkVo5HcHGyR8xFPev4H/YoIgTe2PedF5Bg/1rKX9s3woBF+2Qa6Z1MgGK4rx7/N6lqJygAeZ/QoSNC77MnaFqq/xuoVfI4GlCUoIQhznOX/QLHn8+kA6+vQuzFdFba0DFULvx5amIgGNlGlg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PIq22KS7; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PIq22KS7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com [IPv6:2607:f8b0:4864:20::635])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdzt40B3Zz3cWy
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:58:03 +1100 (AEDT)
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f045b921caso66584085ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126282; x=1796731082; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DJ1dVGAQU4uBRla9cOTXWCKGURUGc6yjdCv7Z+hKr1Q=;
        b=PIq22KS76+x5UWpB2I9XfiXzi2PwKRHwxz4Hvz8Tr7YUTu2dHFKFnF9gsQrj34dGft
         sAUJQSteM34PvoRQ0dm3APx5AGM35pHoXbjsE5nihksbo6VKCrQjtU0qh50zreer8XrS
         xmSfzE2Mwjtb01T/hU1Q8EnsEY2i53+B9rUTV6/rbxQLdY7BSC/xMooVjg+lTFwIpBIe
         2Vt0QE498ayWg2iT7fH6oOy74BfdACJRyYOpCCo03mqGSWWfytclA0pfkPgOfuzhmU13
         AEgB5Sb9cW1/IWcCPSnOWpMZQQD51+yzpvZgWH9nlUATIiF7qXPgjzHmELUijKbSBPAM
         yg9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126282; x=1796731082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DJ1dVGAQU4uBRla9cOTXWCKGURUGc6yjdCv7Z+hKr1Q=;
        b=oytd+epuwCIipAa+fjpK0MEloLdtYTq6II/WcYoF71pHTmKDHlnvwcAovYiXQUKA8n
         tRiT6UZmneK48W1KmMhlcQixBUtc38BVwO4aQSuIiVceqzwi97S0xoCyaR1xoLzdQ2gM
         XdENj2WLMyV+7tLEP0O74ANZe5YwwHLgScBpMfY/N8hK7GHZBkLUHtOG7h2F+MohlF78
         Y3PdWerdtIUTeKROKhnTapmRChiPL5kxiP/mBtmouW6ijOKkBDEnN9jK6ULBRVcred1K
         WktBKBQMX484itjMvDdWXFH6N6Rd8KikiFES9gJVme50BfiCUEZ85euQ8TFAzctM2R5u
         8Nrg==
X-Forwarded-Encrypted: i=1; AL+hErF3En7c0+rOMujZAa48Ex0N09HXQ9HG3BuncI7m028E43taZ5zeQkZj4jHXuHYOwm67kSxHbe+0nJjZrc0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z93G3ZjnQyttyoqqmh1X6Bp9Vk36jMyKbCBUrSQgboV8p5g8q/6
	rOnTJnKVhHsxk+2uGRusJgMIsONXpeLcJS0Te2TXf/t5xblMIKp8mnkRqWf/q9PIvI4=
X-Gm-Gg: AZFdTZc5SAVA6v+XPBN7zdxpQM5aktLFm6+4fQTZEk/yz6/5HGhltqTAmCrLSmNvIGC
	PxIfFFuDZV+Gpi7/zNtOSHB2REyK4dZ1G0UlliTQxInWKrpPKhsaNCTNdcxO8Pj0Pytn0tDcq1c
	eYVetZTIppR8glJgW77FjAH3Ht4fVbMuL0mpSPQizdIYajPxZ0A9xjlr68sgzIcVFwOJ3IOKhXI
	ip3u8hEW3VxQBpwvOfbbVzCx9TaO/vN1I/dF2zK6SuoklvNUvkLVFksEE57gbYcSTBXXag4MfQB
	U7aE96xF5OK5loGTmkSUwdutPoVC3XMpUOPcGpHePrITxPYfAT5mX39THwuA5xJnNZIQRX5RCPY
	4+rXKBPnFAoHf0CS+TJzVPw8bqdOTENpki7rOMgzfLxE12IOD6QQDrdnSF5IHa2nFvIDOgkphjm
	buQsOMmR7Bw7YRISkBw/r6jBgz4HpBnaP8mscoOsrXECCTkQDmG9kVv9RmT1lKxGgYXu11cDUoF
	o4kiufCcmEf3brZMVqZipC08xQMUtYryAD9/ingJoEQ7fny45oaT0P3RnOVcrFgs7AAOoN6CsJm
	x3yBpRUFIKJWU7c1R3eJJ03BDNY0O0pZWBGIdQ1P8inhHNMR45A=
X-Received: by 2002:a17:902:e80b:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f03f181759mr404851605ad.34.1796126281658;
        Tue, 01 Dec 2026 03:58:01 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:01 -0800 (PST)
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
Subject: [PATCH 3/7] mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
Date: Tue,  1 Dec 2026 19:56:47 +0800
Message-ID: <20261201115651.3400202-4-songmuchun@bytedance.com>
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
---
 mm/sparse-vmemmap.c | 48 +++++++++++++++++++++++++--------------------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 4ac4c09b1bf8..6ec0cac8eab6 100644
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
+		return pte_page(entry) == page ? 0 : -EOPNOTSUPP;
 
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


