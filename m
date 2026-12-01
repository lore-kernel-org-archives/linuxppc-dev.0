Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE38606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AH3g5uPN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdztL1tcZz3ck4;
	Tue, 01 Dec 2026 22:58:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::531"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796126298;
	cv=none; b=eQQBEJg4ryUD49RTLRqvRM8UWMdjdf0A4hm3AJNwAQHHmY/u4GqIQS1yw8DG05AuZkmBQLojfTDqUyhyCXyfir/0zwwAfE+oivf5EJjDx85inXzdi4UsrtzHPoS3aLe3OuHxW2KQMRXFso/46WKwdc7j7ZPXqh7D+GY9Y6xCE/ie0iW3HN0DZNdX+qNNz4J9ngD84i2SSBYIyjcSlGkBoEHQKsUwJ7c8hezb6QAihDs6AAeAwP+cR+/F75R/IdHDTzjdo16XQc77vCGM2KUdT2LU/WuIl8ZiS1HNVXWJFCZQF4TiQRxHFYidEaXCO4EF8mUVODJ9GEitcdC0Lusv5A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796126298; c=relaxed/relaxed;
	bh=OudatrPC2eQWbzXHMaxf09Deh87d/NdzIyo8+RKGcFg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DeIB2vExiX5tZLY51wcDeYejlCLslPJAUG/ZYhWSMVJ67IheTKw4B5wM2DGwe2gKyx0fq3W7TanMLrev5WEFelpi5M3JRZmqZluUhnN2ZdvgoHITtnfXdiWk4zcjx94T+GdQRQgudqrwOK2tuYntJLXZgxWPVvPaUTSisIKF5M5eeDf+juRYo3YbeVKr7rXjI8Ee524ti/xRfr3CqfMbuc2BLUKRVEnxFJEFLPKzO0CY0zROej/Tes1GAJaUUhTKbJ5g7FghYGaBYpesubtzU0H0BaMgEQRk9vt/EYZsOih9Jrc7acaypUZzydaAcRYwH33v4wCca1KNtPR5ZKEd3A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AH3g5uPN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::531; helo=mail-pg1-x531.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AH3g5uPN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::531; helo=mail-pg1-x531.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x531.google.com (mail-pg1-x531.google.com [IPv6:2607:f8b0:4864:20::531])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdztK40Mrz3cjX
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:58:17 +1100 (AEDT)
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so5731547a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126295; x=1796731095; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OudatrPC2eQWbzXHMaxf09Deh87d/NdzIyo8+RKGcFg=;
        b=AH3g5uPNWOm44rOlaxqTXxIWsmb4w5zz7XTHl4BhV1qYyfcOmCIJLoyO9V0V+VdUGH
         Gu6dzB1buF60kud7ZvpzLi0BQkW11OUnuInHVoRyN6EWtDem9ozy/aePY0wWmU/Y13My
         CrLvhT40BZ3l6Igix4CEd+/rYmNRsQ6G90jx60s/3W+4o0V7kLmcOMsDGIybXHqfukqU
         XGtjLcYLIMtNya2YRSiZ3dnqgfELRZF6ovYwEhdifRjT9TezpGbFIetPClSRnwEJ6F1r
         t6E4SPvDeE1MHzMKsAMcvTKkZ06259PhI0Dvqh1an1yOLltXKNIOj8dmCl1kY7b5jpZZ
         PpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126295; x=1796731095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OudatrPC2eQWbzXHMaxf09Deh87d/NdzIyo8+RKGcFg=;
        b=YYPgYdrBTym+SJ3hUC+OzjUUnhjcQrsYCDEH6riyfFbWNJyAaZhYOdBtpM62Bzb5xx
         y0N/rnxy2S1Rmxtcr5Ph1te+DwEUouDX+tVXx8kHNpMtu8m5A5k9JqI4u2S5lreSODvp
         uKM3dugFlkASz7xKcMFhKOta859Zpcy/p0OW2G7f443nSabulV6UC8vXRaA6OBL8xVWt
         Th54bVs56V+uhnp/tP2l4Ll2YW5c7k/qWNVYUWiVmraunVt4tno34up6/D3iosGiTJ92
         6BRwNNE/l9COSrJZEv+gbAwT36QbWjOByWM4nm13+dYeNGz5z4Kcp4dTiTGDEqvXpIsP
         UysA==
