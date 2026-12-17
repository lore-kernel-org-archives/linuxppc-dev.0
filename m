Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C238606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 06:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j7/+Bf5b
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqhFC6DGtz30gC;
	Thu, 17 Dec 2026 17:48:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::8a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797490095;
	cv=none; b=mWQWr74X9ZYPoKIB4nBN+s9tZdVe2H2PLO0aCa855/lPnPDRIDqHaGbi5wo6mGfouWfYa1eGT6kotUG12o5b4a28Vmf2skOOQ+8y0frWGtOwo2Dce5gOL77WSI3SlqOPhQSxiWH/1USblsSNNffDdoXR1RaN2FrSWV9ntQFQSjc+8DUN1KYFBZKPg++Mz11n7FvljEt0WGDygsktkcNHUXytsB/TXKy+yHil7AXxieYaRS1FfTNT/1u5NNlErxVvqMwN8hP+ryJtWD/3G8z72JG91iFhpuf180xYHNUaC2+zOghxxDb5SWOPF5ZKHeQ+keJp/4JO190n2jdCH4T8Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797490095; c=relaxed/relaxed;
	bh=xHY0y9t9Xl4G3lo2HRdNY9Xfs22WaVamJO7kwu6uwFY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=EhlesZU8ii0OEiRgKvq9m0spIJbTdwl202cRMLM/YIfawwV6lsMQgP1ZQNY9ALIu+hoO2w1n8NFfCTAJP7P2iFbUs4RlJmi86PHHd3vgUejO00Zsv2gOkqRIGuyBtYos4rMr8aBOau0OXL+k9fO/3JUt9mOq0G+/IdBtlnXZeSdnYYs3cbVLH9WKtOMmqJf/AfFDTGqVL5bfUofKplgGIpjNMIAqXBYCP46B2Ki/JXL0i5HBWlMVXHx8zWTwPvOWL6QgqPHowOnLDz6CTVeoMxGxdOgrkWpTjuGQtwLVzh2psXR0vpkNCx0gNjTIOR13CHW6kFL4FyPqcn8+uM9bdA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j7/+Bf5b; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::8a; helo=mta1.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j7/+Bf5b;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::8a; helo=mta1.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-138.mta1.migadu.com [IPv6:2001:41d0:203:375::8a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqhF90tq5z308H
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 17:48:09 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=dZAPdSkYzE5Q2r86+jCkoOmGk8QkUHz9u+7UpaFNsP0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797490068; v=1; x=1798094868;
 b=j7/+Bf5b3y5VeNcxC0EVLfGiLlVN6w/okMFVE/zCvOzem8dPZZ+zQky6HhZYhf5f8TyqdsDL
 IpCWWtMRb+DtQ8mmvHH59sYytsIaco+rywenbIBScgojFY/twW3QIDkBIZVGKyy4MUNlJOXuOyb
 Hjl+QRbp8ivn3J4olWXCIplI=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 0847f31dc5d44c19;
	Thu, 17 Dec 2026 06:47:48 +0000
X-Mizu-Trace-ID: 0847f31dc5d44c19
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks when splitting
Date: Thu, 17 Dec 2026 14:47:39 +0800
Message-ID: <20261217064739.65363-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 16, 2026 at 09:03:01PM +0100, David Hildenbrand (Arm) wrote:
>In migrate_vma_collect_pmd(), the fault handler still has the fault folio
>locked, while the function collects and locks more folios.
>
>To avoid deadlocks, it only trylocks folios it collects, similar to
>other migration code that works in batches.
>
>However, migrate_vma_split_folio() uses folio_lock() on any large
>folio other than the fault folio. Therefore, a device-private page-fault
>can deadlock with a migration that already collected a THP as a whole and
>now wants to split the fault folio:
>
>  CPU0                              CPU1
>  do_swap_page()
>    folio_trylock(folio_B)
>                                    migrate_vma_collect_huge_pmd()
>                                      folio_trylock(folio_A)
>                                    migrate_vma_split_folio()
>                                      folio_lock(folio_B)
>    migrate_vma_split_folio()
>      folio_lock(folio_A)
>
>No in-tree driver can trigger this as is. But two page faults can deadlock
>the same way if a third thread zaps folio_A using MADV_DONTNEED at the
>right time.
>
>Consequently, both tasks hang while holding the mmap lock in read mode.
>
>Reproduced with a modified test_hmm that migrates larger ranges at once
>and sleeps in the fault handler: after fork(), the child faults on a THP
>while the parent migrates that THP and the one before it back to system
>memory.
>
>Let's fix it by only trylocking the folio, and failing the split if
>trylocking fails. The callers then skip the remaining range, which is
>fine as migration is only best effort.
>
>This has low-medium urgency as we can trigger a deadlock, but the race is
>hard to trigger.
>
>Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Cc: stable@vger.kernel.org
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

Reviewed-by: Lance Yang <lance.yang@linux.dev>

