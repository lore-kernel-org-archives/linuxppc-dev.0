Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AA8606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 09:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHtDdnIe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg8Sd0nw0z2xwd;
	Thu, 03 Dec 2026 20:28:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::91"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796290113;
	cv=none; b=azAdqm5FuoJvSJM30kwARBntib4NlzT9CWm1TcioAPo8NmsYqriXIuCsoiTIokcNRlhr9cQLjSS4ogO9G06DDoAXYR138rB7kaSZvkuiKI4ynIx0i9nZVIqyx7YRk1+TgNrK81RMYZhg4IawEUbBRjLWlDApUzMW3H1gMR4N1Wjlio9QKz8hdyeZnxLRMvn9OWjf7gMKR44g020qRI3oC/1BPtneTZnpzgNLla74bFYNBoLRyCdu8oszeU2+18+/D8+Zk2aCLZvBO+BpFuRuhdem6VhAceEZBvtRWF/Zhpx37y5rI6UpiqXKRYwFOM+Mc+1U4Lc3kCcaC12MLbDbbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796290113; c=relaxed/relaxed;
	bh=c6z9y/Uu495dUH4Seu/yH7OVZUElTKrEJittW0MbP94=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=mtdLXLWt1/BFG3bRIdx9idcR7P6jc9RBmGM7n2mFEVHmyFhKXugXQ2LxZnYDcNnUrVX/z105rF4XIKlcVXa/NZc6k5bokG7n3uv7qglk0rgdHlFppXe+23au2zhUjxGdMplAiv0aslVBojvZ1k/P8lGsKjpylWAH1fmGo9xtVL99c9of4ip17cvalD/8Gy9MydOEgh3dvta+CLKSYZ4B6j+igQrHOVSs3pwJIVAfphjjO7giSswamFsMtrLzWm32Koy684X/i/uoP6IgH3aOi06HwBH2fB/cI3Mu2QNLVyWQiPtpj9O34ArQIcs/GExToeYXF2uJkDVLuajpbUU8qg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHtDdnIe; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::91; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHtDdnIe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::91; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-145.mta0.migadu.com [IPv6:2001:41d0:1004:224b::91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg8Sc1RWqz2xwP
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:28:31 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=zCB383SIU49NkQWBJhHsyh4y4zp9ly+oRh9MGFOI39E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290093; v=1; x=1796894893;
 b=cHtDdnIeKxl/x/+dhbdoU/xNr2SyfXvYFN1zXKgb0ybo/l1lCX5Aifg91up2NK+flvSmEAw1
 TOwSVw3kcn51bqBnw/O/8UnfLQKe8FOB7DHCEKZwaaOuVwg+D7+EZmuPno7axMNThVZHEQPAubi
 BABU1Bp3lwCIKPJIqQ8ucilw=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 6551159961790406;
	Thu, 03 Dec 2026 09:28:13 +0000
X-Mizu-Trace-ID: 6551159961790406
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	Hao Ge <hao.ge@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v6 04/10] mm/kmsan: fix the metadata cache flush ordering
Date: Thu,  3 Dec 2026 17:27:22 +0800
Message-Id: <20261203092728.157806-5-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmsan_vunmap_range_noflush(), kmsan_iounmap_page_range() and the
error cleanup of kmsan_ioremap_page_range() all call
flush_cache_vmap() after the page tables were cleared.
Documentation/core-api/cachetlb.rst is explicit about the order.

    6) void flush_cache_vmap(unsigned long start, unsigned long end)
       void flush_cache_vunmap(unsigned long start, unsigned long end)

       The first of these two routines is invoked after vmap_range()
       has installed the page table entries.  The second is invoked
       before vunmap_range() deletes the page table entries.

Switch the teardown paths to flush_cache_vunmap() before clearing
the PTEs, and before the metadata pages are freed: a dirty cache line of
a freed page may be written back after the page has been handed out to
somebody else. The iounmap side does the flush inside
kmsan_iounmap_pages(). The successful install path of
kmsan_ioremap_page_range() keeps its flush_cache_vmap(), as it runs
after the install.

Fixes: b073d7f8aee4 ("mm: kmsan: maintain KMSAN metadata for page operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/kmsan/hooks.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
index 69008b085658..f2d6a598ad3c 100644
--- a/mm/kmsan/hooks.c
+++ b/mm/kmsan/hooks.c
@@ -139,12 +139,12 @@ static unsigned long vmalloc_origin(unsigned long addr)
 void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
 				bool can_resched)
 {
+	flush_cache_vunmap(vmalloc_shadow(start), vmalloc_shadow(end));
+	flush_cache_vunmap(vmalloc_origin(start), vmalloc_origin(end));
 	__vunmap_range_noflush(vmalloc_shadow(start), vmalloc_shadow(end),
 			       can_resched);
 	__vunmap_range_noflush(vmalloc_origin(start), vmalloc_origin(end),
 			       can_resched);
-	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
-	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 }
 
 #define KMSAN_IOREMAP_META_ORDER 1
@@ -162,6 +162,10 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
 	nr = (end - start) / PAGE_SIZE;
 	v_shadow = shadow_start;
 	v_origin = origin_start;
+
+	flush_cache_vunmap(shadow_start, shadow_end);
+	flush_cache_vunmap(origin_start, origin_end);
+
 	for (int i = 0; i < nr;
 	     i++, v_shadow += PAGE_SIZE, v_origin += PAGE_SIZE) {
 		shadow = kmsan_vmalloc_to_page_or_null((void *)v_shadow);
@@ -171,6 +175,7 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
 		if (origin)
 			__free_pages(origin, KMSAN_IOREMAP_META_ORDER);
 	}
+
 	/* ioremap metadata mappings are always GFP_KERNEL, so resched is safe. */
 	__vunmap_range_noflush(shadow_start, shadow_end, true);
 	__vunmap_range_noflush(origin_start, origin_end, true);
@@ -235,9 +240,10 @@ int kmsan_ioremap_page_range(unsigned long start, unsigned long end,
 
 		if (mapped_end > start)
 			kmsan_iounmap_pages(start, mapped_end);
+	} else {
+		flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
+		flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 	}
-	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
-	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 	kmsan_leave_runtime();
 	return err;
 }
@@ -249,8 +255,6 @@ void kmsan_iounmap_page_range(unsigned long start, unsigned long end)
 
 	kmsan_enter_runtime();
 	kmsan_iounmap_pages(start, end);
-	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
-	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 	kmsan_leave_runtime();
 }
 
-- 
2.25.1


