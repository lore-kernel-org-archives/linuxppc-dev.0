Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157F5606A336
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RoogUhJn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhDLw1bP9z2yHD;
	Sat, 05 Dec 2026 14:27:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1036"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796441240;
	cv=none; b=T0t/J8TwEvwlj+29cx5YiVdpDmnFB1wsSy/HrEffqMZd31U9sPL+Y4+QM1wcpsHWBwggBCZ3ED/w59KpAlnVpqEk7tXP2jUg0I2jJnp65Qt50ld8Nhm+25cCfXTgtyFOl9jKw234UhsCPpx1Xpl3d8yFNVU0OX6ihk1J3Y0v5dnru6a8RLI8xCIvpVBQcwGkeiD+d/iAuhVugYnpqL3CE/7n6HzwPZxUE9k1Iwgxn31h0eh6kb+GNpeeS1hlwiTKPDcq4uTd9Ighndj/2QLCs9dsY9oByCjFirW9smWRguKaM7wxSPIq6LkijQNVbNrWCTrXJ1qZ11EzrRn6H4DUlw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796441240; c=relaxed/relaxed;
	bh=thm3vt4EXsIpPfusXUDvbgakvzdB6ziu/oVg2E+X84Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=KiiTD/3Th368z8dwfnPGTqjV5o3S3QkehH6K560GHbzdlCet66M5X3W83h2ByERVZznN57p2cSfuOm+E1JlXCMdGpURggHIb5AGiHX503K9OFlK99oNh/v4iMytCTC+N7z2XXTv89DAVALJZ8LA1a2TUKGyfjutLSUcpY5G2/XjnRRnpTzzdrAk5QhAhN9ovV/2fkr012MNR/asbrIZC+dnax+c/frxW8r61+0RS4K6rBg5XgO2cYbjmIyFlQqZ12MbL6AxI4ueQe2YnEJOXJxdl7UCPm3licTOePKQfK9h8kAiNHZ7Wc2gTpSB7JZP3loNr8iWPfYsmHGhR+KNPOw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RoogUhJn; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RoogUhJn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1036.google.com (mail-pj1-x1036.google.com [IPv6:2607:f8b0:4864:20::1036])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhDLv48Rcz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 14:27:19 +1100 (AEDT)
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso974755a91.3
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 19:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441237; x=1797046037; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thm3vt4EXsIpPfusXUDvbgakvzdB6ziu/oVg2E+X84Q=;
        b=RoogUhJnFBozuXks0Cx8DOzZgQIvW9yeV0gJOBHLkRSrggEoGdEbmTEo/WUMwRNhN6
         8hO7CEECG68KZo35/2ci7oJ2do7kJmyffDdruhHdJnm2RSJwaWhSt36BVI9mS4Dravqr
         BL1/Yrz6oNH458NLVluWsOa0vbgUlN4LeCgfa5Iq8H/ddVntvI8yLLSmFboBDuG/mpMj
         15toaZkFz+QVx7hQ9zU4ymg8JD3ko/OkrBztH/e9myH1u7vpG8P9u+i7ymqi4DcclVwh
         0ijKPXsPrefOyujRI3T6gtxScYoph3Hw4dTA2hAdxBhxFlqqOufAYVpgmS9gX7EuGIfN
         5SPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441237; x=1797046037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thm3vt4EXsIpPfusXUDvbgakvzdB6ziu/oVg2E+X84Q=;
        b=vgbCokPaBxl/N0nTG+cfrU0DIM3I4pqqqbNCX4/9C7wqsg9My38Zt3x6kF+QxfBQnq
         wm05vV3Wmz/ckgywZWlgM0u3Xq0KPiGNr6YHda1wcAr2u94Qf/mf3mYao67XgI+6wfQe
         iS/b1RwN0YGrZtSHlne8WPmgSHRwPPqfQx0xU+4G3KYTCgYyzFL5vuLiBcUhAvIinfAH
         1jxnBJF4R57q2sM127MJiLzzPj+SqJMy8mD0A+fPw4tpUuM9kA07FPmAelM2sVulP3v5
         ZGa/jNwdI4AXvtsWrcU5gXPlJv32XhmfVXNal5dxiQRYFj/FCKNJjzhRi5NmMyQEYdn9
         solQ==