X-Forwarded-Encrypted: i=1; AL+hErFnSGy62G+8SbdBzt2oKZVcY6ZcdYEnDcfvnII5HL956OorJgHDpk7LmaGsqtq58l7yJOsYsp71hmV2bOI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+Q4XGNlktTLMameTpjp/+EIta64TREKCSvvsd94ZM6dGMO81vV
	gNcXj9ulHUy45CQVArJA4BN/ziBWJLsOTJ0OEfwmMLkPL2Sh7XHFmuT6g3dviII5IKWJ1mwA1py
	eRQcT
X-Gm-Gg: AZFdTZfuPF6HHyOswpxOLHncIpjUc+pA+hHdhDvQpAzh6CCXtjoJ2IlJPsmCg+I1JvS
	6VOy8Y32Z2CR+HyA5SwTw9DqagEKyN9fYw/ALOOmAGG/mqkxeXJlF1xjclPNf2UEF/VbTCryYTm
	034MfrGU1ITTL8bm3Y+w7h4CeQ+6zlSaZ9LVsEgCT+jAqVlJ2ARRtl4DukGKjc9aPVwxKb6CfM/
	JXgCkw3SpoxmOQYQ7yVq5blvUJGtKemt8CAydH2toaAkfSGb/F2ntyJPzQ9rFlU1D0oy/ZLE3rx
	ocnWXL1DVxUwkGFjW1BHXT8lKTUP1Tfw2VBPTljx8mSXdJz1l9P2b/s6970Wlev3yfJgY4hE2te
	5cyGl6esb4Pyi5QokhHZE40067W5Caa7Hny8Nn3TrIrTffO5pkOSq2hAQx8bJCEHJ/r6XTP6J5W
	cCScN4qeKN+3Uab7oYIVy7kdxQf/y9BwNmBIi5QS5I9ge8My/KqyhsFrqJnQcTSQMMCj0yLPZ8V
	qjrGsvJgGHa2qIuBj6JwndDajaxz0qhLbhFsiYpY4wNSzwR9CLl4vDn5PMQYzIaKCNfzdTc1Yhs
	9hxQpPvQZ2m5fkGrQxHlZPE7hS6F3yd0kEdvr0JHJZn3dDG83lD/T81fPzlMvwazkbxev9WH
X-Received: by 2002:a17:902:e847:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f03f271af1mr328724135ad.69.1796126295151;
        Tue, 01 Dec 2026 03:58:15 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.58.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:14 -0800 (PST)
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
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 6/7] powerpc/mm: remove radix-specific vmemmap PMD overrides
Date: Tue,  1 Dec 2026 19:56:50 +0800
Message-ID: <20261201115651.3400202-7-songmuchun@bytedance.com>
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

PowerPC radix vmemmap population has private implementations of
vmemmap_set_pmd() and vmemmap_check_pmd() that duplicate the generic
helpers in mm/sparse-vmemmap.c.

Remove the radix-specific overrides so the common helpers are used
instead. Since commit 4edd70ee6a7d ("mm/sparse-vmemmap:
flush_cache_vmap() after hotplugging vmemmap"), the generic sparse
vmemmap code calls flush_cache_vmap() after vmemmap population. On
PowerPC, that provides the necessary ptesync.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 26 ------------------------
 1 file changed, 26 deletions(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 23deabb53e09..6558fc74483f 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -978,31 +978,6 @@ int __meminit radix__vmemmap_create_mapping(unsigned long start,
 	return 0;
 }
 
-int __meminit vmemmap_check_pmd(pmd_t *pmdp, int node,
-				unsigned long addr, unsigned long next)
-{
-	int large = pmd_leaf(*pmdp);
-
-	if (large)
-		vmemmap_verify(pmdp_ptep(pmdp), node, addr, next);
-
-	return large;
-}
-
-void __meminit vmemmap_set_pmd(pmd_t *pmdp, void *p, int node,
-			       unsigned long addr, unsigned long next)
-{
-	pte_t entry;
-	pte_t *ptep = pmdp_ptep(pmdp);
-
-	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
-	entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
-	set_pte_at(&init_mm, addr, ptep, entry);
-	asm volatile("ptesync": : :"memory");
-
-	vmemmap_verify(ptep, node, addr, next);
-}
-
 static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long addr,
 						     int node,
 						     struct vmem_altmap *altmap,
@@ -1053,7 +1028,6 @@ static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long
 		if (reuse)
 			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
-		asm volatile("ptesync": : :"memory");
 	}
 	return pte;
 }
-- 
2.54.0


