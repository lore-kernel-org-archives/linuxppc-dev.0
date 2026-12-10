Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00725606A33E
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 10:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iT09Jlez
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlTFj2RtXz2yhY;
	Thu, 10 Dec 2026 21:19:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1231"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796897945;
	cv=none; b=RrqguZrc+Dv6tO99Sxztn4gw5xaSCVENnDLVWfMu9FC53KubREdKU3JMjbXwCf4TMvoEzhSGlrrR07NgAretEtQYrkjJHT1pnvj81LWk6QCTT4xRLowTFztw1B8wEO83SwyNMQiJ6VxsyEfs1rtQnpQ93gXif1xIW3BjQgFvlQZgB/TfTgPmohBmpW7Y570+uLcgwgGdGWyJifwbsAsya5PIIPgUrd/dG2ClPYpQw7/pT03lQiwE7ws5gwwr6Lo5fEcAWf3ehHCJFe31cYJxQS9Muq3aK6y3sD+9oLNG4g1NWqiz96NXkVU6wAmo60gc1h4wjGnbayUUmP7seujNyg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796897945; c=relaxed/relaxed;
	bh=zbEnt0uMZYxq+AAzdFT0bnZFr4WVtVNn/FlK9HNIQYw=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=j43sB9r8RSp3f7u0oHYB1FfgR6Brr7gKHlLq8atbXfgV7dL6gQzhhPfBnv1BlPPk/cQa/7hjM8C+8t9fF37CyiHSOzz70B0ueAeOLDkPjZrTxdgKJw8yneGFJNBxEAxwcrj2j8b6KMyxT2pNRSux5AgVJRS1XIfoFY8H2ky7mGtFIzJD4JmIzmAwTYDf1iWuPNIjY4CzszsD+wLajAvNsT5n77SW/vlmZjOr943KUXYvmDY7cBZRmZ3ltKQT6VcKO0qeqqXHf3uUKoU1KiaYy5ew+T5WN6M4SA2gtYer2VyPfXs1xBGJ3+2YY/B5irOhTx9wNKJxgIaG/ZLXGQ7nwg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iT09Jlez; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1231; helo=mail-dl1-x1231.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iT09Jlez;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1231; helo=mail-dl1-x1231.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1231.google.com (mail-dl1-x1231.google.com [IPv6:2607:f8b0:4864:20::1231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlTFg55Gtz2yfp
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 21:19:03 +1100 (AEDT)
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1a2af4c8d00so885694c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 02:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897941; x=1797502741; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zbEnt0uMZYxq+AAzdFT0bnZFr4WVtVNn/FlK9HNIQYw=;
        b=iT09JlezgnS2+ygWWcYaTV03j6Jsg2d8iFFLNSJfCfGPWZgmsMpnxU57B/SSXf9Xet
         +URogs9DYV6quBymhwmSlk1GZd4zCBRQ6EwIucMF1YNy1c1wg3Bpa74QcyRozxw4uACJ
         mzXBsIIbHNhwl7YxnnbROX/jYuveLr0E5pDR3Vt6irOmIuLDYl55ISrXH64i6R5TMZEo
         jjh9Qi79fvoE+3WIo60dHp9Ay5U8G2s3547gjuDbR3/kcJBGrSwNqGz/C3PWjGLDQtqF
         P+iS/bGCMJy2gR4ws8k7DTrhAiRuOg0nwMtOPo1XrTlfTDoooknPtKo0b6bT6znXmzg8
         oNqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897941; x=1797502741;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbEnt0uMZYxq+AAzdFT0bnZFr4WVtVNn/FlK9HNIQYw=;
        b=zuk4zO5tkEWxNWgn85pKs8EnvYYHqbeCaKkh4EfiAmJkOHuIBRucZ2LHGjujByzPuC
         z/jrCV9xRLELTxWRjI9i4Mbwxm9NghCdZaDXQQzWQwQjqqB3WM+jzkVRf5YrV4gO0dDG
         1Nyc0+kv2c3rE7qgnR52mrJiWDKQ9Fpbx+4b+N0+B5Cy/ij29fNG+vS5x2XDtlD3Q8cN
         Cr8alc7QpVfpAlv+cngqVfZO2e8brK8NOESQAlojW4CjYJF35dukCROyB39FAxN93F6J
         BETGJf9BIaXJQnlrqgk5A3jBwSuB/TmN59GChs2XyIQU1N6KGomyUIJ0jE0y1QJehR0/
         kIXg==
X-Forwarded-Encrypted: i=1; AL+hErE4zRLjGeWRxWyEjXz4uCKvC0POf3JqCRhSqXO3kepCQ+TJ5PQlDk+j5xj/7iP6kndPkvC6xVRFBwmey/U=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9cnGq3EJmHuOKYmWH+XzfRXhELc5H5uVxNV8/ET8iISS8kuxPE
	rPQzXFdORVFZuOJyLB2qF+V1v1KbH5OuEsHFIcgCoaxj2F7wkAxhesON
X-Gm-Gg: AZFdTZeNjp0TEPHZ28vA80FOV4W2zrszZdivnhiy6cT2NBx6Fz4bDQyjkx3UaJ3EPFz
	kfXrNuu1f0WqSZV9tOfaZ5c7kz+/fmK5YRWJAEkJyPxMZPnfjuDdvirzK7/hzVoU5PnFeIJRv+l
	bPFGISYwc0sQCOklPM4EpysShCQrnuLmT0zQ4ofRIJZ0UA9AbPeuYrhBQYCLGTzs6bRswU3RYb4
	2r3vrboPyxogdOkFdTl2zB7kEgP8WfyU9LsmR+dICo+cspAdx/e7f2jKApIvx3Iu46B7lutRcN4
	PowhCNuCiQ1WtSGtgbRoY0AbYjsjOKH7GTwGdANiFmjhMGV9DC9QbEgkKl7BQxz46XDps5a0Sbl
	ZMJYyfrbBDcAdq9vS9jYGijMfxilk4xoNiEwddV9OnlyF7Bkk7RXKt/AsoAfIxIzDnxxfzE25Gu
	+K2s8XJhbmQieM9vo4Bq036M1OTxlQ0vTYZXvyaeCAalmm/wIbM+pG+7CCqcrl3LDOM9nH3AKMW
	RFeZNRaMguO3yBZsZxmDnGAWsMERsPRgNprYCl9uAYrnChFhhBcxBsatZHq8YRhP6PbAUzu/Vrx
	xhKIGrWFyVbc2XQ4sLYFaBt6YaA=
X-Received: by 2002:a05:701b:4343:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5fe86585bmr5319950c88.31.1796897940850;
        Thu, 10 Dec 2026 02:19:00 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm15107619c88.13.2026.12.10.02.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:19:00 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Muchun Song <songmuchun@bytedance.com>
Cc: Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>, Michael Ellerman <mpe@ellerman.id.au>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
Date: Thu, 10 Dec 2026 13:47:56 +0530
Message-ID: <5wx1v9aj.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org>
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

Hi Andrew,

Last week I was on a week-long work trip and and have only now caught up
on my review backlog. As you may know - I have worked with Muchun in the
past on reviewing & testing the powerpc MM side of these changes.

Please note that I do intend to go through this series to review and
test it on our internal PowerPC systems.
I hope we still have time for this?

Just a small request - for such large changes affecting powerpc MM,
please feel free to nudge us (/me), in case if I have missed it. Although
IIUC, a series landing in mm-unstable itself is a signal. But feel free
to correct me about how the patches move through various MM trees, if I
am mistaken here.

Thanks a lot for your help!

-ritesh


