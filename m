Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0846C606A327
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 03:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Yr8x+QR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn7Tl2sNyz2yr0;
	Sun, 13 Dec 2026 14:05:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::122b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797131115;
	cv=none; b=AkAtJ4lbqZcWhKDsRc9wEkTIr3VApZrbZ/6cOtPrSYbHb1HjHElmwCsEPIDZY8SBC06OfzQVE89bXh+4Fg9mPpTXDzx68cBkZCzJ+52EK/ZtfNDlw1joaMaPAN/L221EpQ9zz88lm6zYUH2uLr8SLi5JRJzJ/xpSaDJkhPA+f3Dnpn/ppDbFx1zq7ArnkbulKHbk9vcadArvJghBbp/DgtmKn+ENxzB6ROcPl3OyEWr+YuCC1zdihlCdMVL8RZMByofM1eIzGccHWt4QzsuYA7/JqIm8aRNMPnms/vAamZU3kbkpI0vEVzSx0+CX4IY1PfjZAbFEQw9q5/GX4r3b6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797131115; c=relaxed/relaxed;
	bh=evi8KmMhgkSkFVKzRGuyb/bWmY6dUTeYR5LcWMqwuRs=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=bvA4/0+06/YLGFq7FgTqwzeyz3hmj8hh8du1UxHjpKJbwzuUCpQ/SLXT+RUS3l3uUM8TAN5ZdDxdBZ0br4HchEAHllPkSOn36qSrZrJzfUNgN9RFpBbIQfdrqr+otEiOOLOrJHJyGxx/frHVnLVr6rgSDxfY1nCzQfWORR1dqg3rqDB6zMz6UiRbPrxTSK46liFgZ6LDd2h8CQOfU4YPyMl9wD0crIz3mgN6n2MxbzqVRQDSL853cO4xlpwG5PCTy8VI3kqpX6sry3xCpVYi4WLPlgk/tL4L8tlHDciUc+HDjrDOrteeY9l6Tl+PmpzSPVaKL6p9C3ZFRuLxz6m8CA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Yr8x+QR; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::122b; helo=mail-dl1-x122b.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Yr8x+QR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::122b; helo=mail-dl1-x122b.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x122b.google.com (mail-dl1-x122b.google.com [IPv6:2607:f8b0:4864:20::122b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn7Tk2Z32z2yks
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 14:05:13 +1100 (AEDT)
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4739155c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 19:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797131112; x=1797735912; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=evi8KmMhgkSkFVKzRGuyb/bWmY6dUTeYR5LcWMqwuRs=;
        b=0Yr8x+QRLcnftDJXWh4nNxI4CwK5znhFs9ZQbNkDNFO70zUfVxeFPDZdqDwFUGXofV
         xm5sd6lXXAgkftFSChLuvR79dTc/G/zlc75SjvwiUGlobEeGCEVPog52CSqgD0lBHuoV
         /Bg2XvbanttcPvvY0AeX6GiNE4eCWxCuUukvF8F0I0nSMvD/UFSwuJ0PqWKKsVTWnJlP
         QK5zf3+z4rHRwrCsaTy2xa28dy2qRcoNMy3/sJrFlKfpfPugi8DmhN1cDuGkUflS2NMp
         HCMbMDOE0j00p3rM2cGnvMDG/QfYfACDgwg+bhCCAxIuGTiRdYaubi01B9I0NkJX4+Yc
         Ea7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797131112; x=1797735912;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evi8KmMhgkSkFVKzRGuyb/bWmY6dUTeYR5LcWMqwuRs=;
        b=F5+ZJLAcW9jElk2BUTDj/o3rM12S0Cn76JOWh0IM2jMEOHUKy3Yluo7ODWC6tUwSV8
         SVr4jITu4Qdvd+WIYSp7xp9z1xnMf9X8vY+0yPL47fYhDaVtz/j1ddFIq5fgZdpmcDpo
         XyLCbMVI9d8VOp8Vkl1i1fVgxgecKvYBtvoZSCcTtGzh32wsGLnwXCe3lk3juJ3ZGASy
         NLMh9MwzBIBkIx9pRgpCbvh5z/8poWHeZfNap5Wz+JQ/yzrEQFBE59QU2HqaHgcMyssS
         cPfr+DeugA+R6iWeMkKXG+diI8CWlyqnlmdFj1KLRQkeakpdl2dySkR0NmzbCmy1KKlT
         pwAg==
X-Forwarded-Encrypted: i=1; AL+hErH7Qg65hxSgZx11VSGKaes66vhNVQ0tuwROKo5OKPYyIozsAxp7xX76hrgluyqybEx3AXglADJ22cNXuts=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/2oFA/0RG4Ire1jJtDTdwNg3/yIuffhnxclc3P4pMsprnc/GpG
	MWYkd6zCUGdQqfDtO5bBRj2oJgGjM0rLu1WUIphqUXrfA9G8+7JKECLe
X-Gm-Gg: AZFdTZc7DTvDQ/pjxKVgg77487dqGescaV2aUXRiGM/QMATWoMi9ufqCppsTUyPTZoa
	KfrBQe7TToXaRyjkkaR7uYzDLQZKN2QbPlmUhPVM5zs90wzVrThq/VV3Zj8nL/5yKtEGxffvczC
	junKMdSnPUIcoZXmBIlKTwZx5frmtk/aDgkqIDO10uVWYxUqX9tKedNXYDCGD7/0/d/1E6sUxan
	LHK6+e0jfH2jZU4UJuPbYQ3PswTDKdG92mRewhiRPIw01Ic7nLKaL+0o+2eXojUwYF2FZfMWUBM
	NSnc2qqauwJ3CD/kYbgHdfphICbfcznqj7mHWFYsC7Xb6XxZCmeicRseuHdtspOu5uIHZIlN+kg
	3s424TWJpcqktG9hFmpM/L7OjSyZupVoKx/bDdl4sB5wCPOFZBtMwEJvPKxywjeA34dbuJ4oWKB
	JwWJ/4V+0Grs//d8UI+amT38XzwD5RTJ5jNbD2WPwStb3ycz9+mR5Jq5MKvoOfJt73j5342I7L+
	FFE531TkZqqj/mfnHbDKc/39KHFXyb9HyccQloNPfcPq51FlcOJwXHX+50cv8wFrzd8aSD6GOfs
	Swz2EwkWKmHrxSnmghn6woWKblo=
X-Received: by 2002:a05:7023:ccf:20b0:1b4:fa58:9d8 with SMTP id a92af1059eb24-1b621bb05d1mr2190071c88.20.1797131111635;
        Sat, 12 Dec 2026 19:05:11 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221366c9sm12515974c88.6.2026.12.12.19.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:05:10 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev>
Date: Sun, 13 Dec 2026 08:21:12 +0530
Message-ID: <qzfluc4f.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org> <5wx1v9aj.ritesh.list@gmail.com> <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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

>> On Dec 10, 2026, at 16:17, Ritesh Harjani (IBM) <ritesh.list@gmail.com> wrote:
>> 
>> Andrew Morton <akpm@linux-foundation.org> writes:
>> 
>>> On Sat,  5 Dec 2026 11:26:20 +0800 Muchun Song <songmuchun@bytedance.com> wrote:
>>> 
>>>> PowerPC radix currently uses a private HVO vmemmap population path because
>>>> the generic path lacks several properties it requires. This duplicates the
>>>> generic sparse-vmemmap page-table walk even though the HVO layout itself
>>>> does not require architecture-specific handling.
>>>> 
>>>> First, PowerPC uses the regular page-table allocators for runtime vmemmap
>>>> tables, while the generic path uses vmemmap_alloc_block() for intermediate
>>>> tables, bypassing the normal page-table constructor and destructor
>>>> lifecycle.
>>>> 
>>>> Second, with 64 KiB base pages, multiple sparsemem sections can share one
>>>> vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
>>>> the expected shared tail page.
>>>> 
>>>> Third, a PMD-sized vmemmap mapping can also span multiple sections. An
>>>> HVO-capable section can therefore encounter an ordinary mapping created
>>>> for a neighboring section. The generic path rejects it instead of reusing
>>>> it and disabling HVO for the current section.
>>>> 
>>>> Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
>>>> ptesync once they are set. Its radix__vmemmap_pte_populate() issued one
>>>> for every PTE, while the generic vmemmap_pte_populate() did not. The
>>>> generic path now calls flush_cache_vmap() after population, which is a
>>>> ptesync on PowerPC, so the per-PTE ptesync can be removed.
>>>> 
>>>> This series removes these restrictions. Patches 1 and 2 address the first
>>>> issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.
>>> 
>>> Tested, thanks.  tl;dr: I tried hard but couldn't break it.
>>> 
>> 
>> Hi Andrew,
>> 
>> Last week I was on a week-long work trip and and have only now caught up
>> on my review backlog. As you may know - I have worked with Muchun in the
>> past on reviewing & testing the powerpc MM side of these changes.
>
> Yeah, your reviewing & testing is really helpful.
>
>> 
>> Please note that I do intend to go through this series to review and
>> test it on our internal PowerPC systems.
>> I hope we still have time for this?
>
> Merging into the MM branch doesn't mean this is the final version; it's just
> for testing. Feel free to run your tests, and if you run into any issues, I'll
> push a new version to fix them.
>

Hi Muchun, Andrew,

I have tested the series on my PowerPC system. Pavithra is also
independently running an entire functional test verification on the
series and will get back shortly.

I have gone through all the changes and they looks good to me. I was
able to hit the issue which Andrew hit and it seems to be pre-existing
issue - which your patch series helps uncover.
Other than that, I found few error handling issues in the dax driver -
but that is independent of this series. I will try to submit fixes for
those issues separately.

BTW, the only remaining part as I see of this series on powerpc is, to
find an appropriate backport fix for patch-6 for <=7.3 kernels.

I am working on that backportable fix as we discussed. But I wanted to
share the findings so far on this series.

Thanks for your help!
-ritesh


