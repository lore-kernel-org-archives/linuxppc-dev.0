Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3710606A323
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 13:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxe2AGJh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqrxc6rxRz3blv;
	Fri, 18 Dec 2026 00:20:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797513620;
	cv=none; b=c8qp5NJw/lxYHC/JaAE4EKmE2jgUbyv/SdduLhQOrz66AHaJVgf7Dq0QpY/96XKjN+a/BTU+bbSwaFQZtjmZRucXZDS/X3bN5sLaiSnRUquSCR5V8yDG52wzjxuoNJ79cGE510iEfot9EDhjZ+DPIfODgobochenAaILnatNG6/vnOFYAJcrIqRykyhkL7ffM8bhwpF2uB+KcojC289s3CpQnp6NQoEo5koDdNiMwd2GpCcy2Wc5e177/Vzyc5YV50EWb/ZipHqUKhwcK2emizB2lRGd96WVZ74I/FsQV31QiUFxF89FGFaVxElSX6tds0iVGU7mn6IGOHSEtM3WHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797513620; c=relaxed/relaxed;
	bh=tqhZvrvtUKv14olFtynrlktrSNRoKmHGTnQSYBvwV2c=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=H/IL3ECYjdRa2JA0+kIJ+ob1pI37WRBxt/oPjahCRH/CTcod20szJSFU2UQeis1/by7rAVaZe4t1OkaTUySI3asvv8cQEiDkNPAuSuj85A381hAgjyRKc+48uaCjFfyPgem1FscTRt2EUp1LL8qtUCbwyySVZFPDJFVgDX1xWdlMnRFE+RKjHvBuc3gn0zkjqHKOJ6ntiPP4ZvpIYn43UML9rDU8Il5YhvK/gxUQV/Oh6TttM7MD4PPscGgTX4gwV8o5HOs4ai3/52PMwkvnsp/FGye8/vcF1MA+y+asp8sg5sXbUFEUO3RWCTCfuWwq9dl4cqIVORIJOFdNXQLo3Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxe2AGJh; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=osalvador@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxe2AGJh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=osalvador@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqrxc13gYz3bl5
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 00:20:20 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3579545017;
	Thu, 17 Dec 2026 13:20:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2377B1F00936;
	Thu, 17 Dec 2026 13:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513618;
	bh=tqhZvrvtUKv14olFtynrlktrSNRoKmHGTnQSYBvwV2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pxe2AGJhgNxBB6TyEUlgx2J/HVUTnBZHJ3TzVrOgwDLVcWp47zNkEsQQd+HbJVv6Y
	 vA2+fExjXYaZi1FLAPPxpR6NnfQPYYboLisX4ShRqAOVJQkZqDM1l11xH22xdGshRU
	 axCZC2Pq2G72WgH1s0J9Nb74PRhrsqVui01m24s46adwTBtoHAz5MofY8WEQXAqn3/
	 4HVpGFV6WPbFHp0uzbM0JLCn988KxHgmP5WwYa9v2honlCCYuSfZEcpAdT2OKuuJTB
	 dUlmB9HhG0R/WFBpnmI+NhS6UcqAzSxgXw7cicFrF2THR6O9Er4vTgmkOmLC3iNut6
	 1/ZpeQiefFpHg==
Date: Thu, 17 Dec 2026 14:20:01 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
	Xiaokai Ran <ran.xiaokai@zte.com.cn>,
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>,
	Dave Jiang <dave.jiang@intel.com>,
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
	Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 23/28] mm/memory_hotplug: abort offlining when the system
 goes down
Message-ID: <ayPhgfA-L8239Hwr@localhost.localdomain>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:23PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> offline_pages() runs under the device lock of the memory block, and can
> take an unbounded time trying to migrate pages, until a signal arrives.
> A concurrent reboot, power-off, halt or kexec can therefore hang waiting
> for that device lock in device_shutdown().
> 
> Offlining triggered by user space is usually not affected, as user space
> gets killed first, and virtio-mem is not affected either, as it
> fake-offlines all memory before offlining it. However, ACPI eject and
> pseries DLPAR hotplug events offline memory from kernel workers, which
> are not killed.
> 
> Let's fix it by just aborting offline_pages() when we detect a system
> shutdown.
> 
> This has low urgency, as we haven't hit it in practice yet. No need to
> CC stable.
> 
> Fixes: ecde0f3e7f9e ("mm, memory_hotplug: remove timeout from __offline_memory")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs

