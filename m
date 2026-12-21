Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6B4606A682
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep3wxJSa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTSG6g1Bz3cBk;
	Tue, 22 Dec 2026 06:52:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882750;
	cv=none; b=Q45ai44E2Ohgn+9SCBuCU6wKv7yxl6gXVrHhTbTAt8w11rC3bKPlMam2CH9dAK9HBd1klwr9HR3Q4aah0osInH912L5bWlLdCnWQcxHSFjxMOb4yR/CGq4+wuhk1xFKeFT+Z32ABy8YeLflZ6RJ0aBv8yQXSzvW0iK+TjO2ClMgNrkDewIgDIZf1Jan5PgaosZlfhI7bm8ef9yFn5pA/iaEJBwcWiEFmKvjNM3iRbq9S9/wTKE0vzd3szOK25aUORQYdSG+GRZbhP7MzrszH5VhTc7MvoqAvlJ6sLt3NqMoBMO3dJQKzSHqOgM1SNeRt45GNqFJZCIAYthRKqoZ8Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882750; c=relaxed/relaxed;
	bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=PeN5FNKfcAqgB2xFyHu3uDjB/DryemsXEpd2ZP4MvHnUZ64chB+rVHt+uT83mzbJJ8OC/+7PfVeWI2DYqEWRUdsnpCvtlAsrFkdygXS2vPH4bmZ5mF+uvqoOGAut9rQelp8aKlv0JFo6ZoCqBI5bZWWdfcCfVF4l/5zt5AelJotWXe+S1yfW/jRfUFHJWJFmpdGitritRuVxO4zvWxrjfG5JzIAGxsvrqjvfbZLy1aty4uHOLMSw/yJZTLReoQGhSv124A8Qp1GDXQrgxnhmbfZMq40l7BrWzIvh2tzWzHi3IAXontHAGDMMwm4n4a7QgoEBMQwHyq1Js4uoo8VPRw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep3wxJSa; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep3wxJSa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com [IPv6:2607:f8b0:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTSG2YMTz3bbx
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:52:30 +1100 (AEDT)
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso905165ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882748; x=1798487548; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
        b=ep3wxJSaawaxGZv89ImaHbNDcnKd210xmR+W8wzTAwTb0Q+nz8ywsau2SuFsUAVBJc
         hJ5RgNJSkCv3UTqDJT0omii7Qbx/ll99xGUXlFbPhjhiJww8H/fC/Oj7RXw/q5umHN4F
         afV1pfuMstIxV68NnvsMGgymjS75fYp2aqRFpcyp4lXyRy0TpcDx463LG3IYqeoka5xR
         mgsFO9zXwGI70O20Kkkn07tYW5hQbhmBvK1keAzBCbZIcjF3ltBQ0nwVOOFQlw7b/beA
         /goyhx/sF7K9QN8ZlMMVnoB6F00zZtZpyhsHg59iIIjstZ+sndsX1F5LyU1zmezPCf2f
         VCeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882748; x=1798487548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
        b=TPiTmq5dRvGdVUtiyXaM5okcjzTqystKyOri3pJgqJLdhw/BYYNiblXs3O3N4jTW01
         GDK+J7LPpw7mcJgtP2sW4c7CAN8H+uIkvDfsY1SxwkR3L7S36cP55sEvDnrtL6N2hI+7
         u3vxzS16zoVxXCbD8GRtpPJki8jKp3QTpieXfXI/lWjMi66E92SDluyoUwO7mI8nyGKT
         6PVXLP1QwQIDUHZ3zVZkmpXHGlx+qoK9IgdXAYMXYsSgsNO2gv6jTOuhAcAwJcGW2nOG
         i4qoIlHCSAPRdT2dPakGvoUNyw89F2ndey2xEPmhPTP9Ng/aeT7jfO+38lSXzLW1hOp+
         8IUw==
X-Gm-Message-State: AB4q+uE/9tmlamCuXq0jurUB6QsVecrrMIyj/l4yjaPyiB+fdG7dhX70
	t5qBTJBqb6BUGIDEJHg1NpQaFV3wd8CesrklBZXByKSzOT3ozXmwPbCb7dsMpw==
X-Gm-Gg: AZFdTZfWJo1KMMH+p4McveL2jebZINTCQD86cPV9MBDQHotrkdbVWLNolYKEninqukt
	lUM9+kre7Vgh6TjqHZrOj1e0YXzXXJHJYRhFk0A1TkrKzWSEzzDeCz+Vu0mrTPMJpLsD7iem0Dw
	qksdQ2N9sOvTMyZq1Or5NoKxkg0XiUbo8uIOzGKPPFNV7Jk50d1hVAiHAMfsdgS5sp7nu1IXvu9
	sn4QTCwyVmmyIhyYP9DR3H6a3J5ODA+L6AR+0KlQ+iWd4gdofmuUv8x5Cq4eNjpvs3wdiMcIe1N
	nNrQQRXvtwNeQvrNDR4NGQTNondfyy8EvvpXqqGfPGsbC86x0//X29CsEUZ65qymCG58KNIXMlr
	zJj3W8C472VZnvuGzELJtbZxQuihkBxTYYyTAw3JG5ioMCamVkOrn2TH516VQ3aeEbF0c5pfxZ/
	T9khGMMQ6q1HKg/kN7bejKPqFY6PaokF2Gsc3elP4Fv3uH9ao9kOKPHc7P5zjP1MVu8zR9PZx2F
	ng/KHa7pnezaMYuuAr3gF3U2zbhJQz9+1k5HXsK02vwlbDA+MvNOFCttJAu7kRlcprvitFldx1t
	gmxowaW7oF9d4BibGYR24QotHZFvNk/Vz6UMd/sCY79joF2Xe2oC6q8=
X-Received: by 2002:a17:90b:1d49:b0:3bb:9904:9a5a with SMTP id 98e67ed59e1d1-3bb99049c70mr1945663a91.4.1797882748062;
        Mon, 21 Dec 2026 11:52:28 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:27 -0800 (PST)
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
Subject: [RFC 02/10] powernv/memtrace: Fix cleanup order in memtrace_free_regions()
Date: Tue, 22 Dec 2026 01:21:12 +0530
Message-Id: <b5d13507234f6756299a4b9fc309f9a518933ac4.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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


