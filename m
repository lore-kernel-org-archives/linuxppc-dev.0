Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1041606A69E
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPc/z+4v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ2564Dtz3fTj;
	Thu, 17 Dec 2026 07:07:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451661;
	cv=none; b=EykULByYAOuFvSsjdu2qcleDBfNvvU0g//ybI3i6gMydgzejax3O0C0Hij5rMlrOO9m/NZbEF8zv3voPR0UQ89V+PA67fEowipYpZmmMltCx6NuJj6wcv3YvtS8S3u/9Jmj1ME/ENJVF65Eaeyq16p3M6f0gEEe4TCALFXApM/ZL+TSNzU4srd1mMWO7Fu6KzHOac6MkXJwReRxB0hnseccHTYzUWNCniXOz40Nx8fYTSsRP6TluzNg4VKZcVe317a2l5AA2Ss6D6XDEphZQ1HvJSk136oqx2RacdVOqvaYa+X04lMu0upzPz/k384YHNUBitUlUw09UQtH3JGpijw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451661; c=relaxed/relaxed;
	bh=P5Tp3pvqncehOM3avae2KQJApkcJpPd+hNWWC79G8Ns=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=oM1fuizPLxtq8wVLx27Q2+DkJM8opAfMEw0OL8s3DMj1Ux1uSdMSfWT0/9GShJWZaGOZwEoXjFaHkLvQh9kVsqXzMg2MbJFAbyduuz2XgK1mpXSHA0iM7IkBe3Sjb32huHVPKzdjjvM6rFvwhwpFXtVKR/Sv4IJT5BT2TB47t8r4Z/3I+VHm/g/MoYiAmSF43xX8lt35nIjv613EoIXvv+zkr8k/kmlLWFl3BGasoM92FOdCTuQ6jlm5ojVg4jCGBUwObQ337+0Ip5bFsTfW2gQ9dqFxTQymMfbcUHRBUi+0HJ1BnyLlCJP/hhZyrbsxSHYFmQUyIY6qv6X+wen1GQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPc/z+4v; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPc/z+4v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ2513lhz3fTf
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:07:41 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C8F045942;
	Wed, 16 Dec 2026 20:07:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 278D51F00936;
	Wed, 16 Dec 2026 20:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451659;
	bh=P5Tp3pvqncehOM3avae2KQJApkcJpPd+hNWWC79G8Ns=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fPc/z+4vfPibNY1pcUcQ4+jMMCGgKwlxNM8NaP/nQYgfWR4lLqxsX7bsqSi7Ki9xK
	 1GgDVYo0tiV8WsJrWWRuPEPfxBuk0HFChXnpyRs4WceCXqIWMp+DGmVicHzE9XCLw4
	 d91a/u+/Jibi1HSB3IbMC+HECqoFpJPOTuTv/m0QPiTd30HVFOqXEMHXkrBajGqkoI
	 Ziyqbs1QJs7AdpXgeiIVIBBxvFdWQNOqbXSOxYkM+4VY5JfgUzdq+/J0ufqO+QSsIy
	 c8kCoj7usYSVBWiYSvJE6j6oVKAzCnoqnLTupdd+/bMipgkiuYLSuWlXfDeF47LrMw
	 jJ3rY3wW2Dc9g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:17 +0100
Subject: [PATCH 17/28] mm/util: don't copy a third page of an unaligned
 folio in snapshot_page()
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
Message-Id: <20261216-fixes_core_4-v1-17-294d43c772ab@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1635; i=david@kernel.org;
 h=from:subject:message-id; bh=E/neAHBCV1SIL3jm4e2lBxNZmbD1gUuwQVxDF0ePjc8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUoayhLrq1keuZ+RmBZ1IO71rvlknRciv9stJNfc
 zNdMWZBRwkLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABOp+MPwT4U3J7SaN37ZpeSm
 +gWLXG88YA2SaOOW4r2mop/pc8dFh+HHYSOvyxzPtv5ZGiUw44n1NTPLad/idhb/PJS3fM3Rz2q
 MAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When splitting a large folio, __split_folio_to_order() reinitializes the
second page as a new folio while the first page is still a head page.

If snapshot_page() copies the first two pages in that window, the folio
size it reads from the second page can be garbage.

snapshot_page() then copies a third page if the bogus size is larger
than 2. For an order-1 folio, that page might lie past the memory map,
for example if the next memory section is not present, so we can fault.

Let's improve it by only copying the third page if the folio is aligned
to four pages, as any folio with more than two pages is.

This is very hard to hit, as it requires snapshotting an order-1 folio
right before a memory hole while it is being split. Mostly only debug
mechanisms via root trigger this. So it is not even worth a Fixes: tag.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/util.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/util.c b/mm/util.c
index 8073af6708fbc..ef572bdff4a1c 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1438,7 +1438,7 @@ void snapshot_page(struct page_snapshot *ps, const struct page *page)
 		memcpy(&ps->folio_snapshot, foliop, 2 * sizeof(struct page));
 		/* On races, or when freeing pages, we can read 0. */
 		nr_pages = folio_nr_pages(&ps->folio_snapshot) ?: 1;
-		if (nr_pages > 2)
+		if (nr_pages > 2 && IS_ALIGNED(ps->pfn - ps->idx, 4))
 			memcpy(&ps->folio_snapshot.__page_2, &foliop->__page_2,
 			       sizeof(struct page));
 		set_ps_flags(ps, foliop, page);

-- 
2.56.1


