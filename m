Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83537606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=midfeJm+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqfnN07WZz3bkb;
	Thu, 17 Dec 2026 16:42:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::833"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797486151;
	cv=none; b=euw2z18ojIxAp6XOayv4J87At8SuOKahC/Cgpk9FkpVtQRTRNlLbARweuD/Cv6ctrNlvND50IqtHkEFE8o2DAQPySnsb+2B81QqhpDGRUyhiBzMcICF2Rx9pfv8u0mxPdlWmAx3jO6gMICP+DqaGZv+qVISAJdYROivbCR49HysLvKv0Yf+7BOdG3GWlabtV4prxXPw+ma6pGkpZ96HiHqLJiPy6uKDGPpf80Kx8U/vqGe2vrKUIZsjTvFvJSqZ4wd9OrKuQRKYSktYDAMS5J6gfq2jxvXIafjXSOl9yNyvyb3tkYZKKQgyYkJ102ay2naXKL+TRTZHrDExovhPOmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797486151; c=relaxed/relaxed;
	bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=dtGYMlLgocYlxDb1oQtAhUv2SFBHr9FM0SvPY7yc/zXxWe44rVte0G2iI6CdCv4WQqDBOH5sbL2H3p0iX642SbkONXOyA/jpWmyHL4t8Y1ex9gYX7qvsQX+5GXRWHOTYVyYDhCIgjnllJksJ42s64QqD3vYmy/PLpu3AEdS3JLdizNr/clpcCc8IWZvZITgCr+RpBqQ0/hO3I7yyUE67h9Neq2C1e7lb5nBIdtxrj16C+Fz5uE9xYSRoRKeV5+KnayrRQDXaeV8EVzJ6Y4LGSFrWDANqBLMhDRWPrR7ZQ9v2JhNFIiQ7fPpt/uPhHFdb8NrgoQRZJjk25YhGyQBhZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=midfeJm+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::833; helo=mail-qt1-x833.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=midfeJm+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::833; helo=mail-qt1-x833.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qt1-x833.google.com (mail-qt1-x833.google.com [IPv6:2607:f8b0:4864:20::833])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqfnL6jVtz3bfY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:42:30 +1100 (AEDT)
Received: by mail-qt1-x833.google.com with SMTP id d75a77b69052e-56031b4d70eso3389081cf.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486148; x=1798090948; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
        b=midfeJm+Bzz0SY3QkyxGgQSC0czElINJ+DEocY/WfDztbz8MxDakxRjokgUzSTuYqw
         qp83hLWfCGqAEW0TL8X3Cj8H2cguWrjz2tHQ/tnEoRy5ALn8tYajc6uxWf0hFo777yuH
         /UvuR1Ux80G2MWMQUIQx+xStyPYZEunKLCwgk3eKtx/lY//AI65b3evo+H5Nuks9NBQJ
         oywmuPETNs2nrAuX67kO0NJmFRYED9zIrUUObEoCvgDp638kMMCAy4twSl0YeLj474gk
         hjnroMlMmfsXJ2WDjEFcSBP9cC4mkTkUWffSqMlKbUNGPUny8qi2CAIlVQ/rGQjv82n+
         wc1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486148; x=1798090948;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
        b=21WMr/n19fMWHjvoK6kl0A6LM//vlwSssnvr/tl13hMvsDkcFz6m+ZA7u3sxXEIUlx
         qdr2tUsUKBe8z+L0xCgVKw2fQSI5+2004D+b1lq0SPhB+f2GQTNGT2ozPuOAmtZnTJFX
         rDtu2mDWevtFIiXwc0nWuRLzDBzxTb0pOqyuodfxLNp+nh/qd4S4U3IDIRfxqwJWJq32
         Kff165To4zSjhBN8n3QuNDxf2EX8XvG5E1flpTGSXouIQ838iObM9s3dperZPLOnTm9e
         mLSskBLYe0Ig7ZDqOCfapnmBmtI70VWxY4w3TL36h1H9poR1mqtDiMLtSXMjVzbAdZMQ
         SmGQ==
