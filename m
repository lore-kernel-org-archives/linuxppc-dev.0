Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63046606A324
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FXsU90/2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqfw219Ndz3bkd;
	Thu, 17 Dec 2026 16:48:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::735"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797486498;
	cv=none; b=LfhFO+Z6vSKQ0MStJGVA90lp18kxu8VHn+uaaWyAj0wsc4QGEj7dhgojd+WnTnVM63cqutRTvgNG7XC9u6+qToZGgyXuy0HrXL+MXuJenCw9C8C7jURQq3pZgHWaVJF56zuBLMRvn3sk5l0zLt6ZWUok7mUinAT8poUUKAa+LFvwoxyxPjXmXT2J/oNmwe7u9sjV/QlZSCQNFeQtWhTo/JkPVDhzbj8hGetOGr6cqKSkdD6kvNUIe3JXidgg/TBw7y7GAlDs+/Z1eyb74t3WakZhn2jGs+8w9EeunzZy+0ca62YgaMdjDG5hKcuXiwMppNtIOlR/yDnf0YaX0+2i4A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797486498; c=relaxed/relaxed;
	bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=lMbTQk5WCYvbNUUEWYOD1yWdqDcM8gbDFF5ZzLC9jh/rS0il3tYUT9o1AmDMZGhnCiFOh4nUYbRZKGupa5Uykj5rJ7rfw9sqS3OuNppMY2mDuIblNlLNLG4IqAP6cQU0qq+wS0BjulxbPG0c7QYClG3Tch3dbdlhf1y7COPBWTWX/2MZhBwAsOtpz7J2DWQwcYAUVGEWc6fdlBuY6xBdMz379N2NIpP1e134C2ByZWnbtufWluy7IM50rBnBvHRHfc/1J7mrvsw+EgfXFFafEqFXsYHWR0QEYNZxAJzLvT1lVBR4wbAZotpTKder1Qs2PguEJUBwjdaxHCl6xj4PZw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FXsU90/2; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::735; helo=mail-qk1-x735.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FXsU90/2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::735; helo=mail-qk1-x735.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qk1-x735.google.com (mail-qk1-x735.google.com [IPv6:2607:f8b0:4864:20::735])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqfw129Y5z3bkb
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:48:17 +1100 (AEDT)
Received: by mail-qk1-x735.google.com with SMTP id af79cd13be357-93f20b304c0so33951885a.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486495; x=1798091295; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
        b=FXsU90/2EFWD4grXWr8eeXfGhEStmx2KKeaQuEuiMUR4abnkBFdqSRjeiABstY8tyJ
         hwCgdsBKm2oidMkSoCOmXmfLjAq7juUSlTNmbmPO5Dsm+3pQuAYpna2VyoCAX4T3WGXW
         OhjCwgQXU5zV1CHoe5Qn1fRGX/pPcD03gl06K0mZXNHBTyYsETPmeg+oVIsnf0mt7Vu8
         LRm8Z/jXEYSa3bXBCnV6rcir/9AKAMyVbYf6p4OD+XjACBrUUobtIlfpzgUfC/JUxafp
         oEJQbnmN8+VVyNeNl/feVoIvFRChmCZvd6CJ+deiJCZ++nBMqgj0CnHuh7h3xr+0qiak
         muJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486495; x=1798091295;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
        b=jU6sM0yQitLkVG4rorIzyhHmHGrLD7JF7W7MckkM6ZkZgaupXUvBLRc4gzi3rdk+3C
         7diBs9OVQIQDIuejzwGAUtvQTPQTTxdPktldCOxHKxpU/SzWjOLbpyMGxfmNSJGtSkxw
         /BqHncK5D9OorAAfSSSr5aLDP79g0fveL3a4RQVDReNuUgNaRxSTsPRg/VHJycUXuofT
         3RPWpzCeTUup+CUeXCeredP2X8wlh96xNBrnAkVf81WJLnO7dW7NVskklukPYIh5C6zs
         HbRvgjAirHUVe+C+eJWk3L9BiND70pKHx6ad76kSxAcZ7Xr7NMK+CYPnasKt1SSD+DfN
         bSrg==
X-Forwarded-Encrypted: i=1; AL+hErE0C+9/2NA1k1H+GljqnN/4+e5DT1MsaaqSJrSRpy2h6IQfH7erukFS38gxZVu703/IwmZhmvkQGV88OzM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFai3ea0MUvYhETAcxW8/NpSPox3TJzKiT6zcKMS66mkQn+p8uG
	Bz14jrnjpm1xfy+KqqoPNIa5LG3Gay/6yGix+j6s47TFCGjzL+etF6SWP0pS2WaGSAs=
X-Gm-Gg: AZFdTZcLimE4ZPaVQnmTPWOaVpUswYr17ctb7UC5MShnKfRZNEt/n8ouP8El8FU9LAG
	c6QzXkB47vnTj5K862l8wKoPvZejNQSIQA2a5c5psOrozTmsJcZd55+wyAGf8UrXqpkL1vjCo/E
	w8VqlMT/uCdRmbK+4yeJqHoJwvH8eQ4/KH7OBVEbFp3qXbeAvhV6cKIzwYGN9OWLMhkJ0s5YT71
	uqM/LlSKeU6u7YNDH5nRY126TDC0YhzM78qSU6tR9kJp3YPueehi8jvRDCnsGnnCGrmsfTfGxtQ
	77mL8x/ctxxcqkR+XyRJkwUTEbomOg5cGHeAQNoSRK90ZthmRjAJr1XUdo1m3YE7uz6uKCmKbeT
	lHv5oK+Avq+14lli2MUEdg4haF7PKATocuztoLw7AzBcsMEaDWGECm9iA/Skk+6mqWPkus186K7
	nV1TWH1ol3CaUwZ++/UkChUCnPdAvKeVMcnKKfiKP8W38cczSF0bRaMB53VdO/kQU2jtHKv6mQj
	6NGjkpNQufFiwYMQydANgGVFQbhO+MOG62qM7ZQWtHbNKqR48kMb9kk5Ttp0Ur/cJsvB0DN7BpF
	ncxZElJJAJjdT7of7ms7SGsFeh0WliuIFUxYDzuzmME1g2JxwTa/W76dmgWUA/gEQ9pQGQBD6ry
	00skOkmTuZ67lKCt5/i0GNCId7q6eEkncsFvtQAcnKyLOtGgq
X-Received: by 2002:a05:620a:4407:b0:949:caf1:48d2 with SMTP id af79cd13be357-94f11ffa43bmr109984585a.45.1797486488200;
        Wed, 16 Dec 2026 21:48:08 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aeabsm347008185a.7.2026.12.16.21.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:48:07 -0800 (PST)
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
Subject: Re: [PATCH 13/28] mm/gup: stop populating on a fatal signal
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
In-Reply-To: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:48:06 -0500
Message-Id: <179748648671.2329398.3708916195913146178.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> __mm_populate() ignores errors when populating if ignore_errors is set, and
> simply continues processing the next VMA.
> 
> That includes -EINTR, which is returned on fatal signals. Consequently, a
> killed task continues with all remaining VMAs, getting -EINTR for each of
> them.
> 
> Let's just stop on -EINTR even when ignoring errors.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

