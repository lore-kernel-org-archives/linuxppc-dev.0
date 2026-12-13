Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2BD606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 01:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0Q0DLRK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn5ns1G4qz2yMn;
	Sun, 13 Dec 2026 12:49:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1230"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797126545;
	cv=none; b=I7vWvVjFSl43hgWxxA4PjtDgypRZaAxRzZaSQPRFbaM4NsHnYRUx+RhSaD2AYMWneERRatK9rGOb7clf/IkIFyrNzVzJmVzXRkuc0kuArCe+TdmiS60OrIbEvuIHk2seLhOuV8fFLWNZXnqkatE2kTSVzkkU47h5Y4Nm/m5npz7gd2eJtLGWlT7D3Kk8VYgqXD8khxWpkDLQnoJV/In8VqY5NMrrW0/XOmz+C3/zhOe05aq7+S3hYrtwAxyXp31/M0TLOyUeSIkwkKbSd3oYnKxBL0opU8rkwzzWJf1/YSu51ZSMa2dpm5/fBgeKBn8uSVZ+2N43frgSvWcCPQjCyg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797126545; c=relaxed/relaxed;
	bh=qsd2mEGYNQdkm1ExKvZ1azSpkzynS2LvbOBOtCW2w5s=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=g2HLgN0Ib74wrn9zzKTYXKh5ZgTagL6hX/MGsHLflEGZW6AWy+PZ3IcCgrgV8GuBoXMNrgFU2PIIx82HnDlzUADHKbsFcIave2iu+JBALvQRbebLx3XlB5bm/bVWNj9ETS79IhClc88nmzijGDi6eX/mPxCkSu2hZWhIM69fQo5gjzEJSuYOij+anKGPa6GwFlQjNlDFI2pIfeE46rPhm6eJOi2sXVSVEZmKjQtrEjAgdpU45EqwqGOV17sBtBMXvye8ULJ5Ex6y2qpeAvrZ2okwn2JV9dnreMtf9hlEaRNXQ+HYUJRHVh9k7O7YiZkiZUXddEqk029Nr0b0JSpS0A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0Q0DLRK; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1230; helo=mail-dl1-x1230.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0Q0DLRK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1230; helo=mail-dl1-x1230.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1230.google.com (mail-dl1-x1230.google.com [IPv6:2607:f8b0:4864:20::1230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn5nq4mykz2x9N
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 12:49:03 +1100 (AEDT)
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-15ea896ddc8so2974726c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 17:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126540; x=1797731340; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qsd2mEGYNQdkm1ExKvZ1azSpkzynS2LvbOBOtCW2w5s=;
        b=p0Q0DLRKUpW85GUTa0VwSbLmKiJOlWCBTukIh1InPDo4u6w8MIOHzpl9xrW2TtnhD8
         UY/TpI6tkafhauIuA6iyH8UcN19TekcQq8+/LPn/7IFParFJT+/JNh8k8/p4FDa6E9lk
         XhA0dfW6BAmeKI9Rmj7L1jZpRioLAT2IdE+tSayHYOKH2GlzO1TTaQpZMvhp3JHh3TQE
         eiTpRwA/No7G0Z1DAMUxzEQ5knjc9jzA2aBRrksmXnKpHy+8yTuunN7bnPhJOCoXGrtq
         0mUPLeVIifwJowrjZMbQRVky2uIqticPm5tH2mZmxZSPJ0JmzE9NzQGJiqfFMioEF0wU
         fxmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126540; x=1797731340;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qsd2mEGYNQdkm1ExKvZ1azSpkzynS2LvbOBOtCW2w5s=;
        b=igaxnJaK3xW+qJ6J0T4ok2dnujNXCBzFiHMTCGBV9fF55k4w2SKRw9eTe2pgxR1aVO
         OqpWHMmjb+Wo/JBYGAaFs2sk3/TnrD1M3+VNoPH3vWvj7zZJXCHza/o6L6cR3fUFOILc
         c8FpqARZ/eU2+DBlekTljmprnA1W0beenOZrxHb39Tc0KZnh5LF+0Fa3zuU4wHqA0gpN
         q4JvHjLejLqj10gzA5eXmD4XP1iz9dn3NyP+8Y/d5rGPMxF8eKxfbHoyKEk7et4TmzQp
         LtWhMZVR6FRmY/ZdLxaVaFg+yT/uXikI5H4UZYZyZ6fJ4i0MUiekLoLvC5GlB5cW9Ua2
         A6Kg==
X-Forwarded-Encrypted: i=1; AL+hErFMeUOvwHcIlMJuCSKpraFfXH1ZrCrQqEsEy71PqwEAY5mXGCktSDPi0LRrQn6nDyLgyRA7OUp/Q/qyuas=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9/R5btOHWQLIZ+ipzoKQ2/SwmLvt+zxQLTqQej4kqC8bz76R9z
	85CPZBdKDUimTUSymu5y3XkCIsdJPqp3XgBOBDvm7cF/7d6rqhUVXHMt
X-Gm-Gg: AZFdTZe5p+JHkgWOYhOzmjTtabRg6mkOivS/rPhF5eJhh2SuDiISf8nZRlU4DJta4QG
	Q6akETX4/R0VqUx2EYXsXDRTG1dt8HnZ4tniPqoKyJMKjJ1ma2PNPJKVkKDymhlC3E75TlUvMhW
	5O0vFieP4iUQEEJO53sRIA8/dHARfMWjugQ1WuBgNMM/iLpVELfCN72LdI3AWjnVHsbPxb8Ch8l
	PF92FVjctqnlBHrTLUNtbxKj+7sBpm2NSVGr1CxKnErtE3C83bqdHRE6wdhx7tH0qESW1WMH+gK
	KR9DEXamkF6hI22Iv6HGn/VLR5oaltLMeLtl/vLm7mNbKK/gC1RerTYnUVbIjIXgjVx3Ix4M3dY
	eMExoX951KH+SJzdDz6d9SqPOa1ND54ZHKioTMraiYVHpPB7y5v+X6KwKt/e8tsSqy60bIqlNOg
	LUnIYSlw9YXT9KM7AsOH3x/6kh1uzTcc282mauuDqcyFHFClFf7QAMraov2cCl+6Ltw17VPWU5m
	vCZZx/PUZZhcqBCR/IqgyWNDn30XXSD37hUBlcIEs6VE410UOtJfATZRfJSGAW8sFbiL20ykHfw
	hcg7SKZzAU6oV9mGBPbhLeB9VLM=
X-Received: by 2002:a05:7023:cde:10b0:1b5:888a:a1a4 with SMTP id a92af1059eb24-1b62529eaaamr1453711c88.19.1797126539690;
        Sat, 12 Dec 2026 17:48:59 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62215cbbbsm10144570c88.12.2026.12.12.17.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:48:58 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 1/7] mm/sparse-vmemmap: use page-table constructors for runtime tables
In-Reply-To: <20261205032627.4745-2-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 06:52:25 +0530
Message-ID: <4iciug8e.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-2-songmuchun@bytedance.com>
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

Muchun Song <songmuchun@bytedance.com> writes:

> Runtime page-table pages are expected to pass through matching
> constructors and destructors. The generic sparse-vmemmap path instead
> allocates intermediate tables with vmemmap_alloc_block(), leaving even
> runtime tables constructor-free.

Right this is also a pre-requisite for Radix to move to generic path,
since it's runtime PTE/PMD page tables uses fragments.

>
> This mixed lifecycle has already required NR_PAGETABLE teardown fixes on
> x86-64, arm64, and RISC-V. Use the standard page-table allocators once
> slab is available, while retaining memblock allocation for early tables.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Use memblock_alloc_try_nid() to zero the page table and drop the
>   explicit memset() (suggested by Lance Yang)
> - Collect Reviewed-by from Lance Yang and Chris Down
> - Collect Tested-by from Chris Down
> ---
>  mm/sparse-vmemmap.c | 89 ++++++++++++++++++++++++++++++---------------
>  1 file changed, 59 insertions(+), 30 deletions(-)

LGTM. Please feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