X-Forwarded-Encrypted: i=1; AL+hErHVAy4GylSAzu/ICC8+CCsZpXORucmCqiVxdoTfAc4g/4QYiVifPXYrJmw+fL6zzl+dUzGbU9DP4Ljz7nE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH09eWVN5LHqWXFnFP0bN4R4n71ti7KvqPhv/GyC1ALImiLH282
	YPCM7NO2gn1Bp/3vkP3bcdl6s6rLw3C4TqSSUxIiyodTgiLE24KpiBZ90yUxMZe7i8I=
X-Gm-Gg: AZFdTZc4MKtzlgpfFK5BTaY6/eft3OG3lvSkumRQVvcyisKTNLFAFqBDFou2SEfR6Gu
	NLZ0/e4JbnN+P53A2s9zZVkm8Z0/jgc8uqGrghRu2NP+150As3u8WLqBGFp1gpK2Zn6R3YQXKXz
	LpqbbWFO/7x0yEtSeSPu1YrtBYhpL7fiFNagHleDHjN0P+E/RcSfQLuITsiQK6J0nH2tentT967
	hrbJgOpSOvlE34QuIa7mUWoR0jY/s5stJZG2j6kweGopE3UvbXIT9ow5qGu2JNYGKwzsxEz2+YI
	3bMeCqkMJWuM6qQgQjEuW39JpiX+SM/SXHawIfeFxNmJtEqmNCzhwQWwUb/aA3wNxwWzf9S34yk
	UzHmnxRlDZDTzK5RDrLGmnOIry206/ZgPfq3uHWBnShJw9nm2xNRKnpqkiqwYol9n0MA0MRH2HN
	KpNToY+cS+kFgHDXMgMFBGnuJIdmWhCUiazUzm7j9hKF7Si77QbiwjVgIUdM2B9bUkQV4C47Vi6
	BP6+x/bm9vrJXAlWq56KGKbvo4hmZYKmRAxXtrvz1bEbKFwOaHX94c4PFiccTC+iTKc+drZHlJk
	DbwDZCDFvCCCKEAsIIdzOt2zsqnWMdetV8DSk4kGdL3nLPgIIgsBaHBnJq5oeNMv2oQ7sY5B5hp
	WfiyYO+R8V26X/T7NFiyAPNJiSFykGunj4+bwClEWnhjmDO8l
X-Received: by 2002:a05:622a:1391:b0:55e:636e:cd20 with SMTP id d75a77b69052e-56050ac7024mr9030041cf.32.1797486148035;
        Wed, 16 Dec 2026 21:42:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm37194361cf.10.2026.12.16.21.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:42:27 -0800 (PST)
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
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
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
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:42:26 -0500
Message-Id: <179748614639.2329398.5198446038531129366.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
> device-private folio as a whole, it tries splitting it.
> 
> However, the fault handler already holds a reference on the fault folio,
> so if we take another one, split_folio() will just fail. And even if it
> succeeded, the lock and the reference of the fault handler would not move
> along with the fault page. We really must use split_huge_page() on the
> fault page instead of split_folio(), like migrate_vma_split_folio()
> already does.
> 
> Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
> so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
> splitting makes the check for pmd_none() unnecessary.
> 
> In migrate_vma_split_unmapped_folio(), drop our reference temporarily
> around the split; the lock and the reference of the fault handler stay
> with the head page, which is the fault page for a PMD fault.
> 
> Factor out lookup of the fault folio from the fault page in
> fault_page_folio(), so we can reuse that.
> 
> Reproduced with test_hmm by faulting in a device-private THP with
> HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
> -EAGAIN.
> 
> This has low urgency, as no in-tree driver migrates only part of a
> PMD-mapped device-private folio on a fault, and only test_hmm falls back
> to order-0 destination pages. No need to CC stable.
> 
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced as described, otherwise this lgtm
the additional cleanup is nice too

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

