Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626D7606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 07:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XOWN2eA9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqhbs0tW0z30DK;
	Thu, 17 Dec 2026 18:04:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797491065;
	cv=none; b=VakEZ7Quc+QbvxFXXYNh7YaEGnOQqKrAnbV2ScNbuEd+VrahV3Lvcdk2/r4+QnVPKVMr96qZYreCpZ2/CWo/X5IzxfqKo1GVCEAKdRzI1hB0Hwj6huCogNN30kiuiCsgURKxbuPFYDM6XPWps3YdA/ydYG76ulA0tLAldRjWSwGyM8Y2GCoGL94inC5LmIsk0Vb7bWqW4aeJF2kDk/Mn2gErBOETLhH8yh9geUTMQycewHPG3mrGMJADaJu3ew+7FVw66dPoQ/8vC1DFQy7O0TwLLBiGj3divm0uNGd5DCt7p/+nZhp8VileRK1AAv0klFiyPYH4ygxKdlq6SV4hYw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797491065; c=relaxed/relaxed;
	bh=6CIgk9pq9e/eaXRUWbouP0h0IPxTBZQ2ZYcH+G73xkI=;
	h=Date:From:To:Cc:Subject:Message-Id:In-Reply-To:References:
	 Mime-Version:Content-Type; b=aMCbCRXnT+b5LzKgCktaJRnI8CbUrXO8TV8QWteZrpvIbMMOZZGfiTJtvVpaJe9B5wuCGKrPX0suf82hHOM6zCjOfWMWjhl3kbNi8b+0FAhSNLLDMHi+BonNuWs7wgj2U3p3+bz0t5+kiDqh5Ofr4AdVttTKpTTGV2J8OkfmjHK0Vd1xvzOJWtw2CCJastJYPTDx0wVOaAwx8ySvrWtWCuxwrDx2bjkqdEg6K9hF0oO5DZ3A8Uc2zmTHn6cR18gjaFSbs88zStwR2BjE5g0m7Ug5NPxIFW9tr9TxxzsKmlOH2kyn6ecrUs7hj9odp4tJAVl7HmYY9FaleQg3b8EBJQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org; dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XOWN2eA9; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linux-foundation.org
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XOWN2eA9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux-foundation.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqhbq3BhNz2yDD
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 18:04:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E5BC645E0C;
	Thu, 17 Dec 2026 07:04:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E86731F00936;
	Thu, 17 Dec 2026 07:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797491060;
	bh=6CIgk9pq9e/eaXRUWbouP0h0IPxTBZQ2ZYcH+G73xkI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XOWN2eA9AaF/2FcCp9rOL+VmmbZCOCFI3aeEUYC2Jr8zJqDvubnNyYSYB7tKt1ioF
	 BWFSfaJAD79y7wP8pXgyAEX2xVUKGWIPvr5yRR/zmZQEmVYgrLfdXcp7pp8MUKZtIe
	 Q2ffIqiYsRj0vJrAaf62itscFUHu7znDD0n5GN9E=
Date: Wed, 16 Dec 2026 23:04:18 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, Joshua
 Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, Gregory
 Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, Xiaokai Ran
 <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, Dan Williams
 <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport
 <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Suren Baghdasaryan
 <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, Hugh
 Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard
 <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, Wei
 Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, Michael
 Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>,
 Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, Baolin
 Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett"
 <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, Ryan Roberts
 <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song
 <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Anshuman Khandual
 <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, Michal
 Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, David Howells
 <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan
 Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, Dave Jiang
 <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, Rakie Kim
 <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, David Rientjes
 <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Kemeng
 Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko
 <sashiko-bot@kernel.org>, stable@vger.kernel.org, Chris Mason
 <mason@kernel.org>
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
Message-Id: <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 21:03:00 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> here is another set of fixes for core MM that I will pick up once
> ready. Nothing really urgent, mostly just low-priority things we should
> be fixing.
> 
> Primarily fixes for AI-reported issues, with some fixes found while
> redoing some of them properly. I include 3 patches that I rather consider
> improvements than real fixes.
> 
> There are some nasty migrate_device issues, but they either need OOT
> drivers or are harder to trigger with selected devices:
> 
> - "mm/migrate_device: don't block on folio locks when splitting"
> - "mm/migrate_device: split PMD migration entries of all processes"
> 
> And some nasty GUP corner cases:
> 
> - "mm/gup: don't follow special PMDs and PUDs"
> - "mm/gup: fail memfd_pin_folios() if folios overlap"
> 
> I did a bunch of testing (selftests, some targeted reproducers/tests).
> More testing is always appreciated.

I fed the whole series to testbot.  Seven hours, oh my tokens.

Rock solid.  22 of 28 bugs were reproduced and confirmed fixed.  No
functional regressions detected, no performance regressions measured. 
And it was just brutal - check the first couple of paras of the below
report.  Please add

	Tested-by: Andrew Morton <akpm@linux-foundation.org>
	  Link: <this email>

to all 28.

As usual it found a bunch of unrelated, pre-existing bugs along the
way:

