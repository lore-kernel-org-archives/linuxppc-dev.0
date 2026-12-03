Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF46606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 18:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3LuXCGO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgNmc1mJYz2xf8;
	Fri, 04 Dec 2026 05:43:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796323392;
	cv=none; b=cYqTnz2lSkzY7hQBxIylkxyBQqvFvEAOSTus+GaFzfT36mwx9oWXaUg2T4x6Ng2R9Z9054V3tG5zxYEKBxleS0MmM9KUccAewrdl4nLrrFx1iDD2Au/26b+LO0gvnUbZNkRH0PyaTrMDBVtAWgyA9piGxoXBNF5NXh4VVuHGcNfASpNUxHfPQytGTVJDAKIYr1ATgk32XTtkC3zDnQ2IrhbgOGOcYVXxfZmjl2opBIqNxvD80goCR+aYqIHyAZ7qfiO5exBGjOOxUBKtE3FYEYB2Xlz+ThoMUQ89ZvLrKw/E6NEi6guNIrvpQr3UsqE3H3293nvC5B0vZde4vIrTag==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796323392; c=relaxed/relaxed;
	bh=hjI3Ro/1fy44ja8XmXtuQ9y3CqJ1KNnqOzXTeLTnl/w=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=fsD+jeMlLhFwgwIELTE22gM6PZK6BK7JtCZxjMyy8quW6w4yTL55WyMOOGrBA0AA1QxALP8CKTQStxdfxY2VWycCxm1xXmB3onBljRXqsUoqu2TxwXVmg4RkVJmQaGd6qpyAPIQHQ6eIEA9sOF7GcgRyGXmw5BCp4OaNeK3Rg7gB1mz/n78NCCJ0xD8m/aAS3slnTXMtKUYOpYcf5A5f/FrAXFu8KYwjMPgPjqxkObcY8w2vELe0VI1nSGwthCXrm+g8+x2fzm8PgOwsW3z00RVVod6c8mH76BS+NyG6/OY5XIiR/n/GrgxwEeVqgCFAJL1Cnj53my9o/xB3xxmfIg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3LuXCGO; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=julianbraha@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3LuXCGO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=julianbraha@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com [IPv6:2a00:1450:4864:20::42b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgNmb1SHtz2xLs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 05:43:11 +1100 (AEDT)
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so137628f8f.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 10:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323388; x=1796928188; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hjI3Ro/1fy44ja8XmXtuQ9y3CqJ1KNnqOzXTeLTnl/w=;
        b=s3LuXCGOGN48CyTLo/lmYtZ7Cxa7sbV7QI7aU7zL+wp0jNmwEVuZCnf5n3BgSRlk2e
         gScM5x/xmxPdXfAx+vVBX7W7qdUa/ZI2o605gp4GcTbxbS1P4ph5k3QRXyS0kRcamzcV
         ah+LtoCywISF/dxiRPDe6QURKwqsbiPPKLWPRxoJ732tAcLcFcpT+D5c6eRrAGkloFZr
         riyHNe1gxqkNJMLyMw4twX6OsWGYMM7P1EuMXz7KrzNKK4lIrNh6Pv+rVRhNQpqZmHH5
         ZfdhCB+fznqJYEm2m7LifxNjV4dZ8n09xQ2yK43e9YXe+N/gbvLhL8LJBNIiHwd1I3fn
         JHPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323388; x=1796928188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjI3Ro/1fy44ja8XmXtuQ9y3CqJ1KNnqOzXTeLTnl/w=;
        b=tiuzSlVRlxGnkvVfZ6ypUN2NS8Mz3CGYsXKNJB7SI6+lwjsJCxq1xprszn4ccX7Yjn
         kMyjssN/oRcz3AObbmZ66krq+JnOVym9UvPoREiomB6/R27iVx3Fwg7tKHDuDEF7Eiml
         UIO7U5RUEr25WbjlTQ3AbfNRqI629f0SEst/cxKJY5qGOteKwlHOg/FBFsqxbadl3znw
         XC1ehKsjdyS6HDs5aVLTfNX7KWFuuNM98P/sDcuz88Qujouh26vNosx7Oht0DWcNGrUm
         Fs2A8mujj3KhqHpliUHej8xiYT8PzS0B96KmCuRYiHVtV5hd/nML7KTvWEhcseB5B9YV
         ebag==
X-Forwarded-Encrypted: i=1; AL+hErFVTnWBzlnVy3lmafoXoZ1tg397Nt4cofZa7ZIcn9HzYePSym5hxgYJ0Hls/L/yYb5xykNjcne6FX/VbxA=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+stOv6/q2rNjj8QtW2sgnI1iFJitIMUqHBNs7iSvI5h1IAdoIp
	bHKtyBn7vn4TPDSDwNmYWFhc8QcpbdwT34iEOVAmNozLzhAucbg5SNFt
X-Gm-Gg: AZFdTZcT7nldVD7rV8XaQoWLKu4U4JzO27kpFGGUkI41ou+QJtcGJ4THdPnXFyVdeWS
	LUBO1fnVaD/e0ZmWi35/govrlp8GI5KfoPvC6Kc/p9EZVfzNXP8twMqlTRkeXKERiPch+dY4J5m
	SkGGiJ+Igo0MkX6P6FK1VVAilmmBaebF0UN7DIqSDMIiK/UOGoG0w+FlE1/7mSUIrxVz8iRZc+f
	gyqGifKvnBhwnp6WrdoxUOUS+GrytE3jPk49NwqBXzrHWvU70LiuBTvKMDWCVIianNRqlHGTk39
	VwA9l5bb0VCoeWJfadPIBVmg2EiZVOgN9zItxLiTPvB9UhIQHPpcmR7hQlRqaJ59qPmrzcaC3CO
	RPwaPpy9Wef99hdgTqDiSE6h6adw4DsboC9lKVc18gL7eDyOKKs4Q1j39G5skumLaTDD/O8jkFP
	ZsR3FtrnS+Pi6AUSwOL4bXfSH3g5Hx0Zg+X0mcnlP8A6CKSnISmmHTCNj3oA5ieSGazSqbNKh29
	eut3/HlkEN2gJ1dASpUWKeOnOGmFanR4DfNe7zg8y25bpFEK/QLxg4zNh+XfR9YkWDANko4opXf
	2Wl5sschSZGiCRUIom0WmTsJLoozoEWmSm+JrCqsOUMJpMH+gH7rnK9wzNvt9hqIDzBn98kEZhG
	T580yKd+8PCXuYzOw5k4=
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr723531895e9.14.1796323387621;
        Thu, 03 Dec 2026 10:43:07 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm715878f8f.57.2026.12.03.10.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:43:07 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: maddy@linux.ibm.com
Cc: mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] powerpc/powernv: cleanup dead opal-tracepoints.c
Date: Thu,  3 Dec 2026 18:43:04 +0000
Message-ID: <20261203184304.2549750-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

