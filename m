Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B2B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zvVoqhMJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr4Xm4qk9z3bWX;
	Fri, 18 Dec 2026 09:03:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797544984;
	cv=none; b=g5HHORl0yZvBgV5nNb+eU5yuGzMeMRTuWThpFHKGy9gK/nscxc+cnk/gbqdnDynQrBvXjaOT74VRxXCCp4Eo4EAfaNlAK8MPTb9GDTMgA0j6tVGfyoE1Pb9NYhRSwW0gBJfgge+pcqFxpSHZbxMV1DktJAqlwwjafyN9ISzO1zv/Txl6/Hqtfrfgj0op2j/8523It3iPZt+kbpoJ4L/YZUsaxbAcwKb3ARJw5Y7wHmmZKiZklsEkBOMfb/iEkoZTueJBxH6MwU8zzoFQuKSXqdjFOdfNYGk0EZVx7Tuex6QDD2iIz8y2hqEJqMhuWz/Yig278THbKIouCDxA/YkSIA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797544984; c=relaxed/relaxed;
	bh=aCv0WnnTPt7I89XHIX8JTOk3TgPJrAnOFPdIUvaxmGc=;
	h=Date:From:To:Cc:Subject:Message-Id:In-Reply-To:References:
	 Mime-Version:Content-Type; b=VHA6ux0Coiep5xjP/B/jE6eq3dwuXmOTYop+uimPSHTxWhtmsPvFKPr7A1rkTIF1zMrjZpzEAvZSIigrmz6BDywkPYYFhmJU9rMOYjaJTRgi2WuNtvzH1GES9vJF79leNOpOOzczHWPgoke8mpFQvYa7gekQDTir018KJL0kThhP5sjw74E/5mD4PWUBh1SjEzKa8RGDEhPgykvEx/fPhhY5BpDKVpwBoBqtUkMExaNons1VS9SAINHxlQaJVVO07Ka8iX7qVqabCauhmDA0vTufUIHePJkd6d496MlnG0qQ0whGw/LkwHgpVp9kXwDOS/ULaGSfTDzyXFoRPIxBvg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org; dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zvVoqhMJ; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linux-foundation.org
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zvVoqhMJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux-foundation.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr4Xl1pRVz3bVh
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 09:03:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C9B260A60;
	Thu, 17 Dec 2026 22:02:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FC911F000DA;
	Thu, 17 Dec 2026 22:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797544979;
	bh=aCv0WnnTPt7I89XHIX8JTOk3TgPJrAnOFPdIUvaxmGc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=zvVoqhMJfSXlW287gg8yr/9DWGl1FLgsIYqL6g1zoK7DG4CVbQd3VEUA1/TTcp9d9
	 TyxmQMmSTfuOqyJPZcU6yC+HbkdqsLT0vkx5YFvDreKBNhtpF0Xg9oHCPtIW9tHlDq
	 deaMufFyTyHFjpxPteVcxR+aU1KONEs1VFHmAMGs=
Date: Thu, 17 Dec 2026 14:02:56 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Balbir Singh <balbirs@nvidia.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>, Joshua Hahn
 <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, Gregory Price
 <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, Alistair
 Popple <apopple@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin
 <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador
 <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, Andrey Ryabinin
 <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, Peter Xu
 <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, Chengming Zhou
 <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, Jason
 Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Saurabh
 Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, Naman
 Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev
 Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang
 <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau
 <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe
 <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel
 Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Kemeng Shi
 <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko
 <sashiko-bot@kernel.org>, stable@vger.kernel.org, Chris Mason
 <mason@kernel.org>
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
Message-Id: <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
In-Reply-To: <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
	<20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
	<62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:

> > Performance: no change beyond noise (within about 3%) in 24 of the 25
> > measurements.  GUP-fast over a packet ring, whose folios have no
> > mapping and so hit the check added by [11/28], took about 405 us per
> > 512 pages with the series against 190 or 370 us without (bimodal
> > without it, cause unknown).

This slowdown was bogus btw.  CPU frequency changes messed with the test.

> 
> Andrew,
> 
> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
> changes and other tests into a permanent fixture, do we need a new security test
> suite for mm or should we get a new updated skill?

Sorry, I'm just not understanding what you're proposing here :(

