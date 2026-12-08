Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE10606A336
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg8J03KZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkX496w3Kz2yRP;
	Wed, 09 Dec 2026 08:22:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796764953;
	cv=none; b=dWgwb+UnUUZipGqW/giqt8OAcBpqJdrlXMaDl0tYmE7oLqjcKZZqv1MzhPuxjJLunsN62zBnkuCx3+dONeLbdIIhiMDIQ7+7aL4bP23UzAUJGpQn7Soi/Eqf782EfRXuJIImQUV0C2NT/DXILLRq28YwrTADX1r88Yo7zZaDRCblh/BvavRyNI1Gcip7VPbdV4hFUWBBd8EUV9X7WMt/YJYtVk3s4IxTCwME2oZabND7VWAoi79Rtqf4tjAl6Mb5qQSus5YQC/+cYm10aFVWzRUHLIhbqO/RVibUKSOZQcE86DkIcHQtp0+ittbBj/oXLWUkVYl7eBTm3SNnWnAeEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796764953; c=relaxed/relaxed;
	bh=YPxkVz6acjgqKtCT0ZnPhSwGMVhQHS3MUelgJIY3Yvw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fYa7IkONXrVWWJkH1mSwcHJXKV+TdeGrJgoS9cbeLeb3OFbPZm+Tb+F8ngygbjekgtkXPsa0VnZyDJjgYy9TmLNb8iGBWqrBHUZTNuMIqNFg6b9elPEBuR6TjQePKW4QT7LTnlLOn85IRw8m80K2E/qToCQDPDR0jyA0nklUaws5t7NjBNB07nWBTpkmNHnL88ThMEHpsmQHMnkyRWyyeEtyeYaVeNNhSL1OgbCEo4sUH3kSXtveqshJwu+0d0LiIQ5pgWULWVjmg7FgCad21WYBeCxM0bwihAljNat9il4jd/qrAShueJcR2XPaF5+RrHOv5iRjGnrOScw+3YYmOA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg8J03KZ; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg8J03KZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkX491c72z2xjh
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 08:22:33 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 280DF6277A;
	Tue,  8 Dec 2026 21:22:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 641CD1F00A06;
	Tue,  8 Dec 2026 21:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764951;
	bh=YPxkVz6acjgqKtCT0ZnPhSwGMVhQHS3MUelgJIY3Yvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Eg8J03KZ8Iax4r2eWCx1G+MRSu/gL1myL2+5UmBRzOVosswZ3qB74sjgrpzYs9qn1
	 8Oxz+BZq3oIT9V0LB7gylwhv5k0S1vhBg7FkYFoQn+FLOHXIlpyHCTNxnzhVWJ0yMI
	 rAEd3Cs4oyF8ruzqwOuoXMti5SwjQVbfNylWdoL3RO/FG8ScF0nc/8Ec50Ln9ORorp
	 w/J8IVrC2gBR6vaaHKWjCs8l/8yhFx0e2EGTNIbBGVOxUDqpo2xOLmhYqxH2ckgPy/
	 +Wk/k4O6td3U09Qq6goyG6r0GxR3RB1xBAz6wIuj4RCNYgv3Pb1wgIg6bH074eJ9bH
	 K8mFo0vs9m0JQ==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v4 20/31] powerpc: Make the NMI ftrace state helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:12 -0800
Message-ID: <20261208212023.2149318-21-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The powerpc NMI handlers are notrace. They turn off ftrace for the CPU
in arch_interrupt_nmi_enter_prepare(), which may run in real mode.
Before that, it calls is_implicit_soft_masked(), __hard_RI_enable(),
nmi_disables_ftrace() and this_cpu_get_ftrace_enabled(), and then
this_cpu_set_ftrace_enabled(). On the way out, before ftrace is turned
back on, arch_interrupt_nmi_exit_prepare() calls regs_irqs_disabled()
and nmi_disables_ftrace(). These are plain inline functions, so an
out-of-line copy of any of them is untraced only because inline implies
notrace.

Make them __always_inline, which implies notrace, together with
this_cpu_disable_ftrace() and this_cpu_enable_ftrace(), which also
switch ftrace for the CPU.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/powerpc/include/asm/entry-common.h | 14 +++++++-------
 arch/powerpc/include/asm/ftrace.h       |  8 ++++----
 arch/powerpc/include/asm/hw_irq.h       |  6 +++---
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/arch/powerpc/include/asm/entry-common.h b/arch/powerpc/include/asm/entry-common.h
index 8e91489fdf2b..037a9b86eb1a 100644
--- a/arch/powerpc/include/asm/entry-common.h
+++ b/arch/powerpc/include/asm/entry-common.h
@@ -31,7 +31,7 @@ unsigned long search_kernel_restart_table(unsigned long addr);
 
 DECLARE_STATIC_KEY_FALSE(interrupt_exit_not_reentrant);
 
