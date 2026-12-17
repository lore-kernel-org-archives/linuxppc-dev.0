Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E587D606A320
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=MhBVSb2i
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqf7n4ZNjz30gC;
	Thu, 17 Dec 2026 16:13:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::82a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797484405;
	cv=none; b=my+eKwKKgSP67e6oriwOMhjj5o1uT/7g0R3KceNWt77k76r/vf21I5IAhSRxmFw+UvZHiIMRiI/Otul8oTI1iOgAiLK/pPxlRdZJn/ZeEAvvqjAPPH4mUyj7TUiGBz/diSKQxmcLEOx6T5MHaQMwtDZHofKlFJE/FptotGQrO3NqQC50ZuMF4uSnBk/x+jMulrRBWmWXJsPR2e2K85KX0m7fRWE/meMnhU2kyru2A7uKsx3RYbxqmV6krLescPHseT18bWB/u8p2gYCkRj9a/rAQpZxV/ldp5XUSM4DcT/W8zbw6bJHVcBwyezDGFl3ZgOjlCtomOFsWXh2MHqDwfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797484405; c=relaxed/relaxed;
	bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=F7WKmb0AsfX5CsEXLONQFdSJ4OABUVvgUTTEdzRMjHAzIaGKasWPfWAC9lypYQ87q+hSim8wB4WEm1LTMmUpWj1Ash6YbPFH/opy23piTHngc94ALsqUR2ukYjimQVaNHSie9socUp3r9hL1PlVxorjtwT2vnejWadWd+eG6/Y7nIe9tLbWBCCqsl/W54nRV/jeb3ttQtQXCpzEwNfF0l6e+kskoZ7RNk+0+AYmE3lzwZV2VnyWLzLUfhbxUHuG6GDNuwkbn6/GibHnVkBLPbU6kGZeAC46ZQjivW5iarUXmITXpecHPCT8nc5pHGSY6ouZnxzqEOHBpyDqzeOoZxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=MhBVSb2i; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::82a; helo=mail-qt1-x82a.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=MhBVSb2i;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::82a; helo=mail-qt1-x82a.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qt1-x82a.google.com (mail-qt1-x82a.google.com [IPv6:2607:f8b0:4864:20::82a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqf7m6fVfz30Wg
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:13:24 +1100 (AEDT)
Received: by mail-qt1-x82a.google.com with SMTP id d75a77b69052e-55fd7f75ff2so4557351cf.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484402; x=1798089202; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
        b=MhBVSb2iHNx7+5fU+ZHjVRaTXUNWe4hck1F/3dlWVpZ6CTW1OGVrOMFhiVjzYBfwgT
         iwDld5k0+jdFDAmH2bv83kkCNdEc0je6ZY86tK5BLgpl3O18+PF202r55YHAowLxmJoe
         vxRIFbO/sdHMKY/9ocYF8JuxJvk3cdBDNNmhJ5Eplu2ENWhkHG124fpG0p++Xb1vxsWv
         2vHYp2rSx0TCphAO7LguREMV5jSRWiyS6+c9spsc/NztmOOn+Vnzw80QqMGZNANgPryX
         n7XDSz6t4Yi/DZ3B4ZFe5ML4GlggkZ8QSshKCpuCexKTqhfmsn8pfUWd/X9/9KCAissj
         LaUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484402; x=1798089202;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
        b=dsJyJR7qwxX+fXFd3tDYf12Bl6TgaYFkgtrxIlcXts0l9jIMHeANXpUdGxxKcySsj+
         9FL05XMwEixcDo37Tor36p960qXpXRcy6Ays6weeoqwP6AdqvFuYZRFhkpZmzLHqXGHm
         M46IML4GMCBExWvZ4QR8XbvsO3L7wA2VHHeqlhxW9MxNBT9b+zB0C9pUzW8NBITYjx5+
         dyyfuEGqsDx1utf0PkA2COYZ0rX/wFa5lT26rjRP2CEvybVofr7mUKhC/rOtY/TKWBtk
         TQLT7t8sZVezW732JS4892LQstNqUJBYy9mTRF+kTfm1+cLo1tQopwu0Gr4a5oF/yYpU
         tePg==
X-Forwarded-Encrypted: i=1; AL+hErHjbg1yEq93hhpTidg0VDg+fjggH1+BwBSttTZig6nbbduBVumAI0zHSB8Gio1u7QTZ0CxgjC99yMYD40E=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGg79mjW3IIDuPq5dcv8JtY572Rn7BkRJiQNlBwACZdw4UmZvgz
	nTwcRhWf/8clePoNG+PAL7UwaS9hXdVcASt2fTokWUweb1nC3MtWlVIlvMfNEqnHP2o=
X-Gm-Gg: AZFdTZc7SOpNj7YgmDwcECIuap+3CuyzY4mg5ushhy13SoiuIrzAQpcwZ92s7IKyD/n
	aaEWyPqcONiILDRvqwOIiIqFwru+3QY2HOKxVS/YmigClT8trCAQ6j9Xmp74Y30BeQE0VcXuHdw
	0qq/yPzRAvLFJZ3MgFSKaKHa50yM5BnXNNmn05ZzDxrNFkFq3ksNM38ohdftcvvWTvbQgE5hjXP
	8g1adhBufMVuBpwjzP7Wvdby/cWkA59Ut2LtT7Y9WZP2C3NgPQITX+K7JLE6/OuopE0Rblrh5Ww
	jaQUzWEQphTVGLQfJScMWSdYAL90GtYY1c5wMn/E0zjFuVXQ205gIEqeol8zXUstWheEsB8cj3m
	l+enMC0wg/eCE/e98OOrvuembWSHpVKfvv0If99n7frOAXOAAFJJVUhJLvWeYT/Z0cn4Woo48Hi
	1DnyNNsIX4LU6mULseWvNoSbadsq2iIbXQsMB5TNOzla0XyYcBJ4FvAugusnOKrTFWtWobR5LgN
	UudcZp0LjELmsp0xckiamV8gThCLwJX4LbUM/TG1I2lwoA1kMmEjrkavdbkH+llzstSNXerO/hS
	jgCcgZEY5x4a5UhCQ6fSH2rfFGfp3xI1FEqpru1zHQbqHjT/zIibez9HZMe55WpbNsF0D1JvVQp
	Kk5/5+UkV76VVcbzuRCHFgTlFIrDv9hfYR1/sxdhbp55bZl/a
X-Received: by 2002:a05:622a:1a95:b0:560:2999:ed49 with SMTP id d75a77b69052e-56050acb4b7mr8490871cf.38.1797484402437;
        Wed, 16 Dec 2026 21:13:22 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244fc4d319sm10673036d6.37.2026.12.16.21.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:13:22 -0800 (PST)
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
Subject: Re: [PATCH 27/28] mm/migrate: reject move_pages() of more than
 INT_MAX pages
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
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:13:20 -0500
Message-Id: <179748440089.2329398.10969677620995808648.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> move_pages(2) accepts nr_pages as unsigned long, but do_pages_move() uses
> int for the page indices and for the number of non-migrated pages.
> 
> However, we never check nr_pages. Consequently, with nr_pages > INT_MAX,
> move_pages(2) can return bogus values without updating the status array.
> 
> As we only access user memory through get_user() and put_user(), this
> only causes trouble for the caller.
> 
> Let's fix it by failing with -E2BIG for nr_pages > INT_MAX when moving
> pages, as documented in the man page.
> 
> This has low urgency, as it requires an absurd nr_pages. No need to CC
> stable.
> 
> Fixes: a49bd4d71637 ("mm, numa: rework do_pages_move")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

