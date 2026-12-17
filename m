Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B146606A320
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 06:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rw98lKWj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqgck5N9Pz30WT;
	Thu, 17 Dec 2026 17:20:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::831"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797488406;
	cv=none; b=OYvf6D9vUG0Kd8cbuuJgO3o/iAuvQuQbZ8gN+Callufh4CxZ1AnLFxTZKMoO66HEf6j2daRTAcdtOO9A93LHUvG+rQ/x5ains7x4ssM/X/VULHd9Bxo0l0X9VTPr/7xm+zfLzRwpUJ6wMS1k7JAZnWWttmoDkE8QDPoVZaH1ki/FD97AWMA3RhiqZI3fFMzOKrb62Vu4HNoUKJbshZc6VEyqX25eAG24aT2IXwQCOkR+1xswZiPo129KYoEkK7qncqAXgZ7KGWcRy8KEIlIKpiu4qqBvwSMXsbHyKiaUa5QC1oMWE2ln+ez/WTvQ+qT/K44i0sCFMqli2qwLkzOOGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797488406; c=relaxed/relaxed;
	bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=YOZiPk69ekUKpIBgswNzZSAVJYr9b7kKxKht4No0eiEVnMp/nUVTCVs350t25GeI7+/UO2PcKnx0t0T3rSAux4j0pSBXwq09gB91CWlYJ+HWJ8eE4AQG1Ypvo3gTlcjKBMksXyWX7ZfGxVW1zpsQEYMVFjfJgoOqB9vBXdKS1mVE8IPiDIsbOVguJZkbvOVtpZ7qlvCMY89W/MjKrxyLOs8SP2hbOhf8oIwTP+CDLBVPRpgCN2JHZ4babMsm0gSkJYMfyLGfV9nzIFW2ikqK21XEnLgxp5kAHadZ931acKgW9jue7lgmWwl99kwbm8y3KExBnAaTIJFswjBIokwCxw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rw98lKWj; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::831; helo=mail-qt1-x831.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rw98lKWj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::831; helo=mail-qt1-x831.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qt1-x831.google.com (mail-qt1-x831.google.com [IPv6:2607:f8b0:4864:20::831])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqgcj4r14z30WQ
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 17:20:05 +1100 (AEDT)
Received: by mail-qt1-x831.google.com with SMTP id d75a77b69052e-55e6cf94434so4399171cf.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 22:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797488403; x=1798093203; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
        b=rw98lKWj3TUHBEWn5T1oLtQZZ3DGlU2SQtsBFizwsVMTS/5Bj4N84Ot/PusOWVnDCP
         AwEENPWa0FHnviHm57/X/luVgXCw/4X9xtNWv3WAXzkE+gmLqNLrAbYJmGPguD7EBRQa
         zeVF6ZmtFxAkm7E2J1r2gZx0Q+/IfwjW2eaXI6N7LByzTZo1P7waz/0ulyZsogwciajx
         aYjLnPUit/zVNNl0+YVqf1DrvE4FAylJ2xzsun59QOVuLk11ClvY2tsBEfSe8Mch6X61
         rbKM/1yhHl427nzmp7deEQddPx8Dd+gEA5FCUFLvEs+st2+nRLokO9E9Q9WhXIFlAffm
         TrTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488403; x=1798093203;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F9p+Ogl5vJogk2JhoZaEtpLfpnV4AH5crpT7HeZyGMM=;
        b=ohNeMWe7kfF/UL0OBihFrOYSlkR6xUAcP/DR2ejwbiVEt0n2Flcw3Splwrx5exnisz
         aw+IbVvsRvgdloL2fl/ZHpZeXvaSwIrWIolBjkFBu6zdx152YejD5IWq+S5FFUWZdGwy
         elv8fOo2qvlMDO6XvFgRm5bt3rQcKZutUq8Z4Px3IrgVAhFoEEg/JwiWyfbgleOZkIFK
         b3vvx4l3VxHeN5LaIZoeZjKhaZI3g1G/RtSJCdxfWfJefIyghpnmTGadl9Of7cNxvnXA
         A/21baYYeX7cTrlUivs+kE4W1FYIuzdaZ99SwcWJ16Uq7wlm449qMfJAh3zVJP4d6WOK
         5hcw==
