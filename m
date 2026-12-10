Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176E9606A338
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X5H3Ql1i
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlPmK5SxKz2ybQ;
	Thu, 10 Dec 2026 18:41:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::f1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796888513;
	cv=none; b=lwgZp9XTgBky+q25RFFzpRbzqvAkZGZ9Y/V4tKMfdUMVOsQjmK0w44NVAzL+eaAKGSm9yh9JaofPmZaAy6dfNTgIYTAopqHH+mYgkc40Vg/yzlxsJ5V+NbhF14pUoRKgtIX6ejfpmVsCa68CWKt1wuvUT1qhgheyJ6P7slbNfhKTtaq2dsR/dNeF2qUorYhQQV8nAT9TCv0TiWtnnyxgdYNwTy2xxj14BOukarutTnMPusLMcEFI3ptF3zrU4m+o/MIu/OL1MNa1zEGjY8yKRdELjfC0v2JEU8UM+hggJWTyhf9+G9Mttvd300FvMv2UCB/8ZPxZ3icxlL5ookO4Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796888513; c=relaxed/relaxed;
	bh=WLQNbNr0i+iYrB6yk15L1H3IQKjIHwoXCcXKhH7y3GU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=kO9RNpuhYxa49em2PyDBT1M7msQnIie2+TF0lmmJbVSBP4iXSoigKjXvKlN5XmbVZMZXYHz999WvMb6SJ6YbAjGFo3jed09Z2qTgMXXjMvu8ZeaiTAeBX15PMX0ZJgS4Of2kbcu0fRhJtmgOmrzzYx5UjlzJKPT18eX3x/Hu/yYy6U86auEi2fQhP15JNszjIFOYb8W6Tu4cAxP85SNPJmbo+o2Geyx64RVxL//vEbulaU0ei4tVBnswlriOieG9WyFrUFx2Rili6ewXcmK5haaK/0VT24KRsQmx3Y3Qmuk/gxcc2xSRzPm2zdQxs+AVkcc1GdR8QG14iUxKiYsZ5A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X5H3Ql1i; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::f1; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X5H3Ql1i;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::f1; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-241.mta0.migadu.com [IPv6:2001:41d0:1004:224b::f1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlPmG5YRhz2yXj
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:41:48 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=Y7Ecn6JpwIOYY4VQrjxfGEH0X2p7Cxb+3zUROr1W+Lc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796888490; v=1; x=1797493290;
 b=X5H3Ql1iDa8ZGqHFYbaDsv3igqgnN+SXGygVDikNhVtRmmyY/TYcRfdh1ULqEwAe7XDUX/ly
 cSak9RONj8ax9jPppPODoe2v7SCK3UEq30dBbM5gASnBAJfkq0ksc5cieXXnGxZv1z+leu1M3LU
 Yu8fXbPRJJEuPiLz34wl1gm8=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 84df1d3f82b4ec6c;
	Thu, 10 Dec 2026 07:41:30 +0000
X-Mizu-Trace-ID: 84df1d3f82b4ec6c
X-Migadu-Flow: FLOW_OUT
Message-ID: <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev>
Date: Thu, 10 Dec 2026 15:41:24 +0800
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed vmap_page_range()
 installed
To: Uladzislau Rezki <urezki@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev> <axmSYSASzxsGQLou@milan>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <axmSYSASzxsGQLou@milan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulad

