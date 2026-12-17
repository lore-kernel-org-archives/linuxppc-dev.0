Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BC1606A32D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QwIVJVbx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqf2y5L9fz2ySc;
	Thu, 17 Dec 2026 16:09:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::733"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797484154;
	cv=none; b=AGsoDkFh9udJumbmZW0QskUzPlPuLKej05IxPHl+m/BfISXFjumWuL4bhhDCQuQ2951oa0xUWOvxPu+BQe6bs53JUUiINy3A4MAdO7W52aKWaV7A3acR45UVLYhsvbF8C1/WxmTX/+oHhyZHZD9Dod65ZRFjGIduEnjyrl5Qvhz6WYPxY9enevEmALUOuAmrfXVcaFKLmja5ZzkLiO7HoxJwNbv5Ob2sKPP27uP1k/SgCezAsh/50P+8H7Up+ydXOs264TmcXhfuV8kxHFi98ieRLks+UrGVIJ9JfSODE4i9rcjyg+DKy4b1yQERC96aDBLtqN3gL3cBbcBcLVZ3NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797484154; c=relaxed/relaxed;
	bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=gUSmsKI5nq5HoQvdYLaekM0j2b+CGh7cQLvCV/hqW7AkURja+ThK1hjVqI6eoIpT6XlXvPm5h+jamSN/PQH1CFSJOo4pBvv1YBDbBiYbnNP5WAzWL9W04mqGgGqInrYJ4WcpkpTATOJADWycsGhFiSZSgTNOrHEtdWQS2ZcCCh8uTgO1JAYelfdRil4buFMI6/OpWbQryC97rj/MJrNguTaon4E+P6QIoS/9mCMRRhuna/Btcc9QBNdzLPY7c2TIasFQaGcKi2TTyFJ8f8iMcjao3smBGCLCt7FDtCdFVDd5YZJ3H0F0x+vUSD4z5kYzfajPL+kjMDhpe+f/CmUS/Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QwIVJVbx; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::733; helo=mail-qk1-x733.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QwIVJVbx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::733; helo=mail-qk1-x733.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qk1-x733.google.com (mail-qk1-x733.google.com [IPv6:2607:f8b0:4864:20::733])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqf2x0kbrz2y2h
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:09:12 +1100 (AEDT)
Received: by mail-qk1-x733.google.com with SMTP id af79cd13be357-94c71ef500aso26145485a.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484150; x=1798088950; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
        b=QwIVJVbxU2+/T9brqJLRPvntuugG8kvDUvMZBy0WOg5HhgHJjJHlEBSZ3P5AKxHym4
         9HDD8Nh+80KUQ0TDavKxsasOdQnMxu7a1sR3tfhDfZ0eFMrpBT+tScjQktBin+vR/F55
         gMQmRoEPxzp7Lch07BIcszIk5sbbtGDAMNjI014Vpp675CCyDFu86C2nNTYJc1sFgVdk
         QDK0SEyIDQPJ1IlwkhLtMz6XXqJQjYatep5MrPYatYglC9JbBXaf2UqDeCtuwZ80nH8j
         Xjd/Ve24icN4YnU0czhI8XtWNGvlDwCsugJjZebY7gtdd31MdmVdbOEYIFbv5gumuS/N
         J9wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484150; x=1798088950;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
        b=debOeIVKDwE7dWhN3SisHPDZs/jYEOd7Z5/DVo8MiGaayAaM3AyKjqdN51QK3gm6En
         iLTeT3v1IGMNV7oUvYkn0FtEGcZq1BY/k4JMdAUY7tKDxrez5QbSNIuUnNDll8jOSfRh
         OpiMSVm+aFVewvLGjJM+8Y3QStXpp0Re4NNUgGABSOx+dmJl5OgTIheLrgYJgbiZ6K8n
         08sNav3UYhc7PCQ34MdIMn2sQhkZo3O5q5A8GAfC1TbgpIooGqEQPpaJeAnotJp+MUVz
         tEBLVLzJLi2ERIEuu+tfo2mGl1vNkOzzX2w46Nr8DcxbgDnllwISXUjTp9JCCj5FvKEi
         mNcw==
