Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140C1606A331
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S6TIcqBz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlPVf2FLKz2yXj;
	Thu, 10 Dec 2026 18:30:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::f5"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796887802;
	cv=none; b=ZMO2tzMOQVzuvAwTF4fx6mMhn72d2PjBaV57qPKALZ26tMZ/xG0HunMA7ghf7iq4dgSUhoe6wCuW9xJst+HmOkMGCVd8y/NWdT8sih926UVEuMYa5lCDxzY9S5Ms3DnmH6xb4aqSFGjnGZqw5RISsQ7OHDnYdOV2yvEHTgTRlVxkXn1wojobltZsD5n9RyiRdDGSb2neH0Ro4gwIAx1r9Gt5nWD1zAJhwoki3j28G78acVdiP9A4xeK98vHziAwvII1zbucPVM0d46HFbQt6hJ5+7+U9pi8TCG1APeml9gtxs3GX4RfJMAt8ihkJn4N0rkhgUCwJShSBq1RloCVgVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796887802; c=relaxed/relaxed;
	bh=Wc/1yQyX+r8ZT8P9oFNfWeNo1M5hFharG4OEkAAisgU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=ZEzsX9PpZFQPr0Wl7lSXEYAb6gFRZCmupALF8CEV8liNtq3o18ffC0zohP4DhuqaokTNHKv49+CQKJVlB1SDOEpSnHw4G3H0V3uOQb1CKnWDvJK3cVZk94wG2dE7v8e9qirEHJRdd6SywjB3d9l/1U7GpdKvJXJ/df+wCE1JI2vskhICnRfl4s3CRmHjoZROyJeyHRFuP2zRSMqZ8uCoe4WYuZH9sWnaRFZwflJQXVqypHi9mR49a0tqOmaxUc8iREO9tVrzFwtMqV2HRbIIXnWurggOCyXscsP44kGb/FdDYgSy5tkwyBxbTeNKEgUWNx+wWWUHoFwcWRkGqi62pA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S6TIcqBz; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::f5; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S6TIcqBz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::f5; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-245.mta1.migadu.com [IPv6:2001:41d0:203:375::f5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlPVb1nlfz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:29:57 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=K4aUmkvRTTlGzdBh+LdQG9qS/6z4NduN1YNS7byF/2k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887779; v=1; x=1797492579;
 b=S6TIcqBzEAv9ejnQP5E94Su/dNuvUlgGpacfSjOc1x1ymKRNEoDXTSsOlSY5c2O+6FdpWNZ6
 I2mGxlxvoo8XajpKvj/QmLdS62fCEJxWBZnR8JJ32iiSx8rqJHFCcdyB3+RXHxaIgFxIxTchMAF
 7JcQ25uUp1b3SaQ5xswLdyq8=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 153c47c507de59c8;
	Thu, 10 Dec 2026 07:29:39 +0000
X-Mizu-Trace-ID: 153c47c507de59c8
X-Migadu-Flow: FLOW_OUT
Message-ID: <528c3082-192f-4074-9f93-89caee2c9b01@linux.dev>
Date: Thu, 10 Dec 2026 15:29:34 +0800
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
Subject: Re: [PATCH v6 08/10] mm/vmalloc: undo what a failed
 __vmap_pages_range_noflush() installed
To: Alexander Potapenko <glider@google.com>
Cc: Suren Baghdasaryan <surenb@google.com>,
 Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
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
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-9-hao.ge@linux.dev>
 <CAG_fn=WO1dwYeK64y3Y+w+4h_PaVBpnaJXARvmiyi7_u_ZunUA@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAG_fn=WO1dwYeK64y3Y+w+4h_PaVBpnaJXARvmiyi7_u_ZunUA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexander

On 2026/12/10 01:25, Alexander Potapenko wrote:
> On Thu, Dec 3, 2026 at 10:28 AM Hao Ge <hao.ge@linux.dev> wrote:
>>
>> A page array is mapped into a contiguous virtual range by
>> __vmap_pages_range_noflush(), which serves vmap_pages_range() and
>> the vmalloc paths, and by vmap_pages_range_batched(), which serves
>> vmap(). The walk may fail halfway, and the PTEs installed so far
>> stay behind.
>>
>> The callers do not agree on who cleans it up. pcpu_map_pages() and
>> kmsan_ioremap_page_range() roll back what they mapped, while
>> vm_module_tags_populate() and the __GFP_NOFAIL retry loop in
>> __vmalloc_area_node() expect a clean range from the mapping function.
>> For them the leftovers stay mapped, and the next attempt to map the
>> same range trips the WARN_ON(!pte_none()) in vmap_pages_pte_range().
>>
>> Both __vmap_pages_range_noflush() and vmap_pages_range_batched()
>> now undo what they installed, up to the point where the walk
>> failed. vmap_pages_range_noflush_walk() reports how many pages it
>> mapped through its index into the pages array, and the batched path
>> uses the end of the last installed batch.
>>
>> Going further would clear PTEs that are not ours.
>> vmap_pages_pte_range() fails with -EBUSY instead of installing over
>> a PTE that is already set, so a PTE below the failure point can
>> only be ours, and a PTE above it belongs to somebody else, for
>> example when the caller's range overlaps an existing mapping.
>>
>> The flush_cache_vmap() now only runs when the mapping succeeded,
>> as flushing a half-installed mapping is pointless. The undo flushes
>> the cache and the TLB itself with vunmap_range_nokmsan(), which
>> leaves the KMSAN metadata alone.
>>
>> The KMSAN metadata is set up for the whole range before the mapping
>> starts, so the undo tears it down as a whole and flushes its TLB
>> right away, since the undo paths do not go through the lazy purge
>> and vmap() may retry the range right after. The undo may run with
>> a non-blocking gfp mask, so it passes gfpflags_allow_blocking() as
>> can_resched.
>>
>> The undo calls a new kmsan_vunmap_range(), which tears the
>> metadata down and flushes its TLB in one go.
> 
> Can we call kmsan_vunmap_range_noflush() directly in
> vmap_pages_range_noflush() and vmap_pages_range_batched()?
> Nobody will touch the shadow/origin metadata after a failed mapping
> until the VA is vmapped again, and the next call to
> kmsan_vmap_pages_range_noflush() flushes both metadata TLBs normally
> (despite the _noflush suffix).
> Using kmsan_vunmap_range_noflush() also matches normal
> vunmap_range_noflush() and avoids issuing two TLB flush IPIs from the
> non-blocking error path.

Yes, we can. I came to the same conclusion after walking through the KMSAN
logic in patch 02.

Thanks
Best Regards
Hao