On 2026/12/10 01:39, Uladzislau Rezki wrote:
> On Thu, Dec 03, 2026 at 05:27:25PM +0800, Hao Ge wrote:
>> vmap_page_range() maps a physical range for ioremap and arch setup
>> code. The walk may fail halfway, or the KMSAN metadata may fail
>> after the walk, and the PTEs installed so far stay behind. The
>> callers do not agree on who cleans it up. The ioremap
>> implementations free the vm_area, which unmaps the whole range,
>> and powerpc calls vunmap_range() itself. The arch setup code that
>> maps a fixed PCI_IOBASE range either ignores the return value or
>> has no vm_area to free, and leaves the PTEs in place.
>>
>> vmap_range_noflush() now takes a mapped_end argument that tracks
>> how far the walk got, and the error path undoes [addr, mapped_end),
>> never past the failure point. The PTEs above it were not installed
>> by this call and may be in use by somebody else, clearing them is
>> not up to the undo. If the walk completed and only the KMSAN
>> metadata failed, the whole range was installed by this call, and
>> all of it is undone.
>>
>> The flush_cache_vmap() also moves after the error check. Flushing
>> a half-installed mapping is pointless, and on UML it is worse,
>> flush_cache_vmap() there is flush_tlb_kernel_range(), which syncs
>> the PTEs into the host OS and would leave host mappings behind
>> for a range that was just freed again.
>>
>> The undo paths use the new vunmap_range_nokmsan() helper, which
>> flushes the cache, clears the PTEs and flushes the TLB, and leaves
>> the KMSAN metadata to the caller.
>>
>> All callers are sleepable, the teardown passes can_resched = true.
>>
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
>> ---
>>  mm/vmalloc.c | 72 ++++++++++++++++++++++++++++++++++++++++++++--------
>>  mm/vmalloc.h |  3 +++
>>  2 files changed, 64 insertions(+), 11 deletions(-)
>>
>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>> index dcf3ddc0c6c0..0f2b50ad1a7d 100644
>> --- a/mm/vmalloc.c
>> +++ b/mm/vmalloc.c
>> @@ -188,7 +188,8 @@ static int vmap_try_huge_pmd(pmd_t *pmd, unsigned long addr, unsigned long end,
>>  
>>  static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>>  			phys_addr_t phys_addr, pgprot_t prot,
>> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +			unsigned long *mapped_end)
>>  {
>>  	pmd_t *pmd;
>>  	unsigned long next;
>> @@ -203,12 +204,15 @@ static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>>  		if (vmap_try_huge_pmd(pmd, addr, next, phys_addr, prot,
>>  					max_page_shift)) {
>>  			*mask |= PGTBL_PMD_MODIFIED;
>> +			*mapped_end = next;
>>  			continue;
>>  		}
>>  
>> -		err = vmap_pte_range(pmd, addr, next, phys_addr, prot, max_page_shift, mask);
>> +		err = vmap_pte_range(pmd, addr, next, phys_addr, prot,
>> +				     max_page_shift, mask);
>>  		if (err)
>>  			break;
>> +		*mapped_end = next;
>>  	} while (pmd++, phys_addr += (next - addr), addr = next, addr != end);
>>  	return err;
>>  }
>> @@ -245,7 +249,8 @@ static int vmap_try_huge_pud(pud_t *pud, unsigned long addr, unsigned long end,
>>  
>>  static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>>  			phys_addr_t phys_addr, pgprot_t prot,
>> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +			unsigned long *mapped_end)
>>  {
>>  	pud_t *pud;
>>  	unsigned long next;
>> @@ -260,10 +265,12 @@ static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>>  		if (vmap_try_huge_pud(pud, addr, next, phys_addr, prot,
>>  					max_page_shift)) {
>>  			*mask |= PGTBL_PUD_MODIFIED;
>> +			*mapped_end = next;
>>  			continue;
>>  		}
>>  
>> -		err = vmap_pmd_range(pud, addr, next, phys_addr, prot, max_page_shift, mask);
>> +		err = vmap_pmd_range(pud, addr, next, phys_addr, prot,
>> +				     max_page_shift, mask, mapped_end);
>>  		if (err)
>>  			break;
>>  	} while (pud++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -302,7 +309,8 @@ static int vmap_try_huge_p4d(p4d_t *p4d, unsigned long addr, unsigned long end,
>>  
>>  static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>  			phys_addr_t phys_addr, pgprot_t prot,
>> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +			unsigned long *mapped_end)
>>  {
>>  	p4d_t *p4d;
>>  	unsigned long next;
>> @@ -317,10 +325,12 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>  		if (vmap_try_huge_p4d(p4d, addr, next, phys_addr, prot,
>>  					max_page_shift)) {
>>  			*mask |= PGTBL_P4D_MODIFIED;
>> +			*mapped_end = next;
>>  			continue;
>>  		}
>>  
>> -		err = vmap_pud_range(p4d, addr, next, phys_addr, prot, max_page_shift, mask);
>> +		err = vmap_pud_range(p4d, addr, next, phys_addr, prot,
>> +				     max_page_shift, mask, mapped_end);
>>  		if (err)
>>  			break;
>>  	} while (p4d++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -329,7 +339,7 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>  
>>  static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>  			phys_addr_t phys_addr, pgprot_t prot,
>> -			unsigned int max_page_shift)
>> +			unsigned int max_page_shift, unsigned long *mapped_end)
>>  {
>>  	pgd_t *pgd;
>>  	unsigned long start;
>> @@ -346,11 +356,12 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>  	BUG_ON(addr >= end);
>>  
>>  	start = addr;
>> +	*mapped_end = addr;
>>  	pgd = pgd_offset_k(addr);
>>  	do {
>>  		next = pgd_addr_end(addr, end);
>>  		err = vmap_p4d_range(pgd, addr, next, phys_addr, prot,
>> -					max_page_shift, &mask);
>> +					max_page_shift, &mask, mapped_end);
>>  		if (err)
>>  			break;
>>  	} while (pgd++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -364,6 +375,7 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>  int vmap_page_range(unsigned long addr, unsigned long end,
>>  		    phys_addr_t phys_addr, pgprot_t prot)
>>  {
>> +	unsigned long mapped_end = addr;
>>  	int err;
>>  
>>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
>> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
>>  		return -EINVAL;
>>  
>>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
>> -				 ioremap_max_page_shift);
>> -	flush_cache_vmap(addr, end);
>> -	if (!err)
>> +				 ioremap_max_page_shift, &mapped_end);
>> +	if (err) {
>> +		/* Undo the part the walk installed before it failed. */
>> +		if (mapped_end > addr)
>> +			vunmap_range_nokmsan(addr, mapped_end, true);
>>
> Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
> without flushing? Since the mapping failed and should not have been
> used.
> 
> Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?

Yes, the mapping failed and should not have been used. But we
cannot guarantee that nobody maps the same address with different
pages later and then accesses it. We do not flush the TLB when
mapping, so the stale entries stay wrong until somebody flushes
them.

This is based on my limited understanding; I may well be wrong.

Thanks
Best Regards
Hao

> 
> --
> Uladzislau Rezki

