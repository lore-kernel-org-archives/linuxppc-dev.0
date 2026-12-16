Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2B9606A69B
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V78zfWl1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ1q4Fxbz3fTH;
	Thu, 17 Dec 2026 07:07:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451647;
	cv=none; b=G1LJdfWQJGdzzIeWh4Qs32hA92B3TH+XNVC1+H/McZP3EXsD8LwLsBp9LGtg8B/Axy/1i407QgIwbxYa1Kx40aQEI+PLE4CZR4F+W01OgsS9OI4FmnehXrQrWuNmQM921sYZNmOl979VYtg0TV8d6NIlXGHg9KEMhPwmveuCyrYfhzQzlm2cnaAgHF9rlXbn52KXzC0RqtrwSkepnM/43czomLHRvOpUc2m/DL99WXXnLMBDRODv2CaRy9LXo/DLPgCoD1vFgTH/JGV3HYFaV/B+dKHEJaOSzST7TzV8Lvh76s/Kj1o/eD2iwLQaEGQpa4iRQSrMnQUro6yRIifzIg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451647; c=relaxed/relaxed;
	bh=6RJrg+Dwsa18md8lyanCsQiN8NYjzvS79Bmb5vndJEs=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=AnihfIX+AgorA06nEUVM/9jb9sA0rLFnbnbjfOikfHtGi8j33jCGemqbdgNDXNlC2lqKitYCVMhyIan2mAGhZw6fxTNq90YmW6v+RJQYstwtHmYyWTs/oxfTkB27MO0tN04sOcSNq60eOGDM4dXEuVit7gKagC0ybPeEtg7GgtldEYzg5Valwz2qk04GJusS2AIoAQtUJkqPLLql04eoR1G5lulQHtFfgUP6Ir8d+ZcNtq6DOMdwLEmVl9LUwZA1vKlP0+kZy34bCCJmfoOmjqeXMHd+oiTr2Lw0RZ6TZm8VGDiD7nro0hsHZKdsi8azILXyqp6nX+sDq6o+ZzTILQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V78zfWl1; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V78zfWl1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ1p5Nlhz3fTD
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:07:26 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B097840A07;
	Wed, 16 Dec 2026 20:07:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9604F1F00936;
	Wed, 16 Dec 2026 20:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451644;
	bh=6RJrg+Dwsa18md8lyanCsQiN8NYjzvS79Bmb5vndJEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V78zfWl1pmagAXBXCXpq7mhzkMKqXICKAnTm4zNjKfQBtq3QSUcpvanqaBXL1PHMF
	 d/hp1NcySU66g6ySIJKiFT6LMRhtoq+I6u2mGuOXcqIK93TBap+t1POaAqspbtA4MQ
	 h1YcaskQ3rz1q4juNqaB6wtNjZpdaLExKRO1B0SQl9PHN+jGxJCgwbPnIQgAxhcVex
	 +QI0pj7PDogEdEEycsfrxezo5ejSXHuqION54lNI//4N2GpryvXf3hCK1FZs+RfHiW
	 cwDXAj6lbJoS+sk6N+KAJZD8ExAd1zYj4i+WHpIs0x0APCm9RkUqwRqN5NC5TGHN/r
	 YF26S9UHd04Wg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:16 +0100
Subject: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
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
Message-Id: <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3393; i=david@kernel.org;
 h=from:subject:message-id; bh=lMLoWxb3mgq7r1ih9SqgOqYR0Zc49mcdOddB6kye6tM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUwcU+cdH5yjsrzLV2Tv4Yzd0kp7forv/ao2e+i8
 z62qnpSHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEykhIvhv5dDceziXTxnGYR2
 TxI9/Hbm8WMRxn5HahauUNJ88CFVrI2R4erFs0s+/HbglT9zK9LiyOudH9VS/nM5X2f/NKsoYlu
 LOjsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

When splitting a large file folio, __folio_freeze_split_file() drops the
new folios beyond EOF from the page cache. As i_size_read() cannot nest
inside the i_pages lock on 32-bit, it reads i_size early, before
unmapping the folio, relying on the folio lock to serialize against
truncation.

However, i_size can grow without the folio lock, and shmem maps large
folios across EOF. Consequently, a task can grow a shmem file through
ftruncate() and store beyond the old EOF through an existing mapping, or
through a GUP pin, while we are splitting the folio. We then drop the
written pages based on the stale i_size, losing data.

Let's fix it by reading i_size only after unmapping the folio and making
sure that nobody else holds a reference, so nobody can write to the folio
anymore. For that, we now freeze the folio before taking the i_pages lock,
like we already do for anon folios.

This has low urgency, as it is hard to trigger in practice. But do CC
stable as we can lose data.

Fixes: 006d3ff27e88 ("mm/huge_memory: fix lockdep complaint on 32-bit i_size_read()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify comments and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 38 +++++++++++++++++++++++---------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 49660d86b7df2..cd79003e8e7b8 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -4340,33 +4340,41 @@ static int __folio_freeze_split_file(struct folio *folio,
 	/* Currently device private folios can only back anonymous memory. */
 	VM_WARN_ON_ONCE_FOLIO(folio_is_device_private(folio), folio);
 
+	ret = unmap_folio(folio);
+	if (ret)
+		goto fail_mmap_unlock;
+
+	/*
+	 * Page cache lookups spin on a frozen folio, so we must not get
+	 * preempted while the folio is frozen. Disable IRQs, which the
+	 * i_pages lock below keeps disabled until we unfreeze the folio.
+	 */
+	local_irq_disable();
+
+	if (!folio_ref_freeze(folio, old_nr_pages + 1)) {
+		local_irq_enable();
+		ret = -EAGAIN;
+		goto fail_mmap_unlock;
+	}
+
 	/*
-	 * The loop below may need to trim off pages beyond
-	 * EOF: but on 32-bit, i_size_read() takes an irq-unsafe
-	 * seqlock, which cannot be nested inside the page tree lock.
-	 * So note end now: i_size itself may be changed at any moment,
-	 * but folio lock is good enough to serialize the trimming.
+	 * Read i_size only once nobody can write to the folio anymore, as
+	 * i_size can grow without the folio lock (e.g., shmem). On 32-bit,
+	 * i_size_read() cannot nest inside the i_pages lock, so read it
+	 * before taking the i_pages lock.
 	 */
 	end = DIV_ROUND_UP(i_size_read(mapping->host), PAGE_SIZE);
 	if (shmem_mapping(mapping))
 		end = shmem_fallocend(mapping->host, end);
 
-	ret = unmap_folio(folio);
-	if (ret)
-		goto fail_mmap_unlock;
-
-	xas_lock_irq(&xas);
+	xas_lock(&xas);
 
 	/*
 	 * Check if the folio is present in page cache.
 	 * We assume all tail are present too, if folio is there.
 	 */
 	if (xas_load(&xas) != folio) {
-		ret = -EAGAIN;
-		goto fail;
-	}
-
-	if (!folio_ref_freeze(folio, old_nr_pages + 1)) {
+		folio_ref_unfreeze(folio, old_nr_pages + 1);
 		ret = -EAGAIN;
 		goto fail;
 	}

-- 
2.56.1


