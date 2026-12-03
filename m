Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9928606A335
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 09:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d9X75ZmY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg8Sw5Cc4z2y2b;
	Thu, 03 Dec 2026 20:28:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::58"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796290128;
	cv=none; b=fEmpgQ5gzEebwFJtCFtZKp3SclcpYQ8/qXhdDImqFDkWdF6Z5nzbEeh+8q5QGpRqVZMB/jl9CFDg83xiJA/opLwEphy890V+NpG/T9Ua6S1Cy2A3Xay/E2TLUXFKZj3F5zb2q43wdQSMKsPY3GzfxXY/yLhOjW9o6g9AmfLYJF5T+mat7UGu78ML5zx7UI63ka1/BmyNjwuXGaE6v9xpRs+Reek9i7PY0twEWVipMiCi5q8uT99YiuZFhGeY0+skHjrIG48pj0sgdcK5H8E4VZJGJ9QO2djE9XJiYpkdTz4WWLYZNWHZw83Wr/CSPxcIPwpJQtBfNTjTMLDYBeK64w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796290128; c=relaxed/relaxed;
	bh=T64Qoko/SmxZbo6gM/E3hYhZtfznQ5XGhyRKNzP97hE=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=Zk3du4CzBGHBAqQLBvKxu1B2DyFeVmeSMPIUu1Du6yFgQLQdO5lVCkP72f9JkC64iD9SL7Gc36cyKGOxcuV1DiJRtR0YbvDhbIPGOPWljf8xtE7dwB/YIg89aszPNTx7yo2xp9yg5sCeFCuvJJ+81Pv70BQomtWyLhC7aBCLHzW0Flsd+ohbEY00cYst0u4DqaOIIZvcl5QtQUjtaLkKtP6fkzGpr7QuaAYOGljjCsIUFjPJGtPJDsXeO7elh4oPI6w7RsrpYONU+4sr19J1MkQPxQVI13hXCvRD+BO6S7iOny5qL8v35dvHid+othEo6L6mG2o5sBahQpY8QxqJPg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d9X75ZmY; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::58; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d9X75ZmY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::58; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-88.mta1.migadu.com [IPv6:2001:41d0:203:375::58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg8Sv5mDsz2xwP
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:28:47 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=E7OhTm7+Z76f3ypxlo80iohrpAYudRRwS77EKZz3fpE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290111; v=1; x=1796894911;
 b=d9X75ZmYQ9Sdt45f3F4L913frr4YKnAVDz4xc8HvRhg4XrUKQZzIg3h6dqbO/StVfqeNG5mr
 pVzlXjJyLE3YffI4bGJm3HV8Lgc8ToOnHAHtz7ANWg0tSf6C9qy/ZzcYAW1M3WCnYpOfnRbs15K
 izKNn/HZ0tgmMvDWhdVB8xLQ=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id cb6ccd09c432507a;
	Thu, 03 Dec 2026 09:28:31 +0000
X-Mizu-Trace-ID: cb6ccd09c432507a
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
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v6 06/10] mm/vmalloc: reject an unaligned range in __vunmap_range_noflush()
Date: Thu,  3 Dec 2026 17:27:24 +0800
Message-Id: <20261203092728.157806-7-hao.ge@linux.dev>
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

The PTE loop stops only at addr == end. An unaligned end is never
reached, so the loop keeps clearing past the range. An unaligned
start clears the page below the range first. Both are caller bugs,
and the damage is hard to attribute afterwards.

vmap only installs page aligned mappings, so an unaligned unmap
request is never a legitimate teardown. Warn and bail out at the
entry of __vunmap_range_noflush(), before any PTE is cleared.

The adjacent BUG_ON(addr >= end) is converted to the same
WARN_ON_ONCE() + return, since an empty range is a caller bug too.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
Reviewed-by: Dev Jain <dev.jain@arm.com>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/vmalloc.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 081c672f63ee..dcf3ddc0c6c0 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -524,7 +524,13 @@ void __vunmap_range_noflush(unsigned long start, unsigned long end,
 	unsigned long addr = start;
 	pgtbl_mod_mask mask = 0;
 
-	BUG_ON(addr >= end);
+	if (WARN_ON_ONCE(addr >= end))
+		return;
+	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
+		return;
+	if (WARN_ON_ONCE(!PAGE_ALIGNED(end)))
+		return;
+
 	pgd = pgd_offset_k(addr);
 	do {
 		next = pgd_addr_end(addr, end);
-- 
2.25.1