opal-tracepoints.c is currently dead code.

Commit 75d9fc7fd94e ("powerpc/powernv: move OPAL call wrapper tracing
and interrupt handling to C") removed the Makefile rule to build this
target, but missed the file itself.

Let's remove this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../platforms/powernv/opal-tracepoints.c      | 87 -------------------
 1 file changed, 87 deletions(-)
 delete mode 100644 arch/powerpc/platforms/powernv/opal-tracepoints.c

diff --git a/arch/powerpc/platforms/powernv/opal-tracepoints.c b/arch/powerpc/platforms/powernv/opal-tracepoints.c
deleted file mode 100644
index 91b36541b9e5..000000000000
--- a/arch/powerpc/platforms/powernv/opal-tracepoints.c
+++ /dev/null
@@ -1,87 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#include <linux/percpu.h>
-#include <linux/jump_label.h>
-#include <asm/trace.h>
-
-#ifdef CONFIG_JUMP_LABEL
-struct static_key opal_tracepoint_key = STATIC_KEY_INIT;
-
-int opal_tracepoint_regfunc(void)
-{
-	static_key_slow_inc(&opal_tracepoint_key);
-	return 0;
-}
-
-void opal_tracepoint_unregfunc(void)
-{
-	static_key_slow_dec(&opal_tracepoint_key);
-}
-#else
-/*
- * We optimise OPAL calls by placing opal_tracepoint_refcount
- * directly in the TOC so we can check if the opal tracepoints are
- * enabled via a single load.
- */
-
-/* NB: reg/unreg are called while guarded with the tracepoints_mutex */
-extern long opal_tracepoint_refcount;
-
-int opal_tracepoint_regfunc(void)
-{
-	opal_tracepoint_refcount++;
-	return 0;
-}
-
-void opal_tracepoint_unregfunc(void)
-{
-	opal_tracepoint_refcount--;
-}
-#endif
-
-/*
- * Since the tracing code might execute OPAL calls we need to guard against
- * recursion.
- */
-static DEFINE_PER_CPU(unsigned int, opal_trace_depth);
-
-void __trace_opal_entry(unsigned long opcode, unsigned long *args)
-{
-	unsigned long flags;
-	unsigned int *depth;
-
-	local_irq_save(flags);
-
-	depth = this_cpu_ptr(&opal_trace_depth);
-
-	if (*depth)
-		goto out;
-
-	(*depth)++;
-	preempt_disable();
-	trace_opal_entry(opcode, args);
-	(*depth)--;
-
-out:
-	local_irq_restore(flags);
-}
-
-void __trace_opal_exit(long opcode, unsigned long retval)
-{
-	unsigned long flags;
-	unsigned int *depth;
-
-	local_irq_save(flags);
-
-	depth = this_cpu_ptr(&opal_trace_depth);
-
-	if (*depth)
-		goto out;
-
-	(*depth)++;
-	trace_opal_exit(opcode, retval);
-	preempt_enable();
-	(*depth)--;
-
-out:
-	local_irq_restore(flags);
-}
-- 
2.56.1