- mm/kasan/init.c: zero_p4d_populate(), zero_pud_populate() and
  kasan_populate_early_shadow() drop -ENOMEM from the level below, so
  kasan_add_zero_shadow() returns 0 and memremap_pages() proceeds with
  no shadow for part of the range.
- debugfs split_huge_pages with new_order=1 on anon THP hits
  VM_WARN_ONCE "Tried to split an unsplittable folio".
- lib/test_hmm.c: two lockdep splats, from memremap_pages() called
  under mmap_lock and devmem_lock in dmirror_allocate_chunk().
- KSM, max_page_sharing=2: a migrated two-mapping KSM folio ended up
  with three mappings.

I'll prepare, review and test patches for these, toss them onto my
bewilderingly large pile of drive-by bugfixes.



Six x86_64 kernels were built (KASAN, lockdep and CONFIG_DEBUG_VM; the
same plus race-widening instrumentation; and a non-debug performance
build), plus a pair of powerpc64le hash-MMU kernels for the one patch
whose bug only shows there.  Tests ran in 64-CPU, 32G guests with
slab_debug.  Each patch's claimed failure was attacked on the unpatched
kernel and checked again with the series.  That took 21 targeted
reproducers and 15 race tests in which the race window was widened by
delays scoped to the test's own tasks, with counters proving that both
sides met.  Nine uninstrumented race runs followed as controls.  Every
KASAN route got a fresh boot.  The guests were set up to reach each
changed path: device-private memory through test_hmm, an emulated
NVDIMM placed high in the physical address space with 1G-aligned
devdax, ACPI DIMM hot-add and eject, iommufd, udmabuf, memfd_secret,
AF_PACKET rings, KSM, UFFDIO_MOVE and uffd-wp markers, 1G hugetlb, swap
on a loop device over tmpfs under memcg pressure, and the kernel page
table dump.

With the series applied, 28 adversarial tests tried to break each fix:
opposing race orders, partial progress, teardown and bounds.  Thirteen
fault-injection runs used failslab, fail_page_alloc and staged one-shot
fault points to fail the added and changed error paths at their real
boundaries.  Each run checked the caller's recovery, not only that the
fault fired.  The mm selftests (run_vmtests.sh, including hmm-tests,
ksm, userfaultfd, hugetlb and THP) ran with and without the series. 
Thirteen performance suites (25 measurements) ran on CPU-pinned guests
with the host idle: GUP-fast and pin-fast, slow GUP of THP and 1G
devdax, blkdiscard and O_DIRECT over mapped pages, HVO, ptdump, device
migration, shmem read and splice, file THP split with reader latency,
anon fault rate, MADV_COLLAPSE, udmabuf, kpageflags, move_pages and
populate.  Each was measured over at least two boots per kernel and
five trials per boot.

Result: no defect found in any of the 28 patches.

Claimed failures reproduced without the series and gone with it:
  [1/28]  ioctl blocked 1.8-11.9 s on a folio lock; 0.4 ms with it
  [2/28]  kernel BUG in remove_migration_pte() after fork
  [3/28]  fault folio split (instrumented); uninstrumented not seen
  [4/28]  unaligned range accepted; -EINVAL with it
  [5/28]  ksm_zero_pages leaked 1024
  [6/28]  stale page flags on device page reuse
  [7/28]  KASAN use-after-free in walk_pgd_range(), then a GPF
  [8/28]  UFFDIO_MOVE moved a KSM zero page; -EBUSY with it
  [9/28]  migrated KSM folio merged into another
  [10/28] GUP followed a special PMD/PUD, refcounts corrupted
  [11/28] vmsplice of memfd_secret pages: 5073 of 14553 succeeded;
          all rejected with it (the oops itself was not reproduced)
  [13/28] populate kept going after SIGKILL: 50005 -EINTR vs 1
  [14/28] khugepaged collapsed memory in a reaped mm
  [16/28] 256 pages of data lost past old EOF in a racing file split
  [17/28] snapshot_page() copied a third page
  [19/28] [20/28] splice and read returned zeros for a filled hole
  [21/28] guard marker dropped
  [23/28] poweroff hung behind offlining; aborted cleanly with it
  [24/28] GPF, KASAN null-ptr-deref in the PUD fault path
  [25/28] page table walk race (instrumented)
  [26/28] mmap_lock write wait not killable
  [27/28] move_pages() of 2^31 pages returned -2147483648; -E2BIG
  [28/28] KASAN slab-use-after-free in cgwb_debug_stats_show()

Not reproduced without the series (tested with it, no problem):
  [12/28] overlap is unreachable through udmabuf (inode lock); the
          iommufd route gave -EBUSY with the series
  [15/28] 120 s UFFDIO_MOVE on powerpc64le hash MMU, 88k moves, clean
          on both
  [18/28] no deadlock in 165 s on either kernel
  [22/28] needs a folio of 4G or more; a hugetlb control passed

Performance: no change beyond noise (within about 3%) in 24 of the 25
measurements.  GUP-fast over a packet ring, whose folios have no
mapping and so hit the check added by [11/28], took about 405 us per
512 pages with the series against 190 or 370 us without (bimodal
without it, cause unknown).  mm selftests: identical results with and
without the series.


