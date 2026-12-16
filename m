Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36963606A68C
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjC0KQHE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqPxd54Xtz3bt2;
	Thu, 17 Dec 2026 07:03:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451429;
	cv=none; b=EgTALoCnJfm6aeaNzkDNoq9LM/ZqkguvpAWeYVXwRut3K2ISfIJI7a74Oti7CXXdFEGjPxv3rtghROLX4dOIkPcCw6NVJUNmb/xjZw/Ouh1AW5c5jbfWczN7KChaqol/x80GZ5teiyj/QOztsoavEVuI2hDZa5FwJXxJFzZCPo6RPMvstZgmmpr7IZ4NHSUw1SnKSf/IZmOjG7ug0wYjZ+Q1PYrPU8KiqKmAv0ld5ea76mBRnXwDDdQhLchx7KVAKgS3wyknId/72gSm82aJVMMT90/GcZ0a/qO3auFdez98FxZHpxiOR3d7HFQLE/cW7/72eOyDJRXESPoBxg5khw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451429; c=relaxed/relaxed;
	bh=XiAjU6zfBtkv1YcM4FxN984pTp1fxpbjUpmKTmaR19s=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=iQnrvQpbHPtLU8BWQExkaoImb+G4pfoyWZi/JAZ/AO8RUEIX2GVjVYSsWReae/v1JDTHTsvGVzEGaqQ96IWp76nXv3aM+Y6vDxx2+xhGBzW4v4gt3L+r0L1IULlNVQbtxZE8NKt28l2ArUA6MeIDCkZ7bYRmTJ9xqVSaWZs+QqfaIxSB1LeFVQQxoR+HhA7XrBr/BBS2tBL9mw34FgYn/idapcIs2hVQh97O2F6JEHipCVXO4lbsqMDBkIAb9RUdaonz7CnkUCLj0XVDRiN19PpuQR7WAiFxp9EwWvecG0yZSg+kwItiOo4w6KN9JIGLAgAptz0w9bSj6vztaCj34Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjC0KQHE; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjC0KQHE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqPxb2bS8z3bpS
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:03:46 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3EADA459DE;
	Wed, 16 Dec 2026 20:03:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE0931F01569;
	Wed, 16 Dec 2026 20:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451424;
	bh=XiAjU6zfBtkv1YcM4FxN984pTp1fxpbjUpmKTmaR19s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VjC0KQHEQgm0pvXhylcxFBkhREnyA2AJRAkiiIS/wkVG5uoCq7tDcXsWDlS78WMZK
	 8D+ntuSOQ80eUZ6XcCvWqoTSR9nPYALfdulgQnR43LvmH0tTTVTK1eIAzblXyaxRCX
	 tZBomlOFrcJtGSh/8PFH0VELvrf516FAnAAHE3aLoJG01aN/uAM6EP1fh395xEmSQm
	 3U/T0vl+bxhUEifTPXeiNDZT2t5enspF2LCeh/9Fcw+15YhldBy22PFTqBsmev5exH
	 E9RolV5L7naSD2yXGnw8uDJUpfyl/4avY9iF/nuS45RyqaUyIWtIXQmekOk3Xqs0G5
	 o7XtMUbn3P9ww==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:01 +0100
Subject: [PATCH 01/28] mm/migrate_device: don't block on folio locks when
 splitting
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2460; i=david@kernel.org;
 h=from:subject:message-id; bh=e31dB30mnWbXpHT5eQp7NLLxdv+3xgkEkrLJBV1Piz0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tW1BP6ZMS9g6lF+DpEtLN/3u909WXgvPTvuyfPIm
 11Xp36a2lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEDngy/NPJeZ1y/+K0Scoc
 PpzeJvPnStskBmyYm6Uqf+3yhGKm/qWMDDdTz6xPmBT18+DJl+9FPnaEG634XzC1ZHWAzD7NVaf
 P3+YEAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In migrate_vma_collect_pmd(), the fault handler still has the fault folio
locked, while the function collects and locks more folios.

To avoid deadlocks, it only trylocks folios it collects, similar to
other migration code that works in batches.

However, migrate_vma_split_folio() uses folio_lock() on any large
folio other than the fault folio. Therefore, a device-private page-fault
can deadlock with a migration that already collected a THP as a whole and
now wants to split the fault folio:

  CPU0                              CPU1
  do_swap_page()
    folio_trylock(folio_B)
                                    migrate_vma_collect_huge_pmd()
                                      folio_trylock(folio_A)
                                    migrate_vma_split_folio()
                                      folio_lock(folio_B)
    migrate_vma_split_folio()
      folio_lock(folio_A)

No in-tree driver can trigger this as is. But two page faults can deadlock
the same way if a third thread zaps folio_A using MADV_DONTNEED at the
right time.

Consequently, both tasks hang while holding the mmap lock in read mode.

Reproduced with a modified test_hmm that migrates larger ranges at once
and sleeps in the fault handler: after fork(), the child faults on a THP
while the parent migrates that THP and the one before it back to system
memory.

Let's fix it by only trylocking the folio, and failing the split if
trylocking fails. The callers then skip the remaining range, which is
fine as migration is only best effort.

This has low-medium urgency as we can trigger a deadlock, but the race is
hard to trigger.

Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 3e5bd8a2ee136..d59413d92b089 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -96,7 +96,10 @@ static int migrate_vma_split_folio(struct folio *folio,
 	if (folio == fault_folio)
 		return split_huge_page(fault_page);
 
-	folio_lock(folio);
+	if (!folio_trylock(folio)) {
+		folio_put(folio);
+		return -EAGAIN;
+	}
 	ret = split_folio(folio);
 	folio_unlock(folio);
 	folio_put(folio);

-- 
2.56.1


