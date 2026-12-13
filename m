Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210A2606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 02:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXPo9b0b
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn6gC64pvz2xxr;
	Sun, 13 Dec 2026 13:28:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797128903;
	cv=none; b=M3g6EAQkxfndVRbMCMuLd/x5CfAQAbE79PpLv4h2M5Lk1jsHe5VplmGr4cV9vXTU9YmBvuNMsn6DgASj+zO90voroFEkW+abizf1LJ6SgS/cvSjJnwSaAoR6ov/lokEo7JtJfTemFl8U5QEw8c8XRERiBwNLuOek0Kr4HGy2VYlpIzzefhmVtXWPPXklN+GDGa8yopZq26Xetv3vLoRP6VUuPGa9Hip26zEYaRQD9zHOPBYt8qgBq6cKfTILRm79a7WO2NpR5ns+Z2/s2fqu4qTNKr19ltQRmf6/ZhwOUC6BIBT9JLwbKcDsa0Qwgs59ARza0tBVXLYCoWNC2n/fZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797128903; c=relaxed/relaxed;
	bh=Q+kvZqn3xnfaNBtsoFYrYiy+mrq7o6wa+PwCXTjUZUw=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=icTZ3ZJMLpzV2JcAyhLVA8YsER1jXT5rAnmGlLhEw/hD073Ar/Kxus/r1gE3W+FJ/tjxfh5/gBdOVqPAvpEtVkhMfIAqMMdBml7c6wGUQWJpttOPLUHE499wd09CIus4td2faLu+BXQOo2NR2+tDpHzBAEHjRlPTV/b7sVkzGPC0BoBocP0V6KHgqwUIGa0c08haxBbSEj7Zmmveqht0xe1bf/Sk7ovx67sEr+q1ysdUJMLBwIvokqYqTSxAEX2J2nVg+x/RnJ8Nhfk0vwAgk4sIrgvjlstNlU9GCLpguZ++OKZEys3sM7V2oMAbh1MiHMbH5o19t6YD6tyCSzN9VA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXPo9b0b; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXPo9b0b;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com [IPv6:2607:f8b0:4864:20::1336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn6gC141Yz2xqt
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 13:28:22 +1100 (AEDT)
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5565536eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 18:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128901; x=1797733701; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q+kvZqn3xnfaNBtsoFYrYiy+mrq7o6wa+PwCXTjUZUw=;
        b=OXPo9b0bMMJPTeg7wXiKqNcuzvhVdgwZRnFVOar2fgSKhRG6+kO5R9ugG47PpiuAY7
         R8wXn/yj8XonaEhedq+zo5d/jm+kbObYVDHw8j+B6FOL3sh2LhGgZ5TDTAGCalYFE67Z
         FwxIPDzWkiX254nvwJ7/RF3+lhCDDkJMJRagt1GGIa/mCNz88+PAzS+zhOnMTH++G+TI
         +GiFUWtmvKyvs13epu/CxIzkPziJnjSM3yu5RikMZXQ4/FmIkMAnjGVS8SH+IXACaEzP
         0yNUDOAlSRtMbGxdvBTnnG7PpHhRXW+dlELcdaMPNGYVkhB1Juv9+JmFDUO2Xz1/Je5i
         NHYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128901; x=1797733701;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q+kvZqn3xnfaNBtsoFYrYiy+mrq7o6wa+PwCXTjUZUw=;
        b=laZkRUE7InE88RQbPM89/PR8bdJs0O8xsy4tI4ZC+Vlr8O6/hsFbipdrqhu9xWDJxC
         paYGai2myXvP0szOyz8qskVt9AWDB5KYCEJ3+l5PdhBAP+z2RbhvRs47up8kJZE2LiK0
         kCi9jjWy5h8QQ6Srci12GpjgmmVuxyKzvHCQ2nHpiJ5jZjYkzQTg/yH31vmZmcFlwxqj
         PvdDC2m0EbQv37tH4N5m9wzYqbaCxt53W+/dPhuh4YNDtxvMsCuZDpF8On62Lmh5oR29
         UXGDGBmtvgBMFn5cTFeqpRVdZ+MxVksgea6b9ULQ4are0JIJmjmEt3/iJlnlfxFgTqZ+
         VDuA==
X-Forwarded-Encrypted: i=1; AL+hErG832L96jtm+z3zzYwek5HmTCuaORgiYcBBNGkJosEK+eFIMAhB2yDUlJcv4Ki+f0DMXMrSBruFOsplPYU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFhFCRoB2EsyQ2oF8jlsrSUYLE8fMKqB6UNHVRUzVpUotzOhtnS
	iiUzRVPYQXrYb5HiSUcjBSS0NloCPuMv/G6GT4Nf8JyieehFObKkXn0TEHSilw==
X-Gm-Gg: AZFdTZdwRPsCNqyUKkTYfFfXUcxzr5Aso+Fduzr/EmDtvz7iC7p6Y2gtuVXDJRL1biI
	lAgB83o6Xr3WeoGh9kHcF2drIMKuqG1pfh12AypwYNj0yb4MX+UyUeaasNQPE/lvhI2pH179vhC
	hBpyixW4jxpZguwGeoGS/PP0umZMXogln8UOiEPrumjn9/A1S+Qz/iwLjYac3qwrtvn9/EjkWSe
	A+04Iq5nuwKjXDu1HV822bgZEuHqaKc+3irU0ze8PoPf9bHAjG9VN2RhFwFucHHC/dsd7XUz57n
	/dY9YP4vmPCcvG4bJVxii8qBlJx1Pu6NLFaY4kUBLXJ/x2fTt+bxumJJ17n0yaIRWw1Zz6+laJA
	Vsn+0gtsTGcFm9/bmtGVUpT5ljQZYn/EnMTcDk8judpBnC2um2XuuZcm29OMmiWapipSN82XGoK
	/jji/C94PAXKd914gVfQ69zeZwTP8h5vEtmrUvCcjTjxtZ0bYOIBJPFNsIZnYrNFD++eksOTif3
	ICkhXCw4u/kqF0+N+M+ThqhdtAyiLmDTzvp9/oyJz4dAfjxHH6hlsGmhTKhgAw20oqJU2XIJ1Fy
	yrkYRL/eni6v5n89AlXrIxvsXf0=
X-Received: by 2002:a05:7300:8188:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-389fc978eb3mr3192258eec.33.1797128900624;
        Sat, 12 Dec 2026 18:28:20 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm12716007eec.22.2026.12.12.18.28.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:28:20 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 7/7] powerpc/mm: reuse generic HVO vmemmap population
In-Reply-To: <20261205032627.4745-8-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:55:40 +0530
Message-ID: <tskhudaz.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-8-songmuchun@bytedance.com>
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

> PowerPC radix has a PMD-sized vmemmap mapping that can cover more than
> one sparsemem section, so its HVO populate path handled preexisting
> ordinary PMD mappings while populating an HVO-capable range.
>
> Now that the generic sparse-vmemmap helper supports that case, switch the
> PowerPC HVO path to vmemmap_populate_hugepages() and remove the duplicate
> local page-table walk.
>

As discussed in the previous patches, the generic path now already does
what PowerPC depends on, so it make sense to switch it to use the
generic helpers.

> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Collect Reviewed-by from Chris Down
> ---
>  arch/powerpc/mm/book3s64/radix_pgtable.c | 150 +++--------------------
>  1 file changed, 16 insertions(+), 134 deletions(-)

Nice cleanup! LGTM. Feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

