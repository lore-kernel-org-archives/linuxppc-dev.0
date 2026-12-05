Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE89606A322
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 05:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eq8Ijoj4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhGTJ20RFz2xwP;
	Sat, 05 Dec 2026 16:03:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1033"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796446980;
	cv=none; b=mFEShjRWWmo3c675ehaDEsTpRhcs6muE0CpUnzbvqw9NZAV0rbhBE+ePlbofEw9yZqEq6KB4nzXm0KNgbOF31HlfC2CYfEi6BLVAOSZdnhS34Y0r2+I0s00JvMHz2iXKSXXD8IRt6fOfKap4JOfkouIfKAQCjy3xAdghUNDSwgT8AMRRf2Sp9/yp1bJ7CMFpL/pcSTWt+SdvtIoqnz5vmoXlwC0oGVwDhcodZjm45be5KZhB9Fi11Rc8ye1lgAX7fRMMjLuNP0/IZUX1ywJt29BXaUZdSz3q3xK8TAyKQp9Pio9KeW3atYeC+Xlx2qPynF4/DWw9rGygLBr1INgHQA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796446980; c=relaxed/relaxed;
	bh=eBLdPjP/WpmuwujU2cjDqgtjIxm0pSsmxZKC7hnSDRk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=jtuV8YywpsAOB9wHR3aJBZA7hSEqCNw85pfOEhofuHrS0ZrJMkbMs9fk8oXe9ezwpaYruzFBI/LL4JpysOGsuj9W8v9G6ViU/0vj3Ka9O4D1ezC1p5mdbRW+ymGfhuSGnXtsKvtGwbQu+is4GbmDJmPRWmOHl5fC79pNOfMRh0GJm90MmchvMVKijShqreq3f3aPgXRtryLxwDhAG8Iln3L3gj6g+9jMqp1mTeJQ5xLsSUKdywal64sEBhfAQv+GBsft9axUJqE0X/hoWuDG0yorwba3PQMeqR445AgszJ3Q8iyuUXwr1puqU2vT/Y7sczmZkZ/rucKVZ2wd4UarIg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eq8Ijoj4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eq8Ijoj4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1033.google.com (mail-pj1-x1033.google.com [IPv6:2607:f8b0:4864:20::1033])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhGTG0LcFz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 16:02:56 +1100 (AEDT)
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so1105826a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 21:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796446974; x=1797051774; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBLdPjP/WpmuwujU2cjDqgtjIxm0pSsmxZKC7hnSDRk=;
        b=eq8Ijoj404lvjhCkot9tNmFH2LID7M+hjQolNUAW9nPPY9i18PpCHQc+DJ2G9S9vHw
         dSjPawNRnICcqtfFsbXAkkGqw0tmQGZzC/HYpm7b1PvdHcD1eIaJ6w1C7RBoV8vHFoZL
         5ip081FuQctK8YxecK14rGtYchVRUbgtiAVmK7QZRsSXYAn7lIx+p7ruj7MnqaVBD88b
         cdzBGOJZut/jKEGW3fdpEyRhY/+D6gIHa5AbX+c73bG+VYdUK1C3pvqeD6i1VgUshKGV
         tgQD1lqzCFj4NvWWUoqz/us+RqWAbMs6OGsxUBzYry3Ssj1LX1fi/Gj0IFsiE88FeDPD
         nmXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796446974; x=1797051774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBLdPjP/WpmuwujU2cjDqgtjIxm0pSsmxZKC7hnSDRk=;
        b=kdvd/oWUj3Q/lYIb/lJS7oKBnAkrqcsnrzUEECKCre+ibDzPj4VxWPmehc2vTcybg9
         wMMvkXZaJEX0QTjfbC62HuoaXYDLFWXmJ6v/jSB7cjuO6mi29NarXIDUBgPcRMOlzGH8
         7RJw5M44AyVqGiCmERi5ngbp7W1E/gSQBgte0Kw1vkamIGj3pqD3OjdESjCF3tY36EG/
         EhjuyeZ7BV0VNDuANhdUqQOinm8NW2OdsvjOD6AdKexGSAYZzbreYONkHetbW3cCxbpc
         aNq5CE3MDa/zSNYk/OQbES0U5j7Jss15of+0OM74ivpBfS/fZeqbZssJntaRHZt1f1ce
         CEwg==
