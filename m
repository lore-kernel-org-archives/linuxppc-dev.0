Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4024C606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 05:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0Vc8nKLd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlMPK6z7yz2xnW;
	Thu, 10 Dec 2026 16:55:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796882117;
	cv=none; b=ZZgV2ucdeCfsdwmwNM0o+FUzYRx1UzFi4SoVZit7Vd71k2j48rGuzW5TX3Qw2Eje+pG1A6KzjEZqdzl3oW/ZfGWHWE4uB+FFZy+sEDHPEYa7SfluJ4F7P7LrkMN0MwvRULblfbk4vjwlS9H+qdinHWeYK9sT4BnkS53UDYuxCoigEVMkLD0XBKpXXFAf5L1Na4BMtvO6TQri+ctIBhoMQ9sL8hILe+E+8ZhRZXQIaHirMqCxCGyhgavkv/unxlRh939718D85KVXmcudvUXhRGA8Mb4/3fVwL10apPCLaNWDTz3YhKhe1PiaR8VsVqb34Isa4UiTDgIqa36n/01jvw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796882117; c=relaxed/relaxed;
	bh=7mxxjTYbIkdNgJWXh8mB9SpXq1aJRILTwI/BpQi+ark=;
	h=Date:From:To:Cc:Subject:Message-Id:In-Reply-To:References:
	 Mime-Version:Content-Type; b=jlI6VANlQod0gQ+A6Qu7zVDO/mAb3xXeJULfkWhjjDL9F/eVQn4kcDVt0xwbTVJmCqOTCtGm9EYq+nurRE3OZMkpKi3HBPtxLRXRaJp2Ikkkx3fw8IyFk4I5f7bEwL9ZWEyxFF9MxWF5Rpp8iajZ9KCzOq6+UuVBP90LWqZcAGV/2ouLmfqK4DB9u9HhEQi9rvo4k6cOCy85mnOoiDgu0/+HUn501TlBCoaWUoBMvtlPbvzsn4Cat9L5AXrYnpI1pnyjOkjAN3OheN8kLfUG3YUJreYq6nwvwwkOGbY26j/nktql78JejaoIszY+nrFy8YpNkiqNI0Jqd6oa9VRYSw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org; dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0Vc8nKLd; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linux-foundation.org
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0Vc8nKLd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux-foundation.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlMPJ2BYfz2xlq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 16:55:16 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4CCA94351A;
	Thu, 10 Dec 2026 05:55:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8FE71F00936;
	Thu, 10 Dec 2026 05:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796882113;
	bh=7mxxjTYbIkdNgJWXh8mB9SpXq1aJRILTwI/BpQi+ark=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=0Vc8nKLdwzuqhANF/qTtcb0okxYepZv9t+zlfpeO2sIiVXhJERrBR1oap2SFBK1Io
	 XsLbG5Ns6bSiBL6jVJ0W9d6+DYkQX1zwu7T54i42LWGtlPg7Ie4qjJljCvXK0mGk2V
	 1Vk69VVIAiz7UkIsGyJLHT9mww93eIwO+TTQsZhw=
Date: Wed, 9 Dec 2026 21:55:12 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Muchun Song <muchun.song@linux.dev>, David
 Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down
 <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>,
 Michael Ellerman <mpe@ellerman.id.au>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
Message-Id: <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song <songmuchun@bytedance.com> wrote:

> PowerPC radix currently uses a private HVO vmemmap population path because
> the generic path lacks several properties it requires. This duplicates the
> generic sparse-vmemmap page-table walk even though the HVO layout itself
> does not require architecture-specific handling.
> 
> First, PowerPC uses the regular page-table allocators for runtime vmemmap
> tables, while the generic path uses vmemmap_alloc_block() for intermediate
> tables, bypassing the normal page-table constructor and destructor
> lifecycle.
> 
> Second, with 64 KiB base pages, multiple sparsemem sections can share one
> vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
> the expected shared tail page.
> 
> Third, a PMD-sized vmemmap mapping can also span multiple sections. An
> HVO-capable section can therefore encounter an ordinary mapping created
> for a neighboring section. The generic path rejects it instead of reusing
> it and disabling HVO for the current section.
> 
> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
> ptesync once they are set. Its radix__vmemmap_pte_populate() issued one
> for every PTE, while the generic vmemmap_pte_populate() did not. The
> generic path now calls flush_cache_vmap() after population, which is a
> ptesync on PowerPC, so the per-PTE ptesync can be removed.
> 
> This series removes these restrictions. Patches 1 and 2 address the first
> issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.

Tested, thanks.  tl;dr: I tried hard but couldn't break it.

: Tested on x86_64 under KVM and emulated powerpc64le (radix, 64K and
: 4K), base against base+series.  The [6/7] problem reproduces on the
: base: a 1G-aligned device DAX namespace under an existing vmemmap PMD
: gives the mm_init.c:600 warning, and in one layout O_DIRECT I/O on the
: device fails with ENOMEM.  The NULL deref oops didn't show.  With the
: series that is all gone.
: 
: Failing 10 of the 11 changed error paths unwound cleanly, populate and
: remove serialize on mem_hotplug_lock, and mode changes and 1G hugetlb
: boot pages are fine under KASAN, lockdep and DEBUG_VM.  No timing
: difference in bind/unbind, hugetlb free/alloc or namespace creation.

> Patch 6 is a standalone fix posted earlier but not yet merged:
> 
>   https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.com/

Someone merge that patch!

I kept on hitting oopses so I added your "dax/pmem: fix unaligned
compound devmap initialization" which fixed them up.  That patch is in
libnvdimm-for-next, presumably as a next-merge-window thing.


Fault-injecting allocations triggered a WARN splat which Claude fixed
like this:


From: Andrew Morton <akpm@linux-foundation.org>
Subject: powerpc/mm/radix: map only the requested vmemmap range with base pages
Date: Wed, 09 Dec 2026 20:37:14 -0800

On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
vmemmap allocation fail, and kept failing after the fsdax namespace was
destroyed:

  WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470

If the PMD_SIZE allocation for a vmemmap block fails,
radix__vmemmap_populate() falls back to base pages, starting from the
PMD-aligned address rather than start.  That maps vmemmap pages outside
the requested range.  A later hotplug overlapping that PMD finds PTEs
already present and hits the WARN.  The device DAX namespace then fails to
probe.  Skip addresses below start in the base page loop.

The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
population", which makes the left-over entries fatal.

Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Donet Tom <donettom@linux.ibm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>

 arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages
+++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
 	pmd_t *pmd;
 	pte_t *pte;
 	unsigned long pfn = page_to_pfn((struct page *)start);
+	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);
 
 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
 		return vmemmap_populate_hugepages(start, end, node, NULL);
@@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
 		}
 base_mapping:
 		/*
+		 * Base pages below the requested range would map the
+		 * vmemmap of other sections and would never be freed.
+		 */
+		if (addr < base_start) {
+			next = base_start;
+			continue;
+		}
+		/*
 		 * Not able allocate higher order memory to back memmap
 		 * or we found a pointer to pte page. Allocate base page
 		 * size vmemmap
_


