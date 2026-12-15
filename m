Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA37606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asFs2D5L
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpY984GF9z3c6q;
	Tue, 15 Dec 2026 21:25:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797330348;
	cv=none; b=NEpv6BM2foAKhu6utU2kVHQQD/r4AgWv80N/ZS5sHm02bF2UPCjM34Is3BviF50/P7M40Z0NyuFBvlvZNgvYSFHKNfPhVAUAYVkQ7dqokGX4+F4F3lZueJW+g8dvrbWzOYUnDwmTFsXKvrZxwZIr+/0+IaFfpz5Zs0OZuRzU9Kk27yA5cQVwHGYGr5keS09d4FD1V0eF5ERxAMD4Vx5EBBN2QnPbqMmxrXfQ5LxVLyOW2FghndioKdgpmevZJe1NTXsujKJrNFBbAjTbNnY0wdlXUvufcbLq/hcDbp2k4KcM6rJfd5E1iuoIjh8I4aGqVlC5ntnSMB8vtciHL8OsnA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797330348; c=relaxed/relaxed;
	bh=ZhtZspP/sdfcmyOTMAvHvXDEncN4mWllyAlYwRZN9BQ=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=HxIvLCbtYzlOw6e55Mz25bBgtv8ENS0WDciRMT5yzJyO94W0T3GnYX6D1Y4yevSVZA+x6f/pEaMAcLY28XorKNtlLcJVN2STWua0tviMwHRocAlqNxGADRCGnU2mHzIxKd67FPiOBQ/RBTM8TkDn8zPbgHV1HDqxf56VDpnHoIL8rBSZC7DmYmYEhgVTX4TlkXTgeSM0pRSQ5Yda8WCaIl5yWSUAxeNaOwJrmwn/X84zU6X8NzsV6CAuM5j6WncE5oU2xux9+LwxIkryDaTFAK6SkaJu/OcALyNXr/oXBmn0Dvf+WgHnm4Iw+cHtFZc3fTaV//Hrxg/f9tmuKADHgA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asFs2D5L; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asFs2D5L;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com [IPv6:2607:f8b0:4864:20::62f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpY975Wf2z3c01
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:25:47 +1100 (AEDT)
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f47a86637fso3588885ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 02:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330345; x=1797935145; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZhtZspP/sdfcmyOTMAvHvXDEncN4mWllyAlYwRZN9BQ=;
        b=asFs2D5LkNZemIRH4DYbBbOHpQVh5wFqJRcMGQs/bYDs1LYdYIgwnkdYdkipMVaQLx
         gYVdt9PWmG4szOk1h+9r3b3MJlrd25xtOvSh9SEgQfjBwbxAn9A01p58ee0orwhjeB2U
         Iq1L/wzybpJAFhCNPxwJg8m7Pr+yXvKRIPk3JvOSEYPScjMzHrkCdT5bP5OVD5BjLVct
         C3qO/R45p0otrw33W3zQ3izd7XLFAtZ6Zq+FARcKa4e331UglR9AlmmhCu+5qO9bE8st
         IAYyWrTkg6tAi3kL/x5ktn06fVStfMmOjRSNYVDsHgPfs9OXzrK1g0U1KCQ56dSji9Yb
         QQzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330345; x=1797935145;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZhtZspP/sdfcmyOTMAvHvXDEncN4mWllyAlYwRZN9BQ=;
        b=kQiDHoMOUidiafDN0vtryPRPEtSE9H+Ym+VWcd3t2zQQ6Bb1yWf1JZxXq4ApzRCoYs
         I3veEwzTV921qIMDChWHtf0d2tiFWu/Li8HcvdUhXE+LQkWzJU+6QDZtKhzCiMQ4B/Pl
         o4malZR3c2802Bze07uebP0zfR8u7smzhi3OG57ycA5x8q2WXYU+gjTEW3ZvMYDvZvqU
         HlDewxxvW3jIsTohor9OXUhc1SYh/We8sgRsnaHWmSxRlDdmuMZ0agsFH15nxH97XIpT
         5ba14E4r//js6PpIa/GPFNgueMzndsw9PeNKaNfrZTx6eVz3b1WSgf2HI+cBsJXjS4Za
         GyPA==
X-Forwarded-Encrypted: i=1; AL+hErH7GIzAoG1MRvpDoJ3961oDNel2NMRVIPf3gu4C2T49Be8maXCB93Lfv0JeY1qf4YPlI9EMu1c1dTAsYzI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHkNV0sP6IBoSUIAi2OduDm7jUpXSqauaWQUvMecswkc7we+JnN
	sIww+F662j1riTkGL/jHxD4YM9pWhAygB9bBVrjSFDJjA2lYSyRzjRTv
X-Gm-Gg: AZFdTZf1Zw7vPhdQfkpwGwkEAev9ukbyrFS8sI2485nwVW4p3HRYM4YSZRUkMITou0N
	463vUE2t87Z0m1rJL8BphP177ah2FaVyBcsCjTL0RWPgo0goQKZHk3kZkvDotyhEv05CJMg0Mvv
	qUgIU4rTqCru792pPXaEVq3K9AxOewecrs2Oe5z60X5Gjl1d20bgYqwJwKsK8A06hsmRhp3guIl
	6PuWffc2yqGKhT47Gg7LwFuW0AZCxUmMaXak94Dwsui7+tgUq/knX9Gjgo4OiuyFWn9OtZzkQZc
	bRCuyY6WOeRJgQfOkd941KQJidSgB/yssTUlBnxJwWn2/9m7gq2fXH7nHl/3Dqc2qmtenKUjlsy
	s3YQFOS7rawkgs8dj1cIyrseGo3//VAcRUc25ccNHvRztl6zP6Uybvnsp+uPT5l1cawxezQwqpp
	A/Lf3ocXohUPLEQyjtOIaDUreRbuR1wna8oCClHpVy69d7nUQJDg18bb8VbN/VKTBoOf74weQ26
	CW9pvvUyEfEHyQfELKlAkdfA7Z+ajtotQGcdlehIm2M3azTWevJZnRNwUNYubeYoytck4uWXMS3
	JsLTJvfoGp1K3yumTKZ+glSStLrZPmadMKfKocFpeaOHeFcA