X-Forwarded-Encrypted: i=1; AL+hErERiXdsz8Me1KXVl+UK5ma5JPGKd+HIhUH0AuMK8f3NTC7j4JXhtTVz5s/ZzAdJnd9aUOXkYATwijzB+g4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEksFdKnYBuv6sO2Uax6iDQgEo9rKnexs6J0eQBPfNt8zNg2Uje
	eR1P0qWcJIt6WlwyjpJmEIG8Ly0wdQgQ+826JY/ch5iMVTu+Y2aPtPoOQocIetXpo71MqOcXxgm
	EuUzZXfA=
X-Gm-Gg: AZFdTZdO2hzdmwFcUt6iUrpuTbziLO2c6Ifoi8oVhK8+8Qqiqu0vB56C9xkve11zGKA
	Xuz6UfjKVlNMhVAdMgjFK7DTGb1fX2qf1GajRibFUUcmLFteVC1s58h31YdzuL/Bcoim42uiis7
	InHypPmgWvZWY19GwdVgrexMtsRp+dlq/x0NGHmpU8nDAa8mPhOQEMrC7ElsyVKV0I+lFm/ACub
	qtHVClIN7YzIoqazKIhiLpuYbCiFtoGhrXeWa0I09zo62qg3CKP1dCRl/CogSgfBnIOZG+uKGjI
	DTXm+59Eh7mYs/FESwo07euGcSYoQvEq+EpdCWfRzo5efkHGqdgl9p0az64nrMsVpKXDrfYq1ds
	ElNhWwCRKBn3UzZaki21m7l2fAXakZxlN/mahfh1ptT+vWOasR3bzC/Uw+d0A3w52PkQyGA+eza
	Q3dYyLA9OPzlYt2NQr+DC3KJ1Z3TrXTX9pNYUWCzV/7jJ7QmuA3Nr/tGpgdUwQqFjIkcaYNII4F
	RO0sOYRto2nYTsmEZoZvAt2FTm7fI3Vu9TiM/0lba5x71TUIGY1GxJXH8xagoQmAtkuqnGL0S4w
	HvSuYxpkS3MtX8lD7BJbw3Nzt9uBExv1V6Caowa8uVKN72nSa+kA43A=
X-Received: by 2002:a17:90b:528c:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b5e0695f89mr3960773a91.47.1796446974424;
        Fri, 04 Dec 2026 21:02:54 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm1296880a91.4.2026.12.04.21.02.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 21:02:53 -0800 (PST)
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
	Chris Down <chris@chrisdown.name>
Subject: [PATCH] fixup! powerpc/mm: remove radix-specific vmemmap PMD overrides
Date: Sat,  5 Dec 2026 13:02:38 +0800
Message-ID: <20261205050238.35554-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-6-songmuchun@bytedance.com>
References: <20261205032627.4745-6-songmuchun@bytedance.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing the PowerPC radix override makes vmemmap_set_pmd() use
virt_to_phys(). With CONFIG_DEBUG_VIRTUAL, that checks pfn_valid()
before sparsemem has necessarily published the backing section's
memmap and can emit repeated warnings during early population.

Use __pa(), matching vmemmap_pte_populate() and the removed override.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
Please fold this fixup into [PATCH v2 5/7] "powerpc/mm: remove
radix-specific vmemmap PMD overrides".

 mm/sparse-vmemmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 2dc0b3533c3e..eaaebb9746b5 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -434,7 +434,7 @@ int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
 void __weak __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
 				      unsigned long addr, unsigned long next)
 {
-	WARN_ON_ONCE(!pmd_set_huge(pmd, virt_to_phys(p), PAGE_KERNEL));
+	WARN_ON_ONCE(!pmd_set_huge(pmd, __pa(p), PAGE_KERNEL));
 }
 
 int __weak __meminit vmemmap_check_pmd(pmd_t *pmd, int node,
-- 
2.54.0


