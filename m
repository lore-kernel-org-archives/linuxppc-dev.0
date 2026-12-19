Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6546606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 13:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F/vUEkl9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4js4lP0nFVz30VX;
	Sun, 20 Dec 2026 00:15:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::53"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797686145;
	cv=none; b=KsFdqJUO0+5VAJ1w+nv4HYYPzmnD0c9cnYxuPis0SvpfEz3iaUKXVfko7SvrZzyPJZJgXbXilEJL1J+wC86SodD7Ff6nLJUI5EeEpoXQpJ+lAqoETiD8GO2//+2WjW62dgjvD+O/jY27bX5DKUwAVhBpUKFTU0vHKbRMjO84oJn2aufJJfKXZCXuw5XwHs2zkkbhCqK2diadFsC/oK1Pmq2At5knjKoESwPjNDMCPQpEonVoRwnF+Ug4+yA+f/P4VwfnstVuqPAsvYgftrzBy/aNWcUvprQS1aCp1yGlc1Rmyi2mhwjm8e80eGcS2CgJS6PRXwoJ8VTmuwZIGyUIuw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797686145; c=relaxed/relaxed;
	bh=4Nv6l+JpcfJ6/C4C/Xx18omHmcYP5JOnqx8Mo6F75nI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=jl+e6mudYeGNFErKcIPA8b9rhbUttvUB4MkzlWpi4jqjxbydTgH9jdfpaRHitUK9pAPob9X9iDxNXyQp6AcpwtkP7yN+rKllM5Nzkf7udBM7xJUzdkQfJSvX4MCedOYvxRQ9pHOeyox14a4RUcGQyYO2efI5kwz0Bnygoxs00wZoC+gSFeQHHlI3tGeqqQJEQTsd/sGOGXhF031qQsZPdom199mdhQ19gzYBarc1vy1LXISpKCuj4K/9GKjeNWVEBypWJwJ9amsoFSk9UubV3/3IZ0s+210nw57Pg/S0VAELyW32gWDtsmKfu+GcIKmWMHi/fj5sFIozXX+sL0TFRQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F/vUEkl9; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::53; helo=mta1.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F/vUEkl9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::53; helo=mta1.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-83.mta1.migadu.com [IPv6:2001:41d0:203:375::53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4js4lK56w9z30VQ
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 00:15:39 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=4Nv6l+JpcfJ6/C4C/Xx18omHmcYP5JOnqx8Mo6F75nI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797686115; v=1; x=1798290915;
 b=F/vUEkl9KTA3yCVhpqW8VnmXP1qA5/zcIvzipfheAILo0+shsyz6fvYNmj47mOlbT87WH3a+
 J0/EjdMWHRZDql8KVYFqhGlS1+lscm5LOzgh6Xt2/uVitAJ8yRbOJh73PxwGMTtGC4hniRIDl6P
 4cVMyoSQ1QKEkY5BFGYtCZN8=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id a8ea9eeaf45294ac;
	Sat, 19 Dec 2026 13:15:07 +0000
X-Mizu-Trace-ID: a8ea9eeaf45294ac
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
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
Date: Sat, 19 Dec 2026 21:14:41 +0800
Message-ID: <20261219131441.36408-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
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


On Wed, Dec 16, 2026 at 09:03:03PM +0100, David Hildenbrand (Arm) wrote:
>When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
>device-private folio as a whole, it tries splitting it.
>
>However, the fault handler already holds a reference on the fault folio,
>so if we take another one, split_folio() will just fail. And even if it
>succeeded, the lock and the reference of the fault handler would not move
>along with the fault page. We really must use split_huge_page() on the
>fault page instead of split_folio(), like migrate_vma_split_folio()
>already does.
>
>Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
>so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
>splitting makes the check for pmd_none() unnecessary.
>
>In migrate_vma_split_unmapped_folio(), drop our reference temporarily
>around the split; the lock and the reference of the fault handler stay
>with the head page, which is the fault page for a PMD fault.
>
>Factor out lookup of the fault folio from the fault page in
>fault_page_folio(), so we can reuse that.
>
>Reproduced with test_hmm by faulting in a device-private THP with
>HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
>-EAGAIN.
>
>This has low urgency, as no in-tree driver migrates only part of a
>PMD-mapped device-private folio on a fault, and only test_hmm falls back
>to order-0 destination pages. No need to CC stable.
>
>Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
>Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

That folio_put()/folio_get() magic gave me pause for a second :)

Reviewed-by: Lance Yang <lance.yang@linux.dev>

