Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2238606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IMCAVmv0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqf4v4Rkcz2yf0;
	Thu, 17 Dec 2026 16:10:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::834"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797484255;
	cv=none; b=REZfIhFsy6rI3+HGygRoSiFGUymmNJNE2sHqfJkyib2euv0rDftkKFj6/8dO5dPxAhHVn/onDIIpUQ46PHe0ff+FtP3cvSz1ch1ejwTMtYTAlMHWCsipYHgtZgXTMCZC+y/XYV0BhXNCDLHSuVbW+SF4r8cP5fuigA02imN+gf9hLc74ymngDc8IQC8WxUsSOnWhaEN0FGa0a275fY3KKkSMU4U9mapNrC/airMSqOOx0SqS04N9f9+2abxFgptW/gTBDlNrdKIgov5HHtq3tVKecLNvMKMmQnoBVaGiRPCc6Fy8jjuMI+39Wv2RTTO1b6NyiXskA0QiBtgHnvgOuw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797484255; c=relaxed/relaxed;
	bh=xIUlQ2UOE1XsMLhtm1GHQjMEWfBsIe4RaCJioinGJTw=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=KPulUK9n7XygG3vHmZT3iOt4Fc9Th3s3MeTgG/LWHtmV+5XGiT5wC3pcqr3SIq4ylsw3GZ/6jvUFvMH2B9ObmQxlv/nVZT3hkvncwK8oLAtcrzHkf/H1icOW0Pt9D41+3+CO2fanE2bu+wBXZK6wPWjtxCrwMfb+Pi119wNbXk4dXRi982/vCcCx2CoYvYN1jsX/eRaFG+UJKF1MAPKhU9FmksEZ5JoB2iEDnyoTxhKnRUKc8ZmMJVMNWmXun124BS3SrO+IUHnKpGTHEKDnN6PNXjoL0CHI9P3vWi8u8vymtTLxqwVJaA32iyfaJ710vdd6Di0EYTME8o01PPadxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IMCAVmv0; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::834; helo=mail-qt1-x834.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IMCAVmv0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::834; helo=mail-qt1-x834.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qt1-x834.google.com (mail-qt1-x834.google.com [IPv6:2607:f8b0:4864:20::834])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqf4t5SkHz2yb9
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:10:54 +1100 (AEDT)
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-55fc7e8596fso5415731cf.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484252; x=1798089052; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xIUlQ2UOE1XsMLhtm1GHQjMEWfBsIe4RaCJioinGJTw=;
        b=IMCAVmv0M1T8jR4wtIFsoj5DwX0y5pMDtxaLEvIs7iC7ftXJeFRHVx0GZncoAnR67S
         Eg55gqXpAEgNU28zSus/unyfWAIfTxPEzo/oXdeKsWk1zYvyrUU483+Noi9mH4f5t0uj
         zR9GOtSZR6AzL6Nfi1wlMuljNLe7TcxA88dBlZEaYkrUHgKoxdipDmJrX2dJjmgNL9mh
         BjpU1w1OG0jW9nfnOy9zFYflIb+PxJ7RG1GrqsG8FJXzsuUr1t3nd9nNsmWg4R2crZzL
         fmrwjvIAHej1IRuGY13HUPxC8HxIPSatSCWeKq/4+dTwG5vGVJ5ESxjjLhNGDoDuxqDW
         JRyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484252; x=1798089052;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIUlQ2UOE1XsMLhtm1GHQjMEWfBsIe4RaCJioinGJTw=;
        b=QAWKtWXvk0aOQWFILItQ16pI5IQgqjn7uWzEjXp5700T5950j92lKa9Mchbs/VXMA3
         hOFNqttJEq2v46TcyHtSnC99h0XprDhKiUrAQHu3NRBkMx3VN7xgpQN6260dJQt2KJHW
         0K7/hBWTF1At0nZpAgK3Y1KU8Z64iET3bJUoBJ7BUsUmkkNe5uMTCTOejMVM4unAAkCQ
         Osqf2PrjXNw4A95NM90I2Vw5uOsbnRRk75Cy+TY5KO1GTCxYbwiZ60QJOMmUBaSB4VzN
         /S7xB2uRRE+DPFGWvEV3iM2KO2k0w2lZk0MNbz9xBX7usvoroiPRSu3CwwxjVnPCBm1g
         mf3g==
X-Forwarded-Encrypted: i=1; AL+hErG14g1pIMDL8oymtVGzViQrN5uXC0bZw1ZNv/zs9cDBktTC7OXlDL8GM71+RgCnreBlId42NVNKQhG132g=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHSUnNAu3inDxBunSueI2j/98iDDB3IE4ddETfsFND54SDzYNlp
	ssyErwEtABtcrt23bpO9tWznO+hWL4BtX6ZQ5ebWp0T17eFS6TLpDASvPZJMFU2AA1A=
X-Gm-Gg: AZFdTZeYJAHbYF7+5JwbVxGXXNUClWd2OWBrIC0kTh8zMSt3tBnRC9gaz+tTLcH37QI
	fbtDgXMq+2O9qOnAg6/ISiYIiXfo5ASXhg+vPBrV42qRK+1E3uZEONyq3n1gLQBJlwmtZutXQIr
	DPpmVd4yQaDEs1zqfPyZscwRTbUOf8GRTqHJGmhdUTFeK/noqlnDykEJebWHonA5KgsKcfl5aea
	5DpnsJNY4qJCHnBCdeX6sGl1+920EFGqwtuTONJpR232z+agi5FNLn5EOiBCRRGUBfIAYV36WMO
	HknBxN74zc8XYdxA0uvNFtIQOJ1omcMpjOztlB822RdsoRKKloRJ+4TltahqNVSPpO5Ke6icPx7
	WuuHTEBBmm6DZdZlWrpI79m53yXiF+tdnUitYRzaCILTtMOdLsW5ktzhhR4yW4QYd+tTt0stWV5
	ltQ5tPFhlDiCklMvohWygBwGvGtm9QV0dqsCy9jq5ZoAxsgcLPjArrLJnCAuhK6WLhpueYj1h6R
	c/NBriRrdkomz/USSYdwL7vok5TgZynw2AbDteHK3Fp5hu7IVpSf99Xk4Zw6hjFxhvTf1zlNRGM
	0hzIbGEmgTwmlluPPZqkr1LazV6C/c/6OT42Yzu9smJHhniGIcp4HqhI+cV0j1E12xfKglgKzdI
	quuezGSxBvPHnnnt6CmideQ/P+Fk=
X-Received: by 2002:a05:622a:350:b0:560:4001:cc1 with SMTP id d75a77b69052e-56050afb590mr9030511cf.29.1797484252066;
        Wed, 16 Dec 2026 21:10:52 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0a31sm36946591cf.26.2026.12.16.21.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:10:51 -0800 (PST)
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
Subject: Re: [PATCH 23/28] mm/memory_hotplug: abort offlining when the
 system goes down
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:10:50 -0500
Message-Id: <179748425053.2329398.16556641939539473639.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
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


This bug made me chuckle. Didn't bother trying to reproduce.

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

