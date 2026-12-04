Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8D6606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 09:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YOSzoiYG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgmRs2Fh9z2y2J;
	Fri, 04 Dec 2026 20:30:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796376601;
	cv=none; b=YVTK6rgH+bYsJ4yGfIoF1fWteohFsMmypMxwyQ1nhtaw6yBpkqlUlAC5PNDzueKvNAVXnO0X2fpCeCKIeHItycaIdSsoJCyn2BaTjkrbIeiUGeH7uM8EfpJta4+J7+RtQFRvpLNxpk9odCNQ/o/ePDwoqSrr5UcOmfwEyDDdH2dw0YnYpKA1riTrgcpSiIslRbJ1SR0v92CPLmZsKpjpIyVTmDJ5vW+rmYgzswRkqA3c0PU2rK63eBeK66l9ZKfo1h0R8Fs2AsdIIoEjJ2JHn+RQ/2gZyaD7T6JYmqA6cTTc+cXNnCR9BkV4sc5UoXc0SjgG9yC9FIa0a35QY454og==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796376601; c=relaxed/relaxed;
	bh=r5z5P/CTRWXpOKCBDRnShdE/0+v5EBkdrNfWiiz3cLQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=j2+2DzPLh7C/3D4ZepauK3T+6swillWePQjmm2CKMurSJVP86/CTB/HVcTESwhYUYSvHYzxzFv2LpRceaGA5GFaeVmxJ5Kc2cKPj0o8NxUJwx/I2RL0KKP2DhY1tWk606MYT4YS5wG6DEcxJb7GysTlTYg6sRsjwv1CD6o2ROmKni2T03TWT+b+7iR+HQBdce7HTqTMMFQm+ZjRagrfZoCmMuF1y6cqz12xwOLVG4NI11sFSU/TK9ZLVUY+LYKMY/gCn5PV0ez8Xe1cuTOyKnSNtgOyeqaFY/nIDMXp+2bTXw6MbaHE5xoxvtoll2AEB2oBo8Kpv0hLZrb2t6ux2ew==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YOSzoiYG; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::f; helo=mta1.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YOSzoiYG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::f; helo=mta1.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
X-Greylist: delayed 77471 seconds by postgrey-1.37 at boromir; Fri, 04 Dec 2026 20:29:56 AEDT
Received: from mta1.migadu.com (out-15.mta1.migadu.com [IPv6:2001:41d0:203:375::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgmRm36GCz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 20:29:54 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=SaWhl+jpjEgxc8RpnMdlxmPsLQeZPoxqXWXK/l1ZAsg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796376570; v=1; x=1796981370;
 b=YOSzoiYGYo5nG/UejqA8bqpfxK8oxpABAQ92TRhVayjFD+X0w1pEsAmE+TBjrmr85Wk+zl39
 Ty35qXzFgS6qZhVauMPBrFEuFh9V9lfsroKumtVNHr/BmfjIWUJ6viyNFKQxfYHzN6Q60rvhSCp
 6zFrndf8merbvGt6+NxPvReY=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 5be76bb6f357da8d;
	Fri, 04 Dec 2026 09:29:30 +0000
X-Mizu-Trace-ID: 5be76bb6f357da8d
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	maddy@linux.ibm.com,
	muchun.song@linux.dev,
	david@kernel.org,
	mpe@ellerman.id.au,
	ritesh.list@gmail.com,
	aneesh.kumar@linux.ibm.com,
	pavrampu@linux.ibm.com,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 5/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
Date: Fri,  4 Dec 2026 17:29:21 +0800
Message-ID: <20261204092921.65760-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-6-songmuchun@bytedance.com>
References: <20261201115651.3400202-6-songmuchun@bytedance.com>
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


On Tue, Dec 01, 2026 at 07:56:49PM +0800, Muchun Song wrote:
>PowerPC radix vmemmap population can reuse an existing PMD mapping for
>a device DAX range marked HVO-enabled. The reused mapping is ordinary:
>its tail struct pages are not remapped to the shared tail page.
>
>Leaving the section marked HVO-enabled makes memmap_init_zone_device()
>treat the range as optimized and skip initializing real tail struct pages
>that remain in use. This first triggers a zone mismatch warning, then
>faults while initializing the pageblock flags:
>
>  WARNING: mm/mm_init.c:600 at __init_single_page+0xd0/0xf4
>  Call Trace:
>    memmap_init_zone_device+0x164/0x430
>    memremap_pages+0x43c/0x93c
>    devm_memremap_pages+0x3c/0xa4
>    dev_dax_probe+0x264/0x3d0
>    dax_bus_probe+0x140/0x1c8
>
>  BUG: Kernel NULL pointer dereference on read at 0x00001400
>    __set_pfnblock_flags_mask.constprop.0+0x34/0x160
>    memmap_init_zone_device+0x358/0x430
>
>Without these diagnostics, the uninitialized metadata remains latent until
>userspace accesses the device DAX range and triggers a later panic.
>
>Mark the section non-HVO when reusing a PMD mapping so its state matches
>the actual vmemmap layout and core ZONE_DEVICE code initializes all real
>struct pages.
>
>The Fixes target predates the section-based vmemmap optimization
>infrastructure, so this patch cannot be applied directly to some older
>kernels. Older kernels instead need to pass the vmemmap bounds to a
>range-aware vmemmap_can_optimize() and reject optimization on PowerPC if
>a PMD leaf overlaps the range. This reuses the existing mapping normally
>and makes core ZONE_DEVICE code initialize all real tail entries.
>
>Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
>Cc: <stable@vger.kernel.org> # see patch description, needs a different fix for <= 7.3
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>Reported-by: Pavithra <pavrampu@linux.ibm.com>
>Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
>Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
>Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>---

Good catch1

Reviewed-by: Lance Yang <lance.yang@linux.dev>

