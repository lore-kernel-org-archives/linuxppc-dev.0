Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8511B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 02:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BewFNDDM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn79L63m0z2yks;
	Sun, 13 Dec 2026 13:51:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1333"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797130262;
	cv=none; b=Vgr1j5gb9U0jZEMliA4ap0suGeEOzHJLghC5scX+8vBqOaHFXMh2/hB9kyYIitcubcbTg4/R171nvEPOjHxGUQx2WKdZUu0h6dHrgdvw2CGNywKRfOoE0442U+IuuyHfSL9VwVuUvnzHec26juofCiXveU++1bhni60qgsUNvKpNH5BarEF1KRA0dFd76qXAkq5qjgEbf9rPD9LENu/cylS4ZBIG3rig4wDPiIzXr9/nXHhjquA5lhSIM2Ec1G+ZEEyGfLATntmk4Qr1CJiCy5SaMaPG7Rlw/MoeEbVVWVo92S4+cil5y9fQMkjSHCfnNLSZBzrLFVJFs4CThbZofw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797130262; c=relaxed/relaxed;
	bh=fbAr9Rb3ygsnfed6bypS8H4Iq1avK84hPrNoeTsDXq4=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=Rtqse+bTJBFuUGZQsPgl2J7d2ivnBtpiT+PTO7aQBxJbGt58/rqJ3H535upH59+d3u2yji211xd62aRtK3atSh90XGVtBNRNss/bV28VdoiCQG7ylrB0UK9G38w6FwPNoEifJ4KVVGwYsjZ36i2Hs2X92hAxwc+Y5pGT2kZKV43LF4GAQHWQsjA76iVaJD54WlvtbjmI/qShUqcJCDTgZ3zuvvrMT2HyZP22IF0j4De8T5N4Pcp7tuNR+jd1I5+IXodjcKph63BbTpO6y/NyU+14JAWXPyGKQ/leGAIFK0ClIUOdDFQKqIMlig61klEH2wm7lv3AtfW/K+rSMYRQig==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BewFNDDM; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1333; helo=mail-dy1-x1333.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BewFNDDM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1333; helo=mail-dy1-x1333.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1333.google.com (mail-dy1-x1333.google.com [IPv6:2607:f8b0:4864:20::1333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn79K1bZdz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 13:51:00 +1100 (AEDT)
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-389abda70cbso2835663eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 18:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797130258; x=1797735058; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fbAr9Rb3ygsnfed6bypS8H4Iq1avK84hPrNoeTsDXq4=;
        b=BewFNDDMQhNzuegUhLZFuO3fvvjMcpS6iMBAswXzVnRt3pQQ0AiZ5yx0etlqEEHV8f
         GO5tQRroOcm4FYzY6I9tWRWJ07XWWDS7Upm3kzI511vDk7c9hmpEgWv4+uUU+jXLT883
         gid9fkBdnntExN9Vz6hIAVQa376MSJx51MHCgUykMpKkOXk/7zYC2zDbtFb6dlTSwN8r
         74pcUkwlvshZ3nH3On1qW4iDAz4bkGNQAC562Wi9yi1+ZqXyBbUeZ+ScYM7UYuojZNzf
         n4F9DV/8OhCC9Q6p9RDK5ucxZzK5Bd932m/zdSGoMiuSVbRG/TOGeykGbWIHECGaYgtE
         DnXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797130258; x=1797735058;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fbAr9Rb3ygsnfed6bypS8H4Iq1avK84hPrNoeTsDXq4=;
        b=xdZ4fNvwAdodQZMYxo9Qd62N2W6hdOYUMgZtx9jyUrwAdoPA0R7gRy9znpFvlfbP0k
         kCLfUC3q80UqHNil8f9Y9ObMiX9abGpi6zlTs67UmJj9/g6MLGyxZIfSbWO/aBHkFefn
         5/kKX0HL63b+iHwPahrTewkf0iQRbRO1IhNr17sxZo+xH/XeI/IgbdZERhvoJN21LAvv
         Fy7Ki93O7WU++NQZ9a3wHgJ+J77nPYyJU9njMrvd8Aj380rqX4m4SL/SMNNv5L6P4Fu8
         O3yXzeGPJ4SjD8Sc7SxzJF1CP8zYBiDBHkAvR1KW/+n0OlKNcLWEKQ24rnq2EuAqkGsH
         qFqg==
X-Forwarded-Encrypted: i=1; AL+hErFg5Pwmfn7Daa/5fAldqF5P5XMOAz1vfQBIOVHiIyqGCgQVISalWqRW+zqBHwlVcyS1viQ6SuB3+AUODXA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHOp835fH0Y9/7PDW7vBJ7YNp2exj1ngMC6d3g34NRZYeu4JV4S
	nWhBoWZtISQHe2n+IlLGTvNP0rPlieBm9LtGebYDzDRqVXA6CftcOwGF
X-Gm-Gg: AZFdTZcU7D6ZPp4zBxONFauJ879s3KFf8KlfJ5vrE2uHWrJsDThBR1GnvYd25jMSRpy
	CHTAxo2CyDpKukj/akO5HTgmdmXfw2XJNq5pwZfd6lUXG0FZHm8BCDKqrSIIaKgA/+/nSdx7A5K
	xT81LcLqyuIwV5PpBE88BJkPTRJn0S6hwfF1sJ7vRN9WAqE1bqnU8lixNMJVYLRTfWoaRshfdnv
	/C/ERA6fWsikG9lqS1Oj1UgkLLwsx+Dt4jYdjweIHQqpbEwtuGvyaH+e9OtXwtZDMkP34K7GPak
	+JbeHlUPax5tIeUvSIrWjDLs0Cm68h2Pgxbv6ZFAvMP+unUF2g1fBCqIuR9N2jNMzfzA+Fy+RFj
	w/GULb0rzTFeBjwjGEpAR1PHHI3sY/rBkdJKfZdAYxAqjI1qfw5GfMSdSv5TtJMukXxzCZkkYxY
	qmg7nkviNMx16onZe80jdFLyxthOG7XnWDJ5i36oik4i0oo3i7jnjjM+VTEAvnfGIMxCITGtHEa
	YRdBzEt8tnvXdFqQNqTPfyugq9bldPdP5TEGjr/u38izRpBJWuSvbyBLvudkxdtsOKo26tExuuh
	/iQ7aOKeAIHJcfO8ZSljdr5plho=
X-Received: by 2002:a05:7301:1699:b0:385:5b47:8aad with SMTP id 5a478bee46e88-389f63cfcdemr2830763eec.19.1797130257594;
        Sat, 12 Dec 2026 18:50:57 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm16218787eec.19.2026.12.12.18.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:50:56 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Muchun Song <songmuchun@bytedance.com>
Cc: Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Muchun Song <muchun.song@linux.dev>, David
 Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>, Michael Ellerman <mpe@ellerman.id.au>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
Date: Sun, 13 Dec 2026 07:58:32 +0530
Message-ID: <se01ud67.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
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

Andrew Morton <akpm@linux-foundation.org> writes:

> On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song <songmuchun@bytedance.com> wrote:
>
>> PowerPC radix currently uses a private HVO vmemmap population path because
>> the generic path lacks several properties it requires. This duplicates the
>> generic sparse-vmemmap page-table walk even though the HVO layout itself
>> does not require architecture-specific handling.
>> 
>> First, PowerPC uses the regular page-table allocators for runtime vmemmap
>> tables, while the generic path uses vmemmap_alloc_block() for intermediate
>> tables, bypassing the normal page-table constructor and destructor
>> lifecycle.
>> 
>> Second, with 64 KiB base pages, multiple sparsemem sections can share one
>> vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
>> the expected shared tail page.
>> 
>> Third, a PMD-sized vmemmap mapping can also span multiple sections. An
>> HVO-capable section can therefore encounter an ordinary mapping created
>> for a neighboring section. The generic path rejects it instead of reusing
>> it and disabling HVO for the current section.
>> 
>> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
>> ptesync once they are set. Its radix__vmemmap_pte_populate() issued one
>> for every PTE, while the generic vmemmap_pte_populate() did not. The
>> generic path now calls flush_cache_vmap() after population, which is a
>> ptesync on PowerPC, so the per-PTE ptesync can be removed.
>> 
>> This series removes these restrictions. Patches 1 and 2 address the first
>> issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.
>
> Tested, thanks.  tl;dr: I tried hard but couldn't break it.
>
> : Tested on x86_64 under KVM and emulated powerpc64le (radix, 64K and
> : 4K), base against base+series.  The [6/7] problem reproduces on the
> : base: a 1G-aligned device DAX namespace under an existing vmemmap PMD
> : gives the mm_init.c:600 warning, and in one layout O_DIRECT I/O on the
> : device fails with ENOMEM.  The NULL deref oops didn't show.  With the
> : series that is all gone.
> : 
> : Failing 10 of the 11 changed error paths unwound cleanly, populate and
> : remove serialize on mem_hotplug_lock, and mode changes and 1G hugetlb
> : boot pages are fine under KASAN, lockdep and DEBUG_VM.  No timing
> : difference in bind/unbind, hugetlb free/alloc or namespace creation.
>
>> Patch 6 is a standalone fix posted earlier but not yet merged:
>> 
>>   https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.com/
>
> Someone merge that patch!
>
> I kept on hitting oopses so I added your "dax/pmem: fix unaligned
> compound devmap initialization" which fixed them up.  That patch is in
> libnvdimm-for-next, presumably as a next-merge-window thing.
>
>
> Fault-injecting allocations triggered a WARN splat which Claude fixed
> like this:
>
>
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: powerpc/mm/radix: map only the requested vmemmap range with base pages
> Date: Wed, 09 Dec 2026 20:37:14 -0800
>
> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
> vmemmap allocation fail, and kept failing after the fsdax namespace was
> destroyed:
>
>   WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>
> If the PMD_SIZE allocation for a vmemmap block fails,

It is not necessary for this to be reproduced only when the vmemmap
block alloc fails. We can even hit this simply with ndctl commands for
e.g. with the following Qemu options:

    -m 3G,slots=2,maxmem=16G
    -object memory-backend-file,id=memnvdimm0,share=yes,mem-path=<file>,size=4352M
    -device nvdimm,label-size=256M,memdev=memnvdimm0,id=nvdimm0,slot=1,uuid=<uuid>,node=0

    ndctl create-namespace -r region0 -m raw              -s 1280M
    ndctl create-namespace -r region0 -m devdax -M dev -a 2M -s 256M
    ndctl create-namespace -r region0 -m devdax -M mem -a 2M -s 256M
    ndctl destroy-namespace -f namespace0.2
    ndctl destroy-namespace -f namespace0.1
    ndctl destroy-namespace -f namespace0.0
    ndctl create-namespace -r region0 -m devdax -M mem -a 1G

That last command then gives the following warning splat. This happens
because the non-altmap path can leave stale vmemmap PTEs behind and when
the last command maps an HVO-capable device over that range, it finds a
stale PTE where the shared tail page is expected hence the warning: 


[  491.354733][  T376] WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x458/0x770, CPU#0: ndctl/376
<...>
[  491.358240][  T376] NIP [c000000000720970] vmemmap_populate_basepages+0x458/0x770
[  491.358371][  T376] LR [c000000000720914] vmemmap_populate_basepages+0x3fc/0x770
[  491.358512][  T376] Call Trace:
[  491.358607][  T376] [c000000007d96be0] [c000000000720914] vmemmap_populate_basepages+0x3fc/0x770 (unreliable)
[  491.358816][  T376] [c000000007d96ca0] [c000000000720f94] vmemmap_populate_hugepages+0x22c/0x350
[  491.359000][  T376] [c000000007d96d50] [c0000000000a58e8] radix__vmemmap_populate+0x860/0xa80
[  491.359181][  T376] [c000000007d96e70] [c000000000090f80] vmemmap_populate+0x44/0x4e4
[  491.359365][  T376] [c000000007d96f50] [c000000000721170] __populate_section_memmap+0xb8/0x110
[  491.359520][  T376] [c000000007d96fa0] [c000000000721574] sparse_add_section+0x270/0x508
[  491.359671][  T376] [c000000007d97020] [c0000000006d6d28] __add_pages+0x158/0x264
[  491.359858][  T376] [c000000007d970d0] [c00000000008f454] add_pages+0x30/0xe4
[  491.360024][  T376] [c000000007d97100] [c00000000008f594] arch_add_memory+0x8c/0xcc
[  491.360179][  T376] [c000000007d97150] [c0000000007880d8] memremap_pages+0x334/0xa38
[  491.360352][  T376] [c000000007d97220] [c000000000788818] devm_memremap_pages+0x3c/0xa4
[  491.360518][  T376] [c000000007d97260] [c000000001404694] dev_dax_probe+0x264/0x3d0
[
 

> radix__vmemmap_populate() falls back to base pages, starting from the
> PMD-aligned address rather than start.  That maps vmemmap pages outside
> the requested range.  A later hotplug overlapping that PMD finds PTEs
> already present and hits the WARN.  The device DAX namespace then fails to
> probe.  Skip addresses below start in the base page loop.
>
> The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
> population", which makes the left-over entries fatal.
>
> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")

should we cc:stable as well here?

> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Donet Tom <donettom@linux.ibm.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
> Cc: Muchun Song <muchun.song@linux.dev>
>
>  arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
>  1 file changed, 9 insertions(+)

The change LGTM. Feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


