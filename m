Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A699B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g9UYZYYI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpYrs2P1Cz3c2v;
	Tue, 15 Dec 2026 21:56:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::ad"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797332205;
	cv=none; b=G9HWa83rvCyYdlIkgKuzBIxi89zoFugOpxPrpqSBgrPKk7RYTD/BOG3zzIoZyx54N6iJGXjmOHwqnaWevligHHos0xf7BJpsleQ5oleCXLOE/fTJNnY0lpQF3ThqvisZZb0yMWq8EKdUOEZGuLiL49BqOUjHYFhNkwBWlQVz88yrgofZYsQIWu0/pzqAjctkN7qDLjlMRkvS6bqt4/wPiNlPg9bx/wWZ7VR0XK8QIZOu1tx4vzgQ2xuOLmtbISE9kp3z6jy4x3VWh4CZ/nLp7/g3NW5KXg23tXY9HKczyQUpDwvICCRWUrGMzKovNc6kA395Zbd1PKVLdwC+OOAGkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797332205; c=relaxed/relaxed;
	bh=vlaoW5WlECkuzrykCL8AAdlQv4Guqjz5hjo0Zw+02M0=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=E3GKF/Xr2sUQrQDoSsKvkRaDafpXcQUCbRxvCqQEgRRvU2UDNtx92kahsV3/zxNIA3h85CmcZ4H7SSqtoT7Sdd0MbDpxKM9Po7V470xIYAym4VGmfYHHQWl5P7UW4TvjLfA7FMbplFgXCl4m6cvDtiGwWh2IA4G8oJagQtY/OATrlC6HQOmckBnXnUX41wKMQU2i4nbjbHcbfcRqyHObKVVb89LmPKAwO5HJv9K1WW2tm7YH+hlE12aQOp6kDR4ouRwADZSOHKuh8IcgUekv0OWheC8aV/Uj3PaIEn9gq5FbXOcPwbMefG7dkDB6RwAT+QCm6FR9wmeM/cgfEyD0AA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g9UYZYYI; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::ad; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g9UYZYYI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::ad; helo=mta1.migadu.com; envelope-from=muchun.song@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-173.mta1.migadu.com [IPv6:2001:41d0:203:375::ad])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpYrp1bdwz3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:56:40 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=6ZcGA+5Ud+AD1o/OtEJRilKt93ynFw6BoQasEDlJ0oU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797332177; v=1; x=1797936977;
 b=g9UYZYYI1NwB+ImPNehC5Jcj0jDYOFz64jGi97ftrLY186DwydhsMUdg3qTBkXOy1V3kOrth
 O98pRDA0zutvo+v97ByZ12VXPIx6v63H43/ry1/MPmDRwWxejCrMI+AlPNrOcOxZZxmDXYndOFi
 RsAgAeCUXKHLHncJn232WHg4=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 1223fba7bf328fb2;
	Tue, 15 Dec 2026 10:56:17 +0000
X-Mizu-Trace-ID: 1223fba7bf328fb2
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
In-Reply-To: <ld5qua2h.ritesh.list@gmail.com>
Date: Tue, 15 Dec 2026 18:56:03 +0800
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
Message-Id: <88208A3D-4169-454B-9D19-8A00BE12DD17@linux.dev>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
 <mrq8tr0b.ritesh.list@gmail.com>
 <BE6E9BB1-3A0D-45CB-898E-5E670A4430B0@linux.dev>
 <ld5qua2h.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 15, 2026, at 18:12, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> Muchun Song <muchun.song@linux.dev> writes:
