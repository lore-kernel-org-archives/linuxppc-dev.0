Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470C6606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lco2F0BS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqdwq07kkz30WT;
	Thu, 17 Dec 2026 16:03:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::72c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797483834;
	cv=none; b=e24CkzeN+O7pK9AiFhp3M05itWGpJXDNIsDSiffh1y3r2XCLKN4lD1SmwdY9jTd5//kP6fRLkIDBIkblopMVt4HmsiqSx9D+Hg4riLMVyVfWWgIUUOI2HcFEdRB59IvOKJGNwWb8Ymaal0Gxo6SBtEzSc3zjcaRZtj0r0OrghKzs8Z3u43kQr/8H22l7lsJ/qbXCRcztYYtwV9tW3/5cx06tS6HphuADt9PcMvY2ynJxP910vcpUpSzP04Vuxs5jzrmEIEMVOdH3nFqaYOVC/QyoVNwqYw9It4fTcR6tKkYxEvQo8gBeFGKBeIlTwsLoxxMQJR06EaFeWrLdACAklA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797483834; c=relaxed/relaxed;
	bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=P+DGb1qjl/selWRYCnBEadqrK7ZZLZk6UKmzdYcLZorbVo0k4UghE5ot2ZBhTsOGSIetqapXedZU8BbrZLKYPb387FYEEnffBr6JUoLd/3iQAfCpJptLDU7DgeNSjoP5RiqoEllSjUkmv1OumDVShbJobtdWKAs2EVZd/tr+OIb85Cb/qW0ANh6nK1F/8o5MgMQ+gIWumYjGp/KDQ9xJFKnA0uFIB+awOgJPo+qbX7hX3Pz+ZTZAVfJNshqHZuAx7+5vCbMOodLyhfWH5AVLNuD+pnVRKfi3Fw2NxF5hkGxbzA+nAM7VkJ4Hg2AUy9JRe5ZF+AiVi4aqRdvSWucb0g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lco2F0BS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72c; helo=mail-qk1-x72c.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lco2F0BS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::72c; helo=mail-qk1-x72c.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72c.google.com (mail-qk1-x72c.google.com [IPv6:2607:f8b0:4864:20::72c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqdwp2D9Nz30W5
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:03:54 +1100 (AEDT)
Received: by mail-qk1-x72c.google.com with SMTP id af79cd13be357-94c95320a9fso48255685a.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483832; x=1798088632; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
        b=lco2F0BS6c4OinzBcnu4thq01ZNmisMsGbiXioXotnybwdZMIhl+vlzpq8lgiFVRi7
         xwgb3YDj7YdODElyu2zntY43bGdC2RxDv4A/BNvegS35BKGk5suQvO3OKQjSkJJ8fPsH
         /96RCmv/Y6rh/QrELY16NbBP7Rg5X13Gl++lCUggWDnjXTmd59sjd7LSsOokXBgJ2K25
         bvRCaik/rA5u3i0ChIUR1wqFo9waC09ql+z8M6WA8laE93EcLEfSSO7GY47Qw9Rp7NVo
         Qs7TUg534IFHsRZNhBJNnPk39PB/X1L3BG1ZjEpjH7vP0Z3EnN5N8mPtTGguDAvrEwlQ
         sbeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483832; x=1798088632;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IbgTCrre7XRaq4b3lM5hcGlLyHVibKVNn5uA2wWNqaI=;
        b=g1GXUxDbE4RcFOfmnvts02cwWwOdlevG+VGJkwvKTvZGCBAouLjQwKlkjF4BWnbXfK
         Qv4kUFcENWxxZuz+tOGE/rg511qtytz8/39xoOGOeYKWIuC99/WFZPSOYOQB+y1LdZhJ
         /aUvZ3TD32hbEUwZHAW25Z8WCu/k5qV1VYA2UsdKLTSE23xHS32YGxZnRe1y6NusBvqL
         AdrST1+zIUKTgClEMl/D1r1gQmnA6lUaElA4SAcZko1nluWvu6klIcIckaVZXt77KRzt
         SGQpddmYJH7qVKbC7PrPyRsxSMqb76h1ZhOmzPQrrl2iZdfG3pj7o20pz2RK2XvaYSRD
         yT8w==
X-Forwarded-Encrypted: i=1; AL+hErFmFWcV8Ty0YGajy48cn5kyBU2gUJbC4HogKoG7jHDqADEnT1yisUdSlRkFvxsY4giJg3L+KCMR/sizWaI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEvOKKI3ZE7P/dN8V7Slph518kasbhIU9HZg9oPl1WswkQbzcV6
	zkenCFqvkBR6Bqn7uauzZKVQqmVilGRdmIRSS1F8jJR+IZnD7+X5V/rz/wf7wwO36r4=
X-Gm-Gg: AZFdTZdy67nEi7ckiUJ66z1nMMgF5uJZHeuMoJH84jaj47t0QY1buydzVvCGCxZk2/U
	9bih9Zq2IqKjvZP1li8lcv3zuz90nUug13NbcSPUOJRaw+6NUvHPGc4F5wuGTEkxC82BKmRieJV
	mfh9uKEDQ1MIY3IVl5em7CnFjmhBJJBXPPcAxjH4C5sapExJyog1SNE4UMhK6qwajK9dhnLBQTd
	gw42TXELaO7zH9AZQe1+OFdIVmD/mIn9lYVbDOOaxA6AuufQTAl/XGXHk3eVOhQZfEWRe1lgzin
	qw5Btu95JZ8Yf7Kr3Ed2ILU4ma05j0+iCT8xJYVLRBBwEJ8X9UQFukyAMztPTgYCflKu5GdEn+F
	AXaoD02D5zRwvtMFedRefF84pv1kX6Jsuc8x5HXIDRKxLlKvUiNV/yhWd3vXM1UPTi2GycfyMWq
	FQtGOjkjZtYn+brRLgcHbZhD0hheUBnvzxU+rAaq8tFF1h0wPsmKyLd7LjKkZEYgCxTaK3RFFJa
	9oQgV8L98N6xgGTD1vYBfuXR1Fh1njVDsezmUFcc+rw8pWu4haVCI/rnYXks1i7R2ljNueKeOY7
	UcO2SxeChwkHLOet3V5XRCwjgUdm82IN/R4d/AWGT1mnhEZ1mPNgICgK1aalQx5AjCR9VY/mEdT
	ow9ilr9OaAqDjbjt2MctEcMsOBus=
X-Received: by 2002:a05:620a:400f:b0:93f:3120:6c6d with SMTP id af79cd13be357-94f120f335amr111864885a.35.1797483831858;
        Wed, 16 Dec 2026 21:03:51 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd35fsm35832766d6.23.2026.12.16.21.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:03:51 -0800 (PST)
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
Subject: Re: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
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
In-Reply-To: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:03:50 -0500
Message-Id: <179748383039.2329398.8246917715268221122.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> move_zeropage_pte() installs a new zero page PTE at the destination. If
> KSM placed that zero page, we lose the KSM marker (dirty bit), so the KSM
> zero page counters never get decremented.
> 
> UFFDIO_MOVE refuses to move KSM folios. Let's fix it by refusing to
> move KSM-placed zero pages as well.
> 
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
> 
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