X-Forwarded-Encrypted: i=1; AL+hErEyJpLWbFfzMaK4sQwPkILXRJJQd7lr0jQoDDwGND0Vd8qE9nZT60xMEuNjRkzmX6WhV0Ft8HOE4TjgBKg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFkLev6iDOu24ViZl8yzfWOZsV1M47DR4l+G14EmEx95ObdhwdF
	UsZ1yIn8cjGkrUDL9ugh3sV5wiqLxOyAUCKN6QxdPwBKymYMkxyGGsBdvG3QvhiJOMk=
X-Gm-Gg: AZFdTZdcFRtezCjiJ1XeLGbwLJPTYgMcIfQUpb97v23LEBSuZcSOi8S7cWbsHMX0UsG
	v+f/HOgqpUtI2pBFTnvxg+8HVKL8maQb2jZ/C1vIEgHZNWLCxIdxY4WX201+Gu76Vnc/J24j2Qv
	yB0y24HD5qlL7SEHW+ngdWolbb7uSKs/Lh3g1FrzsmBJy65DJ0w+RxAsRMTs2GawMySvx2kZdlT
	4pBZ63ovSehzGYe0g2lNQ24ONLXJ/a1Cukxjw+/aTp/YuXYs1jpBO1RY0v/SLHdDpJJQ4JHKEUu
	8E7NtlBgmlrjpmZzNso7gLRAz4lZrMYIemzaUCdw5tIZr5GbKxzFzQo8xp2HfTuc/LBFR0CPfhA
	Z0aby05u4TKah1eyaJm0898LjUzENZ7thMvRfoCyXbRs3k0NdZsqVuFS9EOofPxfMEJN3PRL32k
	Fh7kmwrLCIfzmU2VXiVdIBO0BcM+S4KrYEassjJzLiZMFMG1ycDIlI3NTj+4OeZfc7fPbhAHaxg
	TbhOw/V17+7T39xNcXirWm9Lwl7p4IZ7fr8LDxFStY07H31+Z8EJcPH1yn5VmSkIs9ZziRQ9hQy
	FXxh677yThVGMNJGmkr4B75vC4ghi95YMxGTY5FNdKblpMiSj1y5jgMYV+HwId4RtrpwW+P97bp
	QbEb+75EURdSTUB948SlNEMfj4AE=
X-Received: by 2002:a05:620a:2308:20b0:949:6193:acc2 with SMTP id af79cd13be357-94f129afadcmr71206685a.69.1797484150264;
        Wed, 16 Dec 2026 21:09:10 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f5a6ac2sm335844985a.42.2026.12.16.21.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:09:09 -0800 (PST)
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
Subject: Re: [PATCH 21/28] mm/memory: fix marker drops in
 unmap_mapping_folio()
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
In-Reply-To: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:09:08 -0500
Message-Id: <179748414845.2329398.6883312153432095563.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Guard markers belong to the VMA, so we must only drop them when unmapping
> the VMA. In contrast, uffd-wp markers of file-backed memory must persist
> until a page gets truncated.
> 
> However, unmap_mapping_folio() currently sets ZAP_FLAG_DROP_MARKER and
> ends up dropping both, which is wrong. As it is used when truncating and
> invalidating folios that are still mapped, we can silently remove guard
> regions, and when invalidating, also uffd-wp protection.
> 
> Reproduced by mapping the first page of a loop device twice, faulting it
> in through one mapping and installing a guard region in the other:
> BLKDISCARD on the loop device removes the guard region.
> 
> Let's fix it by splitting ZAP_FLAG_DROP_MARKER into ZAP_FLAG_DROP_UFFD_WP
> and ZAP_FLAG_DROP_GUARD, and only dropping uffd-wp markers when
> truncating, using the new unmap_mapping_folio_for_truncate().
> 
> To reduce churn, keep ZAP_FLAG_DROP_MARKER for unmapping the VMA and in
> hugetlb. For hugetlb this is fine, as it does not support guard regions.
> 
> This has low urgency, but as it can silently remove guard regions, do
> CC stable.
> 
> Fixes: 999dad824c39 ("mm/shmem: persist uffd-wp bit across zapping for file-backed")
> Fixes: f807123d578d ("mm: allow guard regions in file-backed and read-only mappings")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated the fix, though there are pieces of the zap
code here i'm unfamiliar with so will circle back around with an R-b
later.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

