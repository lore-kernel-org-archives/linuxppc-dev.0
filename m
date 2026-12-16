Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97148606B93A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfewXwRp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqPxN1Cd7z30g6;
	Thu, 17 Dec 2026 07:03:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451416;
	cv=none; b=I1DBkdB7YUOws6M7kF2c2fyViM1zKn/Yq9eKqyg2jGtFeleUCjT8eiPrmV/o3i9PPHrydok8BiKtLL/GMBZfX1iHYJD5Pv0Cx89Nl9+/00RRSHi7MWeZR21YKsI06Af/0tc6zgioAPmoK9Q639LB4DQ4u+dJLoFg8wtQ9Ep/e2z+MT//ta7kLkLxSczNNN3rDvZV/WKHkS8bdAUPSDQsEXdPYwOmZwVmfBhilSkUJ3la4DSXfVBd4kP4rjvKzTihtWEddW6mJ9ZjsQvcKGpt7dVwxUYUtUkf9uCAdMgNRkarWWjkFNcP9qZOk0rhdkrLyEOIFYnYFEzTlER1tFlKAA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451416; c=relaxed/relaxed;
	bh=yoJ2VikKNbHfy2f4SjXpQqbeq76VbVKQtV4jDSzyHh4=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=KIgYd3MoIuGnlgU17t3Vj4IB7sDZ7oxUlQShwiLXA5SMOU/SxHuQLsPFQqAxrtfTbs4YRTblmMv04IVwhqyqK3adp8P0a9mZ+2x7FqQfhBGJzsGtUexCFh45+XRxVQO2+fV2PBu4VdeT3RkMvPIJAhejdAwrRukzYZ8/0Unwz1omeXDn/TqpeUJJ+Fbama16wqL+mbdf+pftO1urcatsnr0563BU8CEpfdNvO7PvhH5AB3w5Xl3pfZgaTePbbwMTQ6zB4010jUtK6FNGp94LlLK7Bj5FgiVHrf/nyb2RfiAlnsfN3kvNQEMENF2yWgxk7zrgmdYZ/+xhFgGzAigG/A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfewXwRp; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfewXwRp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqPxL0Yvsz30V4
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:03:33 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 603454228A;
	Wed, 16 Dec 2026 20:03:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9F801F01566;
	Wed, 16 Dec 2026 20:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451409;
	bh=yoJ2VikKNbHfy2f4SjXpQqbeq76VbVKQtV4jDSzyHh4=;
	h=From:Subject:Date:To:Cc;
	b=QfewXwRpVBFzlZXYD4VCmaexHzhGkA92mKd/gLrCk8oxFNgIN+b9wMZPLT6u8xWE0
	 TVRdn02thOvTcoB+lyDrxROqY9xOvkW/LTW9mUMqLdnWzB7J2L0RMFRU3Tebx2wBda
	 4t9HKmjUuk7ZfIfXPSEibXnAL1/3uLz1owzFPwlY0D8sgjc6bhK0YbMCoAW3Aylry3
	 4+YKhfAHRpyX9d8NSPRmtZtKI1eqAImIIR+C2mc0dHTjEiwTtJKVjXeYB5qtw+YY3P
	 sSNPbwTdkXW3BGMeUGfCnooHiumdKUkfrJvHe4b+I8JZI7D8HArBHeu9SEOTc1sXkM
	 CkEc9fF/zO16w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
Date: Wed, 16 Dec 2026 21:03:00 +0100
Message-Id: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQrCMBBF0V8Z3rqBJpRK8ysiJY0vOl20klEpl
 P67qMvLgbvDWJWGKDsq32q6LojiG0G+p+VGp1dEQWhD730YXNGNNua1cuxcyX46lSEw9QmN4FH
 5c0Q5X/5tr2lmfn4fOI4PyX5Yq3AAAAA=
X-Change-ID: 20261129-fixes_core_4-fc1b7f92ea6a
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4246; i=david@kernel.org;
 h=from:subject:message-id; bh=u2uyXAQpjS00h6/VOGf1RN95VdluB0dDWnwRALNd/Tw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3lUoiYk+W7+1Zf9WpdcSZuvqknYcvrwsJcFrb1qCe
 EUp75urHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzkmwPDP60TbPUs6itMxPcx
 eLCGS17zWBH/c9bNFwdFtv82O31rRRYjwxWDSpZLPukLnXN8lu15oioa1P/zyhZG1WK/mzFbzvh
 0MAEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

