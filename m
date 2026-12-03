Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE851606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 09:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jdwW9WqL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg87F1gqvz2xNT;
	Thu, 03 Dec 2026 20:13:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796289209;
	cv=none; b=AgvlXhZ9znyK0JSOiG2psLpMuZxX8yrm7YzyqJTthKGMImilHyJaaH2ZaAnDHtry9O6pQfQyviDl900mOrFa1aWBsX3fYRPxxlFyeRdf2PTYhrn/2El306MGb7sf4K8LqNWrmEp79KxmtGT/HbK3v4xEqwL7FKW3YakdCTi6yZ96sdGS335x8OKSf6BfRAqRADUx1XL+KvtKKZ5uu3ssiHjJ9Mx8PP6KpLTYv7NtKkEOxIBgIqxSZDZgh1f5d9boLOBJnPvwgOHrTbUGIvH0WBoxX45xy1hzRD6k0pO492d4d5uTuiQlSUxu73urJZiU8aOZj1m7sLdHzlusu+JGlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796289209; c=relaxed/relaxed;
	bh=7ZH5Q9nPapQj3meJhEDMNeJaNMPHUrP1YRXS4O1lWec=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type; b=HTPiTu4P8xWt+RQIqJSGYXFlj+rrmxBswcnhAeu28d8g2YOyIlxr3f2TcOlggI8IINxElUw1hVk6MR7fz/m5lWWyw7lOvgneI9dRIIvlK8F6pi+24eBnD8fDazQX2mZI7ZCN9SCpXz+uXUPtlOnRvTxTRDu4Li3IYJUwjqOeeA2RI126GedQSNpCFEoLLvP1bPQCi54mqhye1zeNTNsNIor68H7smeoUA465FBHf4WrzTNxnIfgi1YmEUQ6qRMPyFA6kCWBjqMA6BPDZ6ZX+4iQyxuW7i/ZuN4qLNaAkl9XpsgxZIEPK4zVwSeQlucBlpkPDEuwejxmfLmsk6fT+jw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com; dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jdwW9WqL; dkim-atps=neutral; spf=pass (client-ip=113.46.200.218; helo=canpmsgout03.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org) smtp.mailfrom=huawei.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jdwW9WqL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=huawei.com (client-ip=113.46.200.218; helo=canpmsgout03.his.huawei.com; envelope-from=ruanjinjie@huawei.com; receiver=lists.ozlabs.org)
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg87B3pZrz2xL4
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:13:23 +1100 (AEDT)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=7ZH5Q9nPapQj3meJhEDMNeJaNMPHUrP1YRXS4O1lWec=;
	b=jdwW9WqLzBDPuOtllVmg4Si0rhPaR1PABGroEK0NpafQnPvjTy3MlPrRUsj7kUQkiXwAw8A8L
	AsgUlcExVrFWCFMarOpHEPbWGEUbGV0t2R7Atlp2K1P3a1Yu/A1o5J1ELqlwbakiuh63Ak1bpvq
	MQb3RG+TU0WA9jl1OEdbbkM=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jg85S30lSzpStl;
	Thu,  3 Dec 2026 17:11:56 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 021E6202E6;
	Thu,  3 Dec 2026 17:13:13 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 17:13:12 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <maddy@linux.ibm.com>, <mpe@ellerman.id.au>, <npiggin@gmail.com>,
	<chleroy@kernel.org>, <ritesh.list@gmail.com>, <sshegde@linux.ibm.com>,
	<ruanjinjie@huawei.com>, <mchauras@linux.ibm.com>,
	<linuxppc-dev@lists.ozlabs.org>
Subject: [RFC PATCH] powerpc: Give up on a nested machine check
Date: Thu, 3 Dec 2026 17:13:14 +0800
Message-ID: <20261203091314.3662523-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

book3s guards its machine check path against re-entrancy with
paca->in_mce and MAX_MCE_DEPTH (see machine_check_early_common in
exceptions-64s.S). The booke/e500 path has no such limit.

The handler runs with MSR[ME]=0, but a machine check can still be
delivered into it. On an e5500 board a machine check taken while one
was already being handled re-entered __machine_check_exception();
instrumenting the entry showed repeated entries, the first with
MSR[ME]=1 and every following one with MSR=0x2 (MSR[RI], MSR[ME]=0).
Whether the checkstop happens is platform and firmware dependent, and
nothing in the booke path is prepared for the check being delivered again.

Each re-entry burns stack and loses the report already in flight. Add
the same limit for the platforms that go through the generic handler:
count machine checks per CPU and, once re-entered, print the reason
and go down via nmi_panic() instead of recursing.

The counter is only compiled in for !BOOK3S_64: book3s already has the
limit in its early real-mode handler and its late handler runs as a
normal async interrupt.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/powerpc/kernel/traps.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/powerpc/kernel/traps.c b/arch/powerpc/kernel/traps.c
index 3a8f5416e3f6..7d46df57c128 100644
--- a/arch/powerpc/kernel/traps.c
+++ b/arch/powerpc/kernel/traps.c
@@ -811,13 +811,43 @@ void die_mce(const char *str, struct pt_regs *regs, long err)
  * enabled). The only time when this is not true is if the early handler
  * is unrecoverable, then it does call this directly to try to get a
  * message out.
+ *
+ * Book3s guards against re-entering this path with paca->in_mce and
+ * MAX_MCE_DEPTH. Booke and the e500 family have no such limit, so a nested
+ * machine check keeps re-entering here and burning stack until it overflows.
  */
+#ifndef CONFIG_PPC_BOOK3S_64
+static DEFINE_PER_CPU(int, mce_in_progress);
+
+static void check_nested_machine_check(struct pt_regs *regs)
+{
+	if (__this_cpu_inc_return(mce_in_progress) == 1)
+		return;
+
+#ifdef CONFIG_PPC_E500
+	pr_emerg("Nested machine check (MCSR=%lx), giving up\n",
+		 mfspr(SPRN_MCSR));
+#endif
+	nmi_panic(regs, "Nested machine check");
+}
+
+static void machine_check_done(void)
+{
+	__this_cpu_dec(mce_in_progress);
+}
+#else
+static void check_nested_machine_check(struct pt_regs *regs) { }
+static void machine_check_done(void) { }
+#endif
+
 static void __machine_check_exception(struct pt_regs *regs)
 {
 	int recover = 0;
 
 	inc_irq_stat_and_enable(IRQ_COUNT_MCE);
 
+	check_nested_machine_check(regs);
+
 	add_taint(TAINT_MACHINE_CHECK, LOCKDEP_NOW_UNRELIABLE);
 
 	/* See if any machine dependent calls. In theory, we would want
@@ -846,6 +876,8 @@ static void __machine_check_exception(struct pt_regs *regs)
 	/* Must die if the interrupt is not recoverable */
 	if (regs_is_unrecoverable(regs))
 		die_mce("Unrecoverable Machine check", regs, SIGBUS);
+
+	machine_check_done();
 }
 
 #ifdef CONFIG_PPC_BOOK3S_64
-- 
2.34.1


