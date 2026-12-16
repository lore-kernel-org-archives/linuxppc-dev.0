Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A695E606A692
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkO3oHq+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ1X1TYMz3fSp;
	Thu, 17 Dec 2026 07:07:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451632;
	cv=none; b=EBr7YVWF5uVdJewA6VAR5nR+GCFDF3kFguw86Q+H90/5pc6YNMxReTq/rE4lP++ht4Hg40+mcStQLZoje/2AGQLBViaA7Bm8oPopVNLVWMrsR/vp3pBk3TGSFvmRdnDCMXFNf9zlWharlKSejjGeGXpc89VVfg5RJUsVLnmWiDRBwRUWv0mRmzdGtklU80otcCbFTOQPLgQgbbToddiSs8ebpTDSM8tAincDwW3YXRp4eX6KNUDZ1U6uDkfQQhgfKqHUfgJYpjozGGN6XAZxNOUd1Znzfqrf5oIviYMdj8JC66NoBPHVcx2nf487WqGscNxvedHq/Yqtr3DnsGXPAw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451632; c=relaxed/relaxed;
	bh=zV6tUj1i0pN6t688UdlyuKs4yaz7xQJ9VQVTltKnoGo=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=ObEno/weFgzfYASaKCveBA+jM1hiZxl4jY0FFqvWyDBbG6Vw/kG+OlpdBHNZNsuOmXq2VwhxvfZtlzBWE/s4yuH8xYRt9uzN5iPVTQu5/cxv7L56g8SEv5XprHxeOXR83N/+FXJZHSh8UaXNUt1OFaroqWAzKuzYuegqx1ZwJ3V4/eXecYVp7y8Zu4hvI9ylpWOshZ5gnLlWuF+boiYpd1iTsaWObbQr1FscOUdhKo4Ft+HEUT2dwJVHbOnchJ6X5SQCqMnzviApnA1a3ld4g1qYOMSDZBk0VZ68CvfhEUXSBBdp2ndk1MZpq4ixkYxyAcEf6t5dahBumFZ9r8t5zA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkO3oHq+; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkO3oHq+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ1W2fLyz3fSn
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:07:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6550B601C6;
	Wed, 16 Dec 2026 20:07:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84E871F01576;
	Wed, 16 Dec 2026 20:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451629;
	bh=zV6tUj1i0pN6t688UdlyuKs4yaz7xQJ9VQVTltKnoGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EkO3oHq+HAo9joCZuQKidFqYxS0imLTJXkjktFYEmf1XMuWhfWZKRmig/CLGWTW/i
	 MINbzj8q7uYtoCsswIiDREgLufyb43qpTNRoF+4CSh1GnJ78gzCRBat36K2ROt2s2T
	 P0EcVp3T5nsmT7X0GZ6rrRaYc26/3LhjdIhR7KPCIhDi4Dv0X7GV3tfxEFNJVifiYM
	 r9stZdrc7WhTtZgxz/hDaVqGIox1QbpgzrFsGomThJWpcsA54cV0Um+JB1tdIUod2o
	 SL2P0J2FqEVapsJMYNn1UyunV41MLobnu+aKpXlxBNNDFNkpVzh/Wr44QKYma67y5D
	 vx1+QNDjBw+/Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:15 +0100
Subject: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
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
Message-Id: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1639; i=david@kernel.org;
 h=from:subject:message-id; bh=MffHPtN2h8jH2+Rr8uyP0yYF7MjxrfKcCsIm3Pb2F0k=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUonVSawXfJ7eGPQ3tFlFmuTWrY7lV2uHSrhlOqf
 VTpjaVVHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzkpynD/+qP7Vv6PeeFZjod
 kLZqC9JesLjga7fwxCVzq+NvSApIKjEytGy1KfP8ZZykx2V7aqFrpurDL7x34kVSA8Wjlz9Tnru
 aBQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When mapping a THP through a PMD, we must deposit the page table before
setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
handler relies on that, as it will use the deposited page table once it
walks the PMD. Note that ppc64 has proper memory barriers in place to
make this work correctly.

However, move_pages_huge_pmd() sets the destination PMD before
depositing the page table. Consequently, a concurrent hash fault can
dereference a NULL page table. An unprivileged user can trigger this
through UFFDIO_MOVE.

Let's fix it by depositing the page table before setting the destination
PMD, like move_huge_pmd() does.

This has medium urgency: it can crash the kernel, but only on ppc64 with
the hash MMU and 64K pages.

Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5cc21030aa6c1..49660d86b7df2 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3076,10 +3076,10 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		_dst_pmd = pmd_mkuffd(_dst_pmd);
 	}
 
-	set_pmd_at(mm, dst_addr, dst_pmd, _dst_pmd);
-
 	src_pgtable = pgtable_trans_huge_withdraw(mm, src_pmd);
 	pgtable_trans_huge_deposit(mm, dst_pmd, src_pgtable);
+
+	set_pmd_at(mm, dst_addr, dst_pmd, _dst_pmd);
 unlock_ptls:
 	double_pt_unlock(src_ptl, dst_ptl);
 	/* unblock rmap walks */

-- 
2.56.1


