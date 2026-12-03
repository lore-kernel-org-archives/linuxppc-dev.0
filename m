Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B207606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 09:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PWcFdL90
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg8ST5Qp2z2xsW;
	Thu, 03 Dec 2026 20:28:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::33"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796290105;
	cv=none; b=fijcmWjaBEQ+lJzWpDl9ypEVjXczP7KsK4v0cIYn0Dc29F549e4WyHdbJA2yDLV/3nmkdlQtNm/nu4XqsRdregzCV+jcZnwbJENn/LbwCjAxqClYKJPPCCBacuEmX/hqjx1Ing/1Jjq7IqhjJS7UNEj2culgVQza+fejU4+zXiN7PkSPpzg8NB1hp9cIKyqbBIDpY0ClicUwybNAPIfhl1sgfJbxk+MkmBBYAstBUI7Q1XQ9kBiJH4kvNJ8tUeTjX4t7/y+9vwPQSULmdC+D3PPnyb9l8G28roEKO5YMukWySq3xOuz9ZMdkbLBXgO73zJ3zo/qGsLESSjuK49hKOg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796290105; c=relaxed/relaxed;
	bh=QBE9tVogzCHY6Gnkecz3fAM8G85tlH+gMP8PI0ZbTxI=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=OiZ7wy0rIeG39Hgz/vR3ChHVtqEU6Cnzg/vklJnWGin4Vk1rhH5L+CncbRzLBYzXK6EJAWmCAnDI3iSbZ0+Nb+lbywTfkurg9VjH/lEtDrFZ6yRMfs6OERn15lVi9ICLUXL18zgwK1+GS74A6tEZfVXIrGVA758G536H1USCUtVSIoRUzLK6t20VX4P1syMMXet9ftudZk6ue7+POWtkJKAhjVpki4VGDoQZaUYWYlG024nYJsBWdxcVeQLQhoU01jPZjD4UmAhJ9UBWhiOv37pXdkCKlAWq4W/uW3VZ10mNrHZHIKgK6QHwy3P/smQ2UbHldMKp18CkjkDpmi/b/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PWcFdL90; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::33; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PWcFdL90;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::33; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-51.mta1.migadu.com [IPv6:2001:41d0:203:375::33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg8SS5s1cz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:28:24 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=xUnXIdFpVLe+8UNXXbmSiIFQ7IyBhOzyfrFH0dC+05c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290086; v=1; x=1796894886;
 b=PWcFdL90UyOL3NhU8O81JnXs0jSWB64HlRoms6cOQMLIq6nGhZ7XE7nUw0mh+OsspxS7ADOP
 RnWzgiJspS5l4TspmnkDFSghhYnz4/W7A4iJKl7CVRKjc69Qz1mLb3Qi6QD5H181IQtpAAV3qsf
 gpcl9WaFsj13/ybFegwSVnMs=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 0fabaf45938aa5d0;
	Thu, 03 Dec 2026 09:28:04 +0000
X-Mizu-Trace-ID: 0fabaf45938aa5d0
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
Subject: [PATCH v6 03/10] mm/vmalloc: fix a typo in the __vunmap_range_noflush() comment
Date: Thu,  3 Dec 2026 17:27:21 +0800
Message-Id: <20261203092728.157806-4-hao.ge@linux.dev>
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

The comment asks the caller to call flush_cache_vmap() before calling
this function. flush_cache_vunmap() is meant here, the old comment that
commit 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range") replaced
said flush_cache_vunmap(), and Documentation/core-api/cachetlb.rst and
vunmap_range() both use flush_cache_vunmap() before the page tables are
torn down.

Fixes: 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/vmalloc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 1fe81a7e617b..1580b2c72727 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -506,7 +506,7 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
  * vunmap_range_noflush is similar to vunmap_range, but does not
  * flush caches or TLBs.
  *
- * The caller is responsible for calling flush_cache_vmap() before calling
+ * The caller is responsible for calling flush_cache_vunmap() before calling
  * this function, and flush_tlb_kernel_range after it has returned
  * successfully (and before the addresses are expected to cause a page fault
  * or be re-mapped for something else, if TLB flushes are being delayed or
-- 
2.25.1


