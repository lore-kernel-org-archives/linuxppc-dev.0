Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C698606A320
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KJXI/iQr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqfrf1Cksz3bkd;
	Thu, 17 Dec 2026 16:45:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::72a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797486322;
	cv=none; b=Pl2hKYReef7YcjKHCFm4HsNrvDY1HCiz+t218D7+yoMkXU3Y5lDRyCB9VPATxJkmJAytb2CoYN0BFslK6wgy91jU3J1sdgLOEs8ua2H6XKPWGhTrjQgCxNXqwSib2MfaPzXyV0qt2hXjQjTjUDYPzOhRQk2tXqEZrZsJr83yqh52PPZs8accWTcx1m1WDQ/APiVyS4/KxeDrp2JIxcRUucLiJUge4WbzTPbx+o6C9Xh6WE3Ag4GGG8/q8nASTdHBILYm8CfLu0Cfn1yRCMvO47P5gfnchd1uftx93Vglro0bWHazm6FWIZt+ZDrFLfLozD371iL3NV3IYKEPfkJNDA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797486322; c=relaxed/relaxed;
	bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=HDYT0KNJO5GgMQg61QT70mq9P0dsJevgtW3LkbSBD6qY5ispSbPeq755/Jy/pvrsJRH7h293gWUGhvKvI7ncjAAnwuZKGK2SO1cuSR8CF828gYIs18Gh3CgRqallh0VrD8K4voEQMH1qe+S7yQRTC6kE2zYFxEQ0qzP2VevbpmqYqxz+PwX97CkDoEujaSL7yDyFHq970YNyE3uDw03Q7+O4aOU7qWBuvL1qCjQMbyM+/Bo5v3oVz+0xFxtlg9sIjbUqwx8t9o40tEiOzUSA008N0QZ/26+UD7+mi/WNzgq8f2Q83R8Fe/TwzH7BSkcPMdY0PBtpvgO7AAdDOQlQkQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KJXI/iQr; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KJXI/iQr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72a.google.com (mail-qk1-x72a.google.com [IPv6:2607:f8b0:4864:20::72a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqfrd1fPtz3bkb
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:45:21 +1100 (AEDT)
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-94a7badcc59so42607885a.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486319; x=1798091119; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
        b=KJXI/iQrvxF2f9htAnZLopCrPUAhIehFMH7HN7y/gpBjoJ1s6GASfZa7oLk8pBixFD
         h3qwnN0LwKze/dqJSDF2nT7qtJ22CpPA4IZmA7ufG1rC8kDt6oNMvzbRQSntlXkOwhbY
         ldvvwpv6iLheG2WLPFOMpS4EQMysEYv2bUG9QH7H1EVFdi1VfnzSN26ljq4gUwteNLAC
         fUDs3Jz75Dp0s+StRyecCkQf2fO+Bua6hGuJjljAZs4VsaRcFnWekgXVegdBPsKKoMpZ
         1PPVUGGxu3aqXaLDIMnJ8kJFkuILQ3NsgDJr8JXFNkxappu+ad6nuEPx3nNgpbFnps67
         CxeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486319; x=1798091119;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
        b=vidtqmAEcFQbe23RxinxCXiUToPOrvuqkjOWvuboj7kV5DiE1D+jiVHU5ez0qIjPSf
         2kYiEl41DqzylUJsLEvAx/5WrmnBlPMZvFsN8W3K6ljgKChGqrdL3RuAAPDV6/LkmRGE
         UmI/FOehAj/ouaEfOzJ3fZ6aVo/WygfuFzWgPX+P720y+dtd7M1hPybFgbDu+faLmOJc
         GZXB7iPTmuhonfw/FwQruYeTso6us6iOmYVrsh/sUBDAt9pKPBScFpSPrEU1iBGxr3gf
         kTDWSdv7qdFSje6KJEg8VQocdPbugfJ3zG00x4sAbxvv5UwJu//2rFKlE3epskI9YT1X
         4iIQ==
X-Forwarded-Encrypted: i=1; AL+hErFXplW8JTemwk41IS2toVh6iF2EK35J5MpQGSle4A4jjxHYU39Kal06YceyGnFQd0p7Ayt2X017wagz5g0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHHIRpiEBkIn9MFEB260FshnLNqlzMYQI0qH3owcc/VClimfbA0
	+Kq2FqswCIQu7GjEqG71h+wRoMUZyLSsFNXLKhUwpf9+1i+wjkFbxnLlzkwjxiDK1VE=
X-Gm-Gg: AZFdTZcqQ71YcTHLNRNIgwy5vqDUodZulJZoL/AY5KACrCkEgkMp9zoZoWQQx1RlEvs
	zKQnpbcv/+aCZ1W2SDLOsSRm4de6dt/mKI8ZMJCGYzErLoGzsfsS3+8z+Nzma1of1K30VATYAJd
	Sy4ARjypcpgYe3Z7C74eGgTkEMyvgFHw/boCYLcbiusRbhVo4/IBLtPvWLXsyuqTj95+aBTg6BF
	fw3J+gf259pkE8bJbC9EosJZwY2uT7EPgP8FNtYvN/5qnIeyvxvgdYHF1jGJTgoA72m38uMKtnO
	AFND3hYJ4LZ2D8TiEEHp5SdeLlvuWpxoXfkIKJ4rD9OxpYk0aCYwN/XY6LhsVvEOp5zp+9ZeVNs
	XwNqJOCGxgg6gkMPds6h9EBBYygx0C8Y1GpnlmYyEF2Ik++BZSxT2FQVWhxZwgW7FPU/GEXZYbE
	Ywo1Pqz49Ddnl2p6DO9nO9iZKLXzqyvo5MxX5g+jm4aqY0ZGByO3qNQv5RNAhciUqcss73to0K2
	fi9eF/EAvq/RuoWc2jvMkrUHm5QVuh+1Qzj0dgNApN9px2cGpmahP2V65VV5OolnBWUdcg84TQZ
	+udpogzM6NleMeOFWoKD8LwRs955lzKRN1Rr4D+wQaWzBV6+NcebaKsPVZYH3zGar6X0VtfuboW
	1CcxlTUHpPihlbD4zqTVM/cEKY9CM
X-Received: by 2002:a05:620a:440c:b0:949:b9db:f736 with SMTP id af79cd13be357-94f11c0e532mr114988885a.25.1797486318648;
        Wed, 16 Dec 2026 21:45:18 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e9290be89sm134552385a.0.2026.12.16.21.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:45:18 -0800 (PST)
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
Subject: Re: [PATCH 05/28] mm/migrate_device: account KSM zero pages that
 get replaced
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
In-Reply-To: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:45:17 -0500
Message-Id: <179748631706.2329398.2388310753287058594.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_insert_page() can replace a PTE that maps the shared
> zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
> page counters.
> 
> Let's fix it by calling ksm_might_unmap_zero_page(), like other code
> unmapping / replacing such PTEs does.
> 
> It's a shame that migrate_device code duplicates core-mm code in broken
> ways ...
> 
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
> 
> Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

