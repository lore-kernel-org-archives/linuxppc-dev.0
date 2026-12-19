Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEE9606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kj5wF/ho
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4js5yP60Dyz30DK;
	Sun, 20 Dec 2026 01:10:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::ae"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797689421;
	cv=none; b=YLmhr36X7webQagdDQ7XFlTCmCJcwPYwRBaU1xsOU1ZHZzLyjmCtcmDsBnUSVt8Il3ASeh0lgaI7aGAtEr9w3J9AqqkgA1xTcSXGM28gKU9vImvgaSP9IcvvyZd6rc0kssrGXFn8PGFpQUCaMy/ZMA9LEJjaeS0tThyjIBTnsGdMJkL/RuUBJ2ncBBbe4C6wHZDn5YfqIQTJjH/scDaAs18rezX1iVvYpb0RrNViRzMzgUnWcN42gFVihNXX2grYG3VkCbLNz7EQNROXRIhCbuOVlaTNyx43kBu7FJm1CEwHj+pzdR37kQRNV+5SBxpDH47wQfuFVFcYNVb2yg5MWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797689421; c=relaxed/relaxed;
	bh=2SvrHwJz63h9CoPFnDy3jBuewA9Rc1hHWb/Xjy113bY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=LZP0rJPF595DVD8Uok1Eyike9O3OrXcvyfmSNFgUEcpmephKsvmDUJjNAlOR1xxJPnt1Qh4VnN2PXPGFqRhnwQG9MM33nLARhbB6yqb9QOryHiLXcqJW98a/OcfAe8j+Kw4RZ5h+lkdMi6A5avqD6IICC8eWEBiP9XTtydVZhCOmD3DS4y2ZctEZj7dwi9HGxVcLJfJijGKkbSPuE7Vb2TlpT7AVNORsyz+aBaTjGHPEUqGaEmAPFx6fuVy9yr92Fy4zWPAkXSCnss5ISLuwjGZ5D2JVkLfmUxqyZeiq38es++8N2mREX9FR6XQnSKg2IId1xV0BIazYEwEHNU6Zmw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kj5wF/ho; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::ae; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kj5wF/ho;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::ae; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-174.mta0.migadu.com [IPv6:2001:41d0:1004:224b::ae])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4js5yJ2fPVz30C0
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 01:10:08 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=2SvrHwJz63h9CoPFnDy3jBuewA9Rc1hHWb/Xjy113bY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797689389; v=1; x=1798294189;
 b=Kj5wF/ho5NoQHApBVCxhEQjNqHCiiBzLTiSKaKBoarpIjSwsdlvkgyvrP4ZukIIYcdYaTssO
 uQzEFwpoRDWP+1rcJD7qhSmvzTsjK4pxHdZKPEBIpLNxENpA53uNQKNi+ZmFzCGca4CgIXhYQJp
 6qQ/Uyp9JFJr1s2HWFSBsxY8=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 34682c003040b4c2;
	Sat, 19 Dec 2026 14:09:49 +0000
X-Mizu-Trace-ID: 34682c003040b4c2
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
	sashiko-bot@kernel.org
Subject: Re: [PATCH 05/28] mm/migrate_device: account KSM zero pages that get replaced
Date: Sat, 19 Dec 2026 22:09:43 +0800
Message-ID: <20261219140943.44402-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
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


On Wed, Dec 16, 2026 at 09:03:05PM +0100, David Hildenbrand (Arm) wrote:
>migrate_vma_insert_page() can replace a PTE that maps the shared
>zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
>page counters.
>
>Let's fix it by calling ksm_might_unmap_zero_page(), like other code
>unmapping / replacing such PTEs does.
>
>It's a shame that migrate_device code duplicates core-mm code in broken
>ways ...
>
>This has very low urgency, as only statistics are affected. No need to
>CC stable.
>
>Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

KSM only maps zeropages at PTE level, so we don't need anything similar
in migrate_vma_insert_huge_pmd_page() ;)

Reviewed-by: Lance Yang <lance.yang@linux.dev>

