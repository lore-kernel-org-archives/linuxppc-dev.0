Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E9F606A338
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+aiAUrb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrps1mYlz3bkP;
	Tue, 22 Dec 2026 21:24:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935093;
	cv=none; b=OrjjuFU1IaWM/CuDC50EwjzsYnDInOyJD0U638uzO8e7c+viFS6IUaXsNVJSqL9mlTCcVcvB2iVjDtaghvLbNV1tFsSrfK3yUJeCK/sGhBy150W4yq7qOSEwv8LptNnRgqO3+pEnT9vnNdeToxq3fQbnC5/7tvKyzDt13NH7tNi3+O/CbOZQE3pYLjEYk2fc1KOD82uHvBK82uHEcZ6Prz17qfhVQchdpNCi6ZIhyPlL4QL4WGMN5mlp6abVg/H83qr2PriFlSsiPF3p6b7lbzLPTAnQPDo/wYxbgtZYO/N9ekIOU52xTLqTZUzXKC48xC9A0igoZwlY2ri8bVkzIA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935093; c=relaxed/relaxed;
	bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=ouluSJEsKSxDNj9U+UcNiSX6JaPCfPxCS/XhQPN5MkSA5Jksvq0WSk7myj0g2dew5FGOjfQGdOIoKxJTq7lsXZNHDTg7iGjZCVYeOykCvOpAqIUo+eFi6XdWywV7v7bbi+IxUIMuwzKQs/KSmboUbDuTOAFiQJ2G6ErFIZF2lSVrwPXCqj1OYdyQeZSvmVEuC3AR2iCeo5x7/3Cg4kFvNgnY9XjncPgLrYS0RDxg9tNj2wEL99D6HFtKOgatZtXoxD+iLBjPgeU8n4Oz9NiRM6H/gOzaI9M0A2uSjvYOqeSpldtU9Qj0JpQFIxZmk+tvmnPmJHeS5v00+IGhREqJbA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+aiAUrb; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52f; helo=mail-pg1-x52f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+aiAUrb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::52f; helo=mail-pg1-x52f.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52f.google.com (mail-pg1-x52f.google.com [IPv6:2607:f8b0:4864:20::52f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrpr3xPgz2yk0
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:24:52 +1100 (AEDT)
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so567592a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935090; x=1798539890; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
        b=W+aiAUrbLztXJI/sL3rSzhtndgIxLJFfQGYAk1wvAs6Fap8zN3yvRLSyY+XCYo2bih
         8MwPNGYBS/QMVSiHL+MMzsSh8rw4bfnzwgFaF00t3eta8YHPLnKwTnfmTgWI6Atp4paQ
         /fG5SN37CX86IweQjjQIw3768pEt0qgrCELbexBbzTmrSaAZhuTmFLkxKUMMMhLcpnQo
         tssy3w5NCPcrUXnFOfBLEJLfCkLS4GK1ehnp5MMZheuVVCjbgleIY54whIMAVVc0i87m
         QejuBmSbsSGb9RTnYuRKpUy9XCVUEkNdJ0edoooTZ+PdMU+Gdm0W1zqnwSCpmJ9GIk8J
         Oeog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935090; x=1798539890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
        b=b1kwD1DzTi7By7hrIqwzcxGiioz7cuvlAWN7lgbdmg7TD56+25KDm9JQ978WFk7i7m
         Tp8ewAVmw5a2loGpe4hAqxh4igpzyCK6GspFHKehBX4vHsu9TG+rkqzW7OBCuzSnTvMm
         J7HsyvX9lTtTbybdD9n6UP7jbhzfGZNO/nlCIbTkn2VunTGIKhX6MGAoxZ7fiC7a89eK
         R5VwYxNwI/DbzTafRmXIRrkgNYsPJOP5YJaR9IPR6OzrA/oQhHM5xM7GChpq+fQEeXgL
         loE7e3SuJMXX6Zx93TBG5Us7VXJnjt4t5btTqJUwsV0/+QyZT25/eZGSrxgYztkX50vs
         6lTw==
X-Gm-Message-State: AB4q+uFFxJ3iZXwPcucjiHnplfo3At/A50v71cTAupdRty7yFUlZ8k6j
	P7k32+r7AiVDyw7gX87McLH8JfjtLZEkXAbLdfVqvx+4psbScQMTjr5coxIuGA==
X-Gm-Gg: AZFdTZdQG44hN7+2vRk4ag2lszZgks4AcaeW8m5fsV01CdmYkhrC4i+h6QvTu6cA4B+
	iIyul06WalqUfq+0+fDoLRVbHdUBGoXhdNr7m4I4ei/4APndWR6Ubt/goy/z+J1K1zeWj2KBZrV
	Qa3lRzj1g6uwcOiVtqsUOUwJHYXyKtFOxHoyO1PR7HSSNi7Ujpk8kjk/ZOqBNChz6aO1fj6/Msi
	cd4QuNcVMxJ5svHb7RmM1nnDdBG54W0IF//NSEW9kTtGdrtWU5noIBnSxtPiBWEYx/F5aqR2j1G
	y4E75lLMSBsFWI3R/t6hTfSVJ0qFssSjqotS3emoxajJSh6ZpM+h5a1apdJwly9Wf7cBHEmTlh2
	97QJYcbaqNZKVXDCQ9lNHxeLMqfru+42rvAzAWgfAajGCrJf3gaU31oLl5SizbrzgFJeFj0NAhf
	Uc1K80YeqX+MeHRVSQw03YJ0eOBuMCp+EPogOZVyOrHN7umZ7lEa2gA9p5A4oFWL3TzF7iiA2jQ
	rk42PIPy02oKBKxvaipOaBvO87CWDXLI/oU3zhyQh4jdaTSIViSUIWSLax9dq/pcn2edDTi/Et6
	pn0KaJymlIQxmITCpKfBIeViMdFgZvmUiMwc9ofDniQTtX3blripVCMRjVIkhYi2GNCs0kOa0j4
	E
X-Received: by 2002:a17:90b:4984:b0:3bb:7312:a78c with SMTP id 98e67ed59e1d1-3bbbaeb7b14mr1721177a91.5.1797935090165;
        Tue, 22 Dec 2026 02:24:50 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:49 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 02/15] powernv/memtrace: Fix cleanup order in memtrace_free_regions()
Date: Tue, 22 Dec 2026 15:53:49 +0530
Message-Id: <8777441fef5fe8fe2dd6fbf5cccee4eb26f7edaf.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The debugfs "trace" file only makes sense as long as it fully
represents trace memory which the user can read. So when the trace
memory is torn down, the "trace" file should be removed first, before
we unmap the io mapping and give the memory back to the kernel.

memtrace_free_regions() does it the other way round. It removes the
file last and only if the memory could be given back. If that fails,
the file is left behind without its io mapping and reading it can
dereference a NULL pointer.

Fix this by removing the debugfs files first.

Fixes: d3da701d3308 ("powerpc/powernv: Allow memory that has been hot-removed to be hot-added")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/powernv/memtrace.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index 18fd3f03114e..49413d1d7801 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -235,10 +235,14 @@ static int memtrace_free_regions(void)
 		if (ent->nid == NUMA_NO_NODE)
 			continue;
 
+		/* Remove the debugfs files first, they need the io mapping */
+		debugfs_remove_recursive(ent->dir);
+		ent->dir = NULL;
+
 		/* Remove from io mappings */
 		if (ent->mem) {
 			iounmap(ent->mem);
-			ent->mem = 0;
+			ent->mem = NULL;
 		}
 
 		if (memtrace_free(ent->nid, ent->start, ent->size)) {
@@ -248,11 +252,7 @@ static int memtrace_free_regions(void)
 			continue;
 		}
 
-		/*
-		 * Memory was freed successfully so clean up references to it
-		 * so on reentry we can tell that this chunk was freed.
-		 */
-		debugfs_remove_recursive(ent->dir);
+		/* Mark the chunk as freed so that a retry skips it */
 		pr_info("Freed trace memory back on node %d\n", ent->nid);
 		ent->size = ent->start = ent->nid = NUMA_NO_NODE;
 	}
-- 
2.39.5


