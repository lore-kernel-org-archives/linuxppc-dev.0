Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0254B606A336
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 07:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=usmwVoPn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtmYP2lhCz2ySc;
	Tue, 22 Dec 2026 18:12:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797923577;
	cv=none; b=G84bCAzPWbngb2TeDMmm0RFHRBFvwCYGV8yduS+9ZMlv49YCCBXijB9P2+yIOsQ39/+v2fr8274rxzX/g2uAqYJliOVGdHLfJuHuFTQwH66nCqW2lQvS2lWBuBad0FmCB10Hc2KgjZRhCIPCo7fWcB3LPKAR7k94t6NLbND2S2dUxCbZXscjeClvp9hX+uRCkI++ASxA1I9bAgH5C9lxmy0pPHi51T1MqsnQ/VsHm5fYMmxxByPwPvHISkqwhWkpMtdxV2g8dVWGrG4fEljKVs7UGrKljkNzVcSnW9J8ZwadFWKMUot4sW8yqer2ZPI/KwGcqPVOeJXWRMg+h18EAw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797923577; c=relaxed/relaxed;
	bh=Nywh7utjIm45Hw1Z+K8T+k7FCdPGHYJHVDoUQN53Tqw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=PlYHY0Huf0G+MxFAgLfnJtg342DFz23kBzOebTD2UFvqz8aoHxW0QkIBX/DUEd/YUphHyWja5yBbCE4GRH3BU1UlFsq+GjfE/9CuMSKOM3baU58F8JDG6IBzOdgormBu+2HM/UAtRbmA10YTGqZvMRCrac6vfpRpVrkP2d7giIYiv/1qfBPsqayWHYZClBslKZ/gO47+AcEYVYJx8zzFGVdRbY/I4ArbWqVcFWSr8449mAsfYl98Tqt9HXbe3h2hMBDiNsx9NHYXWaLVyAgqySRL9DuBu7/T2BKtjFasdAuaxzSXauYYf9H/XQGtfsQ6GrTR5PggsQzKqzq9L6yOWA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=usmwVoPn; dkim-atps=neutral; spf=pass (client-ip=115.124.30.101; helo=out30-101.freemail.mail.aliyun.com; envelope-from=baolin.wang@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=usmwVoPn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.101; helo=out30-101.freemail.mail.aliyun.com; envelope-from=baolin.wang@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtmYL6Phsz2ySb
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 18:12:53 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797923567; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Nywh7utjIm45Hw1Z+K8T+k7FCdPGHYJHVDoUQN53Tqw=;
	b=usmwVoPneU6EKRzh6zwgOi4XaFzDBhc+XQfv/6dsWc6rq1nTefk1liImWx3+HpV/BT1RxLWzogku6XVScrNsSVJ50nhMjCQwk480XrIUQwmAVA6nZKRbMkXRWrLa8dmYwScq2+3ahk9qWLpWzmn+4zw/lijM8QKQ6Ts2KGcN1HU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=61;SR=0;TI=SMTPD_---0XI2swzJ_1797923558;
Received: from 30.74.144.130(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XI2swzJ_1797923558 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 15:12:43 +0800
Message-ID: <8eefdba2-9534-4964-a08d-295ba540d21c@linux.alibaba.com>
Date: Tue, 22 Dec 2026 15:12:37 +0800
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
Subject: Re: [PATCH 19/28] mm/shmem: don't splice zeros for a hole filled by a
 racing write
To: "Gregory Price (Meta)" <gourry@gourry.net>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
 <179749316743.2329398.6992676448439197861.b4-reply@b4>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <179749316743.2329398.6992676448439197861.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 3:39 PM, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
>> When shmem_file_splice_read() finds a hole, it splices the zero page up
>> to i_size. It runs without i_rwsem; therefore, it re-reads i_size after
>> looking up the folio. If the file was truncated concurrently, it will
>> not return zeros beyond EOF.
>>
>> However, a concurrent write can fill the hole and grow the file after
>> the folio lookup. Consequently, we splice zeros up to the new i_size,
>> within the hole's page, instead of the data that was just written,
>> although these bytes were never zero: they were either beyond EOF or
>> contained the new data.
>>
>> For example, if a file was grown using ftruncate(), a reader racing
>> with a write that crosses the old end of the file can end up with zeros
>> instead of the written data.
>>
>> Let's fix it by limiting the zeros for a hole to the i_size we read
>> before the lookup.
>>
>> This has low urgency, as it requires racing with a write that both
>> fills a hole and grows the file. No need to CC stable.
>>
>> Fixes: bd194b187115 ("shmem: Implement splice-read")
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I was really confused reading:
> 
> shmem_reread_isize(...) {
>     if (folio)
>         return i_size_read(inode);
> ...
> }
> 
> I was thinking there had to be another race condition here where the
> folios get replaced in the middle of an operation.
> 
> Found a truly contrived scenario:
> 
>     Reader                   truncater
>     get_folio(folio_A)
>     folio_unlock(folio_A)
>                              ftruncate(...) # detach folio_A
> 			    pwrite(...)    # attach folio_B
>     i_size_read(inode)
> 
> if folio_A has i_size=1 and folio_B has i_size = 4096, then
> we'll read beyond folio_A's i_size and get 0's, when folio_B
> would have had data.
> 
> The race condition is so stupidly narrow it can only happen
> inside VMs - but i did reproducie it w/ a kprobe to simulate
> a vmexit.

Good catch.

> I think you can get rid of shmem_reread_isize() and just do the i_size
> read just before you drop the folio lock and put the min() case in an
> else block.

Yes, looks reasonable to me.

