Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7012D606A697
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbwV7mDj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ5R1G48z3fps;
	Thu, 17 Dec 2026 07:10:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451835;
	cv=none; b=TPbczvzt3gtOH0BXbIi6XimClwuPvy5ARKTAnPGQgr+b7Cyi8sl7XuFxs72IB1+8fcPEGIVnAEBrT7UIdkGIjtoQbFwPwY0WLkxPDMa07C9T1d31SCNQQyrKm08E55wxyLhahdPn5ROlSMf6E0jYfMCaqp+h08gHavVxsqUt3Oo9lH/ztO9s5WFpauR/p6gIIzynK+jBXNGKxT7YidZDio75LfQgGzOlAQYbYLHBHeYnQGAgmWbx9ZvLhj1WoeHT4IQyu5Jk1jUdrNjmzlNN7sGeBm0074K8sRSWS2Csw9mO+RoQL0/up+ww1RMsOu98Y7oErAvRkzKSzjf83Y//yw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451835; c=relaxed/relaxed;
	bh=mSaES+05V4uDuj4GMdJlXEPiLKJ6Ok8FviwxQ/g5vNI=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=KAwcxOt+66hHq1fW8fzwv7HmIqcaJZ/AJOWZ2iMBWC9cgM2PIQJOec9WK+7NEOcgZFPPHcwwvkdOBELJuAqf1ULGwwnoGgqB10jHa0UIp9DZkCEvxxuunK/0bHQBqO5v3uYOhmWQARNWR+WvHDvdT1ri9pXD7po4ywAXA0AVMFBXiHnAoPV2x1/VyTk72zQo8jZHAYMFJQRvOuekmxorSuXRd2xiOQw6kfuljRggEE1IOV6HXmo+150KcvLJWExf0XOPglXhPYReTjDyLaR+qZZlgPfTAnlWtx0YMr0ZKpVAw5gwL2jWTw3p5Axmojz68KASbvK+a+vUcSGfY6bEIA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbwV7mDj; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbwV7mDj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ5Q2np5z3fpr
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:10:34 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 78FC261F6C;
	Wed, 16 Dec 2026 20:10:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FF71F00936;
	Wed, 16 Dec 2026 20:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451832;
	bh=mSaES+05V4uDuj4GMdJlXEPiLKJ6Ok8FviwxQ/g5vNI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FbwV7mDjV7JTuVw60jz1G/N58uPQTNG/Kd4RfIDhd+AEiPpq13gtREy+aYKOF/6eU
	 UC9/4fJ4SJUcyZTrwAktG25Zt4U132jGKgajOwsa1Za5Ae2UOJiR+KRK397NtJIpuI
	 uboF/RntH9XYaxSOXAT24k7hsUMCgINQW4npcVY+ddwGWaR6kSvWFTL52kXhdgJJk0
	 3YfDZeqtN1WRdJJFMhUi5WvyGcawIJXOnXzaGgzn8na8Ha8eo4S3s5rEdm8gnuKeI4
	 YdTclIK2d7YDWr0GBukFQKnM5kmnrMgVq0gBMksZDXMjU36cr/txvIotpP9LJ3CT/n
	 BedqV6ooyvpPg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:28 +0100
Subject: [PATCH 28/28] mm/backing-dev: remove debugfs files before shutting
 down wbs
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
Message-Id: <20261216-fixes_core_4-v1-28-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1678; i=david@kernel.org;
 h=from:subject:message-id; bh=3WIkgxBbEwUjMHzn4ylnjrD65BfcEgbnon35DAZN894=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jW5xRSJ1rWm1L6rV5ctFtt7OSHVXOmMypxzGcmXz
 +nPNZ/eUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwES41zAyrGD72Vd9pOLsgsks
 exi9jJY8/N4bfajg6WHeLyvfXvsuzc/IMDu+i5Up1qB358d+84sbfcLvGubp1mz4lf/njRzX8Zu
 H+AE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cgwb_debug_stats_show() drops the RCU read lock while iterating
bdi->wb_list, relying on a reference to keep the current wb on the list.

However, cgwb_bdi_unregister() removes all wbs from the list before
bdi_unregister() removes the debugfs files. Consequently, the next wb can
get freed while the reader dropped the RCU read lock, and the reader
continues with that freed wb: it modifies its reference count and reads
its stats, which can corrupt memory or crash.

Let's fix it by removing the debugfs files first, which waits for running
readers and blocks new ones.

This has low urgency, as it requires root reading the debugfs wb_stats
file with cgroup writeback while the bdi gets unregistered. Still CC
stable, as it is a use-after-free.

Fixes: 4b5bbc39d7a6 ("writeback: support retrieving per group debug writeback stats of bdi")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/backing-dev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b200..1a9c9b815fdc9 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -1159,11 +1159,13 @@ void bdi_unregister(struct backing_dev_info *bdi)
 {
 	/* make sure nobody finds us on the bdi_list anymore */
 	bdi_remove_from_list(bdi);
+	/* debugfs readers expect all wbs to stay on the wb_list */
+	if (bdi->dev)
+		bdi_debug_unregister(bdi);
 	wb_shutdown(&bdi->wb);
 	cgwb_bdi_unregister(bdi);
 
 	if (bdi->dev) {
-		bdi_debug_unregister(bdi);
 		device_unregister(bdi->dev);
 		bdi->dev = NULL;
 	}

-- 
2.56.1


