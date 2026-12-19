Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BD8606A32D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rEf3RSlA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrsDC5V35z3bjb;
	Sat, 19 Dec 2026 15:36:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::17"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654987;
	cv=none; b=TYbQqs6QcqO7UIPJTRX2Ir8DKkGUgfzrT9RoNSI/kF0a3H4VQ824wqDs7rhEfdmu72n5JDw0pF623rfjok2oOdUsPb3H9v8dJ37oVC5AnT6+coHD+L8fSwrz7CM3zpEob9zh/dbcUqUXKb7UVrgDwoZpxUkM65qf3HGw59Vv8RGZKTxrl++aT/1rgZlHyNuouwvsP3oRUAZLlhAEpRW3VmGZDWdi6Za8g06mMv84xxZ5sv/gLrrOOLIXpvrLgnA8fE7NaBE4UQDCPRTFfmPsCRsrN6p0ZLScOgm0RZdE5eVEzJLw50C9tuWm2yLqtlydyYku4pLwcvv1nkJYpnR2lw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654987; c=relaxed/relaxed;
	bh=YauMlUTfbQIJJEP5ADCjpYMuf70AAogtatsa+VBo56g=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=eyJ1Jqr0ZIGDuP9fOLqJn+tbaNb8Z3GmFKUwW3NYhkJLX0TPFuKgiNVRs9aLdwyWXLhVpHXiN0/q3Gyp83fu/bQHZIBdt26dXEh+Vh8ekpy8oiVDLu8iWgoCUUJoMP5CnN1/k20Oian9OGrpgzxlRuRsAoyRgt3rkCnT6UGzmLReFdJwhxg9rCW7WX14aOzaiX6CaF+WEJLRc/Gv5PjC1FejBxYbktkm69qewYauhBv6IyxPlMoa9vvf6yyKqK+FZzogVYfYFisF9zABwaD7vKk7VL7Uo05vuHn6CffPgGipotxoEvrFfkhvMZifPvRspjB8qYimwEGzlSfD2iWhjg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rEf3RSlA; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::17; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rEf3RSlA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::17; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-23.mta0.migadu.com [IPv6:2001:41d0:1004:224b::17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrsD869y4z3bZf
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:36:23 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=8hWznOgI86bun+2l8heSiplnhw2/5eZmgm5p8IJttME=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797654965; v=1; x=1798259765;
 b=rEf3RSlAQXg1C+E0XUjKXqYiGpwS61ntNvfrhS1/x3jOp1yfx79qA6+L3f7h+ucN0A2LCh0p
 bKIyOX+2ADvZ85g9No88ULLHU8bxg3o8esVvFR7sHXOahvP3LpHTxdZxsrdyBAWPnP+Bb/9u3hn
 H1yWn3o/GCEJ5NnOn4Dun3DI=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id e1de1ef9ee30833b;
	Sat, 19 Dec 2026 04:36:04 +0000
X-Mizu-Trace-ID: e1de1ef9ee30833b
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
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries of all processes
Date: Sat, 19 Dec 2026 12:35:58 +0800
Message-ID: <20261219043558.18010-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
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


On Wed, Dec 16, 2026 at 09:03:02PM +0100, David Hildenbrand (Arm) wrote:
[...]
>+static bool migrate_vma_split_pmd_one(struct folio *folio,
>+		struct vm_area_struct *vma, unsigned long addr, void *arg)
>+{
>+	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, addr,
>+			      PVMW_SYNC | PVMW_MIGRATION);
>+
>+	if (page_vma_mapped_walk(&pvmw)) {
>+		if (!pvmw.pte)
>+			split_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, false);

Hmm ... I was wondering whether we'd need freeze=true :)

But no, we're already dealing with a PMD migration entry, so we'll get PTE
migration entries regardless (and we'd end up with an extra put_page()
otherwise).

Also, aren't we missing MMU notifier invalidations now that we bypass
__split_huge_pmd()? But I guess we already took care of that when unmapping
the folio.

Same for TLB flushes. For present PMDs we already flush via
pmdp_invalidate().

>+		page_vma_mapped_walk_done(&pvmw);
>+	}
>+	return true;
>+}
>+
> static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
>-					    unsigned long idx, unsigned long addr,
>-					    struct folio *folio)
>+		unsigned long idx, struct folio *folio)
> {
>+	struct rmap_walk_control rwc = {
>+		.rmap_one = migrate_vma_split_pmd_one,
>+	};
> 	unsigned long i;
> 	unsigned long pfn;
> 	unsigned long flags;
> 	int ret = 0;
> 
>-	split_huge_pmd_address(migrate->vma, addr, false);
>+	/* Process all PMD migration entries installed by try_to_migrate(). */
>+	rmap_walk(folio, &rwc);

For a moment I thought we'd have to undo the PMD splits on failure. But
then, remove_migration_ptes() will simply remap the THP using PTEs (which
is perfectly fine).

Nothing else jumped out at me,

Reviewed-by: Lance Yang <lance.yang@linux.dev>

Cheers, Lance