>=20
>>> On Dec 14, 2026, at 12:39, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>>>=20
>>> Andrew Morton <akpm@linux-foundation.org> writes:
>>>=20
>>>> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX =
namespace
>>>> failed to probe after a neighbouring fsdax namespace had its =
PMD_SIZE
>>>> vmemmap allocation fail, and kept failing after the fsdax namespace =
was
>>>> destroyed:
>>>>=20
>>>> WARNING: mm/sparse-vmemmap.c:268 at =
vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>>>>=20
>>>> If the PMD_SIZE allocation for a vmemmap block fails,
>>>> radix__vmemmap_populate() falls back to base pages, starting from =
the
>>>> PMD-aligned address rather than start.  That maps vmemmap pages =
outside
>>>> the requested range.  A later hotplug overlapping that PMD finds =
PTEs
>>>> already present and hits the WARN.  The device DAX namespace then =
fails to
>>>> probe.  Skip addresses below start in the base page loop.
>>>>=20
>>>> The rounding came with f5164797284d, before "mm: Generalize HVO =
vmemmap
>>>> population", which makes the left-over entries fatal.
>>>>=20
>>>> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start =
alignment")
>>>> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>>>> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>>>> Cc: Donet Tom <donettom@linux.ibm.com>
>>>> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
>>>> Cc: Michael Ellerman <mpe@ellerman.id.au>
>>>> Cc: Nicholas Piggin <npiggin@gmail.com>
>>>> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
>>>> Cc: Muchun Song <muchun.song@linux.dev>
>>>> Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
>>>> Cc: <stable@vger.kernel.org>
>>>>=20
>>>> arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
>>>> 1 file changed, 9 insertions(+)
>>>>=20
>>>> --- =
a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-r=
equested-vmemmap-range-with-base-pages
>>>> +++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
>>>> @@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
>>>> pmd_t *pmd;
>>>> pte_t *pte;
>>>> unsigned long pfn =3D page_to_pfn((struct page *)start);
>>>> +  unsigned long base_start =3D ALIGN_DOWN(start, PAGE_SIZE);
>>>>=20
>>>> if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
>>>> return vmemmap_populate_hugepages(start, end, node, NULL);
>>>> @@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
>>>> }
>>>> base_mapping:
>>>> /*
>>>> +    * Base pages below the requested range would map the
>>>> +    * vmemmap of other sections and would never be freed.
>>>> +    */
>>>> +  if (addr < base_start) {
>>>> +  next =3D base_start;
>>>> +  continue;
>>>> +  }
>>>=20
>>> Agreed with Sashiko review comment that, if we continue from here =
then
>>> this can cause a bug on older kernels like v7.3. If next time the =
allocation
>>> succeeds in vmemmap_alloc_block_buf(PMD_SIZE,...), then
>>> vmemmap_set_pmd() can hit a
>>> bug due to:
>>> VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
>>>=20
>>> Instead, I think we should do the following:
>>>=20
>>> base_mapping:
>>> +               /*
>>> +                * Base pages below the requested range would map =
the
>>> +                * vmemmap of other sections and would never be =
freed,
>>> +                * so start at the requested range.
>>> +                */
>>> +               if (addr < base_start)
>>> +                       addr =3D base_start;
>>> +
>>>=20
>>> Sorry, I missed it earlier since I was focussing on non alloc =
failure
>>> path and also on upstream vmemmap_set_pmd() is removed. However =
Sashiko
>>> noticed that this could hit a bug on the older kernels, where we =
still
>>> have that aligned check.
>>=20
>> Whenever I see powerpc implementing its own vmemmap populate logic, I =
always
>> wonder why it can't reuse the general implementation. So, I tried =
using AI to
>> make some modifications today, and the results turned out pretty =
satisfying.
>>=20
>=20
> Hi Muchun,
>=20
> After the HVO cleanup - I had this in mind too, to see if we could =
move=20
> powerpc to generic implementation instead.
>=20
>> The trade-off is that PMDs crossing the device boundary are now =
backed
>> by system memory as a whole, including vmemmap outside the requested =
range.
>> Later ranges in the same PMD reuse that ordinary mapping, and small =
devices or
>> memory_on_memory blocks may no longer use the altmap for their =
vmemmap. I'm
>> just not sure if this aligns with the expectations for powerpc =
maintainers.
>>=20
>=20
> However, I still would like to have this fix backported to older
> kernels, so that it gets routed to all other distros. And thanks for
> sharing the change, once this discussion is settled, let me plan to
> consider it as part of the cleanup that I was planning.

Make sense. I was just exploring where we might head in the future. That =
isn't
what this bug fix should be.

Thanks.

>=20
>=20
> @Andrew,
> If you prefer me to take the current change and propose a v2 as per
> my/Sashiko's above suggestion - I could do that as well. I would like =
to
> retain you as the author. Let me know if that works for you.
>=20
> -ritesh