X-Forwarded-Encrypted: i=1; AL+hErFpgbdJBDOrFLQwku1/hc82Xz0l0Y7VPGSedlR1vrIepe6qgmxP6DREUoKizTvcxQIlpqbOLISl/QbYLVg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEo6sSi0WYJ35LyyFYISx0kGRpBuB00oUD9oV9ZxbzGfNjcyldq
	rwAgnD65tUtBLp/8lbEu0giP1LnCh0ryBP9yNnyNocXuoD/eUBkKhRTAxEdstZaO2yo=
X-Gm-Gg: AZFdTZeJhz3/KvhFZBB21QMihg+eELEqxaFbxJzEEmlcTceb8zqMbSZS9pEfMIZPAc6
	vVRV9pgvzp1dLoDJpnGimMGBiPB6TIDzrT5IjbdBbmyH8XsFlNOkUHwA202cNcDLgPtLUOnmTgt
	EAQvze+eenuQRgTEmi5Aln/l83Re1AUFlbj3GQzIKuQHPGMT9CnOFbQ3zRMaI06bJNDflHAovzo
	8k+4xJD8fcf8/Q77908MBCxtcTkMZNqyoW68bfg91EpW36661D2IxwCYoMrR5wIRAFXSx5sK7c2
	ZNMXJ5rY2TJvSJA99uPS0gqdIVDGQPIMNCas4Cfj5GG4ZJQh5GMBukFPaTvxdlgzE2h9zNyqrBZ
	cT1Flh1QVZe+qdeQJhxdXB7gTy476flL+e/7Wa2u5voYW9mmJc/WW0dG616cRmgSbPIF6av/wam
	/43OU8yvXTrFeObBJrsI+BsDbtI+/L12PdiLV3XlOw03QpY4B6IWLE0hCMe4VGYGuBtPTJk8vb3
	P/tIkLECIXP1RFarXQi5P3nFgDTYjAqaDbh/Z6DKtmiFAk7E/q5mNadXR5gJjoa3SOHHczEmgIE
	VeKQMc3aieWuKhOZY50zCv3ZnJU7Ph/bepIvPilXP6WSgDw2bjn5Qb8=
X-Received: by 2002:a17:90b:2e0b:b0:3b3:c3b9:7de6 with SMTP id 98e67ed59e1d1-3b621419229mr712718a91.13.1796441237018;
        Fri, 04 Dec 2026 19:27:17 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:16 -0800 (PST)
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
Subject: [PATCH v2 5/7] powerpc/mm: remove radix-specific vmemmap PMD overrides
Date: Sat,  5 Dec 2026 11:26:25 +0800
Message-ID: <20261205032627.4745-6-songmuchun@bytedance.com>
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

PowerPC radix vmemmap population has private implementations of
vmemmap_set_pmd() and vmemmap_check_pmd() that duplicate the generic
helpers in mm/sparse-vmemmap.c.

Remove the radix-specific overrides so the common helpers are used
instead, along with the per-PTE ptesync in
radix__vmemmap_pte_populate(). Since commit 4edd70ee6a7d
("mm/sparse-vmemmap: flush_cache_vmap() after hotplugging vmemmap"),
the generic sparse vmemmap code calls flush_cache_vmap() after vmemmap
population. On PowerPC, that provides the necessary ptesync.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Note the removal of the per-PTE ptesync in the commit message
  (suggested by Lance Yang)
- Collect Reviewed-by from Chris Down and Lance Yang
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 26 ------------------------
 1 file changed, 26 deletions(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 63f369d296b4..f8217de00bff 100644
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


