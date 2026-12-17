Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374AD606A6A7
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 08:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CZsPVUwf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqkr66m8xz3bcP;
	Thu, 17 Dec 2026 19:45:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::72a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797497110;
	cv=none; b=hqYbA94gXy22i8TfZyDXVnSvwWDJ+c7DpDZFFEeYhQepFr3JHMIkRlgNcJ6qLa1CmVwsDD0JU309Q//IisXhIOPRbrCRJq4izbF7D9GiuIKahVYtXQtv3/N+mc764X2uCcF52vEosuhK+suuKk469euMjNX3tIwxjM9uXH490NSoYavvxIil1kX3oMbjAL6mLg3/JxbN7v2OmjhUKvQRpqfw2j5b/86A+g6qFXLKaQHmZfOX2f41BHVN3VoYBbZjqQNROjUfY3Udk4R+rsuJmYtKI97aFdOuXJaDJWXJemKJS8Yks8F5PNqhF+Th7LRsxvweBir0ZZ2nFm59qjkCww==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797497110; c=relaxed/relaxed;
	bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=ea6JBrCTNrtslDzO6JzFeD0VGmHhmHJTLapXxBZcijNtWn7Ss+l3WBszqGDU/5iWUt/s7CftCfFQww7f2GARZ3OpMMAMHzWHeY5cXvavSYafkWx0TorgjmPfzRpS6HTI68PyV9393VSyhy0NOzjJqCiQopr7UDL+IcF5Xt7QM/glaZ6L8E/mLRXYLypufcb5CYbHwNQ13GvSFNiSXfwGfZM0TJEQZejYN9KmyAPwlrTnJde5+Snw8eJqIzUnmBGFyqjiRcwav6I//xCmlq+wUM9twsXaYFTvggEMPYYGc7nUMhbthpW0N3Gageh0EaOi5oOhRCr6T9K91pAtwjuq6A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CZsPVUwf; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CZsPVUwf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72a.google.com (mail-qk1-x72a.google.com [IPv6:2607:f8b0:4864:20::72a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqkr55x9nz3bbm
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:45:09 +1100 (AEDT)
Received: by mail-qk1-x72a.google.com with SMTP id af79cd13be357-943e8d35f74so61149385a.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 00:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797497107; x=1798101907; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
        b=CZsPVUwfMT3S7URmLcldFgrAcJxw6kH4x6IXyvPi7iDCR2A6X133hWdPdcOOQlS5lu
         +VsCJLaR8yHVQRkFzck+N3Y+1Az/RmqPo6wLZAyvsuE0CcuwGMAKYvSQdLVe3Dr6zZiJ
         IdUtKb0lOjnxQZ0y5uXrsqzJZav9R0DcfY4A3QgEp+lq25+5fPTRJqqxQI2xrxj4tXWw
         /jX2BotvEa84uJemmiJxlpNegmRB+HRUsRvM5jC2ZxjAhnIXbKMucxwGZ4wsiM0+X5ur
         pPloeiq5usPar03AXwjwPDs8pmAEdUpo09m8E+kvunKY0MZ9xcq+QUijSxg4Q+Fa+5uz
         +gPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497107; x=1798101907;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
        b=xIYP+ryuKa5r41DinNJfRrkB2l8gKgOodBUqDP7itOmainTXUEAAFzg3qwWQKlGEjV
         nroA9X9TTkyD44plAVp84rMSxr0goaVF3+pSX3SiAAdi/lcJTL4cG9vN2aVvpublB8vk
         M3hmB89SuqL+EugwB0dDhum4UhjP7EAUQQNU/QiPQ8hLkXUlKLOsKbTfjuJ6qefnWKjX
         azUaqXNYVLY8r15wgeaLKhRsgoUL6IABEUmRcmA/tGR8ixR1664RdjIHlmOiUPMY1KaS
         3v5NpLUH41mYGQrPDpvo3i1zClu5YVC3IPLvg6Fmud/UFapA7zdOZpoz0ds4AY+dGi7y
         m20Q==
X-Forwarded-Encrypted: i=1; AL+hErEDGo9VKvcAxZRkBchmu7W8lJAOiM7ZAieOsecPzqWm4QSN54Cs6Xed8aNw8fdWXjqw+x12fQhHzSfhyZk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFvywimoaG9TvYBnGd+x6JF0dzYUWQACCgXLY/fxojG6wD3arMU
	XXnZr/eawf8z6eqDbDOET42G1/bvSnAyfY5bIpRbXfIIFHxgfwKqgfaZ0ZaFIu9yzes=
X-Gm-Gg: AZFdTZeZELm/QSKY9KcsJC+7x0QvWFL7HkQuQk7uzuDsVbv17Fn0iUl+VJVKLkRFvL6
	6A6sP2Ur3OFvWZptK/9c1SJaMg4rmFbBHI7vH+QoaNo6zK3uON8kTyTPCfW0pRpItQwdYNwldaB
	M5zA1xFJdW+94YvnalpbC9noIQASFr727PZKbXkvbPpufGiSJ0rgfUovT71eEdZZBcPq5koJHcT
	heOmImKP3S2OvHCJ6yHQhDKnwqUTu3/D3LeuNCHth9KIzciwpv/IX3vyGIqRSLJk3GlcvsJoYd+
	pmbWlMSFvvujPhPy+s5KEXXGcBmQYYQ5aCEYk7ccdPzrBJZwx1Cr71HchgieMbcMCXEvUuYpa+3
	i+/bbbns/aVPMyu0jTPWaEyi4FqwKOW9WsVSJjI/VLyUCWBD3o+Ht9BfP4mAAYdvPADPTC5/Y1h
	KFfeI8ctxkyOHmm1pLBuhGeRZ2BWSGYCez0KF1mH4/E+0oMlFmvKmUOwkuJJIiHRqrWUjZlxwEJ
	9AT88JwWrqNGwpFdjTvznmXp+7mDWjL8ASTq/gTJ5sV/sNHzCse8hfobGn3MNllhFlT0N7qsWCx
	ns3kH/NeIO99QADMMoFDU22XPcbMqcsNoZBOx38ag3SL7rjZa/sT5NhcAfySNq63/ZXAjhBTBkU
	cgnbX0SH2paUCFhgNtOp4M8lQ8Po1AeYdspAtTK+NdTfa5rET
X-Received: by 2002:a05:620a:2947:b0:94a:7665:6ea3 with SMTP id af79cd13be357-94f12aa89a4mr161271885a.48.1797497106732;
        Thu, 17 Dec 2026 00:45:06 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63e14sm376234085a.13.2026.12.17.00.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:45:06 -0800 (PST)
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
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before
 mapping the PMD in UFFDIO_MOVE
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:45:05 -0500
Message-Id: <179749710507.2329398.4667158629337819311.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
> 
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.
> 
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
> 
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

