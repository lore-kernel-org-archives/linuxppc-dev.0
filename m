Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1D7606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 02:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrInCEm+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn68y1MQLz2ySS;
	Sun, 13 Dec 2026 13:05:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797127538;
	cv=none; b=UZTeE+le1DFOexZ6CUbMFnk8DnWywxYE99uB7HpksUfHfzv4+UDqX8OWVAK3ZRd7rhxo3fDtpHlKcoN3GPX8ViMaANIXitQp9OlmLEYil46zBZ4QYPvp1dMYfxAjogiXhE7FS5oCjSGwsrVEjJQ0w56lincjoIK9zkZ/kPprxzBiYn6/HT6bLnktNWFkfCVXWPUiZAldcukzDb3ijwFBDggstfMz2Z1W0DBZZkrP9fNAdtxby84j4OtPg7KNXzMSFlc60WLZwEy1MwZhjVbqVnwfjWuCHlEEAoq1MOL2aA3+iyqF0dFqqgcG6UjattM+JIWQmyU5+Zymn8LLLecoPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797127538; c=relaxed/relaxed;
	bh=YYnZMvtSrOqOgsRqia4qy+h6kuFONilCAcEeiDu0Gbc=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=RGxZiIMfI+d9ARP+/QM1RFxqiRXWDn2E9W6mSR499C+lmiAdaod6KfD+9wJ5gUXV5jWa8UzolQzfvDoguDmpRzoWHWpMNRwkaA/fTbX+FlUJz/Saa6ih9BZ1CtP+Gkd9CTT5NrDmtvutiduFAkKCORx8NtaRIt3tZO9zsLD8i8OMtlRm3Tl+1XbOX0x17ZNmi78GYns23FkX9AyKFdUQN4tPi4ZJ771U+C9cyPvVPqVyasIF21UGezGWoe1lI9ZQBux8Ey90iFDdgwwgNyih9IunGfqsB2DeaLOMggUaVnZsPT45hOizOZ+EabO9thAgW8usu/tv+5Qxe3E95xjOkQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrInCEm+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrInCEm+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com [IPv6:2607:f8b0:4864:20::1329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn68w4Yljz2yCr
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 13:05:36 +1100 (AEDT)
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-387609bc451so1852717eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 18:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797127534; x=1797732334; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YYnZMvtSrOqOgsRqia4qy+h6kuFONilCAcEeiDu0Gbc=;
        b=BrInCEm+Wx7F8D4jbJq6vg4W4zCKNdbZcudelyLBKVrQKv/yMzL0sNrIZr8x9T4GeN
         ZfNHPStwVs6Mg522cDdMnadAGXTAjtLPa/tuE/OXBJ+jwLDoFIdRDLbxiJkiUyc/5Jr9
         EhhA765FwdjtAt67FrKr5FXo1CirlaEHZ1qVPBRfdMmSdLhel1aoEF3z7EJimzSiAO9+
         IsyB0UpQh/r9teCdNRLWHpzNcWe2fA+9ydf1ooYLXb6SK3KUdgzdRVNm8A3ApD9IE8dR
         egukNsq0VZ9szWbn78u4Ak98w3fbpcsg04qaJGacUacs6dNBdK+AKdCWGEjHwZPblUDT
         9JXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797127534; x=1797732334;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYnZMvtSrOqOgsRqia4qy+h6kuFONilCAcEeiDu0Gbc=;
        b=Nwhxwcr3yPAgLanlggtZMdJA3MICozl4TljWC8y4UZ6P/qLXdVWyXm9hzxrN0duQgn
         AdSnVv68tiNSWrcrU10MRoBBzZSGrw0bx1B5vmJUHQnPjZVrq6PdCsh2ovXjXEKf48vl
         HANdRk3OtBYT87dUO5uG3UV9iz71d4Zp4n+xhmdNX/ElITTCFbPfTVu4Q8chYZAPnlxJ
         9zkaYvOY1gIqPgVb5KUFSnWjRaVb+ZOBEt0TQqEwSgSInShSOOc4g7gxewTZyY+TBw3U
         i7Ebx1Liy/teVpHWmnAaIcEk74zvGJdsUOO7qaHsNl0SGfXuM3zD414DF7tdpc0RcIhj
         00Zw==
X-Forwarded-Encrypted: i=1; AL+hErGe39rmN2AOwMBUAiC8CbEYWG62AYtbBN/+hkmU4lYkgon8LMagSGOp2e278NrpRjBsPeIEPxgMSRDfKa0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/VrtLkAsJVGWMw+Pax6V7KG7uFwrY6jg4wWaPEvXgov6ghprmW
	V3qI2sTggbVsXSnnI61WPMqZAp8Yg1EYQ+8wTzQtWED8uC2i+70XD6CD
X-Gm-Gg: AZFdTZd0e1GHel8Yf6w7j0787hcTdb9YUqtCiLQvRRBYA6pLiPAo3rXuUbSiZ3aqvfi
	ZJQQ2qDTeI02noHEIIM9eVQ+Wl7Wtxtqy/ucS0PHiAE5yAaBfNqUzbdF8nzIyjM9TFhWCCMKpgU
	yFKIxHiU7V1h8QucrOhq2u3nlKxw0r8GxXosuk7i071st5tySTfoDh2fxHCT5TOlleUwXyemf+q
	4q3+lnRqRfsKgZvE8/+MLrQvUM8hcq91IaPRcm870K2CcuPBAEZlQ53wT0ZNK9Z7c4oO6TuPwJk
	8m23C++kPv/+sI5LoroVSE7TeAXzIqB3ZF6gvXgXW0j2WLBJ1dht07ZwEhrj1g2uB7j/EAJh1le
	HeYWEfE+wRq7r1pKhGIQ2LGC7jExU97NIOym+APfsFJ3ky8eoZgX4ueRCJnI17JzUYNMrcuZp7s
	kaJWg0xpBJ3DzFkzcREByVaE4wONJDk6FXXhTx7ObK4hdWyIeqiZD1AxNWJQ12cMOc+zu9Hw+tu
	mHZY1qmxtZckx4CFjFBrCPkh6VrgAlHbHpdaeiDW9R3U1Ve1Xl18Jn14vEksGzbj1aalCH9cooW
	l1esDwn+iMsPMhtkFz9Efj3DExzQpFHyiduRgNRT/ae6q2g1
X-Received: by 2002:a05:7022:283:10b0:14e:61bb:ec3d with SMTP id a92af1059eb24-1b62169f999mr2345847c88.16.1797127533841;
        Sat, 12 Dec 2026 18:05:33 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62db581e7sm2863147c88.11.2026.12.12.18.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:05:33 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 3/7] mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
