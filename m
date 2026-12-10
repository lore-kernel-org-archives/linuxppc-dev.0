Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2A0606A6A2
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKiDHXWJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlcFR2h50z30Wh;
	Fri, 11 Dec 2026 02:34:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796916859;
	cv=none; b=HGFvGe5TGzcrksWxNTF8e5OuxvAAmVLgha1rmz+5tdtCgnhfdWWrjiWVTyDLOy2QieJGDCmsfsieAo0OM5//L/S/rVeAXPFt+7sUcnhEGjB4yDt7c1bngq0evgSHksgnZngGkzDgLymWcE151Zp5QQL68rOqxhTTCMXpRiM6ObXqiXUAWMUnw0uLjSid/hnICFZjeBX9pNU/osFfE9OYxFpYZixhDtf2yNjfKerY3uRY3f/3Xg4op8AK9tJoclCEFrthkJZl+bCJac+n6TV/6o3C/wV7UbHk5WpEF1awRK7KivFv2Gzo60d90yxS1Yx4w5as1MDqHFfFrns9GRXauQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796916859; c=relaxed/relaxed;
	bh=WCfqiGCmRvBU/ndSUJoS/rPtWnKRzZAAjJUcYyZWB1M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=LS+QYh0dRWbbv/Et5dIYPl1ycLVx/e8Jo38T46EsHVhM9l/9mL4Mp3UiIWKCn7xkun/+WAHyk+oqJUfxGwH6UuGJbKH86anP9Xit/q84FERpxHyFXZWDw7SDPM4YqJ4qMOC8QnN274CzYz+uX96Tk+a7QXp6U5wxPCYM/iNauK/OPWt1cJL0neSka4Bb7RRvucEkua1b7HxxWN0qNNbdag03EuqQZr0mMeNdjU5WvPyEkxNEzDbNvEOiHg+KY4Wu28v6Gy9KiKznTq300FPrJZ84pyJkqtIlJ9y2On8CyUdtSQTG2+Zjs6Bzr9u3wbxYs645K60adhhWm+H6BO5mOA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKiDHXWJ; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKiDHXWJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlcFQ3sKwz30W9
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 02:34:18 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 251594368C;
	Thu, 10 Dec 2026 15:34:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D3721F00936;
	Thu, 10 Dec 2026 15:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916856;
	bh=WCfqiGCmRvBU/ndSUJoS/rPtWnKRzZAAjJUcYyZWB1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RKiDHXWJFn/RvKaH1q7EAP18qcVDfonJqCdwlQqXgIflhrLSDRI0TndwEVOjK+d2B
	 fCa8wcUoLdQC2fvbH2mxn1/Zpk/LZMxWsBmTG3RhyZ6y8j97m6KRWR4fTsEZ90pzEw
	 DRdWtMGXiH5ysXDQjvyx6wY6XwcEHdNmkjbr+Z8YiIFJ0sMSkDqAFbYFn8kdXfO5eJ
	 1V211reGmcW5HSzp6inI3w+yu+Dt9D5JVtUvTE1XIYtlAcTVcVJ4/8CWRdYRlQMOTg
	 hXN4vqj28ysfoHk3HFHNjlM8Kdx4BRXQ2xgzbLdtA0GFWOZIPceCBnYZhxEByWcmvI
	 OaDMvCVJHw1BA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>, linux-arch@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v3 5/5] kprobes: Inline dummy arch_trampoline_kprobe() implementations
Date: Fri, 11 Dec 2026 00:34:13 +0900
Message-ID: <20261210152924.65352-6-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261210152924.65352-1-mhiramat@kernel.org>
References: <20261210152924.65352-1-mhiramat@kernel.org>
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
implement a kretprobe/rethook trampoline using a kprobe; the remaining
seven kprobes architectures (arm, arm64, csky, loongarch, riscv, s390,
and x86) provide out-of-line arch_trampoline_kprobe() functions that
unconditionally return 0.

Introduce CONFIG_HAVE_ARCH_TRAMPOLINE_KPROBE, select it on the six
architectures with a real implementation, provide a nokprobe_inline
stub returning 0 in include/linux/kprobes.h when it is not selected,
and remove the seven dummy definitions. This lets the compiler optimize
out arch_trampoline_kprobe() checks in opt_pre_handler(),
do_unoptimize_kprobes(), unoptimize_kprobe(), and disarm_all_kprobes()
on architectures without a trampoline kprobe.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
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
 arch/x86/kernel/kprobes/core.c     |  6 ------
 include/linux/kprobes.h            | 14 +++++++++-----
 15 files changed, 21 insertions(+), 43 deletions(-)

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
index 8b334b33ecb6..0abd8740b2c0 100644
--- a/arch/x86/kernel/kprobes/core.c
+++ b/arch/x86/kernel/kprobes/core.c
@@ -1070,9 +1070,3 @@ int __init arch_init_kprobes(void)
 {
 	return 0;
 }
-
-int arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-NOKPROBE_SYMBOL(arch_trampoline_kprobe);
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