X-Forwarded-Encrypted: i=1; AL+hErGW5LoOxZ3zvclEv6ydObupfyMhLei/FIoe6NpKFxwsVFd5Q4L+qSJ3gSURnI1HUedC3bXw/W8Qurm+A10=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFs/8ek/tqEltYLtJIzBViul3bY9Ah0ewAbnYRwk5w7Bmi9oax0
	VqV4ZrDidtff4ASUy/fw0XA7cSOsS/ciBw17QVTGKArHZkdowenTH11EGjHkeDEVMtU=
X-Gm-Gg: AZFdTZcC8ol87oUoRD36Y2Bv1JBl1k1GhOgxmOBb59qliDp/Ut8WDiSXcCsza3Z6SE9
	ihwQcsxC+1/ToBPZr3RBINRqlcWy9UtDo0SWAkSPEF3GBCTEZjer6pYz9UuPRQ0fUZpl9mHQgot
	wAkj/nTCE5gPEAKKkKq+39BxS4z+SLiuU1s7JA5ocWJR73MDAPQrKMOGymzibF5iH2DGLl2WkeI
	XBJHz5i7iIcmksKvBAZEQ2iGrpu9qIdiUoHsXKztwWGcrfd6BWziJh1bRwC5GpKpGFy8y4i/jOB
	sfhVpg7dzn2pVO+knusUyMhmDsrdNQ0Axx0nqKJEA73+msyfbfi4WRBUa3O2FO/zrhYmSelsheu
	SNCT9GOHJdyn07t5L85Snv4fj3PMPV9jOtzMHaum3OxhKIswZIxjC5mbWfXO6iAlwFK139W8CP2
	6T5rFdKabSc8KZ7dkAjGTqZanqIHC9Ox+T3M4NzBa9KTIMfCg7lrzMt1HFsUYhXLwYa+7TBPjtg
	zUeexgrQQpuOjNGwLt/YjlBMggNX6hy16uDgKWiNcpwIkpj6+LP8bI4Wf2LU3joQ9vQXIuIuHMI
	lLAh8JKmvk6HJgqNiiqndPXC2M/mYu1s0jf0ku/NC/re4j5YRTMYDVvEzo32IIYt4/+MEgbDN0E
	Gn3OCAd0I95hXHbDEb9wYDxTsHnk=
X-Received: by 2002:ac8:650d:0:b0:55e:e89:9ef3 with SMTP id d75a77b69052e-56050ae2883mr8413071cf.55.1797488402868;
        Wed, 16 Dec 2026 22:20:02 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa7fcsm36824626d6.16.2026.12.16.22.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:20:02 -0800 (PST)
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
Subject: Re: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:20:01 -0500
Message-Id: <179748840132.2329398.10969343167292660801.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When splitting a large file folio, __folio_freeze_split_file() drops the
> new folios beyond EOF from the page cache. As i_size_read() cannot nest
> inside the i_pages lock on 32-bit, it reads i_size early, before
> unmapping the folio, relying on the folio lock to serialize against
> truncation.
> 
> However, i_size can grow without the folio lock, and shmem maps large
> folios across EOF. Consequently, a task can grow a shmem file through
> ftruncate() and store beyond the old EOF through an existing mapping, or
> through a GUP pin, while we are splitting the folio. We then drop the
> written pages based on the stale i_size, losing data.
> 
> Let's fix it by reading i_size only after unmapping the folio and making
> sure that nobody else holds a reference, so nobody can write to the folio
> anymore. For that, we now freeze the folio before taking the i_pages lock,
> like we already do for anon folios.
> 
> This has low urgency, as it is hard to trigger in practice. But do CC
> stable as we can lose data.
> 
> Fixes: 006d3ff27e88 ("mm/huge_memory: fix lockdep complaint on 32-bit i_size_read()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

This did not seem hard to trigger, i reproduced it on the first
iteration of a (somewhat contrived) test purely in userland that
raced /sys/kernel/debug/split_huge_pages against ftruncate() on
a highly shared file.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

