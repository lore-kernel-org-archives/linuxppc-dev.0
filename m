Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71876606A690
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsVBvufo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ0N2w9pz3fRM;
	Thu, 17 Dec 2026 07:06:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451572;
	cv=none; b=WAGn3H+RYquYUgj1YovYpyicgXy+0v64SyLjqFQqCN2pvcIWxIY8qKOCLV2g24Wq7D7AeUuu7csoDIctlyKZwRrilT8uuMc2eNs6EzEHG+QXDD+N7dM/x9ut/eNmiq65Ab9P4tyQlZ/S96Slu9SRYiRAqE4WAf4+nXVecdcwt/eo0QPlHBQqrekP0h2v0KTzj3/I2sJtRGLSzmwFY7d/7nLpMRD8IaYOSLf//pMpb1KjRv90FPP7/ZZTc+Lu4Zo/A6Rlwcd4VdiUoezQx4F1agxkCVsYDEMFdyyYbe5MD18l/72sQOm7hw4RenRZOkryJc7mtWdRRNd+6J7ugGTAPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451572; c=relaxed/relaxed;
	bh=6nl08th6fzj2d24IGQanUNx0fFwJxzTItIfgBLGSn0s=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=DpMVIKevkQ33JOhB139ceKTg6vWlrCGo6K1ay1jee0Kw6EdeW4+2F2mQ7+s10Oyh2cvpJhggQ1HQayrO4EUz5sTQ7Fet/rCZbwcEfwLB8UmePpuGjmEbVUhQKLe2LvgPAYjTGjefVRjMHUnXGMkegs1BzCI4J7k55kysuULKTjgnG/y6WxFPn59jOaO59YGAAg9ZOXYXFItLqTSrv6i7Jn9FWiyXQdvExKSWpfC+3sMEDtiL9NJ5b5HTpStZsq7gy+nvPVJ3sT4rZVzommpnyng9UZdQ3vydYLqHtj5IPNMcYnDmM3ukEuzylZ2dbi+0m+CakFdmQ74l9O0fQ9ixsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsVBvufo; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsVBvufo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ0M4QNVz3fRL
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:06:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4BB16186C;
	Wed, 16 Dec 2026 20:06:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655351F01565;
	Wed, 16 Dec 2026 20:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451569;
	bh=6nl08th6fzj2d24IGQanUNx0fFwJxzTItIfgBLGSn0s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SsVBvufoDREvhcv8ykQwS2z2Zlr868xYzzOKvh4yCcKrf5TObnfN1ObiNtQhpXtki
	 OLB6QZOvsLmpEsAdz9o1gBmhbwiaVCAHiGdhQgSQKJLSTNc1ckF84MLu+CTCWr/ron
	 5UKoHIzjfJO+FLt8zqvkCm7fuE9LHnWesqynfDDF3R33Vygn2y6HHRSJYWA+zz/BPq
	 cwhdf8DATZmNrQDDmGk5oVaMN4YgYbjW329igb5rKACYjndi+awqGm8mXfhT4hLsS2
	 aQrHaXdKXyGQE8JKqKOWYKklrdQkryYGExse04BEWUmC6nEhLb9zBOvMMBcYW0zqd0
	 RE0G3A9PNQi1A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:11 +0100
Subject: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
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
Message-Id: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2389; i=david@kernel.org;
 h=from:subject:message-id; bh=CmYDqx3DxGtoEJVfGsilCsQAhCoWbSqdsOZiaT7mjkU=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jWIvLJ2+rlQtUXyTdqsgISq5S7BK84c5G14KviHq
 UnzStrrjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACYiqMLwv1x9F8MG5mdvTb6z
 tm812jZT9FfBooViSh5JQcsEPFXuPGRkeHWrQTHk/eJUWU+HsmWtffrSW4SWXdZne3U5nOdHz7t
 dHAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GUP-fast must not grab secretmem folios, as they do not have a direct map.
Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
folio without a mapping as not being secretmem, assuming that secretmem
folios always have a mapping.

However, truncation clears folio->mapping while GUP-fast might already
hold a folio reference, and secretmem only restores the direct map
afterwards, in ->free_folio(). Consequently, GUP-fast can return a
secretmem page that is not in the direct map, and the kernel can oops
when accessing it. This only triggers if IPIs during TLB flush do not sync
with GUP-fast.

Let's fix it by detecting concurrent unmapping+truncation by looking at
the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
and fall back to the slow path.

This has low urgency, as the race window is tiny. Still CC stable, as
unprivileged users can trigger it and it is easy to backport.

Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 86a9447d3ca91..b3a914ff041f0 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2922,13 +2922,16 @@ static bool gup_fast_folio_allowed(struct folio *folio, unsigned int flags)
 	 * determine whether the folio is file-backed, so a long-term writable
 	 * pin must fall back to the slow path.
 	 *
-	 * Otherwise, a NULL mapping proves this is not a secretmem folio
-	 * (secretmem folios always have a valid mapping to the secretmem
-	 * inode's address_space), so in that case, we can continue with the
-	 * fast path.
+	 * Otherwise, a folio that is still mapped cannot be a secretmem folio,
+	 * as truncation unmaps folios before clearing their mapping.
 	 */
-	if (!mapping)
-		return !reject_file_backed;
+	if (!mapping) {
+		if (reject_file_backed)
+			return false;
+		/* Pairs with the fully-ordered atomic in __folio_remove_rmap(). */
+		smp_rmb();
+		return folio_mapped(folio);
+	}
 
 	/* Anonymous folios pose no problem. */
 	mapping_flags = (unsigned long)mapping & FOLIO_MAPPING_FLAGS;

-- 
2.56.1


