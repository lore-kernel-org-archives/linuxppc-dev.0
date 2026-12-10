Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EAD606A323
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=avEakI5N
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlPYY3D5fz2ybQ;
	Thu, 10 Dec 2026 18:32:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::5b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796887953;
	cv=none; b=i4BzzmgKUtjtR2UbJ4UPpdZwfLrN26kYrzErjQMaCtentvExb2lbEb9rbH4/L/iYo68ycuem8EjobaJwTIMJ6NanVv6vprRziBHmjZ/4T+xlKdQDo5pVir/Pb1ZTNrKCGjQ9SNms5u1Kh6LlkKoCM0cUGvjL+u3Rh3yWrfMrZFEjpmLB5czNxzj1znWkLvimAzOQPmQZalz5/eXozDw+iNzjsYaBTaSsfIzRJj4ykCLIZnfToR8WM5aLdaa6Ek5W/CJy1SqYpfhlNAaZGBwMvW2z7g3mbXeSD+4YLniiYlqp31t1BjWztYoYGgEFc4H1wwyy/JWccRIAby10Q4RP9g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796887953; c=relaxed/relaxed;
	bh=KDt/O/mo5A9EdyDJ6geVR7xydD/6SYv7Ft3Ns2i66z0=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=JU5nj6hnl8AhQ9SEFA6oq8iS53ptZSjw5HaOLDEZppnDxz5spWboXY1Wza7V5rAHCq7+/ZVEH7eCBRzFVFZmhg1MdXBsf6+84q3jnlfyvjzpcmeB2kHhtgnFYT7aUuOwCDUD4EeTiDFWQF5ZuSbANfRBG733QZHZkYs4/oKfqUnwMBPJyaev97h1gsspW+CIPvf3Dyk51lR76WN99VvWcwD4MYL76zJPr/HPGH8p3A3B8XFmjhnvTJn8+3RmpUm/u2kv/QCdHxujsYi6MBRN9l8P+Y+HM/pA9Q/SEZvw6Tc6A7GcwF8fsRGR231k3fKb1qj7dlNPnfdH1tHsDyJthg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=avEakI5N; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::5b; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=avEakI5N;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::5b; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-91.mta1.migadu.com [IPv6:2001:41d0:203:375::5b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlPYX33cnz2yXj
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:32:32 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=ib/N7LckOAHo0k8gqfJqeJW02jgV1sPwCXKFYVSxDbQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887933; v=1; x=1797492733;
 b=avEakI5NDqNUOOgUurud/tJg4FfQtsdtDP0FLLZl8SSFF9nV8znZ7yv+DvqXuA4LrZIJ0w9y
 wKQhO8EpvUZQy5cuyG5Hgzs48jlkvOqOVQ3ix83vXJLye7rffjzyxisuz3fSnJ9aVh2b5LzJOUo
 e6m94aoeY508buD20G1BzN2s=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 4405a680add7f6ca;
	Thu, 10 Dec 2026 07:32:12 +0000
X-Mizu-Trace-ID: 4405a680add7f6ca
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
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
Date: Thu, 10 Dec 2026 15:31:57 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>,
 Alison Schofield <alison.schofield@intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <C75436E2-021E-460B-972E-695CA44236E0@linux.dev>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 13:55, Andrew Morton <akpm@linux-foundation.org> =
wrote:
>=20
> On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song =
<songmuchun@bytedance.com> wrote:
>=20
>> PowerPC radix currently uses a private HVO vmemmap population path =
because
>> the generic path lacks several properties it requires. This =
duplicates the
>> generic sparse-vmemmap page-table walk even though the HVO layout =
itself
>> does not require architecture-specific handling.
>>=20
>> First, PowerPC uses the regular page-table allocators for runtime =
vmemmap
>> tables, while the generic path uses vmemmap_alloc_block() for =
intermediate
>> tables, bypassing the normal page-table constructor and destructor
>> lifecycle.
>>=20
>> Second, with 64 KiB base pages, multiple sparsemem sections can share =
one
>> vmemmap PTE. The generic HVO path rejects an existing PTE even when =
it maps
>> the expected shared tail page.
>>=20
>> Third, a PMD-sized vmemmap mapping can also span multiple sections. =
An
>> HVO-capable section can therefore encounter an ordinary mapping =
created
>> for a neighboring section. The generic path rejects it instead of =
reusing
>> it and disabling HVO for the current section.
>>=20
>> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
>> ptesync once they are set. Its radix__vmemmap_pte_populate() issued =
one
>> for every PTE, while the generic vmemmap_pte_populate() did not. The
>> generic path now calls flush_cache_vmap() after population, which is =
a
>> ptesync on PowerPC, so the per-PTE ptesync can be removed.
>>=20
>> This series removes these restrictions. Patches 1 and 2 address the =
first
>> issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.
>=20
> Tested, thanks.  tl;dr: I tried hard but couldn't break it.

Thanks for your test.

>=20
> : Tested on x86_64 under KVM and emulated powerpc64le (radix, 64K and
> : 4K), base against base+series.  The [6/7] problem reproduces on the
> : base: a 1G-aligned device DAX namespace under an existing vmemmap =
PMD
> : gives the mm_init.c:600 warning, and in one layout O_DIRECT I/O on =
the
> : device fails with ENOMEM.  The NULL deref oops didn't show.  With =
the
> : series that is all gone.
> :=20
> : Failing 10 of the 11 changed error paths unwound cleanly, populate =
and
> : remove serialize on mem_hotplug_lock, and mode changes and 1G =
hugetlb
> : boot pages are fine under KASAN, lockdep and DEBUG_VM.  No timing
> : difference in bind/unbind, hugetlb free/alloc or namespace creation.
>=20
>> Patch 6 is a standalone fix posted earlier but not yet merged:
>>=20
>>  =
https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.=
com/
>=20
> Someone merge that patch!
>=20
> I kept on hitting oopses so I added your "dax/pmem: fix unaligned
> compound devmap initialization" which fixed them up.  That patch is in
> libnvdimm-for-next, presumably as a next-merge-window thing.
>=20
>=20
> Fault-injecting allocations triggered a WARN splat which Claude fixed
> like this:
>=20
>=20
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: powerpc/mm/radix: map only the requested vmemmap range with =
base pages
> Date: Wed, 09 Dec 2026 20:37:14 -0800
>=20
> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
> vmemmap allocation fail, and kept failing after the fsdax namespace =
was
> destroyed:
>=20
>  WARNING: mm/sparse-vmemmap.c:268 at =
vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>=20
> If the PMD_SIZE allocation for a vmemmap block fails,
> radix__vmemmap_populate() falls back to base pages, starting from the
> PMD-aligned address rather than start.  That maps vmemmap pages =
outside
> the requested range.  A later hotplug overlapping that PMD finds PTEs
> already present and hits the WARN.  The device DAX namespace then =
fails to
> probe.  Skip addresses below start in the base page loop.
>=20
> The rounding came with f5164797284d, before "mm: Generalize HVO =
vmemmap
> population", which makes the left-over entries fatal.
>=20
> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start =
alignment")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Donet Tom <donettom@linux.ibm.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
> Cc: Muchun Song <muchun.song@linux.dev>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

THanks.=

