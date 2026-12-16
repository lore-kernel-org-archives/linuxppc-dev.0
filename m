Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797B3606A683
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kG+SqHLg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ0g3cLWz3fRh;
	Thu, 17 Dec 2026 07:06:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451587;
	cv=none; b=SncyBWM2+mTpfC0PJ+7eCR8lcOF4QFtUH2dutgbSaNrsrozeBiGRzb+asrp070XukMDiXR3H935hMUPT8kfhZegV3TJr1cTT9cUwS7YslxzZQzR06duN0j4QxYldx6vbYC75qodF0mgHGjwYm1a8CUREs/RSgK34enWPbq8Luv6PNOumMQVHYTq5BM4XZBzMHLiHRrVK57QG7asHbbhmApARFZ1ojmoMhu+IvI9LzWD40DUWPwKsyUswhT/8PS6BbkNuSNdVekZbM1W+pkoQNgYPvfwEt9tQYFPXu7PN719vnBFQuKyX9EywVGBr78P5zj7C23Rwr5wh0HBIE8z3qg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451587; c=relaxed/relaxed;
	bh=zYH2e84hgSqTkM8HxXkBAMMyMagDnMpEhoSg6gzeCK0=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=dxTHcIhxy/KrkeH14fUOIKv+78YSfrI8qQnqRMsDqWj2Yu7L2OGOu1oN6iE+m260DkpQ/NCrdrDHZt4uli/ojrwCG2m+M/eJtLo3oKZYT2bNqGmaSXLPKFGv2mCALHCQloCS5QDCG/sy5osld9pSPYXJf+iiqCInjdAzVcE6zZCsK+u/S3w5SGcumJPlvTo4OUPUYV3+9w4q0JvRKsHKkucDWoFlJ7NizrzKZp4xr4/PTKHujLwJS+aUhaxRfid+MoS7lIakMyd8uxqNXzQHzjQxDZGyj5pzvrMhc51fgxD0JksjOfdztvSci0Nga1iQa11oR4PsY6+JxCsIbMiJcA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kG+SqHLg; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kG+SqHLg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ0f4lWYz3fRL
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:06:26 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BEB6762994;
	Wed, 16 Dec 2026 20:06:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6FC71F01562;
	Wed, 16 Dec 2026 20:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451584;
	bh=zYH2e84hgSqTkM8HxXkBAMMyMagDnMpEhoSg6gzeCK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kG+SqHLgG8CRDI4KMjD3IiaWTaUlAi/iaXRQ3iVqbZQkHW1UNZYpSNiLzNo50D2+Q
	 AMlEzDdUCbd2NR1HQ9hJbMEPWqH7gysETynrFFba+I5TDJ8RdWVp5pfHi1golH6bNc
	 Hi8fN9yggkFT61tTOs0J6FqAqyHhOElL3/o1YiJVH3TR4QLK4M65HxQdAzwaqLAad4
	 EfdUIbWc+vnqqg2Sm/4LdCe1BYw/T9oGRHJvjS8n56A3vvxdyDx+bPVjTgIIja/nRW
	 OaZopNhEVe2ObulBmjXhiUgV/AnWekCCiwgxcNr/9nO1valBYklSQKGio6oH+wdlBE
	 aFxKfAzXAKnsw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:12 +0100
Subject: [PATCH 12/28] mm/gup: fail memfd_pin_folios() if folios overlap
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
Message-Id: <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834; i=david@kernel.org;
 h=from:subject:message-id; bh=GUDXMx7u41F2W2/0jzv4guRMc7UirGlJSqnm5y4XJDA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jXI1j8xzIqqFTqzfs/6GwLXP7eImnHnXpmU0xGuU
 1LBmKLUUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwET43Bn+aWXudW15vYap4tXi
 +ef/ub0zrzfpPXFxg2P/xO4rxaG2IYwM69zvTxGfMFtkidjVD435n/sVL6k+1lt+647Zlu1q0YL
 8jAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_pin_folios() returns contiguous folios: each folio starts where
the previous one ended. Existing callers (udmabuf and iommufd) require
that we neither return holes nor overlaps.

However, a racing truncation (e.g., hole punching) can remove folios we
already pinned from the page cache, and a large folio can fill these
holes. If we then also pin that large folio, we return overlapping
folios.

Consequently, udmabuf maps the wrong pages, and iommufd leaks pins.

Let's fix it by failing with -EBUSY if a folio does not start where the
previous one ended. Users that truncate the range while pinning it would
already run into this bug today, and there is no reasonable use case.

The alternative would be restarting, but that can just keep us
restarting an unbounded number of times ... all to handle something that
isn't relevant in practice.

This has medium urgency, as iommufd users can leak unaccounted pins.
It requires shmem large folios for memfds, though.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index b3a914ff041f0..c7fa85a4e71df 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3692,6 +3692,14 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 					break;
 				}
 
+				/* Never return overlapping folios. */
+				if (unlikely(nr_folios && folio->index != retry_idx)) {
+					folio_unlock(folio);
+					folio_batch_release(&fbatch);
+					ret = -EBUSY;
+					goto err;
+				}
+
 				ret = try_grab_folio(folio, 1, FOLL_PIN);
 				if (ret) {
 					folio_unlock(folio);

-- 
2.56.1