-static inline bool is_implicit_soft_masked(struct pt_regs *regs)
+static __always_inline bool is_implicit_soft_masked(struct pt_regs *regs)
 {
 	if (user_mode(regs))
 		return false;
@@ -53,7 +53,7 @@ static inline unsigned long search_kernel_restart_table(unsigned long addr)
 	return 0;
 }
 
-static inline bool is_implicit_soft_masked(struct pt_regs *regs)
+static __always_inline bool is_implicit_soft_masked(struct pt_regs *regs)
 {
 	return false;
 }
@@ -303,7 +303,7 @@ struct interrupt_nmi_state {
 #endif
 };
 
-static inline bool nmi_disables_ftrace(struct pt_regs *regs)
+static __always_inline bool nmi_disables_ftrace(struct pt_regs *regs)
 {
 	/* Allow DEC and PMI to be traced when they are soft-NMI */
 	if (IS_ENABLED(CONFIG_PPC_BOOK3S_64)) {
@@ -320,8 +320,8 @@ static inline bool nmi_disables_ftrace(struct pt_regs *regs)
 	return true;
 }
 
-static inline void arch_interrupt_nmi_enter_prepare(struct pt_regs *regs,
-						    struct interrupt_nmi_state *state)
+static __always_inline void arch_interrupt_nmi_enter_prepare(struct pt_regs *regs,
+							     struct interrupt_nmi_state *state)
 {
 #ifdef CONFIG_PPC64
 	state->irq_soft_mask = local_paca->irq_soft_mask;
@@ -358,8 +358,8 @@ static inline void arch_interrupt_nmi_enter_prepare(struct pt_regs *regs,
 #endif
 }
 
-static inline void arch_interrupt_nmi_exit_prepare(struct pt_regs *regs,
-						   struct interrupt_nmi_state *state)
+static __always_inline void arch_interrupt_nmi_exit_prepare(struct pt_regs *regs,
+							    struct interrupt_nmi_state *state)
 {
 	/*
 	 * nmi does not call nap_adjust_return because nmi should not create
diff --git a/arch/powerpc/include/asm/ftrace.h b/arch/powerpc/include/asm/ftrace.h
index 5984eaa75ce8..2aeeb9b027ef 100644
--- a/arch/powerpc/include/asm/ftrace.h
+++ b/arch/powerpc/include/asm/ftrace.h
@@ -112,23 +112,23 @@ static inline bool arch_syscall_match_sym_name(const char *sym, const char *name
 #if defined(CONFIG_PPC64) && defined(CONFIG_FUNCTION_TRACER)
 #include <asm/paca.h>
 
-static inline void this_cpu_disable_ftrace(void)
+static __always_inline void this_cpu_disable_ftrace(void)
 {
 	get_paca()->ftrace_enabled = 0;
 }
 
-static inline void this_cpu_enable_ftrace(void)
+static __always_inline void this_cpu_enable_ftrace(void)
 {
 	get_paca()->ftrace_enabled = 1;
 }
 
 /* Disable ftrace on this CPU if possible (may not be implemented) */
-static inline void this_cpu_set_ftrace_enabled(u8 ftrace_enabled)
+static __always_inline void this_cpu_set_ftrace_enabled(u8 ftrace_enabled)
 {
 	get_paca()->ftrace_enabled = ftrace_enabled;
 }
 
-static inline u8 this_cpu_get_ftrace_enabled(void)
+static __always_inline u8 this_cpu_get_ftrace_enabled(void)
 {
 	return get_paca()->ftrace_enabled;
 }
diff --git a/arch/powerpc/include/asm/hw_irq.h b/arch/powerpc/include/asm/hw_irq.h
index f5ae8cab7630..6a03abfff756 100644
--- a/arch/powerpc/include/asm/hw_irq.h
+++ b/arch/powerpc/include/asm/hw_irq.h
@@ -97,7 +97,7 @@ static inline void __hard_EE_RI_disable(void)
 		mtmsr(mfmsr() & ~(MSR_EE | MSR_RI));
 }
 
-static inline void __hard_RI_enable(void)
+static __always_inline void __hard_RI_enable(void)
 {
 	if (IS_ENABLED(CONFIG_BOOKE))
 		return;
@@ -393,7 +393,7 @@ static inline void do_hard_irq_enable(void)
 	__hard_irq_enable();
 }
 
-static inline bool regs_irqs_disabled(struct pt_regs *regs)
+static __always_inline bool regs_irqs_disabled(struct pt_regs *regs)
 {
 	return (regs->softe & IRQS_DISABLED);
 }
@@ -466,7 +466,7 @@ static __always_inline bool arch_irqs_disabled(void)
 
 #define hard_irq_disable()		local_irq_disable()
 
-static inline bool regs_irqs_disabled(struct pt_regs *regs)
+static __always_inline bool regs_irqs_disabled(struct pt_regs *regs)
 {
 	return !(regs->msr & MSR_EE);
 }
-- 
2.53.1-Meta


