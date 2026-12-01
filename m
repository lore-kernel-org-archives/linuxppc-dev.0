Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B3A606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QDXibyFW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdztD6hZ3z3bmM;
	Tue, 01 Dec 2026 22:58:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::629"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796126292;
	cv=none; b=c3ce/vFvE5uqtLIBHCQQaJGP/vRvw4Oes9jdpPfQ80bFmN73iomz0zscIHV5qjbj4fynEu6atxVPaNr0JzNykPaevsDSU3p71L7WI1MbcAakTfkiodQEKhhdOUWp8OP1E56Ueh8KsHFU+jN0ZZ+PtsHdpm95A7y8qVo6pglryX6orQaAPwPIegAN9tTtieI0k3wJnSwh+b/rOkdmfwB09ZPjHcK/JO6MJsXNgIbXZXOk/zsHwC2xeJrtGRTH8ZSMo6tlYgniZMwSPwZTg4VJUnlH7hXxo+ecIogCOrc1YF3iReAdIt2W+5zy9WWwHFyF1x0+lCdD5kdWWpoiG5jXsg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796126292; c=relaxed/relaxed;
	bh=sGh6XfQH3RIM4kgvUyyCK061C+QNSDm3+cUhFnAcXIw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=K1mGuvEAp3hPIwPr7APqTChOKoJrsIBYbMPJyjeWl9SHpxV/QQKwk/IQcKuRlP2tTAGWDhUhS1RHePH1llxRXBLTT/lIUGvafhNoPsN8tkvZfNhUynIEra6MQfnN13kY6cBg+BeaIAlBzgKZ15GREycSxrzn+XCzotEOZihq657jnDd2jdS4TMuxTriVvsqg4l71zFkU73WxL2PHLMWoHTqszV7uKjQae+5QlrdLNY1/+f8zyPbiY3D7gkN4cXdr7amsHwqidmYR2UDugAXhC2YJkI+dw+XUtPt9ic/C+1MjpUP5pUAv/lHEqAhFud4XXVpXRZdnVsOsXnmtctsRhw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QDXibyFW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QDXibyFW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com [IPv6:2607:f8b0:4864:20::629])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdztD2gGYz3bcB
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:58:12 +1100 (AEDT)
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f04bea9a93so101827395ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126290; x=1796731090; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sGh6XfQH3RIM4kgvUyyCK061C+QNSDm3+cUhFnAcXIw=;
        b=QDXibyFWMmuVyIB2OfYlpr/7aSn9qJosaE6EKR04ssp1EdpMY43APtMOi+8i0509eq
         vr+5GAb8gD8YYjetLN84i0k+ygjzv88vzZWpI5bN4a6z9Y/I0oV1Y4fYuCKDVJVyGFu3
         K1EwRlmh7eLmFmpk90Dry3G5ed604RhCGbyJ3pqwM1mTmO+sOPD3K3JyO60AA4SVs7WD
         uLfNBUwERoe+sPxt7yoHmCZiTdoctVjeAN7pVikvcRSDBbXMBW7Os+yd/oq0Odv1HWfE
         YyUw2KFMlKh/wfPC7M6jtLTBj9g6uH9VPMzL+JldJe8YZm1Sqrs5EIblltUqCeoS30a4
         1wkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126290; x=1796731090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sGh6XfQH3RIM4kgvUyyCK061C+QNSDm3+cUhFnAcXIw=;
        b=0IuSt4Z2ErLux0s3WmOvk/p+PgOuR9AASmq7IdxjI57yuBOsQH0phMklSqWc78A/Zz
         BpaqYWORmm6bn6s1dYIqS15upT4Fk3405i5HB6Q0BsKOPKalQA6YTE9D2lFMnxU7buhe
         u0rNNQ010RqT5+HMHiMD03VG0QkdxoGuIJlO0hv0HrpjJJSMWOWX/8aP29Uu4oq8BvwV
         PeKUVYzcDgY+nwWkf26VMnkALdmfICVIJJ4jUf9ELrP/PDGJIhtr1mOtf8IfN1ahwVvb
         izPUkczofO8ukw4N5r8A2f80ZvfodXqdOZmxoHIOGso6RJlD4s34u0txCjdN4XwGbAqQ
         T3JA==
X-Forwarded-Encrypted: i=1; AL+hErF5ddR3jHGzyH3diIrQRTbANxSbrpLHcojL5qhEhAFtYDWm/TRE1kPKgifmI3mxk5w419WwZjEmZCckxnM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8JKQy0B8+4chWdduBv4XgHdT1yQLu92YsOZTtGMNCvOC3DNhF0
	qq/j/lAJghSUurBiLT+l4+a+i5K0odee4zsGFx6vS9pR2KnVMujh/XX7fGKkeAakPds=
X-Gm-Gg: AZFdTZc1JMjK3SDjKjuv9bi51N+VGyecNaCjdSKxmLmqyOK6zTYwIF1WZMjtxl+jDul
	TJEvCz7kcVfbc2m09vEDVyv2aFzs2csFZqf26v/ar1z+QcJy6SPEBthpjm4xv0u08wEOvZ4lGFG
	dO3+hl9RI3GiztwU+flo/PrEbhP3V0MuMx0WyZZYyhmNoZGpvoDk/1WxuIQv6jCa4mdB2Wp5mZW
	PeNZYp/DgFTr4mdZ+FCIhPAcsZRsl0JHQ+B5ZKO+HRU2m+Lppet7GJhd2tPMIBXjAiuVAiXGPMv
	r5W/4zl6o1F8xtEoh54kvQgX3nx3w1fGUTmb8F3H/JWSHZI+DGc15zriy/uXIEi8o6xaOZV6zwI
	CFnb8Mfk809KI4al6Gvu8i5q0GJhIrzWSPwlcNJncu8lC9uPN9pPk7wzYR5L8E6lmC6uXVDE/XG
	v68IpZe1P1nMAoVRmLtLPMHxXZm0fM4XVprL9QTGllql64ru/lqD4+imxehtGPb48sYSHtRtbdM
	vG9in3gKcdfm2sZAZ4rM0p2rzZuQJVhWm6AVjZcwDiM7/nVyvX3PIBroxPl662LFS8Fxu6XjPij
	IWwFsYBwvOBwN/2lIHgK+i9YEm6nWYpewr2eJp9b9FzPTCtbDlk=
X-Received: by 2002:a17:903:41cd:b0:2e2:da4f:b2bf with SMTP id d9443c01a7336-2f03f239407mr375891885ad.44.1796126290122;
        Tue, 01 Dec 2026 03:58:10 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:09 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH 5/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
Date: Tue,  1 Dec 2026 19:56:49 +0800
Message-ID: <20261201115651.3400202-6-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 63f369d296b4..23deabb53e09 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1255,7 +1255,16 @@ static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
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


