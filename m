Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71A8606A695
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba85AwYv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmDTZ3pznz2y2f;
	Sat, 12 Dec 2026 02:46:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797004018;
	cv=none; b=RTfHC6b46e4m/HNvRurmo2zk4kNw+TeH/p6DmapHsnL9a/6QY6hP65POfJz8K90XjRm6SV4OrOOOxCn42d4Qy6gZSof0SirgIbEtWa1CYvx5ylTjF2biGQcYEXdONxXziSNuLqzqSkXd5LFBWRVWtBS6Zmffl7dvp2Jg14waX51vfosCuOlUb9wRMrZF0cJMkuVyGXX1I/WxJnqhubhouiYfyQAD5tbU0nsSSgz5rMGGC9OXnI25DQVtFMPmnO/fbq9Ql3PcIKwdveC+dYlFHGHGlTQwDJo2y+U5dt/60yhpF/1IL/40w7k87qCQZ5WHthlf5ly1MbWS9tLcT3pZtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797004018; c=relaxed/relaxed;
	bh=EUeqqiCA2brgP1KJV2FTKKPKszShPrX53USBP7Vyv0w=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=d/g2St7fo5Q1isugYYNm1RnWgjXXqChqxGR/Zmu5PKx8oOZjCcp90Hq7zi/jP5Bo/Jr3Jxeqw8sE+S/k4lqInNG61cf1OL1ncvzeaTNIgoT/7akKUObhqGuhFfaCJJb6t8dZAqVFxQG4vFc8sYFkT+54B5BsbeNz3LCgMW0h6oDehOc6GGWfMdHUgrqF+dOzpIqzDRXW3dOArUFSPs50e4fdDchhXyS+Ard9cYI4PtTk7bf7fnS5vPzY/ma0Fow24fnnSdzOpo2OQshMra47JCgX8QusphyFUXXH3xjwtzhwOWxugyWpzRQ+8VBRXh8DkdwE+T2CK4/taDFAuAQtVw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba85AwYv; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba85AwYv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmDTY53Wzz2xjQ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:46:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BA19C61333;
	Fri, 11 Dec 2026 15:46:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6BB1F01564;
	Fri, 11 Dec 2026 15:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004014;
	bh=EUeqqiCA2brgP1KJV2FTKKPKszShPrX53USBP7Vyv0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ba85AwYvi74SuJOcumQ72rtpaAiBCnH1yBGwR6aGXPsd2r4WayqSQALmjg0vybeAt
	 C4Xo/Tk4/MYo/BayGddYh2sx771QblHbPG+Q1QeO4BrkqtLk3QEear0RzGhcOADVW3
	 62HLRtMpHDR11ldljKk0uTlQcsMl7O5pHJAgy8YjQx/xn1BlqKU9EsU/a8CbkUJ+rU
	 wHohR1qrqBJFPeIOymfggEFLxPecw3H4wILYCphi4TGK2eDrfGzHaaOnCy2vDV+MbF
	 GWsASde2EFwrBfhfWLHv+3UJ1liEqKaIE/B8gv9knlUPwQW5CZGRetjlNFz4bTZFcf
	 Fi0gzsbwlMfvw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>, linux-arch@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v5 5/5] kprobes: Inline dummy arch_trampoline_kprobe() implementations
Date: Sat, 12 Dec 2026 00:46:51 +0900
Message-ID: <20261211154039.55657-6-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261211154039.55657-1-mhiramat@kernel.org>
References: <20261211154039.55657-1-mhiramat@kernel.org>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only six architectures (arc, mips, parisc, powerpc, sh, and sparc)
implement a kprobe-based kretprobe/rethook trampoline; the remaining
seven kprobes architectures define out-of-line arch_trampoline_kprobe()
stubs that always return 0.

Introduce CONFIG_HAVE_ARCH_TRAMPOLINE_KPROBE for those six architectures,
provide a nokprobe_inline stub returning 0 in include/linux/kprobes.h
otherwise, and remove the seven dummy definitions.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v5:
 - Tighten the commit description.

Changes in v4:
 - Update commit message to drop the reference to opt_pre_handler().

Changes in v3:
 - New follow-up patch in v3 to inline dummy arch_trampoline_kprobe()
   implementations via CONFIG_HAVE_ARCH_TRAMPOLINE_KPROBE.

 arch/Kconfig                       |  6 ++++++
 arch/arc/Kconfig                   |  1 +
 arch/arm/probes/kprobes/core.c     |  5 -----
 arch/arm64/kernel/probes/kprobes.c |  5 -----
 arch/csky/kernel/probes/kprobes.c  |  5 -----
 arch/loongarch/kernel/kprobes.c    |  6 ------
 arch/mips/Kconfig                  |  1 +
 arch/parisc/Kconfig                |  1 +
 arch/powerpc/Kconfig               |  1 +
 arch/riscv/kernel/probes/kprobes.c |  5 -----
 arch/s390/kernel/kprobes.c         |  6 ------
 arch/sh/Kconfig                    |  1 +
 arch/sparc/Kconfig                 |  1 +
 arch/x86/kernel/kprobes/core.c     |  5 -----
 include/linux/kprobes.h            | 14 +++++++++-----
 15 files changed, 21 insertions(+), 42 deletions(-)

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..a1a52e2e00a8 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -291,6 +291,12 @@ config HAVE_OPTPROBES
 config HAVE_KPROBES_ON_FTRACE
 	bool
 
