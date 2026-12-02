Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEDE606A327
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 08:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L6ObzII2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfWMN1VnKz2xNC;
	Wed, 02 Dec 2026 19:36:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::63"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796200608;
	cv=none; b=fgPJWQogH0oIj6YnwlzbjZmMBPQcfWUGZ1jVmS/OOmF8FfZ8snKW1rHpIyiMA01px628wg5gm0NVnkNRbfU3/Oqn6IphOkWThNi4opMUw+KqbsKgA1SB5h1zTHVxigXivSYHMAlGoVWLQglXoyywaeYXpDMKDBD90dhMWPHdzTXwM3okcM90MhPec4k/oqI2zRR4sRQ5lMP+KxOqZCxDaQx3ylQyR+kptS2JMnoF50qDTDUYZ9t9YCuOvpgtQ8jdw0/zX1beMvlH8tiBrWmkpacuQdxSbOxxbYXToSPOsBbcJuf4RP5zeeIBScSo+Djynth3K/kwrbunTXvXIm9SaA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796200608; c=relaxed/relaxed;
	bh=xNz/dv/lvNRaZkvUC9Vh65Yp8Wnyl69y/2MGn28lTbM=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Az+4obI34Juqn+ELEddafTmDHvnOs476eFwtrGkdIcNKo2TfI8pOTVwcYoK7RiBOh/I7aVw2MkfGX+o11CpxSbapMVsfUYcOCFwH5wXqxJoAURtA10MUOSsgs6cLOtTDDBzTMRw3vVi1IbC77A0skb8eEeVdleC7fLS6uS9mdw1Zj6EOqGtoYfg2TFl/MqI3bB9+rUqsN+qGMBWf0b0OQ/Re35YhApudAbXlJRWcUlwmi/s7WG67EEQKr1sVACVSR8DbGfpJ/B5KTGW6bApuA+aXXyZoWxRQQuSQK35Vpz80iTEE5oxAdKySoZwp+CHrh8ACavZm+3+6VfyxK70rDA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L6ObzII2; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::63; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L6ObzII2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::63; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-99.mta1.migadu.com [IPv6:2001:41d0:203:375::63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfWMJ1qNzz2xMt
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 19:36:42 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=WoCrT0yhlo660oyR68yGhzYn9FKTcu23T8hxA6cPquY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200578; v=1; x=1796805378;
 b=L6ObzII23YBrTbfayOHxY1099OLd+edUfkaNPhsPJgTJiImASLBNe5qOE6+f2ZjOVVlVXDUt
 G2PDkFDa1XYqD8yZR6tnZgarkGXq52mv3wQMLEpV8P4z5nHZrg5uTJs0h2yG0E+szUiO3vqPBh9
 IkXE+tgq3J0VxR5qdSYcQmUI=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id e0241c6707ae3cdf;
	Wed, 02 Dec 2026 08:36:18 +0000
X-Mizu-Trace-ID: e0241c6707ae3cdf
X-Migadu-Flow: FLOW_OUT
Message-ID: <a6e5f5e3-5d77-4fee-9287-cf37de34f1a6@linux.dev>
Date: Wed, 2 Dec 2026 16:35:57 +0800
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
Subject: Re: [PATCH v5 06/11] mm/vmalloc: undo what vmap_page_range() mapped
 on failure
To: Suren Baghdasaryan <surenb@google.com>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kasan-dev@googlegroups.com, linux-mm@kvack.org
References: <20261116071325.263682-1-hao.ge@linux.dev>
 <20261116071325.263682-7-hao.ge@linux.dev>
 <CAJuCfpEZ15zhoBsHuO1CD2JpYOQ5SrjOaZ_RkR=y8Gne557qMQ@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAJuCfpEZ15zhoBsHuO1CD2JpYOQ5SrjOaZ_RkR=y8Gne557qMQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suren

On 2026/11/21 06:29, Suren Baghdasaryan wrote:
> On Mon, Nov 16, 2026 at 7:14 AM Hao Ge <hao.ge@linux.dev> wrote:
>>
>> ioremap and arch setup code map their ranges with vmap_page_range().
>> When the walk fails half way, or the KMSAN metadata fails after the
>> walk, the ptes installed so far stay behind. The caller frees the
>> vm_area on the error path, so the next mapping that lands on the same
>> range trips the BUG() in vmap_pte_range().
>>
>> vmap_range_noflush() now takes a mapped_end argument that the walk
>> levels advance as they install, and vmap_pte_range() BUG()s before
>> it installs over a pte that is already set. The ptes below mapped_end
>> are therefore all ours, while a pte above it can only have been put
>> there by somebody else, for example when the caller's range overlaps
>> an existing mapping. On a walk failure the undo is limited to
>> [addr, mapped_end), going further would clear ptes that are not
>> ours. If the walk completed and only the KMSAN metadata failed, the
>> whole range was installed by this call and all of it is undone.
>>
>> All callers are sleepable, the teardown passes can_resched = true.
>>
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
>> ---
>>  mm/vmalloc.c | 52 +++++++++++++++++++++++++++++++++++++++-------------
>>  1 file changed, 39 insertions(+), 13 deletions(-)
>>
>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>> index d99d7710e1ba..5c1eacc2a0ac 100644
>> --- a/mm/vmalloc.c
>> +++ b/mm/vmalloc.c
>> @@ -117,7 +117,8 @@ static __always_inline unsigned long vmap_set_ptes(pte_t *ptep,
>>
>>  static int vmap_pte_range(pmd_t *pmd, unsigned long addr, unsigned long end,
>>                         phys_addr_t phys_addr, pgprot_t prot,
>> -                       unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +                       unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +                       unsigned long *mapped_end)
>>  {
>>         pte_t *pte;
>>         u64 pfn;
>> @@ -143,6 +144,7 @@ static int vmap_pte_range(pmd_t *pmd, unsigned long addr, unsigned long end,
>>
>>                 size = vmap_set_ptes(pte, addr, end, pfn, prot, max_page_shift);
>>                 nr_pages = PFN_DOWN(size);
>> +               *mapped_end = addr + size;
>>         } while (pte += nr_pages, pfn += nr_pages, addr += size, addr != end);
>>
>>         lazy_mmu_mode_disable();
>> @@ -188,7 +190,8 @@ static int vmap_try_huge_pmd(pmd_t *pmd, unsigned long addr, unsigned long end,
>>
>>  static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>>                         phys_addr_t phys_addr, pgprot_t prot,
>> -                       unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +                       unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +                       unsigned long *mapped_end)
>>  {
>>         pmd_t *pmd;
>>         unsigned long next;
>> @@ -203,10 +206,12 @@ static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>>                 if (vmap_try_huge_pmd(pmd, addr, next, phys_addr, prot,
>>                                         max_page_shift)) {
>>                         *mask |= PGTBL_PMD_MODIFIED;
>> +                       *mapped_end = next;
>>                         continue;
>>                 }
>>
>> -               err = vmap_pte_range(pmd, addr, next, phys_addr, prot, max_page_shift, mask);
>> +               err = vmap_pte_range(pmd, addr, next, phys_addr, prot,
>> +                                    max_page_shift, mask, mapped_end);
>>                 if (err)
>>                         break;
>>         } while (pmd++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -245,7 +250,8 @@ static int vmap_try_huge_pud(pud_t *pud, unsigned long addr, unsigned long end,
>>
>>  static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>>                         phys_addr_t phys_addr, pgprot_t prot,
>> -                       unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +                       unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +                       unsigned long *mapped_end)
>>  {
>>         pud_t *pud;
>>         unsigned long next;
>> @@ -260,10 +266,12 @@ static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>>                 if (vmap_try_huge_pud(pud, addr, next, phys_addr, prot,
>>                                         max_page_shift)) {
>>                         *mask |= PGTBL_PUD_MODIFIED;
>> +                       *mapped_end = next;
>>                         continue;
>>                 }
>>
>> -               err = vmap_pmd_range(pud, addr, next, phys_addr, prot, max_page_shift, mask);
>> +               err = vmap_pmd_range(pud, addr, next, phys_addr, prot,
>> +                                    max_page_shift, mask, mapped_end);
>>                 if (err)
>>                         break;
>>         } while (pud++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -302,7 +310,8 @@ static int vmap_try_huge_p4d(p4d_t *p4d, unsigned long addr, unsigned long end,
>>
>>  static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>                         phys_addr_t phys_addr, pgprot_t prot,
>> -                       unsigned int max_page_shift, pgtbl_mod_mask *mask)
>> +                       unsigned int max_page_shift, pgtbl_mod_mask *mask,
>> +                       unsigned long *mapped_end)
>>  {
>>         p4d_t *p4d;
>>         unsigned long next;
>> @@ -317,10 +326,12 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>                 if (vmap_try_huge_p4d(p4d, addr, next, phys_addr, prot,
>>                                         max_page_shift)) {
>>                         *mask |= PGTBL_P4D_MODIFIED;
>> +                       *mapped_end = next;
>>                         continue;
>>                 }
>>
>> -               err = vmap_pud_range(p4d, addr, next, phys_addr, prot, max_page_shift, mask);
>> +               err = vmap_pud_range(p4d, addr, next, phys_addr, prot,
>> +                                    max_page_shift, mask, mapped_end);
>>                 if (err)
>>                         break;
>>         } while (p4d++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -329,7 +340,7 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>
>>  static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>                         phys_addr_t phys_addr, pgprot_t prot,
>> -                       unsigned int max_page_shift)
>> +                       unsigned int max_page_shift, unsigned long *mapped_end)
>>  {
>>         pgd_t *pgd;
>>         unsigned long start;
>> @@ -346,11 +357,12 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>         BUG_ON(addr >= end);
>>
>>         start = addr;
>> +       *mapped_end = addr;
>>         pgd = pgd_offset_k(addr);
>>         do {
>>                 next = pgd_addr_end(addr, end);
>>                 err = vmap_p4d_range(pgd, addr, next, phys_addr, prot,
>> -                                       max_page_shift, &mask);
>> +                                       max_page_shift, &mask, mapped_end);
>>                 if (err)
>>                         break;
>>         } while (pgd++, phys_addr += (next - addr), addr = next, addr != end);
>> @@ -364,18 +376,32 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>>  int vmap_page_range(unsigned long addr, unsigned long end,
>>                     phys_addr_t phys_addr, pgprot_t prot)
>>  {
>> +       unsigned long mapped_end = addr;
>>         int err;
>>
>>         if (WARN_ON_ONCE(!PAGE_ALIGNED(addr) || !PAGE_ALIGNED(end)))
>>                 return -EINVAL;
>>
>>         err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
>> -                                ioremap_max_page_shift);
>> -       if (!err)
>> +                                ioremap_max_page_shift, &mapped_end);
>> +       if (err) {
>> +               /* Undo the part the walk installed before it failed. */
>> +               if (mapped_end > addr)
>> +                       __vunmap_range_noflush(addr, mapped_end, true);
>> +       } else {
>>                 err = kmsan_ioremap_page_range(addr, end, phys_addr, prot,
>>                                                ioremap_max_page_shift);
>> -       if (!err)
>> -               flush_cache_vmap(addr, end);
>> +               if (err) {
>> +                       /*
>> +                        * Only the KMSAN metadata failed, the walk mapped
>> +                        * the whole range. Undo it all. The callers are
>> +                        * ioremap and arch setup code, always sleepable.
>> +                        */
>> +                       __vunmap_range_noflush(addr, end, true);
>> +               } else {
>> +                       flush_cache_vmap(addr, end);
> 
> This again skips TLB flushing after __vunmap_range_noflush(). I'm not
> sure that's ok even if there was no explicit access.

I haven't forgotten this issue; I've been reviewing relevant materials recently.
I think I can answer this now.

You're right, calling __vunmap_range_noflush() unconditionally like this is unsafe.
A translation table entry may be cached in the TLB as the result of a speculative
access, so we cannot tell that the range is not in the TLB,

I'm still polishing v6. Thanks for spotting this one, you saved me from planting another
landmine!

Thanks
Best Regards
Hao

> 
>> +               }
>> +       }
>>
>>         return err;
>>  }
>> --
>> 2.25.1
>>

