Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE542606A32E
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW12GtwD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqPzV4Xblz3fMw;
	Thu, 17 Dec 2026 07:05:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451526;
	cv=none; b=mVKJkO+j57v/EVJwaAAdzrQT6DqcN546DDmza9bgYKd9RyJAKUXf6An+FlZheNO7ucAmxBadc0f+kBYppNatk8tmIJgHveYtIpnjPcbmZ8YtsVjq/3H9yowJNpRYV+wd2ATNIU5c2Uj6Scw7iJepuUhBVdGfiZP8eLeJf/m4YFW0cWhdr+IhKv8+S6rFf/puGh7xbcQeerJYxL7HI/ZsXMezuRb64JVZL+IAXuSFy88EafO0+jUSG5vv7lo2K0BAjimBdCsCXf+eGixBjZ7+rTYj7d88it2rJVe2UuS9xvBq5Y12ggOwxW85A9JT7iDVM6tJGO34058X9EoCSKWFCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451526; c=relaxed/relaxed;
	bh=rEkhJLHRjm/peNaQPA6kENCPd78CVCV1pSboTWnijao=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=oG2X29QRIRqnXXUf5S/HG5TdAGlCqyFowWmJwKlwLDKTRbyEaPcprieoUb/Mh7f4n30wrgUowJme0RqRFptDP7SXuINcvl6Rh0SzRxQx8V3rj4KgjADPixogEBtT86BXnWjEohSZUrAJtMHBtX0XpR8bFkA7zpAjPECShMexoM94pkb1jUEdJK1Pev2xGGpxVCt+FrmrozxJnQ9nUOB6IDxpEE5Q9fLQwADJOY4S90U1oGuBvKlEmr3t+cUY3DxeTqWoKb0D+r38lS5Rsp0BCndGINtQr3Zh78nATwfl0WsWLT/HpqhMYp+tyr5k9RUFUIbVVcACXrJpfIhgPvWr5Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW12GtwD; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW12GtwD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqPzT5XHlz3fMn
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:05:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D9888620AA;
	Wed, 16 Dec 2026 20:05:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 584031F00936;
	Wed, 16 Dec 2026 20:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451523;
	bh=rEkhJLHRjm/peNaQPA6kENCPd78CVCV1pSboTWnijao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cW12GtwDawUKvjwoW9CeUWqPnzd5rf46Ca7mk0EPjPoYCnB7qZuQwsLBDuSftAbUs
	 1uCrgLcXVvEC4GMmwzvds17dBdNBdaZqElwPdjIGZv5vc0b2yywyGZ/mBz/2BVLfij
	 mwf2drIowyRNUHHITu8nm+rvXQ2t2eIWzyJvtBOAe0qBmZGt/rmxbICx220mjw9X2B
	 6T070Chnz7ecZ9JnmjCqibyc6YDpQRIueNfpQwqi+A1SlgliiotQn0swCekTB2hv0Y
	 trC4FnnwhCRBf/XgTyMkS4cN2WS19rONtCt5HWWqvd1VoFKJEHrcd7IT0qGqAmgvJO
	 QGACSW+pcl/Iw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:08 +0100
Subject: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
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
Message-Id: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1312; i=david@kernel.org;
 h=from:subject:message-id; bh=whWbEvDdEXlzspfbOdlTXYdZZJas8aEQ3W2OQskx5ZM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tVz7Hvewhom3F5SN/P87NYs9/IJvwqvBedmZl8MC
 hb+0G/dUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwETiPzAyfPuWY2KX6CGzrkRd
 8qv4+sn/nPee+b/ipej9DqaWXz9KlBn+aT1Yvzs52P35nOkCpwR+/LQumSL2qPGSzoxfu/2Nbbm
 WsAAA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

move_zeropage_pte() installs a new zero page PTE at the destination. If
KSM placed that zero page, we lose the KSM marker (dirty bit), so the KSM
zero page counters never get decremented.

UFFDIO_MOVE refuses to move KSM folios. Let's fix it by refusing to
move KSM-placed zero pages as well.

This has very low urgency, as only statistics are affected. No need to
CC stable.

Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/userfaultfd.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 4bcf18a2188b5..8f95f866311b1 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -19,6 +19,7 @@
 #include <linux/userfaultfd_k.h>
 #include <linux/mmu_notifier.h>
 #include <linux/hugetlb.h>
+#include <linux/ksm.h>
 #include <linux/list.h>
 #include <linux/sched/mm.h>
 #include <linux/mm_inline.h>
@@ -1455,6 +1456,10 @@ static int move_zeropage_pte(struct mm_struct *mm,
 		double_pt_unlock(dst_ptl, src_ptl);
 		return -EFAULT;
 	}
+	if (is_ksm_zero_pte(orig_src_pte)) {
+		double_pt_unlock(dst_ptl, src_ptl);
+		return -EBUSY;
+	}
 
 	zero_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
 					 dst_vma->vm_page_prot));

-- 
2.56.1


