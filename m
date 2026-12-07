Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F4B606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 01:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rWbmD5pv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjPY362tRz2xlh;
	Mon, 07 Dec 2026 12:25:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796606711;
	cv=none; b=LOBBUIZUei8dosdU+vd6JY+D0aA5off/GnGIgqedb/K8etol0rYJxXlqiBDYFVBcMdjGHKN1JDQvogH91+SFq/F18TwA+Nb2+29+BqTKuAii7dZYHZES/EuC9t4PIKvuQKrOg4t1spFpJdf1jX0ZLuvHL8S4NmvP99AmBlddWgTfv7WifsYHmO8MmHfWKK1gRL1+dxpTkrosS5tsrQHJ3M1xZuOkkx/wE7vQ+4LhTb4BehxEGxBGw7w12GAJ8l0obUuehHfIblVYCZ/xNpaeolv1aJ5xh3+j/v1kLILpkBDOfUClon+oMYatOsC2jTG3ndjyiXrUv5pT7Bw7v0PIdg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796606711; c=relaxed/relaxed;
	bh=QjjJHjreTCqzhdVLK9nT3m13UawsHbbN8X3dCIDubc0=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type; b=Bpiy798JzD95wM3DmRw2Lsu2SRFAPNOANDuKHQJgjETmVqH9yTuxODCCZGy5aOdbhTC68jHdpK1embpDrwuDly82FsObyXwGRLYYLnQMiIzLGJj1RXt7Rk90VDP2oi0TzdGbykG3GTfJdeTKspVeSZ5V5Lx6iQVEt2QUD7ll16hEOpWYIN2kT93rZB9SaY8wHw072vFtzL3WGtVUqyeMBCSsxrwzGJmcnYE0vTAPmGnbsMpcqjgacTV+Vz/A27GGN1mGqiMOCqvi0QnLfNoIycdqctZdlJRjyKRajZf5TDIPBh8fAPYnwcy/y79KhzI2COVoHh7VUWSewZMCtCVNzA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com; dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rWbmD5pv; dkim-atps=neutral; spf=pass (client-ip=113.46.200.222; helo=canpmsgout07.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org) smtp.mailfrom=huawei.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rWbmD5pv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=huawei.com (client-ip=113.46.200.222; helo=canpmsgout07.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org)
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjPY10nSyz2xSN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 12:25:06 +1100 (AEDT)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QjjJHjreTCqzhdVLK9nT3m13UawsHbbN8X3dCIDubc0=;
	b=rWbmD5pvjexLsBi0gwVxOg89+ECx5d1KFMg9hm6WXOyITxtWGwSq7wvhSnn35wJd1EgrKDyNC
	1oTP/yfph+gy0nZ1+q8geEvm7OXRrmPEqSxTa6hB7XFqoWyxadTTvXTuEkVXzga4E8A9XSNEnKY
	1dFJzVmB1pB1CGRzg1uKjJc=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jjPVz01fQzLlXG;
	Mon,  7 Dec 2026 09:23:23 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 0D38D4056C;
	Mon,  7 Dec 2026 09:24:56 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 09:24:55 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <maddy@linux.ibm.com>, <mpe@ellerman.id.au>, <npiggin@gmail.com>,
	<chleroy@kernel.org>, <ritesh.list@gmail.com>, <sshegde@linux.ibm.com>,
	<ruanjinjie@huawei.com>, <mchauras@linux.ibm.com>,
	<linuxppc-dev@lists.ozlabs.org>
Subject: [RFC PATCH v3] powerpc: Give up on a nested machine check
Date: Mon, 7 Dec 2026 09:25:01 +0800
Message-ID: <20261207012501.3914523-1-ruanjinjie@huawei.com>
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
paca->in_mce and MAX_MCE_DEPTH (see machine_check_early_common in
exceptions-64s.S). The booke path has no such limit.

On booke the machine check handler runs with MSR[ME]=0 but a further
machine check can still be delivered into it. On an e5500 board
a machine check taken while one was already being handled re-entered
machine_check_exception(); instrumenting the entry showed repeated
entries with MSR[ME]=0. Whether the checkstop happens is platform and
firmware dependent, and nothing in the booke path is prepared for the
check being delivered again.

Worse, the booke machine check prolog reloads r1 to the same slot at the
top of the machine check stack on every kernel-mode entry, so a nested
check overwrites the frame that is still in use instead of growing the
stack.

Detect that from the interrupted stack pointer and go down through
nmi_panic(), which sets up panic state and flushes pending console
output, instead of re-entering the handler. Do not print anything before
nmi_panic(), as the console lock may be held. nmi_panic() is not
__noreturn, so stop the CPU if it returns.

44x takes machine checks on a different stack depending on the core:
non-440A cores (e.g. 440EP) route IVOR1 through the critical exception
vector (0x200) and use critirq_ctx[], while 440A variants move IVOR1 to
the dedicated machine check vector (0x210) and use mcheckirq_ctx[].
IS_CRITICAL_EXC() tells them apart.

This only covers a check taken from kernel mode. A check taken from
user mode runs on the task stack, so a further check over it is not
detected here; that case does not overwrite the frame, it only recurses
on the task stack.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v3:
- Fix sashiko issues.
- Also fix 44x.
-v2: https://lore.kernel.org/all/20261204024105.3734496-1-ruanjinjie@huawei.com/
v2:
- Fix sashiko issues.
- v1: https://lore.kernel.org/all/20261203091314.3662523-1-ruanjinjie@huawei.com/
Link: https://sashiko.dev/#/patchset/20261203091314.3662523-1-ruanjinjie%40huawei.com
---
 arch/powerpc/kernel/traps.c | 52 +++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/arch/powerpc/kernel/traps.c b/arch/powerpc/kernel/traps.c
index 3a8f5416e3f6..4b102589167f 100644
--- a/arch/powerpc/kernel/traps.c
+++ b/arch/powerpc/kernel/traps.c
@@ -804,6 +804,49 @@ void die_mce(const char *str, struct pt_regs *regs, long err)
 	die(str, regs, err);
 }
 
+/*
+ * A machine check that interrupted code already running on the machine
+ * check stack is nested: the prolog would overwrite the frame still in use.
+ * User mode never runs there. A check from user mode runs on the task stack
+ * instead, so a nested check over it is not detected here; that one does not
+ * overwrite the frame, it only recurses on the task stack.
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
+	/* 32-bit SMP BookE indexes these stacks by the hw CPU id (PIR). */
+	cpu = hard_smp_processor_id();
+#endif
+
+	/*
+	 * Non-440A 44x cores (e.g., 440EP) take machine checks through the
+	 * critical exception vector (0x200) on critirq_ctx[], whereas 440A
+	 * variants move IVOR1 to the dedicated vector (0x210) on
+	 * mcheckirq_ctx[].
+	 */
+#ifdef CONFIG_44x
+	if (IS_CRITICAL_EXC(regs))
+		stack = (unsigned long)critirq_ctx[cpu];
+	else
+#endif
+		stack = (unsigned long)mcheckirq_ctx[cpu];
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
@@ -818,6 +861,15 @@ static void __machine_check_exception(struct pt_regs *regs)
 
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


