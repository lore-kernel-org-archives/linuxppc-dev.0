Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC9A606A68D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROl+7mx6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ3b3q0Sz3fmK;
	Thu, 17 Dec 2026 07:08:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451739;
	cv=none; b=NRs3QI3n4oYKukHsHMCWWaPnGSHapRMcerT6SEHXPQuZxAkLL8KIYq3zKuKId74fo0BxjsNl7WUr5hp3GEGEchdd0aVQuIXTeYKS5TFh6dhlvzo9uvfpa5ClfWsPfqCA6wxdErGIjLNI4GKzUlr0EIRuR2OIdIq/3o+5SlzM0LnVBSReAjsHkWy9HQfEvdx3GTXI7XNrFbtlieR8w2RD5J8HrElmNZCRqWTmRBvNqWZpnzlCzhdqdoROfuu1sUmIIG/ehT4yNtQ1O+/kAutcyykgkxeB34FM24HfTmW/0tYGyQi9XdIHoZyA0nT45jYsDDA8H2GFgICVri8wuZAklw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451739; c=relaxed/relaxed;
	bh=bexcjSiZ40ygOmYyghStAPNJS/LN09WIC+9CznIL8XU=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=FiMB3wGJurjpd9N4XRWflN26E5t7Qs6mSu/YLlStkazNBuC/UJaZ2CO6ibM1M/voGVe/uXkrmGS3AbJNwnfEJdqHJZFw2s/VfLHhy4cNC1D95ZP+w3Cl7VqhWVoKYP00pEHFCVbCgl1832oED2TMugx3+ZgwmaDwu0h2pUDrFLDH9Mn/vYsWVqXpCCX9/Z2K6APIYwHLXB0qWARrV9gEAPp2L4YC4N4JGjc9KyhY6q8yVBD0NAye7TYOTCI+jaQOxLbxjNTNJi2K7xKJtubUs3N3z/ZEepy+S2WMcwqXMvfH/roFiBM2ttM/7Gmzf2j906G9xV2C2UBSVtilOzGoEg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROl+7mx6; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROl+7mx6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ3Z4rt1z3fmL
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:08:58 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A4EE243589;
	Wed, 16 Dec 2026 20:08:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395BE1F0156E;
	Wed, 16 Dec 2026 20:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451736;
	bh=bexcjSiZ40ygOmYyghStAPNJS/LN09WIC+9CznIL8XU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ROl+7mx6Vp3XBnwXp+6r659mrT/3pqpXU5CFu+647nrZ9Ck9ql5Fi+iC1+6wXXV1T
	 TES0X8DpVHDnXDqHJJCiodRrnD9N0zDhWFoCEoZnJI3VviZ1dZ/wbvQsRVYU+Sivk/
	 3eaANU9lpm2YzDrbxf01S7jf/C7rY97WZ/y6U04O4dQq5nXQeO8EcwIhlBetWvudMB
	 UWizZZ0QDduQSSoxqh2QhwHtXu0+MiVwypkceN+ITN/aQvu5PoSLKvC29h9CGFpzJX
	 /D5ue6cjAhpKXTXanKOvwXsq29rnsQmvlJmwgt0vJXLttMUnEkWJ4YoNBHMV91ozCm
	 vBfe4/Ng19Bxw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:22 +0100
Subject: [PATCH 22/28] mm/highmem: don't truncate offsets in
 zero_user_segments()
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
Message-Id: <20261216-fixes_core_4-v1-22-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3274; i=david@kernel.org;
 h=from:subject:message-id; bh=J244RavdkhqL/yJIF2fxqhGAfgPpqiUuVIUabt9MFdc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jVKXXl0bFFFi4zHtH8bdvbP3yZT8kXh9u/OJr/+D
 7s/Fazf3lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBESpoYGd7Nc1TfyCF1+UT3
 rQ57bY3VPBvXvPP8+DyodiFbWeoUpZ+MDJsfhlknsbN/tW5Sqrh6U0LmxU69hX5+n/yv3phTucl
 uHT8A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

folio_zero_segment(), folio_zero_segments() and folio_zero_range() take
size_t offsets into the folio, and hugetlbfs_zero_partial_page() uses
folio_zero_segment() to zero the partial huge page when punching a hole.

However, the folio helpers pass the offsets on to zero_user_segments(),
which takes unsigned offsets. Consequently, with 16 GiB hugetlb folios
(e.g., arm64 with 64K pages), offsets >= 4 GiB into the folio get
truncated, and the BUG_ON() only checks the truncated values.

When punching a hole, we can therefore zero data outside of the hole, and
leave the hole itself unzeroed. If the truncated end is not above the
truncated start, we don't zero anything.

Let's fix it by making zero_user_segments() take and internally use
size_t offsets, like its folio wrappers.

This has low urgency, as it requires 16 GiB huge pages. Still CC stable,
as we can corrupt data.

Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/highmem.h | 8 ++++----
 mm/highmem.c            | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index c3240f70471d5..2b5e155aa41da 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -361,12 +361,12 @@ static inline bool tag_clear_highpages(struct page *page, int numpages,
  * If we pass in a head page, we can zero up to the size of the compound page.
  */
 #ifdef CONFIG_HIGHMEM
-void zero_user_segments(struct page *page, unsigned start1, unsigned end1,
-		unsigned start2, unsigned end2);
+void zero_user_segments(struct page *page, size_t start1, size_t end1,
+		size_t start2, size_t end2);
 #else
 static inline void zero_user_segments(struct page *page,
-		unsigned start1, unsigned end1,
-		unsigned start2, unsigned end2)
+		size_t start1, size_t end1,
+		size_t start2, size_t end2)
 {
 	void *kaddr = kmap_local_page(page);
 	unsigned int i;
diff --git a/mm/highmem.c b/mm/highmem.c
index a33e411839517..8e2298421ac1a 100644
--- a/mm/highmem.c
+++ b/mm/highmem.c
@@ -401,8 +401,8 @@ void kunmap_high(const struct page *page)
 }
 EXPORT_SYMBOL(kunmap_high);
 
-void zero_user_segments(struct page *page, unsigned start1, unsigned end1,
-		unsigned start2, unsigned end2)
+void zero_user_segments(struct page *page, size_t start1, size_t end1,
+		size_t start2, size_t end2)
 {
 	unsigned int i;
 
@@ -420,7 +420,7 @@ void zero_user_segments(struct page *page, unsigned start1, unsigned end1,
 			start1 -= PAGE_SIZE;
 			end1 -= PAGE_SIZE;
 		} else {
-			unsigned this_end = min_t(unsigned, end1, PAGE_SIZE);
+			const size_t this_end = min_t(size_t, end1, PAGE_SIZE);
 
 			if (end1 > start1) {
 				kaddr = kmap_local_page(page + i);
@@ -434,7 +434,7 @@ void zero_user_segments(struct page *page, unsigned start1, unsigned end1,
 			start2 -= PAGE_SIZE;
 			end2 -= PAGE_SIZE;
 		} else {
-			unsigned this_end = min_t(unsigned, end2, PAGE_SIZE);
+			const size_t this_end = min_t(size_t, end2, PAGE_SIZE);
 
 			if (end2 > start2) {
 				if (!kaddr)

-- 
2.56.1


