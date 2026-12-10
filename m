Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683A1606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ThU8H9FT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlPFd0dcYz2xqL;
	Thu, 10 Dec 2026 18:18:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::d0"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796887124;
	cv=none; b=Ac+AjzS998DnC1Ah/0yD6/+BBV1FOhB0eZ/O4F9rSl2gQ9t++pIDtv+u5SnvIXgAvDFSUMPpVtZHPDipHKX3v74N8B6Ym1JAVL6dbXeTAiMJEkhaL2qgpdZ4KkrEq3lVA27IERfF2znPJ9JW9zmALyXUvIdTYvATtYxHkT0/5U8hJszpmT0FbKnCgDbKVIT2zMGubunOIrjjMfuLdyPxTEkS7C9/PjF4qynKbDzCInCVE71LrqNFXu4e27UhhQiFrHLTslnZx+wVXh086SzMK9xEjpfrduz0u3VsY0HPR2kMZuJHqsOJfQmcistRnDCHtSn9TyweGRlOEFKVSe2+EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796887124; c=relaxed/relaxed;
	bh=oGNEruStR4G3LX2VL4DkPS5XsS90NX5kS9UCmdj/rlo=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=IKQsMcEJ+GXBWeJ/vsOWCztDzMxETvDaw0D8rEIBcWmc5taTN/jpl+2cqCLbomOv642PtEtwxZZnHmDipy0Bf4Z3mI+hv6s25aYU92M7INu3aZxDZ9DLoMSalyLWuMx4zPolXyTNGTUGMiresmWfnKCDPSW0LsKOhMjBS3srv4tk1mLZckMgJ9cBA9fBgPrbzaOL3tqm/YUYLc0gZzm7VxDjB7CSd8rvMRsRxNQYldKmUQxHbTvAhTC33PSF9cESXlHdp54NfWVz+Tu9pLsFzX2xkOvRuuQXw3dKo6FbJjN10CCeuzNRMkgC47a3RtxbRuL5busL9lAH9RnzI/bGsg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ThU8H9FT; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::d0; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ThU8H9FT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::d0; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-208.mta1.migadu.com [IPv6:2001:41d0:203:375::d0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlPFX2fZLz2xnW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:18:38 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=PYmAyqyPRFQfrO/XAqV94Am8rNNzMmsomYG899b/n2w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887098; v=1; x=1797491898;
 b=ThU8H9FTnUNqg4MnWrvPu60eQwi3lK9I8YPypOzelY0cbCwBjvbITbhhPfZi8ewH3PxEda0k
 S2cWZhA0lUIlSRZ0V61FrRzyU3BD+WqIpmhp8Yr2Ttz3I1/6tFkjiVu7muCPokk9ZqRjGs1U7K9
 M4q6RoWzn8qjIcnJzJif3Nug=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id ba70d2869575fa7d;
	Thu, 10 Dec 2026 07:18:18 +0000
X-Mizu-Trace-ID: ba70d2869575fa7d
X-Migadu-Flow: FLOW_OUT
Message-ID: <405ea098-b9c7-4c8c-98c9-fd864c5398ca@linux.dev>
Date: Thu, 10 Dec 2026 15:18:13 +0800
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
Subject: Re: [PATCH v6 02/10] mm/kmsan: undo the shadow mapping when the
 origin mapping fails
To: Alexander Potapenko <glider@google.com>,
 Suren Baghdasaryan <surenb@google.com>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-3-hao.ge@linux.dev>
 <CAG_fn=Xde25JscXTXTMjMAOKJySOtUFGYxeYJdhEtngq_Tax5g@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAG_fn=Xde25JscXTXTMjMAOKJySOtUFGYxeYJdhEtngq_Tax5g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexander and Suren

Thanks a lot for both of your guidance. I've learned a lot.

On 2026/12/10 00:59, Alexander Potapenko wrote:
> On Thu, Dec 3, 2026 at 10:27 AM Hao Ge <hao.ge@linux.dev> wrote:
> 
> Hi Hao,
> 
> To confirm Suren's reply on the v5 thread, skipping the metadata TLB
> flush in kmsan_vunmap_range_noflush() on the lazy-purge path is
> intentional. Vmalloc shadow/origin pages are permanent per-page
> metadata (we do carve them out), and kmsan_vmap_pages_range_noflush()
> flushes both metadata ranges at map time.
> (FWIW, kmsan_ioremap_page_range() is missing a matching post-map TLB
> flush when ioremap reuses a lazily freed vmalloc VA after a small
> INVLPG purge; feel free to send a separate follow-up patch for that if
> you'd like, no need to add it to this series.)
>

Sorry Suren, my bad. I just realized I missed replying to your insightful mail.

I've done a walkthrough of the KMSAN code. I can confirm this is the
case. KMSAN reserves and binds shadow and origin pages for each page
once the buddy system takes over memory management. These pages are
not managed by the buddy allocator, so they are neither allocated
nor reclaimed. The allocator hooks just zero or poison their
contents in sync with allocation and freeing of the corresponding
page, and since the buddy allocator never hands these pages out, no
other code can ever own them.

Back to our vmalloc example, when we call vmalloc, we map the
underlying physical pages into the corresponding virtual address
range. Likewise, we also reserve shadow and origin address space
for the vmalloc region, and we use kmsan_vmap_pages_range_noflush()
to map the shadow and origin address ranges for the vmalloc virtual
range onto the shadow and origin physical pages of those underlying
pages.

I also tried to think of the worst case here. After vfree, the
underlying page goes back to the buddy allocator, somebody else
gets it and uses it through the linear map. We clear the metadata
PTEs together with the main ones, but we do not flush the metadata
TLB, so some CPU may still hold the old translations for the
shadow/origin VAs. Now if a driver has a use-after-free and reads
the freed vmalloc range on that CPU, its shadow lookup goes
through the old translation and lands on the metadata pages of
that page. Those pages are still the metadata of the same page,
they are just serving the new owner now, so the load is just a
misread. This does not affect subsequent UAF behaviour.

So for KMSAN, flushing the TLB at reuse time is acceptable and safe from my
perspective.

Thanks again to both of you for helping me sort this out.

Regarding the fix for kmsan_ioremap_page_range(), I'd be glad to
take it. It's a good chance to solidify what I've just learned,
but I'll get to it only after I wrap up my current patches.

>> kmsan_vmap_pages_range_noflush() first maps the shadow pages and then
>> the origin pages. If the second mapping fails, the first one is left
>> mapped, and the callers do not roll it back. The next vmap of the
>> same metadata range hits the stale PTEs again and fails with a
>> WARN_ON() and -EBUSY in vmap_pages_pte_range().
>>
>> Undo the shadow mapping on that error path and flush the cache and the
>> TLB for the shadow range.  The mapping may still be cached even though
>> nothing accessed it, and Documentation/core-api/cachetlb.rst requires
>> the cache flush to happen before the page table change and the TLB
>> flush after it.
>>
>> Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vmap_pages_range_noflush()")
>> Cc: stable@vger.kernel.org
> 
> We need to consistently CC stable on all the dependencies.
> I think it actually makes little sense for these patches, as KMSAN is
> a debugging tool, but feel free to keep the CC.

I will drop the Cc: stable tag in the next version.

> 
>> Suggested-by: Suren Baghdasaryan <surenb@google.com>
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> With the stable tag sorted out:
> 
> Acked-by: Alexander Potapenko <glider@google.com>

Thanks.

Thanks to you and Suren for helping me work through the KMSAN logic.
I benefited a lot from this discussion.

Thanks
Best Regards
Hao


