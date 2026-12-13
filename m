Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FF1606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 02:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lr3FhO44
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn6by69dkz2ySS;
	Sun, 13 Dec 2026 13:25:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1233"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797128734;
	cv=none; b=XWC3IcCEkObvFuYuEgR/iNKY4E7wSbfFKxzoxC+hXUlyrhd5foA9Y5p+HaD8EdI5OfM8WpmygbEv58RnX80ZyrgYk01vqf+H9EaPABKKsGZ1V2VYmdvu4ZFzSAUxSq791OdDGHXv7m7o7SQdyaVT7ajwRNRNL+xtpZdJwPeM0/XocveJhGxwqzrYvJaOTdW5r/07/xbwdx6lHPpKXIird8uI1KpZwf6yAYsIAer46/KocZwSQfTtQSu5jlbG+YHNDJXM8S1IIkyHpdh1YIQ9qbvR0NecbjQeqY1US32GeYY8UnQIB1hUOoEc+bGl+twYVfWPOc8Px6f2UthzIbz3Og==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797128734; c=relaxed/relaxed;
	bh=R5aBJbrsL1l26H25xveeP8pAbvDRtjFNpgNEBlEYQmA=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=RHVC0EHA8EHDhBp3n1agMnj3ewKvdd+nOIX8k6BuCIltUiDjNA81FcEkBODvHr0rqxTNWmcEPuUgXquHlDlfkV7rDO320/p+MxYvpW0VJ0DhoStxWxyLJln+jNIG715vsd0tQ4q4OO2ZEv7DvnAHSwNe9Vie/MOBrQxVTl/zNv0s7TLQ45IT6tAhtpMtQjwdyHhj6hHA6bDvHSaSaVCp4cy5xNLEVuPpYSwzwBozMYLmqppNxKSY0ueXcPgJjaCwGgND/DatoB2/UFWkiHrNYjqkghAs4dzmOCOZraweH/BnzI39+8Qrmbk1d3kWFDxf7Dr/Qw7YxdQQHjVqPbIbgQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lr3FhO44; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lr3FhO44;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1233.google.com (mail-dl1-x1233.google.com [IPv6:2607:f8b0:4864:20::1233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn6by0vNqz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 13:25:33 +1100 (AEDT)
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1a2761c69fbso3694604c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 18:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128732; x=1797733532; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R5aBJbrsL1l26H25xveeP8pAbvDRtjFNpgNEBlEYQmA=;
        b=Lr3FhO442GtJLYQg1uWot/iU2KiBS45jjnmyLS2rQjBnNgLVu3HG8AjWlXefDiLI/R
         RaE3VJLUUNdsREQ7VjSo34jFPCzWlZpGhc9Y4jrMFmrQmWmczi3tERLTDCq/c17wsXMh
         mgdaXMqhz8+MOxSbrjwPZon+D+xnHgXhHe7REBDJ/872z4Tco8/frR5IvVIV1hGfk9m8
         cB7qnSKdR1hf1W03xPFZLBVl/qY84JS7FSeRQBOvcY14Rbdzb7bL4ysWGxq0Bh3piGvJ
         q0NhXHUV3s+AIuU18F4S9KAcQajiL+uA78d/6Ob4SEidEuaSG3emiINYw+Oq1OnRAAbz
         UPQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128732; x=1797733532;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R5aBJbrsL1l26H25xveeP8pAbvDRtjFNpgNEBlEYQmA=;
        b=C0VEyHom4ZzfSCUwhItP8RI/k0Elh5K/lWAzJRhEZ5QGw27+79mMmqhWhsEgGWRnGn
         FIhui0Jzs9aocW2J6++KgAwfA+sMBpA4Un9/wexygrF3JDhBaUmnKwOcBfEzjNBRgie3
         4c0uB3Y9kbtODAMzGUFh43WGh4y9k3gR5hQR5G80/kADM8QjizbhJWvo/lVxVMUB+Qi4
         22P7ASpDDvRcdwcr/PON6YNhITc2VkjXrO7S8jlS69+qB9JEJycGM9ip0ObwepvEvqHD
         DoG9DRb8MpgenFru3rf//oaE8nm1k1XTAi6bhCrkIkK0yHSVsGE3ojV+cMxzu3xzEqj2
         vXig==
X-Forwarded-Encrypted: i=1; AL+hErEwKS6fJ4nl8LjUJCeFsCBSFOvcYPfs7A2CsvoCDn+2fspxDnPJ2J56XHqXgmzlCaR4blfxVuUG4qh4aBw=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8/BagSRb3g/+BhXJFFSNHUbwLvxuCzRkiJpETBN+TTQP1BasX0
	6JemUb/rJC/O0QulEdkM771vkGa/rpgxa2t3oOeOfZDUYZRAmaWYdDBD
X-Gm-Gg: AZFdTZci6DfZI48j08IMzhVOXY66Ybyrqm3R209tRLi3Lsv1eQP4d/yPpmaXdoZRlnK
	9wywtpSAW/puHK8Iv71tB+yvtYBUytgK6JbxEhpAdl/dmKIkJvr7i5JLLSeRXOz+hUk63Y5Jso0
	y6r4xMoX8xsYFIcv0mczgsGm6/4h2Qh+56+Lx9FMMq2EYQ3Cm4hRAqy9Iaw15FDmf2a1ARNxKw0
	9ys2Kq+IWI6Y78wLf/u9qFBtAYZAr/4jwdB10ETMex5kAggG04sGoxMoCunLlylpate8WPNvxbG
	imJHtFgSapclLXIhDvxbw1UodNMnfCEwBeCjWD1BbZGIInx2olwJn+bdYBQXqXSVEQN6hmsVCkk
	e1OfbTEuuWpmpqSWWrPYoSVxs72vDm6ZH88CZEOOh4Vie5bYRx6ip/FkOY4Utx1ihuWS0nAJ/Aw
	Ln76KsQtuiXyCykLoTMkn9NNQxxvF1nr6otVgXV9g4HAMpSE/UKEcw7V0XbCcUnTfBUnTgDKmZJ
	ri9z+bNmcXfoNLrIjVc7q8JtrlkH8ofntHDp/8wbsEMgSs3Xbd05WeInorKccs3o1c6PwCdMejN
	+C2CfO63pWuZkyeXnCyOFRRo1Qw=
X-Received: by 2002:a05:701a:cc41:20b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1b621bdb00bmr2190995c88.28.1797128731600;
        Sat, 12 Dec 2026 18:25:31 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm10199722c88.0.2026.12.12.18.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:25:30 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
Subject: Re: [PATCH v2 6/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
In-Reply-To: <20261205032627.4745-7-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:54:20 +0530
Message-ID: <v74xudd7.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-7-songmuchun@bytedance.com>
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

Muchun Song <songmuchun@bytedance.com> writes:

> PowerPC radix vmemmap population can reuse an existing PMD mapping for
> a device DAX range marked HVO-enabled. The reused mapping is ordinary:
> its tail struct pages are not remapped to the shared tail page.
>
> Leaving the section marked HVO-enabled makes memmap_init_zone_device()
> treat the range as optimized and skip initializing real tail struct pages
> that remain in use. This first triggers a zone mismatch warning, then
> faults while initializing the pageblock flags:
>
>   WARNING: mm/mm_init.c:600 at __init_single_page+0xd0/0xf4
>   Call Trace:
>     memmap_init_zone_device+0x164/0x430
>     memremap_pages+0x43c/0x93c
>     devm_memremap_pages+0x3c/0xa4
>     dev_dax_probe+0x264/0x3d0
>     dax_bus_probe+0x140/0x1c8
>
>   BUG: Kernel NULL pointer dereference on read at 0x00001400
>     __set_pfnblock_flags_mask.constprop.0+0x34/0x160
>     memmap_init_zone_device+0x358/0x430
>
> Without these diagnostics, the uninitialized metadata remains latent until
> userspace accesses the device DAX range and triggers a later panic.
>
> Mark the section non-HVO when reusing a PMD mapping so its state matches
> the actual vmemmap layout and core ZONE_DEVICE code initializes all real
> struct pages.
>
> The Fixes target predates the section-based vmemmap optimization
> infrastructure, so this patch cannot be applied directly to some older
> kernels. Older kernels instead need to pass the vmemmap bounds to a
> range-aware vmemmap_can_optimize() and reject optimization on PowerPC if
> a PMD leaf overlaps the range. This reuses the existing mapping normally
> and makes core ZONE_DEVICE code initialize all real tail entries.
>
> Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
> Cc: <stable@vger.kernel.org> # see patch description, needs a different fix for <= 7.3
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reported-by: Pavithra <pavrampu@linux.ibm.com>
> Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
> v2:
> - Collect Reviewed-by from Chris Down and Lance Yang
> ---
>  arch/powerpc/mm/book3s64/radix_pgtable.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)

Right. I was under the assumption that this fix was already taken.


