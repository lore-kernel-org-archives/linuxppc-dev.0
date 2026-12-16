Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93477606A6B5
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dob9NJda
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ3t4ymtz3fmm;
	Thu, 17 Dec 2026 07:09:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451754;
	cv=none; b=eq3noVVQma+OP/pfD9IkEnDlHMZA1Anqdk90Ayopj1ammWyqmC6hIyistGTJbGzDYr5a20k4r2/5Wwdh3Hzf2uHRmuBt5YCY/J4jtYNcS+y0AhJUIu3WnWjsy+nsL/Q/XwMtZZ+NVxs8mWXaej9vgLghJ7CJdRPpzSGVIWipd0hTt6z0B49cWzVrfD4fJpehmQNlfTzMpmrYFukRBfrMmF0WgECrCYTJRA7qqjKNHDWxHPz895RjCEUNgFVK9bACbS1Vx/3c2E54Ts3FOpcL6z/sEOIwDKxAEMlV19l2G4wt3xi6Q8vitOx35E1ujI0D9fQ82E13xu5ToImUDmWWtw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451754; c=relaxed/relaxed;
	bh=UD4ZM9kKny0C7zlBgcY7o9+zb+NvUnrXDjHY9191xco=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=UJaMff9faFeTtpjbv65NEoA/9Iaz1YMmMDaWulWEqbH/nLb5QJiO/poCF0JOva8qVwLdvpPhrte2oHfW+d9sQUJRqZo+NeAsWQH4qV29dQ7QR2TvjFGvZVkysmrDqBdtw3QTs73BKfyCmfWDyiJ6FOn01jfRzU2Y0GepoU59LR0uAuQfLFPSYfcpd+oETwY/07vwmW3ZV8Ba9jxggt1/mOiVnx/kOYDKJK+2toswTf2vQS7V1FOfEVSf9K/4GkcIjmKgkwUjGGqNg8+//UsgckJmjmk40778pIixLasZpqKSm5KlYCvYjKDIRSJdy7tB3R3S4KzHBCnwrjYzLne2kQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dob9NJda; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dob9NJda;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ3s6VCzz3fmk
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:09:13 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 00E776111E;
	Wed, 16 Dec 2026 20:09:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19D221F00936;
	Wed, 16 Dec 2026 20:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451751;
	bh=UD4ZM9kKny0C7zlBgcY7o9+zb+NvUnrXDjHY9191xco=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Dob9NJdasl57Kdx6gQ/8qxO0TG4EhWF5M7ldCUxzUKVbDtgk+C2hWIX76VgSuUbVu
	 +H2Nm6Bbb3QOywX0mu1NvtKVf50o+8lYgntVZs1UpW56yKSRoOy/gSXV5bEzFttFPT
	 cWgaKw9Bf5luxdagRJ87SAruqg8mEWP4pirxJxvz46efrkDwJa7Ox2n6yQZ8CTy2g+
	 X6lxnbsifUqrGIYK31L19Vd+abWUGcjCGn2rVaAVhXgPD5eHxOA1vEEiaefeWQg6xy
	 Gn7u5x6046b8SZ/95rLZRyyhgD2SMwmji30kVxsUgxvXBTzyu/M2RtFUrw7r4PbXxq
	 uLGhj48eO+cDA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:23 +0100
Subject: [PATCH 23/28] mm/memory_hotplug: abort offlining when the system
 goes down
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
Message-Id: <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1620; i=david@kernel.org;
 h=from:subject:message-id; bh=ekgQ+FkUGCu5G30mvV7zBSBs6JjiKJXUUTEjlW4oe0o=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUe69o9L4DX1j7n/F4mw19nr93uUtgiaPmnfHLfD
 C23+a8WdpSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRJ4sYGXZKW+WxyXPOn59s
 MUm54K3JclUR+VvfJEW2TJabufeD5FSG3yxyCo+qMtQrU/xSNqsFq72/Gq1l2b7IxJTvqsChLuM
 zjAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

offline_pages() runs under the device lock of the memory block, and can
take an unbounded time trying to migrate pages, until a signal arrives.
A concurrent reboot, power-off, halt or kexec can therefore hang waiting
for that device lock in device_shutdown().

Offlining triggered by user space is usually not affected, as user space
gets killed first, and virtio-mem is not affected either, as it
fake-offlines all memory before offlining it. However, ACPI eject and
pseries DLPAR hotplug events offline memory from kernel workers, which
are not killed.

Let's fix it by just aborting offline_pages() when we detect a system
shutdown.

This has low urgency, as we haven't hit it in practice yet. No need to
CC stable.

Fixes: ecde0f3e7f9e ("mm, memory_hotplug: remove timeout from __offline_memory")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify comment and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memory_hotplug.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index 2db2df0e70fe0..a1c4cc48e2176 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -2079,6 +2079,13 @@ int offline_pages(unsigned long start_pfn, unsigned long nr_pages,
 				goto failed_removal_isolated;
 			}
 
+			/* shutdown may be waiting for device locks. */
+			if (system_state > SYSTEM_RUNNING) {
+				ret = -EBUSY;
+				reason = "system shutdown";
+				goto failed_removal_isolated;
+			}
+
 			cond_resched();
 
 			ret = scan_movable_pages(pfn, end_pfn, &pfn);

-- 
2.56.1


