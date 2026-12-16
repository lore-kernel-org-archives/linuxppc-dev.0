Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A2F606A334
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALtIXTb7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ550Wzzz3fpT;
	Thu, 17 Dec 2026 07:10:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451817;
	cv=none; b=DFvYzMctUKRn3knf0NTPr9RmDP/29w3EnrkSRXbK9CRZaQCgqKLktnQ4FJ+qX2qnVH6aP6TdQFOc0t7QY8/Whm63+7UxwV4hVDxE73OOJD5YQY9AYGqPgcbKAyFgZM5/E3lAuU3l1dDPe+F9dpayjHhx8H8LtjMsKZXRrVOUOUAjfqo0v1Z2k+iRqmc+YowrhfdBz42aQBOYaaAKTkMarBwq20iTq8HWL2leY55TKsGEPC08e//uN2ZyQ82M6UBhLVKgB0PXY3yT+vZlNnWB5dEpANWgsL5rv76WMoJoUjOviINxwg0p3rK+ym1n2HCMIxGh4jhdCxXVstSSZ7mIDA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451817; c=relaxed/relaxed;
	bh=pnQIgzijB13IuQoY8wbcsgqRQ1NHz1PR3lNd7uDfTZ4=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=g1p/FP75pLdCHdaD44J1gVaY38A60qm+tSCjcFmBqJXnh7lY0nzp+jRuUCaLJu88o4Wvcb32XRqVZEcQYttWwQobdTYee1Qzop3qPYxnGejx2UUgZ1gQ3vGN2+jRllxjByTlo6rk7aLrEjA7pUvSftwDLg2YRIyvHeYwwP1fXdg9nyCAfNnJdoM9LEilnRz0bJpMk/LGgcBysEfWphKHHyaZVxq7QAgnHncC+O1W95Ki1VRRXFFCIhyVjqmVUe9MkvmnfpLbYTRLz3oMSs0dsH1m5rQ8p67yb9S/9wuxpZ2wcKB4rIf1PuzhCVW3GdvqRSqp3DqLqHtsrpPjL/+ZjQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALtIXTb7; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALtIXTb7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ541kljz3fpS
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:10:16 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 57F7D61F6C;
	Wed, 16 Dec 2026 20:10:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C251F01567;
	Wed, 16 Dec 2026 20:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451814;
	bh=pnQIgzijB13IuQoY8wbcsgqRQ1NHz1PR3lNd7uDfTZ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ALtIXTb7CBVIjru8yOBd1A9J9gWfAZb+F8EG//qM7SX+h1G/NQmiHPFTHSHlOs3My
	 BgaqSLUeCVAtu7s/+5cw9hQ5UCJ/9HaBIwxzwslGdlA/c5asrBTfYHWx6lj1CmyFN+
	 hljoEiRxhtA6RNx+kgiZpodv6zEybnqyfpzHpcvpIhggv0xWFZZwzXwzKAhsOiof48
	 CU8BWe1dkQ4H5swIgqpb+qbMI5u0EorSdCrYiJqsToKRcsTGdnKSVRhfoVTrt8f8bM
	 /ABkmX5h/dWCJLHWSafMoebAREuCOJ8v7sYpSdg2EHZjg4VzeWpSABmyKqHytAHNAD
	 ecoO3nQSHfUbw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:27 +0100
Subject: [PATCH 27/28] mm/migrate: reject move_pages() of more than INT_MAX
 pages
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
Message-Id: <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1233; i=david@kernel.org;
 h=from:subject:message-id; bh=TDuwN7RH+3JMIGzSLzzuHn9x77Ng7G0G82Udx5JTAf0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jVtbY5atnyv6IxjhWsvsaV/Ng1ZpuTwq2dlyDJxJ
 YMrjNaeHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEykfz7D/3DW1oqkhQa65j8q
 PBquLTa8u1A66xQXa4qz51nzcgubbYwMF6/pna60bXhyo+rW4gyBiVWhxprvdRYHfTj3+O+puV8
 f8wMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

move_pages(2) accepts nr_pages as unsigned long, but do_pages_move() uses
int for the page indices and for the number of non-migrated pages.

However, we never check nr_pages. Consequently, with nr_pages > INT_MAX,
move_pages(2) can return bogus values without updating the status array.

As we only access user memory through get_user() and put_user(), this
only causes trouble for the caller.

Let's fix it by failing with -E2BIG for nr_pages > INT_MAX when moving
pages, as documented in the man page.

This has low urgency, as it requires an absurd nr_pages. No need to CC
stable.

Fixes: a49bd4d71637 ("mm, numa: rework do_pages_move")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/migrate.c b/mm/migrate.c
index 05372c7ced352..0c6dd7ddad721 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2729,6 +2729,9 @@ static int kernel_move_pages(pid_t pid, unsigned long nr_pages,
 	if ((flags & MPOL_MF_MOVE_ALL) && !capable(CAP_SYS_NICE))
 		return -EPERM;
 
+	if (nodes && nr_pages > INT_MAX)
+		return -E2BIG;
+
 	mm = find_mm_struct(pid, &task_nodes);
 	if (IS_ERR(mm))
 		return PTR_ERR(mm);

-- 
2.56.1


