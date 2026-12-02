Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB22606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 13:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n4hwYyr8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jff05261mz2yDD;
	Thu, 03 Dec 2026 00:35:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::ad"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796218533;
	cv=none; b=Kaoui9pop4Zsz+aIp7qZ039ny447eACM7JI1a4Yhyw800/Pnz/hulTYtEKae4RpaL41ye1Fl1CXYkALOLUyUHcrLfqH/KGrbXrTNt+ppCJPy4OhmymS8rsrDFk0YGGia2fciXGX082+KkF3GM+80pliGr3UjmOkur18+tH3th8/PuIcnMc9nHTxz++YoXcJ5nJAuW4Equ6LbJ2dQMsi+/oICK3Pyh8mg9YMBvQDH0wcxnwfYwKTHi9snJx/M2ZJDhxaCYfnQQPN7xLbtGadV5yv0LQaQWitFM1HFT23cE0IDcKPYUXloLWwVsG/VPXoqEEK7FREGo6Hzvm5x+tCBLg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796218533; c=relaxed/relaxed;
	bh=b0RKuY2jDrhHeyGAQx2IW3L84IhVR+djTXfLGAmjoH4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=DQhN0JA6oLQOWhz6dr8jInYmejyORnyq9LodWaMXvdXr1a+t+9s81Wvm7LVYHhbdhjexzLiZGGtGDZ7XZdVscPJO2J1CF+JRzbHbyypru03qZ9n/mTUUqRdPOAOB+7sS2VhSTIPi12SnN4d2fBz4aVbc6HC/xNwBur+7kN33g3AXqANuX2WOIhmnlJR1AKjHcHNUvRaNt/wnkVNDNEbC17UzbrbFHd5/nuqsjD/KRMzG7hKT+iEiXdUc8uErXx3W1lSQW+vcB3WF9wzIhtGP9DKeLS7Rq4O4e/TZajNcJaVAD7PTW3A0MIRDg5qpyh6TCTu7uH0Bgv2BVPfgGPstvw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n4hwYyr8; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::ad; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n4hwYyr8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::ad; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-173.mta0.migadu.com [IPv6:2001:41d0:1004:224b::ad])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jff0207Bnz2yD3
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 00:35:28 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=P9Gv9qL9eC2k5/qk42Tr/oFknG+ZGDX8En5HZf7xt/Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796218509; v=1; x=1796823309;
 b=n4hwYyr8tscEB/gx1/Bhu+Z//20dL0GDs4HbIY265wo02I8ld1xfSU7Znqix/pvti1a/SMFK
 PIb69duHbesh/BR9e3TJcw8DV3PyZEhg8BfEKT/t1ZcT9b7lJCbaqavLNOWJp4G0KIL49uJGOoq
 Zjheb8zEO0BPfVsKwjgYXMzY=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id eded1443d857e004;
	Wed, 02 Dec 2026 13:35:07 +0000
X-Mizu-Trace-ID: eded1443d857e004
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	maddy@linux.ibm.com,
	muchun.song@linux.dev,
	david@kernel.org,
	mpe@ellerman.id.au,
	ritesh.list@gmail.com,
	aneesh.kumar@linux.ibm.com,
	pavrampu@linux.ibm.com,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 1/7] mm/sparse-vmemmap: use page-table constructors for runtime tables
Date: Wed,  2 Dec 2026 21:35:02 +0800
Message-ID: <20261202133502.78002-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-2-songmuchun@bytedance.com>
References: <20261201115651.3400202-2-songmuchun@bytedance.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 01, 2026 at 07:56:45PM +0800, Muchun Song wrote:
>Runtime page-table pages are expected to pass through matching
>constructors and destructors. The generic sparse-vmemmap path instead
>allocates intermediate tables with vmemmap_alloc_block(), leaving even
>runtime tables constructor-free.
>
>This mixed lifecycle has already required NR_PAGETABLE teardown fixes on
>x86-64, arm64, and RISC-V. Use the standard page-table allocators once
>slab is available, while retaining memblock allocation for early tables.

Nice cleanup!

>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---
> mm/sparse-vmemmap.c | 90 ++++++++++++++++++++++++++++++---------------
> 1 file changed, 60 insertions(+), 30 deletions(-)
>
>diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
>index 51fa77982ca5..5224eb4d8cf0 100644
>--- a/mm/sparse-vmemmap.c
>+++ b/mm/sparse-vmemmap.c
>@@ -150,17 +150,6 @@ int __meminit section_nr_vmemmap_pages(unsigned long pfn, unsigned long nr_pages
> 	return 0;
> }
> 
>-static void * __meminit vmemmap_alloc_block_zero(unsigned long size, int node)
>-{
>-	void *p = vmemmap_alloc_block(size, node);
>-
>-	if (!p)
>-		return NULL;
>-	memset(p, 0, size);
>-
>-	return p;
>-}
>-
> #ifdef CONFIG_VMEMMAP_OPTIMIZATION
> #define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
> 
>@@ -317,15 +306,32 @@ static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
> 	return pte;
> }
> 
>+static __ref void *vmemmap_pgtable_alloc(int node)
>+{
>+	void *pgtable = memblock_alloc_try_nid_raw(PAGE_SIZE, PAGE_SIZE,
>+						   __pa(MAX_DMA_ADDRESS),
>+						   MEMBLOCK_ALLOC_NOLEAKTRACE,
>+						   node);
>+	if (!pgtable)
>+		panic("Failed to allocate page table for vmemmap\n");
>+	memset(pgtable, 0, PAGE_SIZE);

Can we use memblock_alloc_try_nid() here? It already zeroes the page,
so memset() can go :D

Nothing else jumped out at me, so, feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

