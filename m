Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4C5606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 02:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MoDlJ7Wj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfydK1kmyz3cJy;
	Thu, 03 Dec 2026 13:05:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::33"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796263525;
	cv=none; b=e0Jf9LfsHG7f0tQhVNmjq5mO3ZzxglRwRgRz/VR4oTfqePlTwpSq6+r9T2SkDWLNSydgyGVlRke1Yc8eHUmjs9zx24yyUpd8Aozpp5kVj0G3GMt4WSh3kLOeMLl5+/6eFqXR9EbsA/K4oXGTNDQ9PtOx3HhQAX2LbX9/Wrhr3eZKWHtEQzt/8niko8X+8ifHyRU6iBv0N56XswTvA1B7asEex6DWnm4GwXR+tasJAfZM/8Dbo7IaO3vhIjGGArHZrAy7Fn3ZY9k9eHDeSmB45sqNqd/11tSvUtgOZgMitlknQyUKgEMFZ6BH/GkzEH36YSykFiBdG3Ibe1wLvr5mFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796263525; c=relaxed/relaxed;
	bh=Sh2wikkOeb6HJZ5wUYlAc6QnSm5tG3m+5WfPBzSg7og=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=SXXW6ZNjfk3kaPX2bJj8V3tSMSuXC2g5XuYzMTvk3xK72E+K7XIoSNQ1uCBNKY3/iUXy08smwl8mqmdl+R9qHEsYXu4dec0HMKVEpy6XJK+i26E0iufAdaM5ZgZnGPPnPzhcEuDQ4Sh+/knIDDWr7ouJ6IzHLv7rLhXy92lrIjZmjwIT5k6kfqTaVOrHWShY58oTZSSk1Afvu93hQFdxuX51gabdrJFUplc3dwwiGpHx968PYhAP6bt+JUAngMjZsnAx52PYtIiXX76Wj7w2mNiHt/TPilMJwo1lVqztKi4rqjCe5QhgF/oX1/oo+iK/2giaInG3a3TMclmRgMkKyw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MoDlJ7Wj; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::33; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MoDlJ7Wj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::33; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
X-Greylist: delayed 342 seconds by postgrey-1.37 at boromir; Thu, 03 Dec 2026 13:05:24 AEDT
Received: from mta1.migadu.com (out-51.mta1.migadu.com [IPv6:2001:41d0:203:375::33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfydJ0ZJTz3cBx
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 13:05:23 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=YHNAgkuSU/dys0mm4Wd5wlGSxxzMCS7EW6mjBsDfrcU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796263505; v=1; x=1796868305;
 b=MoDlJ7WjfVDqL1XXtOOmrbKdMdkiKmtpu3/wqh65FBZKKiLRIFlH4vUXr30YpqSCzHlnc2KR
 jc73+OKC66GEeHe1+pnfDYExR68eeOA9DlWFGRt88pC7vk6N0AE2CVlSGk7G8CB5c/C7oNqAXcj
 pHC+ItHDvR8k/drXZg2dhvxs=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 665c9c3e6cc103be;
	Thu, 03 Dec 2026 02:05:05 +0000
X-Mizu-Trace-ID: 665c9c3e6cc103be
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/7] mm/sparse-vmemmap: use page-table constructors for
 runtime tables
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261202133502.78002-1-lance.yang@linux.dev>
Date: Thu, 3 Dec 2026 10:04:50 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 akpm@linux-foundation.org,
 Mike Rapoport <rppt@kernel.org>,
 maddy@linux.ibm.com,
 David Hildenbrand <david@kernel.org>,
 mpe@ellerman.id.au,
 ritesh.list@gmail.com,
 aneesh.kumar@linux.ibm.com,
 pavrampu@linux.ibm.com,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 linuxppc-dev@lists.ozlabs.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2E3B3B9D-7906-4395-920E-136C3AFBADCF@linux.dev>
References: <20261201115651.3400202-2-songmuchun@bytedance.com>
 <20261202133502.78002-1-lance.yang@linux.dev>
To: Lance Yang <lance.yang@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 2, 2026, at 21:35, Lance Yang <lance.yang@linux.dev> wrote:
>=20
>=20
> On Tue, Dec 01, 2026 at 07:56:45PM +0800, Muchun Song wrote:
>> Runtime page-table pages are expected to pass through matching
>> constructors and destructors. The generic sparse-vmemmap path instead
>> allocates intermediate tables with vmemmap_alloc_block(), leaving =
even
>> runtime tables constructor-free.
>>=20
>> This mixed lifecycle has already required NR_PAGETABLE teardown fixes =
on
>> x86-64, arm64, and RISC-V. Use the standard page-table allocators =
once
>> slab is available, while retaining memblock allocation for early =
tables.
>=20
> Nice cleanup!
>=20
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> ---
>> mm/sparse-vmemmap.c | 90 =
++++++++++++++++++++++++++++++---------------
>> 1 file changed, 60 insertions(+), 30 deletions(-)
>>=20
>> diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
>> index 51fa77982ca5..5224eb4d8cf0 100644
>> --- a/mm/sparse-vmemmap.c
>> +++ b/mm/sparse-vmemmap.c
>> @@ -150,17 +150,6 @@ int __meminit section_nr_vmemmap_pages(unsigned =
long pfn, unsigned long nr_pages
>> return 0;
>> }
>>=20
>> -static void * __meminit vmemmap_alloc_block_zero(unsigned long size, =
int node)
>> -{
>> - 	void *p =3D vmemmap_alloc_block(size, node);
>> -
>> - 	if (!p)
>> - 		return NULL;
>> - 	memset(p, 0, size);
>> -
>> - 	return p;
>> -}
>> -
>> #ifdef CONFIG_VMEMMAP_OPTIMIZATION
>> #define VMEMMAP_OPTIMIZATION_NR_ORDERS (MAX_FOLIO_ORDER - =
VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
>>=20
>> @@ -317,15 +306,32 @@ static pte_t * __meminit =
vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
>> return pte;
>> }
>>=20
>> +static __ref void *vmemmap_pgtable_alloc(int node)
>> +{
>> + 	void *pgtable =3D memblock_alloc_try_nid_raw(PAGE_SIZE, =
PAGE_SIZE,
>> +    						=
__pa(MAX_DMA_ADDRESS),
>> +    						=
MEMBLOCK_ALLOC_NOLEAKTRACE,
>> +    						node);
>> + 	if (!pgtable)
>> + 		panic("Failed to allocate page table for vmemmap\n");
>> + 	memset(pgtable, 0, PAGE_SIZE);
>=20
> Can we use memblock_alloc_try_nid() here? It already zeroes the page,
> so memset() can go :D

Yeah, good point.

>=20
> Nothing else jumped out at me, so, feel free to add:
>=20
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.


