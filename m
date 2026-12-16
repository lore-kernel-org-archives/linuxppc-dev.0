Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765EA606A326
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm3nLdHx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqPyQ2hJdz3fKG;
	Thu, 17 Dec 2026 07:04:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451470;
	cv=none; b=WitEs+9WgG95+j5LSOVGJs+oIBVVak3fH8nbrsLskzKXRw1WI5KFqYLChUwglLT+sQc8MxitfJJKEkUcqo4OQ1/sLbwqGkUJ7lrjpaY37Hm+WJHphRQav+OzjeaRFeIIr+7OM7dfJU+0Ik9Wu+r4CvKjw/Qvhb6G1s6fY18KokgK5dwXGC+un2QrhoofoSUR/8uGwVlM1nCgEyzmZYn+0Xo/tWczuF1jYjxju6zrxmSK4f/5ovcF15CdK1EHRTFZIIIyit6DszFNX5N6Ldp/+oNxrwUg6ItHvn3IC/Wb+b7u2e0cAm+5wwogBamzRSJghovgAOOtEJ8/2S1FsuCygw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451470; c=relaxed/relaxed;
	bh=jNO/oEomoBXxfRgCetNpnGIL3ZTOFGehBE8hgULzkDc=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=GWFd9iR6FPo+EvWhPIeyuHPVZSzbx7LBCMS7IpRCms/YVWJADWlvZyzTTsddnsG/pGwczlXkT0LsHSIVpZxNY5utjz2QGujpLTBVrfit6LdSp51FY49O67B8YyG41naoY5dn0QHcPUIywUG5zkpIqpBmidGyL0OkAMC7qF+jEEJR82/eFuHsNEJI6W0g17RYAk+Tq3A8avqc5KgnPlC68i544FeIG2NN65ycjvt/Zb6x/wHH7kgkWdm9ocn2y51z7LoRJPDxg1ktUKTMajZcpWXhQVf4Xi1xHUyOpacKCu2Ejk+qEbDQtI0WrEA+UbpcdGzN8tzxwmgVplvRpgv7gw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm3nLdHx; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm3nLdHx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqPyP11rzz3fKH
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:04:29 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE7F5624EC;
	Wed, 16 Dec 2026 20:04:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6101F01565;
	Wed, 16 Dec 2026 20:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451466;
	bh=jNO/oEomoBXxfRgCetNpnGIL3ZTOFGehBE8hgULzkDc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Rm3nLdHxWMDHqp3s/FVdVk4eUGXIsS4MYVUgOcXMVFdyo+m1DHYFcFDtBn5XhNBve
	 KbNmNNRj4RkWUOsxIptMiI+Kxy33HpMGz0Y3iU8ALLn1uXKM+ZryUW1T+SPJPkxGRn
	 wrqR95UBdaDVeFpk6QvoG3P4IALiQNFxnXOvVDPhF56ohUgOTI59wHCmsS0gcRT+rO
	 Bm2KVizhlc0ZfBIl5T6I627ktTwieYgOplJkHQsYS7Qp5UYK5fgmDogTo/8s7cGUU+
	 23a6qu9zf3cfluKpic5Yevnn0o7UcUi18cKbZOjUZrFsifHyvX0kCwKf3A75cemRWW
	 U+/lqIG3usWBQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:04 +0100
Subject: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in
 migrate_vma_setup()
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
Message-Id: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1741; i=david@kernel.org;
 h=from:subject:message-id; bh=1aQaJGIG9dm1c+jKsnEPR2XX7b6BVJzbcnW4H+Oh9g0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tUfZTnuXLDz2lyeKb73dkz12jljdeCrt3OPdKxj+
 xa3dePBmR2lLAxiHAyyYoosQcH3DV6+XFdb7cbHDDOHlQlkCAMXpwBMRLSJkeF6fhHjkSXqO5+r
 NLjqtcv+m7TgxLfI8u2tMw649SeVyzxm+Gf5ffHCFjtPjquta1+GT8k7wr7HQDdJROrmxOigDIX
 djpwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

migrate_vma_setup() computes nr_pages from the unaligned start and end,
but then rounds both down to page boundaries.

If "start" is not page aligned, the rounded range can cover one page more
than "nr_pages", and things will start to go south when filling in the
array, as we would write past the end of the caller's src and dst arrays.

All in-tree callers pass page-aligned ranges. Let's make sure nobody in
the future stumbles into that by just rejecting unaligned ranges.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 4f2f9f5576005..07bf84f6a8f38 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -723,6 +723,8 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
  * Returns: negative errno on failures, 0 when 0 or more pages were migrated
  * without an error.
  *
+ * The start and end of the range in @args must be page aligned.
+ *
  * Prepare to migrate a range of memory virtual address range by collecting all
  * the pages backing each virtual address in the range, saving them inside the
  * src array.  Then lock those pages and unmap them. Once the pages are locked
@@ -785,8 +787,9 @@ int migrate_vma_setup(struct migrate_vma *args)
 	const struct vm_area_struct *vma = args->vma;
 	long nr_pages = (args->end - args->start) >> PAGE_SHIFT;
 
-	args->start &= PAGE_MASK;
-	args->end &= PAGE_MASK;
+	if (WARN_ON_ONCE(!PAGE_ALIGNED(args->start) ||
+			 !PAGE_ALIGNED(args->end)))
+		return -EINVAL;
 	if (!vma)
 		return -EINVAL;
 	/* The migrate_vma page walk has no hugetlb support. */

-- 
2.56.1