X-Received: by 2002:a17:903:19cb:b0:2f1:9311:2da6 with SMTP id d9443c01a7336-2f504803501mr15497605ad.59.1797330345153;
        Tue, 15 Dec 2026 02:25:45 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm14561905ad.49.2026.12.15.02.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:44 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, Donet Tom <donettom@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, stable@vger.kernel.org
Subject: Re: [PATCH] powerpc/mm/radix: map only the requested vmemmap range with base pages
In-Reply-To: <BE6E9BB1-3A0D-45CB-898E-5E670A4430B0@linux.dev>
Date: Tue, 15 Dec 2026 15:42:22 +0530
Message-ID: <ld5qua2h.ritesh.list@gmail.com>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org> <mrq8tr0b.ritesh.list@gmail.com> <BE6E9BB1-3A0D-45CB-898E-5E670A4430B0@linux.dev>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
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

Muchun Song <muchun.song@linux.dev> writes:

>> On Dec 14, 2026, at 12:39, Ritesh Harjani (IBM) <ritesh.list@gmail.com> wrote:
>> 
>> Andrew Morton <akpm@linux-foundation.org> writes:
>> 
>>> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
>>> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
>>> vmemmap allocation fail, and kept failing after the fsdax namespace was
>>> destroyed:
>>> 
>>>  WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>>> 
>>> If the PMD_SIZE allocation for a vmemmap block fails,
>>> radix__vmemmap_populate() falls back to base pages, starting from the
>>> PMD-aligned address rather than start.  That maps vmemmap pages outside
>>> the requested range.  A later hotplug overlapping that PMD finds PTEs
>>> already present and hits the WARN.  The device DAX namespace then fails to
>>> probe.  Skip addresses below start in the base page loop.
>>> 
>>> The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
>>> population", which makes the left-over entries fatal.
>>> 
>>> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
>>> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>>> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>>> Cc: Donet Tom <donettom@linux.ibm.com>
>>> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
>>> Cc: Michael Ellerman <mpe@ellerman.id.au>
>>> Cc: Nicholas Piggin <npiggin@gmail.com>
>>> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
>>> Cc: Muchun Song <muchun.song@linux.dev>
>>> Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
>>> Cc: <stable@vger.kernel.org>
>>> 
>>> arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
>>> 1 file changed, 9 insertions(+)
>>> 
>>> --- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages
>>> +++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
>>> @@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
>>> 	pmd_t *pmd;
>>> 	pte_t *pte;
>>> 	unsigned long pfn = page_to_pfn((struct page *)start);
>>> + 	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);
>>> 
>>> 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
>>> 		return vmemmap_populate_hugepages(start, end, node, NULL);
>>> @@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
>>> 		}
>>> base_mapping:
>>> 		/*
>>> +	 	 * Base pages below the requested range would map the
>>> +	 	 * vmemmap of other sections and would never be freed.
>>> +	 	 */
>>> + 		if (addr < base_start) {
>>> + 			next = base_start;
>>> + 			continue;
>>> + 		}
>> 
>> Agreed with Sashiko review comment that, if we continue from here then
>> this can cause a bug on older kernels like v7.3. If next time the allocation
>> succeeds in vmemmap_alloc_block_buf(PMD_SIZE,...), then
>> vmemmap_set_pmd() can hit a
>> bug due to:
>> 	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
>> 
>> Instead, I think we should do the following:
>> 
>> base_mapping:
>> +               /*
>> +                * Base pages below the requested range would map the
>> +                * vmemmap of other sections and would never be freed,
>> +                * so start at the requested range.
>> +                */
>> +               if (addr < base_start)
>> +                       addr = base_start;
>> +
>> 
>> Sorry, I missed it earlier since I was focussing on non alloc failure
>> path and also on upstream vmemmap_set_pmd() is removed. However Sashiko
>> noticed that this could hit a bug on the older kernels, where we still
>> have that aligned check.
>
> Whenever I see powerpc implementing its own vmemmap populate logic, I always
> wonder why it can't reuse the general implementation. So, I tried using AI to
> make some modifications today, and the results turned out pretty satisfying.
>

Hi Muchun,

After the HVO cleanup - I had this in mind too, to see if we could move 
powerpc to generic implementation instead.

> The trade-off is that PMDs crossing the device boundary are now backed
> by system memory as a whole, including vmemmap outside the requested range.
> Later ranges in the same PMD reuse that ordinary mapping, and small devices or
> memory_on_memory blocks may no longer use the altmap for their vmemmap. I'm
> just not sure if this aligns with the expectations for powerpc maintainers.
>

However, I still would like to have this fix backported to older
kernels, so that it gets routed to all other distros. And thanks for
sharing the change, once this discussion is settled, let me plan to
consider it as part of the cleanup that I was planning.


@Andrew,
If you prefer me to take the current change and propose a v2 as per
my/Sashiko's above suggestion - I could do that as well. I would like to
retain you as the author. Let me know if that works for you.

-ritesh


