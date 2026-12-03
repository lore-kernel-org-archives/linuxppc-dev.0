Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA41606A685
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 12:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NKoCmU47
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgCqW4zWFz2xqt;
	Thu, 03 Dec 2026 23:00:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::2b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796299207;
	cv=none; b=ASFwal5oU0hG1jOkLCjfeg0aquLavrYnf9il0ZZubvEilJh00gHXemTEy7qIwA1E2Hl+B+AqCqVW16c4ghJreMGTOWmRsbetBrr7fNssSDybDoEDvtIRGFjicM5jwGQfV/WUF4PgxC1HJ3k+nuc37T2HbHfp/qPo+jMXMDBbn1fVTbkOmKqGCEYGSKHZus84Zj6laP1Kf5XCwICpsMEQG3KEIfS6JSJ2zH+4RkZe3JIxmuDXDpSsYlK/lHhrgw36CjKxDnWlLxoRbk7WrdRzOGFDcq3e8vXRgvLTFnrywfckinVpy+VQRUYPb6mDSD2H7LlVYOtiOFamBsrYUHFgQw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796299207; c=relaxed/relaxed;
	bh=H+VZ68acM0iJAh8+w6X5hges2xwpKi0ZzUk3qCuxJTc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Y6WJ3jQyTmAwPPWiIrecpd8zJXII7Cy8SG5Iq2PThi5sOso2kG8K15u6N0G4ZfhTdFzeZ4E4Rn3kG3uQHnpBhRFrw6ephlh2Asq13FbyauPG+ZTRJ7+CgBQfDGQ2v+7t0vv8KQu5jHiHRWTUPyfnWFvDYlcpli6In3azA13g2Le2WYzrLHpNk7BZ6+fWHEbgWiSiScNZlqcqZE/JsbwKe/cQwRTWa2gDYBJZJuKwEapsadWw9fBOcnBY79BkZ45pUtV3XV41Bnut2XUEHgDOpKR0+7GUQ/+cjEdEKvguN17R086t8Zr2UHQTg4AGqdNif5d6rsEx94I5VTABNfknwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NKoCmU47; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::2b; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NKoCmU47;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::2b; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-43.mta0.migadu.com [IPv6:2001:41d0:1004:224b::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgCqS10Hkz2xNT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 23:00:03 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=LtNswJr5c20bf7z5BGmTiTcBdP4fBTIxJpP9F3IvMuw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796299185; v=1; x=1796903985;
 b=NKoCmU47ZBpU9pFMk1ZK2Cz7BLueQR3/GD/c4DJvgiZzLI+8c4dSRuLIbOcE8NJCs0oLYWMP
 XWBWbpuOxfHv0UfqBA46oRdlvX3KKmSAFs9wBpc62+0frOicj/qGtApw0WZ5dn7kI0P15VkjpAe
 lEoSDZoRaX2EI3Rkv/DxHIjo=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 4fa716cbd2977bcb;
	Thu, 03 Dec 2026 11:58:24 +0000
X-Mizu-Trace-ID: 4fa716cbd2977bcb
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
Subject: Re: [PATCH 3/7] mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
Date: Thu,  3 Dec 2026 19:58:14 +0800
Message-ID: <20261203115814.30106-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-4-songmuchun@bytedance.com>
References: <20261201115651.3400202-4-songmuchun@bytedance.com>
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


On Tue, Dec 01, 2026 at 07:56:47PM +0800, Muchun Song wrote:
>Generic vmemmap population rejects existing PTEs in optimized tail
>ranges, even when they already map the expected shared tail page.
>On PowerPC with 64 KiB pages, multiple sparsemem sections can share
>one vmemmap PTE, so successive section population may encounter an
>existing shared tail mapping.
>
>Allow an existing optimized PTE to be reused only when it maps the
>expected shared tail page, without acquiring another reference.
>This is needed before PowerPC radix can switch to the generic HVO
>vmemmap population path.
>
>Factor this handling into a separate helper to ease a later move of
>the generic vmemmap optimization code into a dedicated source file.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---
> mm/sparse-vmemmap.c | 48 +++++++++++++++++++++++++--------------------
> 1 file changed, 27 insertions(+), 21 deletions(-)
>
>diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
>index 4ac4c09b1bf8..6ec0cac8eab6 100644
>--- a/mm/sparse-vmemmap.c
>+++ b/mm/sparse-vmemmap.c
>@@ -235,15 +235,14 @@ void __meminit section_vmemmap_optimization_disable(unsigned long start,
> }
> #endif
> 
>-static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
>-		struct vmem_altmap *altmap)
>+static int __meminit vmemmap_optimizable_pte_populate(pte_t *pte,
>+		unsigned long addr, int node)
> {
>+	const unsigned long pfn = page_to_pfn((struct page *)addr);
>+	const unsigned int order = pfn_to_section_compound_order(pfn);
>+	pte_t entry = ptep_get(pte);
> 	struct zone *zone;
> 	struct page *page;
>-	const unsigned int order = pfn_to_section_compound_order(pfn);
>-
>-	if (!vmemmap_optimizable_pfn(pfn, order))
>-		return vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
> 
> 	/*
> 	 * Before slab is available, vmemmap optimization is used for early
>@@ -257,7 +256,10 @@ static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
> 	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
> 	page = vmemmap_shared_tail_page(order, zone);
> 	if (!page)
>-		return NULL;
>+		return -ENOMEM;
>+
>+	if (!pte_none(entry))
>+		return pte_page(entry) == page ? 0 : -EOPNOTSUPP;

WARN_ON_ONCE() sounds good here, like Chris suggested, may save the day
when something goes wrong ...

And, yeah, better to flag what’s off early instead of staring at -ENOMEM :D

Otherwise, LGTM, feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

