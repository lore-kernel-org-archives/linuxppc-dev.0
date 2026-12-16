Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DE7606A6B3
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb7/6bM+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ0x5cB8z3fS2;
	Thu, 17 Dec 2026 07:06:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451601;
	cv=none; b=hJrJqlb6cIvf5FW6rnmA0nwQ8rJ68akaCk8N9U52L6kxb3S77fPHzfZuU3aQWn0XYkTVVSAvP5BdG2AWV1teEayEIhGvLvH5Y5ASAQZXOSYIkTk5B1/fj5c3hvPhAxNWtGZx1KZ+dWhQs1DHr3XtEqhEyp737QRDAQjBVt361+conJAZoKfqIw9xEj2wlYO1hq0ZkMmg4biKnBTeU++bc9ZWp5WfJEPDExDevP00IhtxgA5C4V6eXx90aUr+IdILHubjv7Hd+WBTOjRbqPnK3uQpDOBsFwJEHk0qlGFC4lnXrm+l0TwXfh7fmXB1ZqP9KzrjttUoEM03ZHWqtBtI1A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451601; c=relaxed/relaxed;
	bh=ct+Vnd27pYW0Nf9edfitfy7Fbu6MiCtLRtTdu4mJf5c=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=N2lgCKUiYTZPbosGGU5D0tpb7m0rBcvs2UFiB76XuuFprJ/pFvA839JU80pehm98iXLNdM9fjvhMGm8uZGlVRbxRequlgco4DYziXF6oCU6GUjKu019+5NuClfGyXkDErvYulPwoQjPRuLUNSVkaKdadDR96tlSbvsKKb4ifEk4kBPSQINO9Ap356SN3ZAgRkVvt2CYaF9mBMW+nO5ZnTncVDlpF1rUYxWaIMaAOO6X+yxRMI0FT6vVrnSIx9iQ7WBnaKanvKY/l45jiRDn/qfdrszL0++l7dU0jmuMi1oTlib9Xux8YNCE8HIFWHbBxsKV7zGK9D9osML21OMJ5Eg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb7/6bM+; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb7/6bM+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ0x05S5z3fRq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:06:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66864467A0;
	Wed, 16 Dec 2026 20:06:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE0D1F0157E;
	Wed, 16 Dec 2026 20:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451599;
	bh=ct+Vnd27pYW0Nf9edfitfy7Fbu6MiCtLRtTdu4mJf5c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xb7/6bM+kTtjM3IyaS3vflUk+qK/pVu//9FETn2MVxFZDsRnR+6c3RbkPqpUVvpLf
	 FYjl1hybR5fvVoeYOfGQ3KE10405+uZYsJ8R29wYHwoJAA/e9QHhguUPmJa1uYHz6t
	 daVXd3cyA/RhZW3/kQUGajrnTzUpa8BGZ6g3Et1OrkFmAD+GSNplYjzJ2bF7JojmbB
	 JrgJj+P0irzWEoEJLkbik1uszeCsf5Thk29S2MXNq5CmVJr0CNWnnop3xnN08ofAPW
	 HMFKvNTaKjF8cDIoecmSARCC9EifwTjyoooM0JpBgY+JVzcj88bO8uaxK2cUGUYuHT
	 tIKaqIDjRUxiQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:13 +0100
Subject: [PATCH 13/28] mm/gup: stop populating on a fatal signal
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
Message-Id: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=964; i=david@kernel.org;
 h=from:subject:message-id; bh=JOetry98sMgA7uiVV7W0QV+N6hmPkzgpz9wzht1mo8I=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jVYFytsNeHVnBt7zrbf5lli2LEV/w0LIzeYfIh3f
 H3f/U1+RykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpADf5EyPD/h8rRLS8vFLCgnu+
 1FziiO7Jfy77NPjo92kyZcnPIm9sYmR4PWV/6x7btiluU2P9hU58Xiw2n+FS0GfJlal8WYcDxZI
 5AQ==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__mm_populate() ignores errors when populating if ignore_errors is set, and
simply continues processing the next VMA.

That includes -EINTR, which is returned on fatal signals. Consequently, a
killed task continues with all remaining VMAs, getting -EINTR for each of
them.

Let's just stop on -EINTR even when ignoring errors.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/gup.c b/mm/gup.c
index c7fa85a4e71df..39eb0eb01b67e 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2069,7 +2069,7 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 		 */
 		ret = populate_vma_page_range(vma, nstart, nend, &locked);
 		if (ret < 0) {
-			if (ignore_errors) {
+			if (ignore_errors && ret != -EINTR) {
 				ret = 0;
 				continue;	/* continue at next VMA */
 			}

-- 
2.56.1


