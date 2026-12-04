Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A67606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 09:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NVsEVath
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgmjm15ynz2y2J;
	Fri, 04 Dec 2026 20:42:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::ea"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796377324;
	cv=none; b=Qaw/8gy7cZX8rs4Bwm9Npbl4GgyJnwZ4BXgxJYgxQcBo+UvLm3inZI14sINuz34ozWuZkRhVmm25Y93xQaFAYKzUSn1J+pO3qdcbGp2Us8WJM7D/URZIKmtJekhKsX4ew/kf19bdqvLp8ZvbiewZYYTxpm9G6JbzIRmeNWHzHcPqybSIjr9AYsiGMeqaz0tEz/glqCbu8OHi7JCdvTDMGFbmDnwL37Tx5dSnHNpcNj/HCCNJvoWpzxDADAFpdPif9Yu8S1XTkzrAAUY1HojLRujTPafnnTyA9QUBNNOktrfhxdwqi3x7m6sjh0EnBK3e7itRo3r8OGdaMZQYg71Xqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796377324; c=relaxed/relaxed;
	bh=UKsODTvQrlyrAdtuBDyVNp3YxDcbaetXi9Brja06HIM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=L4/uYutjbBIrtY41o7uKNhhuECGjUjI4hF75wSSujViA4xugl9+ZvL2RvFR2hA41l5Fb5WJqhSVOLHUDFiIsiBxnPaMqxn4Rk0Y59Iw61FPfRUuTiZ5kCMZ3LC5wNATudQU2Go9wxt9YsDYufhLl3dOeUmUQ3oNbn1JJ7Ia+84tYpnqWJZBgGttE9edSqvZokgrC7TFcFYWQHXAwF2OQim5pESFzOhcN4Y2kjo/8eNxQJVHswBz0j7ENehNUBcgUTEq7QoPj32ErdD8kTayq1c1SxGEouaDM/va2L4PBMJMJ3bRjZytlFyy+Kk9HOP6k987eHxJgP9lT2e4KO3K4+g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NVsEVath; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::ea; helo=mta1.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NVsEVath;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::ea; helo=mta1.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-234.mta1.migadu.com [IPv6:2001:41d0:203:375::ea])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgmjj3SXhz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 20:42:00 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=oYm3qutTa78PG9fQd+KSbYFApmuMsp5Jj7vp5JKQuRk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796377302; v=1; x=1796982102;
 b=NVsEVathmW6sQ0kaQ5CIcNcnFTSqDVlDL2XdxDerO3YgLfb+U8Ofdt0LUjItD2lUEq8ANdM0
 gQW+yR2tFJD+8uxeAYRguqSFPf19V2rdPq4h2tG8LhUTI6xowjUZp3/ZcU8G2VaWCc6kKODgg5M
 xDjR3+ynxUUajF5TxzoBhbhM=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 80deec89a8dd66b4;
	Fri, 04 Dec 2026 09:41:41 +0000
X-Mizu-Trace-ID: 80deec89a8dd66b4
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
Subject: Re: [PATCH 6/7] powerpc/mm: remove radix-specific vmemmap PMD overrides
Date: Fri,  4 Dec 2026 17:41:32 +0800
Message-ID: <20261204094132.69914-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-7-songmuchun@bytedance.com>
References: <20261201115651.3400202-7-songmuchun@bytedance.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 01, 2026 at 07:56:50PM +0800, Muchun Song wrote:
>PowerPC radix vmemmap population has private implementations of
>vmemmap_set_pmd() and vmemmap_check_pmd() that duplicate the generic
>helpers in mm/sparse-vmemmap.c.
>
>Remove the radix-specific overrides so the common helpers are used
>instead. Since commit 4edd70ee6a7d ("mm/sparse-vmemmap:
>flush_cache_vmap() after hotplugging vmemmap"), the generic sparse
>vmemmap code calls flush_cache_vmap() after vmemmap population. On
>PowerPC, that provides the necessary ptesync.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---
> arch/powerpc/mm/book3s64/radix_pgtable.c | 26 ------------------------
> 1 file changed, 26 deletions(-)
>
>diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
>index 23deabb53e09..6558fc74483f 100644
>--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
>+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
>@@ -978,31 +978,6 @@ int __meminit radix__vmemmap_create_mapping(unsigned long start,
> 	return 0;
> }
> 
>-int __meminit vmemmap_check_pmd(pmd_t *pmdp, int node,
>-				unsigned long addr, unsigned long next)
>-{
>-	int large = pmd_leaf(*pmdp);
>-
>-	if (large)
>-		vmemmap_verify(pmdp_ptep(pmdp), node, addr, next);
>-
>-	return large;
>-}
>-
>-void __meminit vmemmap_set_pmd(pmd_t *pmdp, void *p, int node,
>-			       unsigned long addr, unsigned long next)
>-{
>-	pte_t entry;
>-	pte_t *ptep = pmdp_ptep(pmdp);
>-
>-	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
>-	entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
>-	set_pte_at(&init_mm, addr, ptep, entry);
>-	asm volatile("ptesync": : :"memory");
>-
>-	vmemmap_verify(ptep, node, addr, next);
>-}
>-
> static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long addr,
> 						     int node,
> 						     struct vmem_altmap *altmap,
>@@ -1053,7 +1028,6 @@ static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long
> 		if (reuse)
> 			entry = pte_wrprotect(entry);
> 		set_pte_at(&init_mm, addr, pte, entry);
>-		asm volatile("ptesync": : :"memory");

Cool, no more per-PTE ptesync :D Worth noting that in the changelog too.

Feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