In-Reply-To: <20261205032627.4745-4-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:20:30 +0530
Message-ID: <1p7muexl.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-4-songmuchun@bytedance.com>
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

Muchun Song <songmuchun@bytedance.com> writes:

> Generic vmemmap population rejects existing PTEs in optimized tail
> ranges, even when they already map the expected shared tail page.
> On PowerPC with 64 KiB pages, multiple sparsemem sections can share
> one vmemmap PTE, so successive section population may encounter an
> existing shared tail mapping.
>

Thats is correct. On PowerPC sparsemem section size is 16MB. So with 64K
pagesize on powerpc, we can have multiple sections sharing 1 vmemmap PTE
or PMD.. e.g.

vmemmap entry  vmemmap size  struct pages  memory described  sections
-------------  ------------  ------------  ----------------  --------
1 PTE          64 KiB        1024          64 MiB            4
1 PMD leaf     2 MiB         32768         2 GiB             128

> Allow an existing optimized PTE to be reused only when it maps the
> expected shared tail page, without acquiring another reference.
> This is needed before PowerPC radix can switch to the generic HVO
> vmemmap population path.
>
> Factor this handling into a separate helper to ease a later move of
> the generic vmemmap optimization code into a dedicated source file.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Warn once when an existing PTE maps a page other than the expected
>   shared tail page (suggested by Chris Down)
> - Collect Reviewed-by from Chris Down and Lance Yang
> - Collect Tested-by from Chris Down
> ---
>  mm/sparse-vmemmap.c | 48 +++++++++++++++++++++++++--------------------
>  1 file changed, 27 insertions(+), 21 deletions(-)
>
> diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
> index a82e88a22757..9bcde4f69523 100644
> --- a/mm/sparse-vmemmap.c
> +++ b/mm/sparse-vmemmap.c
> @@ -235,15 +235,14 @@ void __meminit section_vmemmap_optimization_disable(unsigned long start,
>  }
>  #endif
>  
> -static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
> -		struct vmem_altmap *altmap)
> +static int __meminit vmemmap_optimizable_pte_populate(pte_t *pte,
> +		unsigned long addr, int node)
>  {
> +	const unsigned long pfn = page_to_pfn((struct page *)addr);
> +	const unsigned int order = pfn_to_section_compound_order(pfn);
> +	pte_t entry = ptep_get(pte);
>  	struct zone *zone;
>  	struct page *page;
> -	const unsigned int order = pfn_to_section_compound_order(pfn);
> -
> -	if (!vmemmap_optimizable_pfn(pfn, order))
> -		return vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
>  
>  	/*
>  	 * Before slab is available, vmemmap optimization is used for early
> @@ -257,7 +256,10 @@ static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
>  	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
>  	page = vmemmap_shared_tail_page(order, zone);
>  	if (!page)
> -		return NULL;
> +		return -ENOMEM;
> +
> +	if (!pte_none(entry))
> +		return WARN_ON_ONCE(pte_page(entry) != page) ? -EOPNOTSUPP : 0;

This is a stricter check - but I think it is good to refuse here rather
than silently reuse a PTE that does not map the shared tail page.

The changes looks good to me. Feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


