Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45699606A689
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 14:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YGPmt0nE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4js6KP46zbz30DK;
	Sun, 20 Dec 2026 01:26:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::ca"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797690409;
	cv=none; b=ekzpeIWQqBXHSch2vhgebzzjIRapnh8qLeL+eakN92haXlVJnDy0XyduAyNj2TnCCO4YQwqipDYch4Y+4ECnMQsOWQp+sjL+Za7zbS0Jx+vG0ImcrvP1P7j8RkfF7lB4+62s7ciKFJHzwwR9efz0cAIm+V7AZ2bN6XP48iFM7UtiWGCEB7diojeEwfUgWolIV52S6Kqt+BvbqcXNHA2E4iEjFtPFiBdB7Vzwxyz6O2Nm6oX1iWVgmnVTnmj2DBxrpZXgVbX7I+RCsZlQvlFvW4HXWDyPYlH5BDt+X9LXqavawMjYraeOWp54B7nLJst82eypWIP/z8uJjAFp4uKi6w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797690409; c=relaxed/relaxed;
	bh=Vb7xdp7gwY9Zx7qdBxQFOD5AyeM89d5ChHoyI3hHcug=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=K1979f/PZA1dJruZvDQbrVEvSzVRBZ+8GZg/hPZE54SaMSCv4N1RYscOmZm+bHXXAMinVe6xnhKzMTf+zq6lzS6KLh+SabnqEB5+dgPxJlWSFAVh4BD8jseOm84bHUC3EfM4zULCUlfJRrqS/MN1cKg3bQj/XAyYH4xkihPnGBRn7kTERSc0eRKWh1PhoitVUZGwX+KixiC7rUwAyxi874pnluipB4hssOoRZV2NdKWxZTxA7Pl6ONav5D/mfYYcwuIBzkpRWrjy7zUhrRf3JEckoxJkEqEm85dQ9ICYpDi7mqVwwqVSeF+mJSrgf36bhKmDPeRgE75hwAtkjkpj0g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YGPmt0nE; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::ca; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YGPmt0nE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::ca; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-202.mta0.migadu.com [IPv6:2001:41d0:1004:224b::ca])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4js6KL1ztRz30C0
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 01:26:44 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=Vb7xdp7gwY9Zx7qdBxQFOD5AyeM89d5ChHoyI3hHcug=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797690384; v=1; x=1798295184;
 b=YGPmt0nElQexdQaw91tMRbi+QKCbumQPItPtFTceapfBBPzwrv8xqJa0bmvzrd/HutmzOlTf
 ru79MfvI0VQuvPXferJ6mNAsD48xACyqH6YvZEEM9GmCnx9JfbDEpj+tYMc6t7YEo/jydV7iQ9M
 z8aIoMbsSnhDuM5hHr7iuqO4=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id f207ec7ecb364f19;
	Sat, 19 Dec 2026 14:26:24 +0000
X-Mizu-Trace-ID: f207ec7ecb364f19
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
	mason@kernel.org
Subject: Re: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
Date: Sat, 19 Dec 2026 22:26:17 +0800
Message-ID: <20261219142618.46426-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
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


On Wed, Dec 16, 2026 at 09:03:06PM +0100, David Hildenbrand (Arm) wrote:
>From: Chris Mason <mason@kernel.org>
>
>The page allocator clears the page flags when freeing a page.
>For ZONE_DEVICE folios, however, zone_device_page_init() only clears the
>lowest flag bits when a driver reuses a page.
>
>Consequently, some flags can survive. Even though ZONE_DEVICE folios
>don't participate in LRU, we can still inherit some flags, for example,
>during migration.
>
>For example, migration only ever sets PG_swapbacked on the destination
>folio. So if a device folio that was previously an ordinary anonymous folio
>(PG_swapbacked) is reused for a MAP_DROPPABLE folio, the folio becomes
>swapbacked when migrating it back, and reclaim swaps it out instead
>of dropping it.
>
>While setting some of these flags on ZONE_DEVICE folios is nonsensical
>and should be cleaned up, let's fix it by just clearing the same flags as
>the page allocator when reusing a page. Note that we have to keep
>PG_reserved set.
>
>Reproduced with test_hmm by migrating an anonymous page to device
>memory and unmapping it, followed by migrating a MAP_DROPPABLE page to
>device memory and back: according to /proc/kpageflags, the MAP_DROPPABLE
>page is swapbacked afterwards.
>
>This has low urgency, as it only affects device memory. No need to CC
>stable.
>
>Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
>Signed-off-by: Chris Mason <mason@kernel.org>
>[ david: simplify description ]
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

Reviewed-by: Lance Yang <lance.yang@linux.dev>