+config HAVE_ARCH_TRAMPOLINE_KPROBE
+	bool
+	help
+	  Select this if the architecture implements a kretprobe or rethook
+	  trampoline using a kprobe and provides arch_trampoline_kprobe().
+
 config ARCH_CORRECT_STACKTRACE_ON_KRETPROBE
 	bool
 	help
diff --git a/arch/arc/Kconfig b/arch/arc/Kconfig
index 80e61175bf52..0123274b6adf 100644
--- a/arch/arc/Kconfig
+++ b/arch/arc/Kconfig
@@ -41,6 +41,7 @@ config ARC
 	select HAVE_KERNEL_LZMA
 	select HAVE_KPROBES
 	select HAVE_KRETPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_REGS_AND_STACK_ACCESS_API
 	select HAVE_MOD_ARCH_SPECIFIC
 	select HAVE_PERF_EVENTS
diff --git a/arch/arm/probes/kprobes/core.c b/arch/arm/probes/kprobes/core.c
index 9fd877c87a38..49fe2a71e67a 100644
--- a/arch/arm/probes/kprobes/core.c
+++ b/arch/arm/probes/kprobes/core.c
@@ -427,11 +427,6 @@ void __kprobes arch_prepare_kretprobe(struct kretprobe_instance *ri,
 	regs->ARM_lr = (unsigned long)&__kretprobe_trampoline;
 }
 