here is another set of fixes for core MM that I will pick up once
ready. Nothing really urgent, mostly just low-priority things we should
be fixing.

Primarily fixes for AI-reported issues, with some fixes found while
redoing some of them properly. I include 3 patches that I rather consider
improvements than real fixes.

There are some nasty migrate_device issues, but they either need OOT
drivers or are harder to trigger with selected devices:

- "mm/migrate_device: don't block on folio locks when splitting"
- "mm/migrate_device: split PMD migration entries of all processes"

And some nasty GUP corner cases:

- "mm/gup: don't follow special PMDs and PUDs"
- "mm/gup: fail memfd_pin_folios() if folios overlap"

I did a bunch of testing (selftests, some targeted reproducers/tests).
More testing is always appreciated.

I'm planning on picking most of the stable fixes for rc1, and leaving all
the other stuff for the next merge window.

But if review takes longer, rc2 is also still appropriate for most
stable fixes in here.

So no need to rush any of this before the break.

As always, review is highly appreciated :)

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Chris Mason (5):
      mm/zone_device: clear stale page flags on reuse
      mm/huge_memory: read i_size after unmap in file splits
      mm/memory_hotplug: abort offlining when the system goes down
      mm/memory: compute vmf.pmd after checking the PUD
      mm/mempolicy: make mmap_lock waits for write killable

David Hildenbrand (Arm) (23):
      mm/migrate_device: don't block on folio locks when splitting
      mm/migrate_device: split PMD migration entries of all processes
      mm/migrate_device: fix splitting the fault folio
      mm/migrate_device: reject unaligned ranges in migrate_vma_setup()
      mm/migrate_device: account KSM zero pages that get replaced
      mm/memremap: remove the KASAN shadow under the hotplug lock on errors
      mm/userfaultfd: don't move KSM zero pages with UFFDIO_MOVE
      mm/ksm: don't merge a migrated KSM folio into another KSM folio
      mm/gup: don't follow special PMDs and PUDs
      mm/gup: don't treat truncated folios as non-secretmem in GUP-fast
      mm/gup: fail memfd_pin_folios() if folios overlap
      mm/gup: stop populating on a fatal signal
      mm/khugepaged: don't collapse anonymous memory in a reaped mm
      mm/huge_memory: deposit page table before mapping the PMD in UFFDIO_MOVE
      mm/util: don't copy a third page of an unaligned folio in snapshot_page()
      mm/shmem: don't pin inodes in the huge shrinker without __GFP_FS
      mm/shmem: don't splice zeros for a hole filled by a racing write
      mm/shmem: don't read zeros for a hole filled by a racing write
      mm/memory: fix marker drops in unmap_mapping_folio()
      mm/highmem: don't truncate offsets in zero_user_segments()
      mm/pagewalk: only walk PTE tables we observed without a VMA
      mm/migrate: reject move_pages() of more than INT_MAX pages
      mm/backing-dev: remove debugfs files before shutting down wbs

 include/linux/highmem.h |  8 ++---
 include/linux/mm.h      | 16 +++++++---
 mm/backing-dev.c        |  4 ++-
 mm/gup.c                | 47 +++++++++++++++++++--------
 mm/highmem.c            |  8 ++---
 mm/huge_memory.c        | 42 ++++++++++++++----------
 mm/internal.h           |  2 ++
 mm/khugepaged.c         |  3 ++
 mm/ksm.c                | 15 +++------
 mm/memory.c             | 69 ++++++++++++++++++++++++++-------------
 mm/memory_hotplug.c     |  7 ++++
 mm/mempolicy.c          | 13 +++++---
 mm/memremap.c           | 24 ++++++++------
 mm/migrate.c            |  3 ++
 mm/migrate_device.c     | 85 +++++++++++++++++++++++++++++++++++--------------
 mm/pagewalk.c           | 12 +++++--
 mm/shmem.c              | 37 ++++++++++++++-------
 mm/truncate.c           |  2 +-
 mm/userfaultfd.c        |  5 +++
 mm/util.c               |  2 +-
 20 files changed, 273 insertions(+), 131 deletions(-)
---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261129-fixes_core_4-fc1b7f92ea6a

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


