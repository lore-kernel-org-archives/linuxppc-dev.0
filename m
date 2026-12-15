Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12533606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rpsFkyf6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWgt5Gwlz2xyj;
	Tue, 15 Dec 2026 20:18:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::d7"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326330;
	cv=none; b=Y1QAUwkz9Ai0GfWHFU+GALkxC6Wwr3jnfz9Y5VQ1CNMsgmttHIo7i7FoWFGS4scjD2NvG/5hELdlZ3v9F8/4zJsrGK2eDSCX9wKtxxJ0jcKvEOmOANYJUUEEgECHVaI8znRLDqFl2GpCgbmnDxU6WRlSRnIRSM57y4tp8kAHHinDidGA81GZhlH57UU4UBpfTV1xbFbgPjsb+4caRjhzHFjdGO4XeaXHO6RWAOiytSJ1HSBxQC201muPeTHjt6qjCLMkt1aAmgWTa7tU3mCzLhT86oqM2vOg+tmt1MyYoybDykuHHy7qH3l2zVOIFHnMtsdCeqdCef1isVi4mXeWFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326330; c=relaxed/relaxed;
	bh=Y0a3IA8VST+kgwJvOIDIwtnnYqitzlgDDpzgOer8Sr4=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=SOMwmLT40TNim1Scjk8+KKRocQ4lvrKzsDNzdyZmY8UwvRFB0988huVRowIIAicuCnWrqwMt0kZNqthQG/IUIGCN5XtS8WU3G8gCWvx5fr4xkJJuSOLdSk40zDQ8OyQJ36Z4LLPHgxzfloianDNJrkUedmvyVrBf+Y7y09IyuTuDUD8YVHF2j/SjcNTL9ViVGi1ptBu0Hjk99He0y/3u/nzOPTjp7f3Rmpah7QzeQwIrAqi8pYF1xe+DrjghNPlAA59jrTHxRP2hnnrA4FYoE3roXLx8AWhbO18hGaHW+Xt2mJeTmahtSm66Tsv/Wqa1oSGcPNrepBrzV8rQUD39QQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rpsFkyf6; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::d7; helo=mta0.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rpsFkyf6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::d7; helo=mta0.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-215.mta0.migadu.com [IPv6:2001:41d0:1004:224b::d7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWgq2yBlz3c2v
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:18:46 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=9zFP9l33Z6xXMA3twEzlOCBYBRUBxIztSxiHK6P5li8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797326306; v=1; x=1797931106;
 b=rpsFkyf6CPmxsEbslyASqXL+QFYm0zU+IbuuJmcbyH1k8PxPLHmFoU/WT5WDPwCZpnU0BdJL
 aQNNtDKL43unhzG4MpIxz8I+iAKE9z9/ZIcULs6K9xh5iM99NCAwGouym0qsvf2UkBWxGaXPGMn
 ySGAvVOGr9OsKS02lVV2V31I=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 7895f1d9db8f1e75;
	Tue, 15 Dec 2026 09:18:26 +0000
X-Mizu-Trace-ID: 7895f1d9db8f1e75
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
Subject: Re: [PATCH] powerpc/mm/radix: map only the requested vmemmap range
 with base pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <mrq8tr0b.ritesh.list@gmail.com>
Date: Tue, 15 Dec 2026 17:18:09 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 Donet Tom <donettom@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <BE6E9BB1-3A0D-45CB-898E-5E670A4430B0@linux.dev>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
 <mrq8tr0b.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 14, 2026, at 12:39, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> Andrew Morton <akpm@linux-foundation.org> writes:
>=20
>> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
>> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
>> vmemmap allocation fail, and kept failing after the fsdax namespace =
was
>> destroyed:
>>=20
>>  WARNING: mm/sparse-vmemmap.c:268 at =
vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>>=20
>> If the PMD_SIZE allocation for a vmemmap block fails,
>> radix__vmemmap_populate() falls back to base pages, starting from the
>> PMD-aligned address rather than start.  That maps vmemmap pages =
outside
>> the requested range.  A later hotplug overlapping that PMD finds PTEs
>> already present and hits the WARN.  The device DAX namespace then =
fails to
>> probe.  Skip addresses below start in the base page loop.
>>=20
>> The rounding came with f5164797284d, before "mm: Generalize HVO =
vmemmap
>> population", which makes the left-over entries fatal.
>>=20
>> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start =
alignment")
>> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>> Cc: Donet Tom <donettom@linux.ibm.com>
>> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
>> Cc: Michael Ellerman <mpe@ellerman.id.au>
>> Cc: Nicholas Piggin <npiggin@gmail.com>
>> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
>> Cc: Muchun Song <muchun.song@linux.dev>
>> Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
>> Cc: <stable@vger.kernel.org>
>>=20
>> arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
>> 1 file changed, 9 insertions(+)
>>=20
>> --- =
a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-r=
equested-vmemmap-range-with-base-pages
>> +++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
>> @@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
>> 	pmd_t *pmd;
>> 	pte_t *pte;
>> 	unsigned long pfn =3D page_to_pfn((struct page *)start);
>> + 	unsigned long base_start =3D ALIGN_DOWN(start, PAGE_SIZE);
>>=20
>> 	if =
(vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
>> 		return vmemmap_populate_hugepages(start, end, node, =
NULL);
>> @@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
>> 		}
>> base_mapping:
>> 		/*
>> +	 	 * Base pages below the requested range would map the
>> +	 	 * vmemmap of other sections and would never be freed.
>> +	 	 */
>> + 		if (addr < base_start) {
>> + 			next =3D base_start;
>> + 			continue;
>> + 		}
>=20
> Agreed with Sashiko review comment that, if we continue from here then
> this can cause a bug on older kernels like v7.3. If next time the =
allocation
> succeeds in vmemmap_alloc_block_buf(PMD_SIZE,...), then
> vmemmap_set_pmd() can hit a
> bug due to:
> 	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
>=20
> Instead, I think we should do the following:
>=20
> base_mapping:
> +               /*
> +                * Base pages below the requested range would map the
> +                * vmemmap of other sections and would never be freed,
> +                * so start at the requested range.
> +                */
> +               if (addr < base_start)
> +                       addr =3D base_start;
> +
>=20
> Sorry, I missed it earlier since I was focussing on non alloc failure
> path and also on upstream vmemmap_set_pmd() is removed. However =
Sashiko
> noticed that this could hit a bug on the older kernels, where we still
> have that aligned check.

Whenever I see powerpc implementing its own vmemmap populate logic, I =
always
wonder why it can't reuse the general implementation. So, I tried using =
AI to
make some modifications today, and the results turned out pretty =
satisfying.

The trade-off is that PMDs crossing the device boundary are now backed
by system memory as a whole, including vmemmap outside the requested =
range.
Later ranges in the same PMD reuse that ordinary mapping, and small =
devices or
memory_on_memory blocks may no longer use the altmap for their vmemmap. =
I'm
just not sure if this aligns with the expectations for powerpc =
maintainers.

Use a general-purpose implementation so we don't have to run into these =
potential
issues caused by conditional logic again. If there is an issue, it is =
most
likely in the general layer.

The final implementation of radix__vmemmap_populate() became the =
following (much
simple).

  int __meminit radix__vmemmap_populate(unsigned long start, unsigned =
long end, int node,
                                      struct vmem_altmap *altmap)
  {
        /*
         * The altmap decision is per PMD: a PMD-sized vmemmap mapping =
can
         * cover more than one section, and the range may span multiple =
PMDs.
         */
        for (unsigned long addr =3D start, next; addr < end; addr =3D =
next) {
                int ret;

                next =3D pmd_addr_end(addr, end);
                /*
                 * Only a PMD-aligned mapping that stays entirely inside =
the
                 * device may use the altmap.  Back the others with =
system
                 * memory.
                 */
                if (IS_ALIGNED(addr, PMD_SIZE) && altmap &&
                    !altmap_cross_boundary(altmap, addr, PMD_SIZE)) {
                        ret =3D vmemmap_populate_hugepages(addr, next, =
node, altmap);
                        if (ret =3D=3D -ENOMEM)
                                ret =3D vmemmap_populate_basepages(addr, =
next, node, altmap);
                } else {
                        ret =3D vmemmap_populate_hugepages(addr, next, =
node, NULL);
                }
                if (ret)
                        return ret;
        }

        return 0;
  }

>=20
>> + /*
>>  * Not able allocate higher order memory to back memmap
>>  * or we found a pointer to pte page. Allocate base page
>>  * size vmemmap
>> _
>=20
> -ritesh



