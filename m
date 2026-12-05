Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FE0606A6AE
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Jte3DXRh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhDM227Xvz2yRC;
	Sat, 05 Dec 2026 14:27:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796441246;
	cv=none; b=AoT6ZWiS+OspqfST/ul19WlaesmFImS5/c/LTd0J3dVFy8BM3LPS6Vlt6Z8fr/EjDZDAqCnTTH2jLvZT5ynxTMSRSwKoE6JE8yw3Kh108Wg7qcrpzcyNKskvHZGhrUYP9fyKRvQ5gIQEkCVLpzi1xEQna5I//Fp8YfePxDbyAS4BUqq91GVfelbsAwDKQfBsXnOS+NQLvVmdXXxvzFBltF6gBugI3JQbAvkhTKyZ+Q3Ouj6kAgtp0UzGbywkXj0gRr3rLzIP/tvnGQXRFlQVbvc1NRnrFQhCbhwnG8Aatc2PHqkO5EceApyyePsvhNcXti9W4y60zuKlwKiKb1SIpg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796441246; c=relaxed/relaxed;
	bh=+GYtAOK0Ss8P9Tji3SCuf8r7baFbOccdABwMHvgTe4Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TDl30aOlyG+WD/gMLSv172pwPQxDuPX3QewivxmKXryonCf5k8GocY+seexk3fGO8m9CTKNeIwwG09GMklXGsZ4CeU1IujPzOHLkvKpxs3dhGJE2Qanj5y5hs4aBCNjnmj8E4p5rRJEo5F+9bcEZHYP3whRKg1MzW81nceJpYHj5ULeC70u6SJrZGAx9am9zC3OihkbvnANlSkFA1y0eJg/fljvWogiMeH5nmFPqDe3Rr/udRpMKO5qL1v8vEBqnNsg/6nwRZiRZWSdcmlJJAo1P/V6oAhOEgBWwFGQBihLHJg2mhVL4ge0v4KlVKMqrf67WeNXw8BgrKHmrJTTxvg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Jte3DXRh; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52c; helo=mail-pg1-x52c.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Jte3DXRh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::52c; helo=mail-pg1-x52c.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52c.google.com (mail-pg1-x52c.google.com [IPv6:2607:f8b0:4864:20::52c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhDM14mdlz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 14:27:25 +1100 (AEDT)
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso675557a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 19:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441243; x=1797046043; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GYtAOK0Ss8P9Tji3SCuf8r7baFbOccdABwMHvgTe4Q=;
        b=Jte3DXRh7RRS8BrTKpQLg1PzuGBJuZyFCE2ZwYDuSwjUR3qaVlLUG9vGfGWd29xTpP
         ACJ+Mfu1japdkgwD2gSBprB4egF/BuTSz/SG4KK28ibF2LD162ou/2wxdTnuyjxG8M6H
         W/uvinmF+VTa4xdpqEyVB879bFFELd9lLgD3DezqdVyP/5mFDwDpSREeKbtFbYBVhgZd
         O9rN3wxXh+7GYGeTFoVSi/amVeMhxwSHoZ0s6TYE/WED2T1Y3IRwzQpXHZdMwhqSWtRm
         ott4gpSnuCaQ7H0YVjBlKzZfFFgvVjT/ku4HWYCV59E+y9uGEx9EtqJD+YNe9UlnWKVV
         Oy7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441243; x=1797046043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GYtAOK0Ss8P9Tji3SCuf8r7baFbOccdABwMHvgTe4Q=;
        b=aYhGNi29ZjZ5ZeXBF18OJf/k9WNesZEhGQX/lW1UxKj3hFa2B4gB5sai4QW0rvMCa1
         Y5Ln7z8rjFK+OqZJbnx4atXXDQsLib1C/xsEKYrGwtg698bfRcIFAOYSjT5u1mk+sUmH
         Llg/nWNQ90+U1coNfx8YJo1LCLYtH5D7IZwvip/HSQMR2gZFpT4EtPHHnE1jxDM24hjt
         DrxSXBAdW8/Q1u6pgHcpmOLQFgqSjHaNTDkQ6Bq0Za/7m0RgatreTCkx51cBJeIKtV9W
         7DZ7ZQB2g3dXSk2SqxvDNwHHk1j07HYVV+xifs+HuGHzO7TTNyYwBV1kGCmNvxvUQLaM
         KPrg==
X-Forwarded-Encrypted: i=1; AL+hErEXmtwlkMD9q7p490CWnvA9/CPhrIImyueiHf5n3oTlB5rflTkBV+zR37j0NoMY62Czsk8csk5cn9XDxJ8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFPv2PAdqan9JNUIgN6nPRmO2e2WLSvwhM4mPrfuko92VF+Crl+
	tmz1v4kc4ME6CBqQISKbRcGK2ds0h8QYbHEW/uci7cWfwf5y3qxYaBmDu+rh0GReb/g=
X-Gm-Gg: AZFdTZfj9eurIzmsxuX1/41y7NGFpVt6wkKnh5Cs7deMR7Ur/FKX3LRUlUJdHNT50/o
	kSZaxKOOuSLipI7ADo+b+OlREoJIVV9qLMDo+TaV1uxp5ZjK67ypPwMkvCD+wh57sVVzc7RmvUz
	Z3gWrX392tILSH37TbrrsjbRuW27QMUnVceI/V2YyFi7S5sYfZAPPlDaLmDQThfvGIYONeCAZg0
	RjcZODP1wwfdUqHjNgoCfJR7bKoIHS178uVmxX5LnUdwk3Tew9wSJ37HJCfxO4hTwjB85n91Unk
	zKec2BlCgIymyk38V+1kLLmhg2Dpv3FUx8KEHUZR+FNU7KoikRwonHROdw0Fd2PCvJ3rcaVopHd
	hYyXa/96oJ9VPL72va4Wj6EkTKsPS01XW86JiRLgNgraL607/NfB3ipxGnHWj89bjsoYc+bxzHs
	WwNULz5OKBvcsLoEFJAyCsc8ktQnm7E+EOAxtSQuZHkzVAe3w7zDGcYM8tPcrH3Ce5ERQlWSqyC
	fjfwwbc29hofnST79QCMau5gwmzescrJDbN7fAWjCvKvCk3V3Q8MPQM1h5O43udMo5IfghzINLj
	hNXJx84OXVBe8yg4IxOBzpgfdwWFRRalcxUpwXqjEYswc2t8jhAfdu4=
X-Received: by 2002:a17:90b:35c1:b0:3b5:a3:4425 with SMTP id 98e67ed59e1d1-3b5e067eb26mr3148323a91.42.1796441243097;
        Fri, 04 Dec 2026 19:27:23 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:22 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>,
	stable@vger.kernel.org
Subject: [PATCH v2 6/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
Date: Sat,  5 Dec 2026 11:26:26 +0800
Message-ID: <20261205032627.4745-7-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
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
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC radix vmemmap population can reuse an existing PMD mapping for
a device DAX range marked HVO-enabled. The reused mapping is ordinary:
its tail struct pages are not remapped to the shared tail page.

Leaving the section marked HVO-enabled makes memmap_init_zone_device()
treat the range as optimized and skip initializing real tail struct pages
that remain in use. This first triggers a zone mismatch warning, then
faults while initializing the pageblock flags:

  WARNING: mm/mm_init.c:600 at __init_single_page+0xd0/0xf4
  Call Trace:
    memmap_init_zone_device+0x164/0x430
    memremap_pages+0x43c/0x93c
    devm_memremap_pages+0x3c/0xa4
    dev_dax_probe+0x264/0x3d0
    dax_bus_probe+0x140/0x1c8

  BUG: Kernel NULL pointer dereference on read at 0x00001400
    __set_pfnblock_flags_mask.constprop.0+0x34/0x160
    memmap_init_zone_device+0x358/0x430

Without these diagnostics, the uninitialized metadata remains latent until
userspace accesses the device DAX range and triggers a later panic.

Mark the section non-HVO when reusing a PMD mapping so its state matches
the actual vmemmap layout and core ZONE_DEVICE code initializes all real
struct pages.

The Fixes target predates the section-based vmemmap optimization
infrastructure, so this patch cannot be applied directly to some older
kernels. Older kernels instead need to pass the vmemmap bounds to a
range-aware vmemmap_can_optimize() and reject optimization on PowerPC if
a PMD leaf overlaps the range. This reuses the existing mapping normally
and makes core ZONE_DEVICE code initialize all real tail entries.

Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
Cc: <stable@vger.kernel.org> # see patch description, needs a different fix for <= 7.3
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reported-by: Pavithra <pavrampu@linux.ibm.com>
Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Collect Reviewed-by from Chris Down and Lance Yang
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index f8217de00bff..6558fc74483f 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1229,7 +1229,16 @@ static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
 			return -ENOMEM;
 
 		if (pmd_leaf(READ_ONCE(*pmd))) {
-			/* existing huge mapping. Skip the range */
+			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
+			struct mem_section *ms = __pfn_to_section(addr_pfn);
+
+			/*
+			 * Existing PMD mappings can cover the edges of a valid
+			 * HVO populate range. They are ordinary vmemmap mappings,
+			 * so the current section must not be treated as HVO-backed
+			 * when its struct pages are initialized later.
+			 */
+			section_set_compound_order(ms, 0);
 			next = pmd_addr_end(addr, end);
 			continue;
 		}
-- 
2.54.0


