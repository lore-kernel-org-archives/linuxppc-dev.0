Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41930606A32D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 08:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=RTNdg10J
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqkW572rSz3bbm;
	Thu, 17 Dec 2026 19:30:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::829"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797496225;
	cv=none; b=FDCQ2wsT9vSwB9St3xFCDcILrNd00I5/kfIGVtpj2xYdesFXG5abn7H+wFlfwtjguHKCWTP3pFc2HtGXN+ZPZV8FOZ6ddzlMyUOhjxxKDf4m5IkDAxjRfI9vR6Zu7KXpRJZkH+JCd7y9slhIobYmXEG0th2U3wf+DN2xo9CkbB2fUeMg8byql4DCxGg7tmIuptMOpyVofyS+2g6TSkEnS7pEEKQmwyonU1ir9WgGD0U+eUOIDlCWDXKYUqEP2iptqC3C6BR5zc+we9it7MuMyW7IO5R2VmtWvm9x74zB/7EBhjCY4ZMepl3S6PoiXbBcDt8NH5n6Uut3TLINE+Mcwg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797496225; c=relaxed/relaxed;
	bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=RfYxY6jUubt2PJDNEWYArbWPGf2PpaiNX1r1kFYsN3dIGSSdSZdHbYknJlAQjBsOuxwdbhQO0AXlEwOAHqhTtp1yny1s1dJ5qN7CQjZp1sguyN2zQmHcidlJH5d5nd38c6uIpr3szEwD5A3BIKw+0PUj1lVVq9Tl8D20EhcIxJJ9dRoE4DWLbk0hgf+w56NorOzrZIDCoCpsAnJVFZVHhL23kinfA7Tuvxsu6L5bMDYvv6okL6gjv4zj//g5bCtjVACSC63dQojANcWUiiATYdxQIlbZkHeENgPaeSUbF2sBA/J6zdOem7uvRs0VpXz/28LFFofBm+w2uydwjLrjEA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=RTNdg10J; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::829; helo=mail-qt1-x829.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=RTNdg10J;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::829; helo=mail-qt1-x829.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qt1-x829.google.com (mail-qt1-x829.google.com [IPv6:2607:f8b0:4864:20::829])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqkW50nNfz30FB
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:30:24 +1100 (AEDT)
Received: by mail-qt1-x829.google.com with SMTP id d75a77b69052e-5602618c178so6249601cf.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 00:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797496222; x=1798101022; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
        b=RTNdg10JqwQqV8xALns6WTCdkmudqxnr/8J7REAIjBEBJOZOV5PQ2i/qIzYnYshCTQ
         NBiDCR76J70SW6msdvopAXmmN4CtWT1JTqCtXYOANPLv5qUB6HOb/D7TsaJg+7bkItY9
         a78Zk6T4k7NEYBDINc3R75EWChjncFH5vx5PW8nqTNc7GSTSQzLYyuv48Ix4zEqb4yqy
         td2R8XbVlsNDF5X44M0PnQRLFCrTrvr8niaELw0wFzvHypB5l9WvlYAQcivN3pBxS0d6
         qsvqerG9Gqrz+bU1htWCHrcdC8qgz9LNWq0HGHCzoxn3GZ4uDisj4WqMDPvW+oO2m39d
         9k3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496222; x=1798101022;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
        b=Ie7ewF3ZDLSOKEzFO5TEUXZWcp+5a8gAsM5vZ4uDmb+56kUN5YKk93npoX5KGdhLlE
         l5UMeT4RmWcJFPB+BGSIRmGNAAxiMxfrmjSdE8YjkCfbXzjr45SlgI4AIOtIhscY4Yoo
         6H3F9E4GRtgdzSBaMdJQZnr+5mzxtFTlznCS28ioPZQgsrb/r3JalRTBkGGLpgnsPK+P
         //95cxsquEna462SANl7l9kIYaeezHAMpigSOcZKSbTaJ2vJLduarUI3OAqniIrVi20E
         cNvMfbKNd8qZ6VKUqWfVYN8TziS9XmBT91VskkRcnGIzmA/eUwCBMRxyEBhSEvi1jHBm
         X2YA==
X-Forwarded-Encrypted: i=1; AL+hErF+Xd5eDaOo1JrTAiwWKv5sqQgNIE95uajlMx/v6S1tF2kqjP2JAbqP9UqoBk5Q41hsK5Bu816G+x8XksQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEgrrv38f17HcLti4Y8BIy+V6rWg+Dv4tyM46xJMzcdXW15bC/g
	kBQOgkHn4M+E5vSTTcH1PkuJ11DDouhKLcF9o+e8MBV98QCgqq8VMKNoTRvzgnazPLQ=
X-Gm-Gg: AZFdTZeG1ZSn0jEAG2Dq3uV5GENpGUk4Wj0OzinY0O8UduA0fC6kMxctlTCUqDGwudH
	/tjKfck3HqVoVUznxEIT/X3OWrtBJPKa5c9Qw01nVoeJdT745zuMXsl3ey1rQU/HiBv7wMvz7FT
	Ojd3L02+PHLVl3lcINviH2Ikj/VWz5y1Lomm3n3jq3XMuxrAycloeMvosRnguTndaCCIp/1CZgK
	nDFEODUUed/yUZy88nJHvkdT0Ro/XosCtKW8h66m/gh7KsWlB+R1hrskg3SdHQQreExVmqyRNUi
	qL6Up8qcamOnKAOgSiesjYYN/6HoxEucxml+WWURBneG1KEz6TmDNrWlL1VPGUt8nUY/b5zkAA8
	JddbKTpM4aeEFBU5CtFGk1dMk3kQoAwrh+i0UXFmVCK8/YSH8DTcE8F5QyDR7f0mUNuAdpCN/Ii
	LaCE4/zhyF7MSK4IBty6hEkfqYVW0/9VNvL1TMcy7sNNy5tn/V1bFkObx+0H8yTRBUjGLwj3hsM
	ZfgDYSOcD9QAvzXhyH3eqp1w2TBIncydO/FtR5BxTjDkAc6fm6z5bt7OQKBLol2g1CIFrys7xQM
	ptfd/4BUC1aBRwSxI1qiTq3XtU6So3vcLlgosP7dwGrLqQyb6QK+ZljD/biBBQLjyf2C9N+TmmA
	+Wigh9Vhs0raizREnElEYpvmTEXc=
X-Received: by 2002:a05:622a:313:b0:560:3e17:2d50 with SMTP id d75a77b69052e-560508e93edmr13182151cf.2.1797496221608;
        Thu, 17 Dec 2026 00:30:21 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm38513086d6.38.2026.12.17.00.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:30:21 -0800 (PST)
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
Subject: Re: [PATCH 12/28] mm/gup: fail memfd_pin_folios() if folios
 overlap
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
In-Reply-To: <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:30:20 -0500
Message-Id: <179749622008.2329398.9076644073235406422.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> memfd_pin_folios() returns contiguous folios: each folio starts where
> the previous one ended. Existing callers (udmabuf and iommufd) require
> that we neither return holes nor overlaps.
> 
> However, a racing truncation (e.g., hole punching) can remove folios we
> already pinned from the page cache, and a large folio can fill these
> holes. If we then also pin that large folio, we return overlapping
> folios.
> 

this hurt to read

> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Otherwise, i was able to reproduce this with some targeted kprobe
nonsense that shows it's possible - though not easy.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

