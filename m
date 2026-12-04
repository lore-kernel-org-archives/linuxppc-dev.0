Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EDB606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 02:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wRFbPjfS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgbND4dpDz2xns;
	Fri, 04 Dec 2026 13:41:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796352076;
	cv=none; b=JMH0J0+VybL7D+pPX0kTz29V+ie0q4rAM2zyeL2otT2PQFNIQEtrgHcJIFlP0YMg1pwoHDI3OWV9jfBuUivDe+bQKYoVp2H0JrjGkaDNadt76r36KPwh2HBEDM+tw3HFbsX2BvjSyAdz7NLaGLQCcgc9jxABPo8Dr1vA52iOhAliB/rPC9eg6HelEerJsSxcRT5jhhNN3BBdPWv6fJdpOQw8njPWkaek4mcOaBlPQ4eSwNsi9JAtuXBJIgUm0tQZz7ffUHCdCt6RK98B2hq33a98XRQKIjO9ILe77I8QfQSg+x6DkZwwbaFsW/T0Tgg975+pJb51ushc3uaZZKDjCA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796352076; c=relaxed/relaxed;
	bh=R/bmTtAFQKkuwhx0tS0T9fCwqADOqYRbusjSgDTwpz4=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type; b=DK/nYKTPZpOSpYcvJwot9j/YvXoHmgn20MqmPZYMKklaTYpxj9cg5VmdflulBh9u/ir37IlNSe1TzzY1kgkaVamSrZMC9j67yTR10M39nksigLUFufdF2ZULIozpuLha5Fplnj0CRHCEP1uEtKfNCuOz5Hn4v7sVxPogY50DLxjveZEsxs84+8DhfJhl3YPHRUviGQploFNPChuDDbE5cACoKCIyghmU4zo2fRjI23kFO4P+q/BrvVcpt0mFGfCE9EKLf7fvpyBiFRfRl44E0qSuSBVVTMNwpVtel5ejGGh4uEFRPHOlh+W5q65JHHuHY6HZM7YRw4zXg7U0C7F2HQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com; dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wRFbPjfS; dkim-atps=neutral; spf=pass (client-ip=113.46.200.221; helo=canpmsgout06.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org) smtp.mailfrom=huawei.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wRFbPjfS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=huawei.com (client-ip=113.46.200.221; helo=canpmsgout06.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org)
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgbN95HMCz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 13:41:10 +1100 (AEDT)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=R/bmTtAFQKkuwhx0tS0T9fCwqADOqYRbusjSgDTwpz4=;
	b=wRFbPjfSPtAQeXLkagSHFT0PLh56nU5vIj3lIqe7K0I6/npwgC8JVBGx47Cju0DwNpV/R5cNU
	swf33DCw7hG0qKl35+c2t/kc5p1MWojcnXq9iVkr9imBfBTJXhbQrDf0pjUOkN2B1Xi0VGzWwoI
	rxGUrbk05dH4Oqc9D77rqlk=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jgbLK3sGszRhRy;
	Fri,  4 Dec 2026 10:39:37 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5480A4057F;
	Fri,  4 Dec 2026 10:41:03 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:41:02 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <maddy@linux.ibm.com>, <mpe@ellerman.id.au>, <npiggin@gmail.com>,
	<chleroy@kernel.org>, <ritesh.list@gmail.com>, <sshegde@linux.ibm.com>,
	<ruanjinjie@huawei.com>, <mchauras@linux.ibm.com>,
	<linuxppc-dev@lists.ozlabs.org>
Subject: [RFC PATCH v2] powerpc/traps: Give up on a nested machine check
Date: Fri, 4 Dec 2026 10:41:05 +0800
Message-ID: <20261204024105.3734496-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

book3s guards its machine check path against re-entrancy with
paca->in_mce and MAX_MCE_DEPTH. The booke/e500 path has no such limit.

On booke the machine check handler runs with MSR[ME]=0, yet a further
machine check can still be delivered into it. On an e5500 (P50xx) board,
a machine check taken while one was already being handled re-entered
machine_check_exception(); instrumenting the entry showed repeated
entries with MSR[ME]=0. Whether checkstop happens is platform and
firmware dependent, and nothing in the booke path is prepared for the
check being delivered again.

Worse, the booke machine check prolog reloads r1 to the top of the
per-CPU machine check stack on every entry, so a nested check overwrites
the frame still in use instead of growing the stack. A machine check that
interrupts code already running on the machine check stack is therefore
nested.

Detect that from the interrupted stack pointer and go down through
nmi_panic(), which sets up panic state and flushes the per-CPU NMI printk
buffers, instead of re-entering the handler. Do not print anything
before nmi_panic(), as the console lock may be held. nmi_panic() is not
__noreturn, so stop the CPU via nmi_panic_self_stop() if it returns.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v2:
- Fix sashiko issues.
- v1: https://sashiko.dev/#/patchset/20261203091314.3662523-1-ruanjinjie%40huawei.com
---
 arch/powerpc/kernel/traps.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/powerpc/kernel/traps.c b/arch/powerpc/kernel/traps.c
index 3a8f5416e3f6..05a3a16b09e8 100644
--- a/arch/powerpc/kernel/traps.c
+++ b/arch/powerpc/kernel/traps.c
@@ -804,6 +804,34 @@ void die_mce(const char *str, struct pt_regs *regs, long err)
 	die(str, regs, err);
 }
 
+/*
+ * A machine check that interrupted code already running on the machine
+ * check stack is nested: the prolog would overwrite the frame still in use.
+ * User mode never runs there.
+ */
+#ifdef CONFIG_BOOKE
+static bool machine_check_is_nested(struct pt_regs *regs)
+{
+	unsigned long sp = regs->gpr[1];
+	unsigned long stack;
+	int cpu;
+
+	if (user_mode(regs))
+		return false;
+
+#if defined(CONFIG_PPC_BOOK3E_64) || !defined(CONFIG_SMP)
+	cpu = raw_smp_processor_id();
+#else
+	cpu = hard_smp_processor_id();
+#endif
+	stack = (unsigned long)mcheckirq_ctx[cpu];
+
+	return stack && sp >= stack && sp < stack + THREAD_SIZE;
+}
+#else
+static bool machine_check_is_nested(struct pt_regs *regs) { return false; }
+#endif
+
 /*
  * BOOK3S_64 does not usually call this handler as a non-maskable interrupt
  * (it uses its own early real-mode handler to handle the MCE proper
@@ -818,6 +846,15 @@ static void __machine_check_exception(struct pt_regs *regs)
 
 	inc_irq_stat_and_enable(IRQ_COUNT_MCE);
 
+	if (machine_check_is_nested(regs)) {
+#ifdef CONFIG_PPC_E500
+		nmi_panic(regs, "Nested machine check (MCSR=%lx)", mfspr(SPRN_MCSR));
+#else
+		nmi_panic(regs, "Nested machine check");
+#endif
+		nmi_panic_self_stop(regs);	/* nmi_panic() may return */
+	}
+
 	add_taint(TAINT_MACHINE_CHECK, LOCKDEP_NOW_UNRELIABLE);
 
 	/* See if any machine dependent calls. In theory, we would want
-- 
2.34.1