-int __kprobes arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-
 #ifdef CONFIG_THUMB2_KERNEL
 
 static struct undef_hook kprobes_thumb16_break_hook = {
diff --git a/arch/arm64/kernel/probes/kprobes.c b/arch/arm64/kernel/probes/kprobes.c
index 4e0efad5caf2..ff2212ac9e23 100644
--- a/arch/arm64/kernel/probes/kprobes.c
+++ b/arch/arm64/kernel/probes/kprobes.c
@@ -458,11 +458,6 @@ void __kprobes arch_prepare_kretprobe(struct kretprobe_instance *ri,
 	regs->regs[30] = (long)&__kretprobe_trampoline;
 }
 
-int __kprobes arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-
 int __init arch_init_kprobes(void)
 {
 	return 0;
diff --git a/arch/csky/kernel/probes/kprobes.c b/arch/csky/kernel/probes/kprobes.c
index 3c6e5c725d81..938746f7053d 100644
--- a/arch/csky/kernel/probes/kprobes.c
+++ b/arch/csky/kernel/probes/kprobes.c
@@ -401,11 +401,6 @@ void __kprobes arch_prepare_kretprobe(struct kretprobe_instance *ri,
 	regs->lr = (unsigned long) &__kretprobe_trampoline;
 }
 
-int __kprobes arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-
 int __init arch_init_kprobes(void)
 {
 	return 0;
diff --git a/arch/loongarch/kernel/kprobes.c b/arch/loongarch/kernel/kprobes.c
index ddfefea17472..5870ceb6b889 100644
--- a/arch/loongarch/kernel/kprobes.c
+++ b/arch/loongarch/kernel/kprobes.c
@@ -335,9 +335,3 @@ int __init arch_init_kprobes(void)
 {
 	return 0;
 }
-
-int arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-NOKPROBE_SYMBOL(arch_trampoline_kprobe);
diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index dac3ec5120a3..9c0b721df345 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -79,6 +79,7 @@ config MIPS
 	select HAVE_IRQ_TIME_ACCOUNTING
 	select HAVE_KPROBES
 	select HAVE_KRETPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_LD_DEAD_CODE_DATA_ELIMINATION if !FTRACE_MCOUNT_USE_RECORDMCOUNT
 	select HAVE_MOD_ARCH_SPECIFIC
 	select HAVE_NMI
diff --git a/arch/parisc/Kconfig b/arch/parisc/Kconfig
index 77f67028ad89..85840b4bbe7a 100644
--- a/arch/parisc/Kconfig
+++ b/arch/parisc/Kconfig
@@ -85,6 +85,7 @@ config PARISC
 	select HAVE_ARCH_KGDB
 	select HAVE_KPROBES
 	select HAVE_KRETPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_DYNAMIC_FTRACE if $(cc-option,-fpatchable-function-entry=1,1)
 	select FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY if DYNAMIC_FTRACE
 	select HAVE_KPROBES_ON_FTRACE
diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index c3b6cd655606..735a8d26b8c4 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -267,6 +267,7 @@ config PPC
 	select HAVE_KPROBES
 	select HAVE_KPROBES_ON_FTRACE
 	select HAVE_KRETPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_LD_DEAD_CODE_DATA_ELIMINATION if HAVE_OBJTOOL_MCOUNT && (!ARCH_USING_PATCHABLE_FUNCTION_ENTRY || (!CC_IS_GCC || GCC_VERSION >= 110100))
 	select HAVE_LIVEPATCH			if HAVE_DYNAMIC_FTRACE_WITH_REGS
 	select HAVE_MOD_ARCH_SPECIFIC
diff --git a/arch/riscv/kernel/probes/kprobes.c b/arch/riscv/kernel/probes/kprobes.c
index 9e2afabf94e8..5efa64e19c3d 100644
--- a/arch/riscv/kernel/probes/kprobes.c
+++ b/arch/riscv/kernel/probes/kprobes.c
@@ -363,11 +363,6 @@ int __init arch_populate_kprobe_blacklist(void)
 	return ret;
 }
 
-int __kprobes arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-
 int __init arch_init_kprobes(void)
 {
 	return 0;
diff --git a/arch/s390/kernel/kprobes.c b/arch/s390/kernel/kprobes.c
index e806b124e4ba..337e4e053285 100644
--- a/arch/s390/kernel/kprobes.c
+++ b/arch/s390/kernel/kprobes.c
@@ -498,9 +498,3 @@ int __init arch_populate_kprobe_blacklist(void)
 	return kprobe_add_area_blacklist((unsigned long)__irqentry_text_start,
 					 (unsigned long)__irqentry_text_end);
 }
-
-int arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-NOKPROBE_SYMBOL(arch_trampoline_kprobe);
diff --git a/arch/sh/Kconfig b/arch/sh/Kconfig
index 5512f446eed1..9d64e16be68d 100644
--- a/arch/sh/Kconfig
+++ b/arch/sh/Kconfig
@@ -51,6 +51,7 @@ config SUPERH
 	select HAVE_KERNEL_XZ
 	select HAVE_KPROBES
 	select HAVE_KRETPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_MIXED_BREAKPOINTS_REGS
 	select HAVE_MOD_ARCH_SPECIFIC if DWARF_UNWINDER
 	select HAVE_NMI
diff --git a/arch/sparc/Kconfig b/arch/sparc/Kconfig
index 742ffff8c37f..993969321d9f 100644
--- a/arch/sparc/Kconfig
+++ b/arch/sparc/Kconfig
@@ -76,6 +76,7 @@ config SPARC64
 	select HAVE_FUNCTION_GRAPH_TRACER
 	select HAVE_KRETPROBES
 	select HAVE_KPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_ARCH_TLB_REMOVE_TABLE
 	select MMU_GATHER_MERGE_VMAS
 	select MMU_GATHER_NO_FLUSH_CACHE
diff --git a/arch/x86/kernel/kprobes/core.c b/arch/x86/kernel/kprobes/core.c
index 133ff20caccd..0abd8740b2c0 100644
--- a/arch/x86/kernel/kprobes/core.c
+++ b/arch/x86/kernel/kprobes/core.c
@@ -1070,8 +1070,3 @@ int __init arch_init_kprobes(void)
 {
 	return 0;
 }
-
-int arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
diff --git a/include/linux/kprobes.h b/include/linux/kprobes.h
index dcce04f9e748..fb9a173337ce 100644
--- a/include/linux/kprobes.h
+++ b/include/linux/kprobes.h
@@ -191,9 +191,17 @@ DECLARE_PER_CPU(struct kprobe_ctlblk, kprobe_ctlblk);
 extern void kprobe_busy_begin(void);
 extern void kprobe_busy_end(void);
 
-#ifdef CONFIG_KRETPROBES
+#if defined(CONFIG_KRETPROBES) && defined(CONFIG_HAVE_ARCH_TRAMPOLINE_KPROBE)
 /* Check whether @p is used for implementing a trampoline. */
 extern int arch_trampoline_kprobe(struct kprobe *p);
+#else
+static nokprobe_inline int arch_trampoline_kprobe(struct kprobe *p)
+{
+	return 0;
+}
+#endif
+
+#ifdef CONFIG_KRETPROBES
 
 #ifdef CONFIG_KRETPROBE_ON_RETHOOK
 static nokprobe_inline struct kretprobe *get_kretprobe(struct kretprobe_instance *ri)
@@ -258,10 +266,6 @@ static inline void arch_prepare_kretprobe(struct kretprobe *rp,
 					struct pt_regs *regs)
 {
 }
-static inline int arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
 #endif /* CONFIG_KRETPROBES */
 
 /* Markers of '_kprobe_blacklist' section */
-- 
2.43.0


