Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8EA606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 06:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k6jQEE9B
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtlc95NQKz2xMt;
	Tue, 22 Dec 2026 17:30:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797921017;
	cv=none; b=AKFZnHWgG9IgBXrEZiX6lB1dKoZ4BiAP/vJIqPGH4H/7lK+u2EqZTH1Wsp7X72Tx3erbXYaO0i4d62ZMUe7JyH/tOC2Og4675WiJIGmglFPl1mRJ4aHWRZOKh0VMNa1P2MtyGNx6jmTYPLI0UEpMyFKI5i9omZEs6r7xUjoaAyoJADO7ZweKOwc6zDKgcroKTQdBNjc8yFbvDW/+ot2z24vCMJ3tmAjVq4PEWKRoMblhuR2ByDL0da/Pdf49rlqR8gBbxGQdGHl0lCLsxEIVD451olUPtAH3eC/r1Bt125jADJ9M26cOc9dk4p+NLvYve7dFjgjv/ZG4E122t1xf2A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797921017; c=relaxed/relaxed;
	bh=iM7TRyEjEoNg7mSluptCJXf+Nyv3LxNwOiQ4/d0rqXs=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=HPPyqO3oN2zbRyZI9cCyko/NlAw6aGEoOmgtPa3Mm8NGPHdD/RPoKm1I1anmkcmt3t7dhCuYdrK+yShvhNlJHX0KEqJK6IjG+cSwzcuwX4/StcVyu8wPD/dS2o/t94ezkUpT5vwlwvct+dPUU9FovoOXQcjswvbZdrNDPLGVB/5Gt7dkZHt9S8tn+kCQq+WVhY0m8BujWv04YxAHmP9wGcLPzxsF6wKboSJnux7BYQpgCcUI3WLr2pLDQU9jJsR2g51bJvNkIyRdQEQSC1RyUSoE8MFqphZJPoi7ab2kgTmlyMS6AbTgdAsmh30zHizBw++9x4bTylcuwg/kgcaaAw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k6jQEE9B; dkim-atps=neutral; spf=pass (client-ip=115.124.30.132; helo=out30-132.freemail.mail.aliyun.com; envelope-from=baolin.wang@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k6jQEE9B;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.132; helo=out30-132.freemail.mail.aliyun.com; envelope-from=baolin.wang@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtlc60wCFz30YZ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 17:30:11 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797920990; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=iM7TRyEjEoNg7mSluptCJXf+Nyv3LxNwOiQ4/d0rqXs=;
	b=k6jQEE9Bvm3mML78n+AN5Zhb/cHCmlOeiRaXtS/Ln5PongQEOyj7Z+HsdPvucjhfcKwHyc+ndi/tflbplerh2nqN8QT0k66uY04LiBKpkYzj428AirayWYtaje3atATJJvSM/xREFwDZtjSY1oln8v20jurvFUY372c5Lav9h/E=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R731e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=62;SR=0;TI=SMTPD_---0XI2PCSu_1797920982;
Received: from 30.74.144.130(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XI2PCSu_1797920982 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 14:29:47 +0800
Message-ID: <5a03f36d-ae2d-4db7-bbe9-33f6be7c1444@linux.alibaba.com>
Date: Tue, 22 Dec 2026 14:29:41 +0800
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 18/28] mm/shmem: don't pin inodes in the huge shrinker
 without __GFP_FS
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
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
 Gerd Hoffmann <kraxel@redhat.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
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
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 4:03 AM, David Hildenbrand (Arm) wrote:
> shmem_alloc_and_add_folio() unconditionally calls
> shmem_unused_huge_shrink() when running out of space to split large folios
> beyond i_size.
> 
> However, as it doesn't check for __GFP_FS, shmem_unused_huge_shrink() might
> drop the last reference to an inode. Eviction then waits for swapoff (or,
> since commit 8f59173b5ca3 ("mm/shmem: hold off eviction in
> shmem_writeout()"), writeout) of that inode, which might in turn wait for
> us.
> 
> For example, the loop worker of a tmpfs-backed loop device used for swap
> can trigger this.
> 
> Let's fix it by not grabbing temporary inode references without
> __GFP_FS, like we already do when eviction is disallowed. To have that
> check next to where we grab the reference, forward the gfp mask to
> shmem_unused_huge_shrink().
> 
> Without __GFP_FS, we therefore no longer split large folios beyond i_size
> when running out of space. That only affects unusual setups, such as
> tmpfs-backed loop devices or NFS localio, or writers in NOFS/NOIO
> contexts.
> 
> Maybe in the future we can just avoid the temporary inode reference?
> That would clean all that up.
> 
> This has low urgency, as it requires an unusual setup, and we were not
> able to reproduce it. Still, CC stable.
> 
> Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

