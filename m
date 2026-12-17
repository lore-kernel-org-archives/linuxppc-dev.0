Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B370A606A320
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=R+/OwI1v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqftk3G9pz3bkd;
	Thu, 17 Dec 2026 16:47:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::72e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797486430;
	cv=none; b=fZBjYlNTRhM5CO7XhPtYf0+2ezpmMZOqAyBYYu9VlFg5VfZ4xhJFOGjiocc93z2RMcuwhf1EbQFbLlsyIjjlMQaRGZFwmIwPCvWAluq0XSEkr8xhXBSUPcuvDSu5+HeJbt4iFJCG9oDkVYdMvVXT/M5kSAapQP+DzXRurt4tODLdllrUHcIp/3DU9dj8DYBbku5/qTD+RIL3gF0MKg9gNp3zYSU6RUMEFqbMadgAzd7L7Cma4X3uFWzH3AFFDNinjqKZTd7WyGfvHTs8phRQk25BF0hZIN62N3dqAaDHTifuV0bwgomMbZcruzcJUoeevTu5IO2WkB+uLcXMKhuw/A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797486430; c=relaxed/relaxed;
	bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=S/72VGzH29tXda4lrizI/IC3cl7iC2QIp2Z6lIALUwEHwCwzgjItWXK9xK7A24EkjRoheF3YCGySYZtgBNGGOZRwCjMHYnJadlLGY74t3ysmbK5fkzgWhqYyDCeWVF2F9M4LavXqEPKeQ7dzBuXrPvGBd73R7rkk/4Op0vvuo/73K0Dbl7O/6juD8EYLIoP84mrWKJTz9vE0od67JgZFnvM3K+g5Z+kHRjPTq8KUshTYZ9bSoKYLDn6YILrVwzlS06gIp6TtVSSRyeTqlB+/GqozYAd0/HipJFCfBfk+fYlMUgEroUg07SFeOil2yA1Fy0szcvKwRIcF9QscN31GHA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=R+/OwI1v; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72e; helo=mail-qk1-x72e.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=R+/OwI1v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::72e; helo=mail-qk1-x72e.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72e.google.com (mail-qk1-x72e.google.com [IPv6:2607:f8b0:4864:20::72e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqftj5GcLz3bkb
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:47:09 +1100 (AEDT)
Received: by mail-qk1-x72e.google.com with SMTP id af79cd13be357-949dcf80821so44528985a.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486427; x=1798091227; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
        b=R+/OwI1vI6Srp3dyaTHb4RlUHO++7BItrxN8Dkv8eb+HFQitZe8USePJUlmK9JCpNk
         7rgXfCHx37sbIXLnr/+RAD4kMBYg7EMxzAg3qyt2V6eKUEbjl6y+iRkBy/udvAKyOC3n
         C7hub88qey/UgUtGuxR+xVji1xZsvaw1B/QztUEMZzGIMNjtWx+TDEn/eTYnKsuPrbvD
         TPRfWUE5s+4G5yJ7b5WrCSbR7K9HPqyeQT+HkgPuC/kVYVyOa0tBq18M6i9TwJFmnbQA
         3shC7HzLCNxw9a+2bNYDLVW9Ewx/lPJqGtYdFkc87iKvsRVIVtRtCvJGxuD8hlRnHp4O
         jj1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486427; x=1798091227;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exWge0Cxo8kzFelAuqNHrvEqzqTx/A0PwgXRYhOOiPU=;
        b=ui2TmvNnJxJMBsOy49O/Ati/1U/HfoX7t12ITOOeHUhLwlSlCsRyWIzSABSfgQwg+z
         p18nXU3BQOlT8jLS3PUQ7wpMli7dPWjT3822GTgDZRx0ks9rxOKBS2PDFabwCg9sglfD
         vh3YMAFUwkLqOWw2wgeMKePzkDsTY/EHgd5L4GfygJWJAeT/SaVcZ9nJxCuKT/LhNMWo
         4IncqnQE9KeJylbnMD7hVrmO4JiWesOVObbIA3KZeP9rd6tssUe/tqVzGqDflTLhBnxa
         uB1DHazETAuuEd4MuVOXXLCbqjqPldkfXctrv6rISAg7RphKo7MPDcvU7kf4k4u8Ylfn
         QwOw==
X-Forwarded-Encrypted: i=1; AL+hErGdhdKJ6flFEcEJP5WgOfgGsQuvxy91vSGDXbZPaZ/xo00J/hx3ivqlJdpn6ydQA5mT6V2tlV3IwDrq3XQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHXDaRWRH1dAqtrpv3h2o9QJx2GemMywJQMy0wESnKeRt6ym5MB
	05Q8OmWhzrVQWtVjW7zUhR4KnsfOukr3J3tE4XpirlCCj2VSCrcuU7BezLE9wluBqqM=
X-Gm-Gg: AZFdTZfFZ46edP7VKF8LC5ZXs320g1cOdEPePDofcLoRELiDAlPZekRCPEJ6/G1zX6u
	Urc83o8QFtpmA+s8NtJ8yU7/ChN3qUgUJ38mjO89VFNFylacEmTVxpWE33agpd5+ncdKmU7xlOO
	kGBsVWSyIw4KcZLmSf6Y30/xmp/Qy2Dbe0wX7TCoYGODXSOPzJgF1gQTHGJxGF2sH8hgVrGvDOT
	uoFeorWSJOQv7OumXWcPkoJJf07tuNGtOjDa54Iok/h173QI1CicnE6YxUnaO4mVwDFrPgs9M9d
	k+9CGs/4WV92k0lqpvNwrcCS/NHnHCPUqnd3gF8v9AO0kqn9fXcStm/x7WQDVHRBp/8++TR5ED0
	nviYHB0aOWmXzK35yTmYtZ1fZeV+CNinCkGFIeQ9pLhRMOn0Az4DDWwyr/W7lbf7+KxgaOBZRxL
	kI42ikwEEpuhYrKd6H8zbnOWzIxuFPEGu6mUSIrrsVvt72no0avTSTNv8zOQD8u/L8HYLheuPGo
	fNv2dql8z+/+FrEYSZmAQhjmYjYqLrD+CLiD4AWJ+RTZqoIst5Br9YgnIGUaHR5tWvSbSy6QF5v
	AusBR1k2VlFWDfC4Lh6ZQ3o2Ihr1Ks/3HrjogsF9CSbwzCpLX99HUfwkYgEybI07NU8zOu1w9gn
	IjUb5ovzF5m+ZqgZ8cR8U9ZSz76oxc7Qw/G7tQO9FoSWcLNMW
X-Received: by 2002:a05:620a:4544:b0:949:75de:b22b with SMTP id af79cd13be357-94f0f3280bfmr118339285a.2.1797486427284;
        Wed, 16 Dec 2026 21:47:07 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aec5sm343984685a.10.2026.12.16.21.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:47:06 -0800 (PST)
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
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <179748524767.2329398.3161392343075495502.b4-reply@b4>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
 <179748524767.2329398.3161392343075495502.b4-reply@b4>
Date: Thu, 17 Dec 2026 00:47:05 -0500
Message-Id: <179748642568.2329398.9929616419284630670.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 00:27 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> > Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> 
> bit of cleanup below, but 
> 
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
>

after another attempt - reproduced and validated as well

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

