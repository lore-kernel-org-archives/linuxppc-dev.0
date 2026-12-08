Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E19606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4BTzMXB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkX5563Rzz2y71;
	Wed, 09 Dec 2026 08:23:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796765001;
	cv=none; b=Oid8xYUN+gjprt2lLQMREZlwFd/iIGKOWZKZO3L5jwSlMsJBjhtweodYbKewXk9+9ifanj+JmPD9fCiLAdrLd2wUHpF1wfgUmUb/z1sbx45KolZF6cx7D6yiOsDg9/YLQmK02Vojcz/Qj+jmWCe0A4iO/ItGdAI3EO9nskHjM9KFOPPxPhZgdqTIWq6HwnsTAFwX8zqy5SVhh/SPyqCwbdXqKtZvpp0YFkRGF1mc9W3NUN2gCwan0AhaDL/xVu644O8HLY48tUxUG5ySGcbtQeOkqBJ1O996OxVZEBDkL667e/RSMQkXPH0QHVmkqu7jEcYt9e9MfXDILgNoKPUXkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796765001; c=relaxed/relaxed;
	bh=Mt592S3T4P5GgpqzwRJpwmk8+yDidMu05j0j3U5cFCY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bcMdUegqu00l3rvHNh2/x1514Yl7SfBQmRgNI4IP6YE8PUNsnHwm6i8pe6BKBXvBWLQ+m/3z/eOx/sbPdvHn+FHmibcvdYjx/jykASjc9XQBI1lf9DOxG4nSBJYM7p5YcHSpMF2jPgyZrfZ3aMzlMn7CpdK6JViuHhZ60lToss0Ddq8yHICgG+n6UVv0h7GkJyrMjqcVAoRR5iP4/Ybdsjw5HLioxqfJ73Bm2EpqBmlPxAjgeSalr30UmdWEhNovy4uRgmo7v27QSiU22mEdt/IvW34dh6wiziURjJYHo/D4+91xNFKAXeRXSOl69uSvEfXwVto1ADgxi9VFhY5Qyg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4BTzMXB; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4BTzMXB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkX542r07z2xyj
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 08:23:20 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CEA1416E1;
	Tue,  8 Dec 2026 21:23:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BF001F0092B;
	Tue,  8 Dec 2026 21:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764998;
	bh=Mt592S3T4P5GgpqzwRJpwmk8+yDidMu05j0j3U5cFCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b4BTzMXBKsSl+Sh1A9uHccqQv89vixxfzShObyPN4JRechsEAzmukIakget0WgIr+
	 /TY2XaRSObyqHP/uAfwNvzJjuVptzdlcUJdb4QeASgvIs1jnnEPnozpmaPNfAnYKKc
	 9Ig9z3w4JOGWJ9hHdiPpXE1sXTH9r382hNoeBNqsCSgpW2LTyo5hVX3FkUk/fLGJhL
	 /C1xZAEGRgam9eZp/N97pEE5CHSRYI7mUf5f1MOmPMgekPKNeMsSKitzdqShH0Y8Rf
	 B+aE45TeIc3061PldgG7jmCblhzHWVD5l7ylwvuODWm5QKj1PiEV+a8qVsWHWOnNWw
	 HXrvKDO2lu7Fg==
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
	linuxppc-dev@lists.ozlabs.org,
	Arnd Bergmann <arnd@arndb.de>
Subject: [PATCH v4 29/31] powerpc: Make helpers called from noinstr code __always_inline
Date: Tue,  8 Dec 2026 13:20:21 -0800
Message-ID: <20261208212023.2149318-30-song@kernel.org>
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

Much of the powerpc code that must not be traced uses plain inline
helpers from headers: the bitops, xchg/cmpxchg and barrier helpers, the
hard irq helpers in <asm/hw_irq.h>, the interrupt entry and exit
helpers in <asm/entry-common.h>, the MMIO accessors and the MSR
helpers. noinstr code calls them at points where tracing is not safe,
for example:

 - ct_idle_exit(), cpu_idle_poll(), snooze_loop() and the cede loops
   call the hard irq helpers, test_thread_local_flags() and
   cede_processor() while RCU is not watching.

 - DEFINE_INTERRUPT_HANDLER() and its variants call
   arch_interrupt_enter_prepare() before irqentry_enter(). On entry
   from user mode, irqentry_enter() calls arch_enter_from_user_mode(),
   which uses regs_is_unrecoverable(), trap_is_syscall(), isync() and
   irq_soft_mask_regs_set_state(), before user_exit_irqoff().

 - arch_exit_to_user_mode_prepare() is notrace and reaches
   mtmsr_isync() through restore_math() and msr_check_and_set().

 - get_pseries_errorlog(), which runs in real mode, calls the RTAS
   error log helpers, and xive_teardown_cpu() calls out_8() on a CPU
   that is going offline.

With clang, a ppc64le_defconfig build has out-of-line copies of many of
these helpers, called from the functions above. The copies are
untraced only because inline implies notrace.

Make them __always_inline, which implies notrace, as the bitops helpers
already are on x86, arm64 and riscv. Do the same for
mmiowb_set_pending(), which the MMIO write accessors call, and for the
other accessors next to them, such as the 64-bit byte-swapped MMIO
accessors and regs_set_return_msr(). The atomic, irqflags and NMI
helpers are handled by earlier patches in this series. No functional
change.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Arnd Bergmann <arnd@arndb.de>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/powerpc/include/asm/bitops.h         | 39 ++++++++++++-----------
 arch/powerpc/include/asm/cmpxchg.h        |  5 +--
 arch/powerpc/include/asm/entry-common.h   | 24 +++++++-------
 arch/powerpc/include/asm/hw_irq.h         | 32 +++++++++----------
 arch/powerpc/include/asm/interrupt.h      |  2 +-
 arch/powerpc/include/asm/io.h             | 32 ++++++++++++-------
 arch/powerpc/include/asm/plpar_wrappers.h |  2 +-
 arch/powerpc/include/asm/ptrace.h         | 18 +++++------
 arch/powerpc/include/asm/reg.h            |  2 +-
 arch/powerpc/include/asm/rtas.h           | 10 +++---
 arch/powerpc/include/asm/synch.h          |  6 ++--
 arch/powerpc/include/asm/thread_info.h    |  4 +--
 include/asm-generic/mmiowb.h              |  2 +-
 13 files changed, 95 insertions(+), 83 deletions(-)

diff --git a/arch/powerpc/include/asm/bitops.h b/arch/powerpc/include/asm/bitops.h
index 0d0470cd5ac3..7d8187b1dd6c 100644
--- a/arch/powerpc/include/asm/bitops.h
+++ b/arch/powerpc/include/asm/bitops.h
@@ -63,7 +63,8 @@
 
 /* Macro for generating the ***_bits() functions */
 #define DEFINE_BITOP(fn, op, prefix)		\
-static inline void fn(unsigned long mask,	\
+static __always_inline void			\
+fn(unsigned long mask,				\
 		volatile unsigned long *_p)	\
 {						\
 	unsigned long old;			\
@@ -94,7 +95,8 @@ static __always_inline bool is_rlwinm_mask_valid(unsigned long x)
 }
 
 #define DEFINE_CLROP(fn, prefix)					\
-static inline void fn(unsigned long mask, volatile unsigned long *_p)	\
+static __always_inline void						\
+fn(unsigned long mask, volatile unsigned long *_p)			\
 {									\
 	unsigned long old;						\
 	unsigned long *p = (unsigned long *)_p;				\
@@ -126,22 +128,22 @@ static inline void fn(unsigned long mask, volatile unsigned long *_p)	\
 DEFINE_CLROP(clear_bits, "")
 DEFINE_CLROP(clear_bits_unlock, PPC_RELEASE_BARRIER)
 
-static inline void arch_set_bit(int nr, volatile unsigned long *addr)
+static __always_inline void arch_set_bit(int nr, volatile unsigned long *addr)
 {
 	set_bits(BIT_MASK(nr), addr + BIT_WORD(nr));
 }
 
-static inline void arch_clear_bit(int nr, volatile unsigned long *addr)
+static __always_inline void arch_clear_bit(int nr, volatile unsigned long *addr)
 {
 	clear_bits(BIT_MASK(nr), addr + BIT_WORD(nr));
 }
 
-static inline void arch_clear_bit_unlock(int nr, volatile unsigned long *addr)
+static __always_inline void arch_clear_bit_unlock(int nr, volatile unsigned long *addr)
 {
 	clear_bits_unlock(BIT_MASK(nr), addr + BIT_WORD(nr));
 }
 
-static inline void arch_change_bit(int nr, volatile unsigned long *addr)
+static __always_inline void arch_change_bit(int nr, volatile unsigned long *addr)
 {
 	change_bits(BIT_MASK(nr), addr + BIT_WORD(nr));
 }
@@ -149,7 +151,7 @@ static inline void arch_change_bit(int nr, volatile unsigned long *addr)
 /* Like DEFINE_BITOP(), with changes to the arguments to 'op' and the output
  * operands. */
 #define DEFINE_TESTOP(fn, op, prefix, postfix, eh)	\
-static inline unsigned long fn(			\
+static __always_inline unsigned long fn(		\
 		unsigned long mask,			\
 		volatile unsigned long *_p)		\
 {							\
@@ -175,7 +177,8 @@ DEFINE_TESTOP(test_and_set_bits_lock, or, "",
 DEFINE_TESTOP(test_and_change_bits, xor, PPC_ATOMIC_ENTRY_BARRIER,
 	      PPC_ATOMIC_EXIT_BARRIER, 0)
 
-static inline unsigned long test_and_clear_bits(unsigned long mask, volatile unsigned long *_p)
+static __always_inline unsigned long
+test_and_clear_bits(unsigned long mask, volatile unsigned long *_p)
 {
 	unsigned long old, t;
 	unsigned long *p = (unsigned long *)_p;
@@ -208,32 +211,32 @@ static inline unsigned long test_and_clear_bits(unsigned long mask, volatile uns
 	return (old & mask);
 }
 
-static inline int arch_test_and_set_bit(unsigned long nr,
-					volatile unsigned long *addr)
+static __always_inline int arch_test_and_set_bit(unsigned long nr,
+						 volatile unsigned long *addr)
 {
 	return test_and_set_bits(BIT_MASK(nr), addr + BIT_WORD(nr)) != 0;
 }
 
-static inline int arch_test_and_set_bit_lock(unsigned long nr,
-					     volatile unsigned long *addr)
+static __always_inline int arch_test_and_set_bit_lock(unsigned long nr,
+						      volatile unsigned long *addr)
 {
 	return test_and_set_bits_lock(BIT_MASK(nr),
 				addr + BIT_WORD(nr)) != 0;
 }
 
-static inline int arch_test_and_clear_bit(unsigned long nr,
-					  volatile unsigned long *addr)
+static __always_inline int arch_test_and_clear_bit(unsigned long nr,
+						   volatile unsigned long *addr)
 {
 	return test_and_clear_bits(BIT_MASK(nr), addr + BIT_WORD(nr)) != 0;
 }
 
-static inline int arch_test_and_change_bit(unsigned long nr,
-					   volatile unsigned long *addr)
+static __always_inline int arch_test_and_change_bit(unsigned long nr,
+						    volatile unsigned long *addr)
 {
 	return test_and_change_bits(BIT_MASK(nr), addr + BIT_WORD(nr)) != 0;
 }
 
-static inline bool arch_xor_unlock_is_negative_byte(unsigned long mask,
+static __always_inline bool arch_xor_unlock_is_negative_byte(unsigned long mask,
 		volatile unsigned long *p)
 {
 	unsigned long old, t;
@@ -254,7 +257,7 @@ static inline bool arch_xor_unlock_is_negative_byte(unsigned long mask,
 
 #include <asm-generic/bitops/non-atomic.h>
 
-static inline void arch___clear_bit_unlock(int nr, volatile unsigned long *addr)
+static __always_inline void arch___clear_bit_unlock(int nr, volatile unsigned long *addr)
 {
 	__asm__ __volatile__(PPC_RELEASE_BARRIER "" ::: "memory");
 	__clear_bit(nr, addr);
diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/asm/cmpxchg.h
index dbb50c06f0bf..ea73c1b0f16f 100644
--- a/arch/powerpc/include/asm/cmpxchg.h
+++ b/arch/powerpc/include/asm/cmpxchg.h
@@ -14,7 +14,8 @@
 #endif
 
 #define XCHG_GEN(type, sfx, cl)				\
-static inline u32 __xchg_##type##sfx(volatile void *p, u32 val)	\
+static __always_inline u32					\
+__xchg_##type##sfx(volatile void *p, u32 val)			\
 {								\
 	unsigned int prev, prev_mask, tmp, bitoff, off;		\
 								\
@@ -38,7 +39,7 @@ static inline u32 __xchg_##type##sfx(volatile void *p, u32 val)	\
 }
 
 #define CMPXCHG_GEN(type, sfx, br, br2, cl)			\
-static inline							\
+static __always_inline						\
 u32 __cmpxchg_##type##sfx(volatile void *p, u32 old, u32 new)	\
 {								\
 	unsigned int prev, prev_mask, tmp, bitoff, off;		\
diff --git a/arch/powerpc/include/asm/entry-common.h b/arch/powerpc/include/asm/entry-common.h
index 037a9b86eb1a..7338dcc73af7 100644
--- a/arch/powerpc/include/asm/entry-common.h
+++ b/arch/powerpc/include/asm/entry-common.h
@@ -42,13 +42,13 @@ static __always_inline bool is_implicit_soft_masked(struct pt_regs *regs)
 	return search_kernel_soft_mask_table(regs->nip);
 }
 
-static inline void srr_regs_clobbered(void)
+static __always_inline void srr_regs_clobbered(void)
 {
 	local_paca->srr_valid = 0;
 	local_paca->hsrr_valid = 0;
 }
 #else
-static inline unsigned long search_kernel_restart_table(unsigned long addr)
+static __always_inline unsigned long search_kernel_restart_table(unsigned long addr)
 {
 	return 0;
 }
@@ -58,12 +58,12 @@ static __always_inline bool is_implicit_soft_masked(struct pt_regs *regs)
 	return false;
 }
 
-static inline void srr_regs_clobbered(void)
+static __always_inline void srr_regs_clobbered(void)
 {
 }
 #endif
 
-static inline void nap_adjust_return(struct pt_regs *regs)
+static __always_inline void nap_adjust_return(struct pt_regs *regs)
 {
 #ifdef CONFIG_PPC_970_NAP
 	/*
@@ -103,7 +103,7 @@ static __always_inline void booke_load_dbcr0(void)
 #endif
 }
 
-static inline void booke_restore_dbcr0(void)
+static __always_inline void booke_restore_dbcr0(void)
 {
 #ifdef CONFIG_PPC_ADV_DEBUG_REGS
 	unsigned long dbcr0 = current->thread.debug.dbcr0;
@@ -115,7 +115,7 @@ static inline void booke_restore_dbcr0(void)
 #endif
 }
 
-static inline void check_return_regs_valid(struct pt_regs *regs)
+static __always_inline void check_return_regs_valid(struct pt_regs *regs)
 {
 #ifdef CONFIG_PPC_BOOK3S_64
 	unsigned long trap, srr0, srr1;
@@ -195,7 +195,7 @@ static inline void check_return_regs_valid(struct pt_regs *regs)
 #endif
 }
 
-static inline void arch_interrupt_enter_prepare(struct pt_regs *regs)
+static __always_inline void arch_interrupt_enter_prepare(struct pt_regs *regs)
 {
 #ifdef CONFIG_PPC64
 	irq_soft_mask_set(IRQS_ALL_DISABLED);
@@ -255,7 +255,7 @@ static inline void arch_interrupt_enter_prepare(struct pt_regs *regs)
  * However arch_interrupt_nmi_exit_prepare does return directly to regs, because
  * NMIs do not do "exit work" or replay soft-masked interrupts.
  */
-static inline void arch_interrupt_exit_prepare(struct pt_regs *regs)
+static __always_inline void arch_interrupt_exit_prepare(struct pt_regs *regs)
 {
 	if (user_mode(regs)) {
 		BUG_ON(regs_is_unrecoverable(regs));
@@ -271,7 +271,7 @@ static inline void arch_interrupt_exit_prepare(struct pt_regs *regs)
 	hard_irq_disable();
 }
 
-static inline void arch_interrupt_async_enter_prepare(struct pt_regs *regs)
+static __always_inline void arch_interrupt_async_enter_prepare(struct pt_regs *regs)
 {
 #ifdef CONFIG_PPC64
 	/* Ensure arch_interrupt_enter_prepare does not enable MSR[EE] */
@@ -289,7 +289,7 @@ static inline void arch_interrupt_async_enter_prepare(struct pt_regs *regs)
 #endif
 }
 
-static inline void arch_interrupt_async_exit_prepare(struct pt_regs *regs)
+static __always_inline void arch_interrupt_async_exit_prepare(struct pt_regs *regs)
 {
 	arch_interrupt_exit_prepare(regs);
 }
@@ -480,8 +480,8 @@ static __always_inline void arch_enter_from_user_mode(struct pt_regs *regs)
 
 #define arch_enter_from_user_mode arch_enter_from_user_mode
 
-static inline void arch_exit_to_user_mode_prepare(struct pt_regs *regs,
-						  unsigned long ti_work)
+static __always_inline void arch_exit_to_user_mode_prepare(struct pt_regs *regs,
+							   unsigned long ti_work)
 {
 	unsigned long mathflags;
 
diff --git a/arch/powerpc/include/asm/hw_irq.h b/arch/powerpc/include/asm/hw_irq.h
index 6a03abfff756..05ce267bb03d 100644
--- a/arch/powerpc/include/asm/hw_irq.h
+++ b/arch/powerpc/include/asm/hw_irq.h
@@ -85,7 +85,7 @@ static __always_inline void __hard_irq_disable(void)
 		mtmsr(mfmsr() & ~MSR_EE);
 }
 
-static inline void __hard_EE_RI_disable(void)
+static __always_inline void __hard_EE_RI_disable(void)
 {
 	if (IS_ENABLED(CONFIG_BOOKE))
 		wrtee(0);
@@ -216,7 +216,7 @@ static __always_inline bool arch_irqs_disabled(void)
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
 
-static inline void set_pmi_irq_pending(void)
+static __always_inline void set_pmi_irq_pending(void)
 {
 	/*
 	 * Invoked from PMU callback functions to set PMI bit in the paca.
@@ -228,7 +228,7 @@ static inline void set_pmi_irq_pending(void)
 	get_paca()->irq_happened |= PACA_IRQ_PMI;
 }
 
-static inline void clear_pmi_irq_pending(void)
+static __always_inline void clear_pmi_irq_pending(void)
 {
 	/*
 	 * Invoked from PMU callback functions to clear the pending PMI bit
@@ -240,7 +240,7 @@ static inline void clear_pmi_irq_pending(void)
 	get_paca()->irq_happened &= ~PACA_IRQ_PMI;
 }
 
-static inline bool pmi_irq_pending(void)
+static __always_inline bool pmi_irq_pending(void)
 {
 	/*
 	 * Invoked from PMU callback functions to check if there is a pending
@@ -310,7 +310,7 @@ static inline bool pmi_irq_pending(void)
 	}								\
 } while(0)
 
-static inline bool __lazy_irq_pending(u8 irq_happened)
+static __always_inline bool __lazy_irq_pending(u8 irq_happened)
 {
 	return !!(irq_happened & ~PACA_IRQ_HARD_DIS);
 }
@@ -318,7 +318,7 @@ static inline bool __lazy_irq_pending(u8 irq_happened)
 /*
  * Check if a lazy IRQ is pending. Should be called with IRQs hard disabled.
  */
-static inline bool lazy_irq_pending(void)
+static __always_inline bool lazy_irq_pending(void)
 {
 	return __lazy_irq_pending(get_paca()->irq_happened);
 }
@@ -328,7 +328,7 @@ static inline bool lazy_irq_pending(void)
  * Should be called with IRQs hard disabled.
  * For use in RI disabled code or other constrained situations.
  */
-static inline bool lazy_irq_pending_nocheck(void)
+static __always_inline bool lazy_irq_pending_nocheck(void)
 {
 	return __lazy_irq_pending(local_paca->irq_happened);
 }
@@ -342,7 +342,7 @@ bool power_pmu_wants_prompt_pmi(void);
  * is a different soft-masked interrupt pending that requires hard
  * masking.
  */
-static inline bool should_hard_irq_enable(struct pt_regs *regs)
+static __always_inline bool should_hard_irq_enable(struct pt_regs *regs)
 {
 	if (IS_ENABLED(CONFIG_PPC_IRQ_SOFT_MASK_DEBUG)) {
 		WARN_ON(irq_soft_mask_return() != IRQS_ALL_DISABLED);
@@ -381,7 +381,7 @@ static inline bool should_hard_irq_enable(struct pt_regs *regs)
  * Do the hard enabling, only call this if should_hard_irq_enable is true.
  * This allows PMI interrupts to profile irq handlers.
  */
-static inline void do_hard_irq_enable(void)
+static __always_inline void do_hard_irq_enable(void)
 {
 	/*
 	 * Asynch interrupts come in with IRQS_ALL_DISABLED,
@@ -406,7 +406,7 @@ extern void irq_set_pending_from_srr1(unsigned long srr1);
 
 extern void force_external_irq_replay(void);
 
-static inline void irq_soft_mask_regs_set_state(struct pt_regs *regs, unsigned long val)
+static __always_inline void irq_soft_mask_regs_set_state(struct pt_regs *regs, unsigned long val)
 {
 	regs->softe = val;
 }
@@ -476,21 +476,21 @@ static __always_inline bool should_hard_irq_enable(struct pt_regs *regs)
 	return false;
 }
 
-static inline void do_hard_irq_enable(void)
+static __always_inline void do_hard_irq_enable(void)
 {
 	BUILD_BUG();
 }
 
-static inline void clear_pmi_irq_pending(void) { }
-static inline void set_pmi_irq_pending(void) { }
-static inline bool pmi_irq_pending(void) { return false; }
+static __always_inline void clear_pmi_irq_pending(void) { }
+static __always_inline void set_pmi_irq_pending(void) { }
+static __always_inline bool pmi_irq_pending(void) { return false; }
 
-static inline void irq_soft_mask_regs_set_state(struct pt_regs *regs, unsigned long val)
+static __always_inline void irq_soft_mask_regs_set_state(struct pt_regs *regs, unsigned long val)
 {
 }
 #endif /* CONFIG_PPC64 */
 
-static inline unsigned long mtmsr_isync_irqsafe(unsigned long msr)
+static __always_inline unsigned long mtmsr_isync_irqsafe(unsigned long msr)
 {
 #ifdef CONFIG_PPC64
 	if (arch_irqs_disabled()) {
diff --git a/arch/powerpc/include/asm/interrupt.h b/arch/powerpc/include/asm/interrupt.h
index c7d0e71eac83..1934da5c829c 100644
--- a/arch/powerpc/include/asm/interrupt.h
+++ b/arch/powerpc/include/asm/interrupt.h
@@ -397,7 +397,7 @@ void __noreturn unrecoverable_exception(struct pt_regs *regs);
 void replay_system_reset(void);
 void replay_soft_interrupts(void);
 
-static inline void interrupt_cond_local_irq_enable(struct pt_regs *regs)
+static __always_inline void interrupt_cond_local_irq_enable(struct pt_regs *regs)
 {
 	if (!regs_irqs_disabled(regs))
 		local_irq_enable();
diff --git a/arch/powerpc/include/asm/io.h b/arch/powerpc/include/asm/io.h
index 7a89754842d6..85abb4ad1dd4 100644
--- a/arch/powerpc/include/asm/io.h
+++ b/arch/powerpc/include/asm/io.h
@@ -91,7 +91,8 @@ extern bool isa_io_special;
 /* -mprefixed can generate offsets beyond range, fall back hack */
 #ifdef CONFIG_PPC_KERNEL_PREFIXED
 #define DEF_MMIO_IN_X(name, size, insn)				\
-static inline u##size name(const volatile u##size __iomem *addr)	\
+static __always_inline u##size						\
+name(const volatile u##size __iomem *addr)				\
 {									\
 	u##size ret;							\
 	__asm__ __volatile__("sync;"#insn" %0,0,%1;twi 0,%0,0;isync"	\
@@ -100,7 +101,8 @@ static inline u##size name(const volatile u##size __iomem *addr)	\
 }
 
 #define DEF_MMIO_OUT_X(name, size, insn)				\
-static inline void name(volatile u##size __iomem *addr, u##size val)	\
+static __always_inline void						\
+name(volatile u##size __iomem *addr, u##size val)			\
 {									\
 	__asm__ __volatile__("sync;"#insn" %1,0,%0"			\
 		: : "r" (addr), "r" (val) : "memory");			\
@@ -108,7 +110,8 @@ static inline void name(volatile u##size __iomem *addr, u##size val)	\
 }
 
 #define DEF_MMIO_IN_D(name, size, insn)				\
-static inline u##size name(const volatile u##size __iomem *addr)	\
+static __always_inline u##size						\
+name(const volatile u##size __iomem *addr)				\
 {									\
 	u##size ret;							\
 	__asm__ __volatile__("sync;"#insn" %0,0(%1);twi 0,%0,0;isync"\
@@ -117,7 +120,8 @@ static inline u##size name(const volatile u##size __iomem *addr)	\
 }
 
 #define DEF_MMIO_OUT_D(name, size, insn)				\
-static inline void name(volatile u##size __iomem *addr, u##size val)	\
+static __always_inline void						\
+name(volatile u##size __iomem *addr, u##size val)			\
 {									\
 	__asm__ __volatile__("sync;"#insn" %1,0(%0)"			\
 		: : "b" (addr), "r" (val) : "memory");	\
@@ -125,7 +129,8 @@ static inline void name(volatile u##size __iomem *addr, u##size val)	\
 }
 #else
 #define DEF_MMIO_IN_X(name, size, insn)				\
-static inline u##size name(const volatile u##size __iomem *addr)	\
+static __always_inline u##size						\
+name(const volatile u##size __iomem *addr)				\
 {									\
 	u##size ret;							\
 	__asm__ __volatile__("sync;"#insn" %0,%y1;twi 0,%0,0;isync"	\
@@ -134,7 +139,8 @@ static inline u##size name(const volatile u##size __iomem *addr)	\
 }
 
 #define DEF_MMIO_OUT_X(name, size, insn)				\
-static inline void name(volatile u##size __iomem *addr, u##size val)	\
+static __always_inline void						\
+name(volatile u##size __iomem *addr, u##size val)			\
 {									\
 	__asm__ __volatile__("sync;"#insn" %1,%y0"			\
 		: "=Z" (*addr) : "r" (val) : "memory");			\
@@ -142,7 +148,8 @@ static inline void name(volatile u##size __iomem *addr, u##size val)	\
 }
 
 #define DEF_MMIO_IN_D(name, size, insn)				\
-static inline u##size name(const volatile u##size __iomem *addr)	\
+static __always_inline u##size						\
+name(const volatile u##size __iomem *addr)				\
 {									\
 	u##size ret;							\
 	__asm__ __volatile__("sync;"#insn"%U1%X1 %0,%1;twi 0,%0,0;isync"\
@@ -151,7 +158,8 @@ static inline u##size name(const volatile u##size __iomem *addr)	\
 }
 
 #define DEF_MMIO_OUT_D(name, size, insn)				\
-static inline void name(volatile u##size __iomem *addr, u##size val)	\
+static __always_inline void						\
+name(volatile u##size __iomem *addr, u##size val)			\
 {									\
 	__asm__ __volatile__("sync;"#insn"%U0%X0 %1,%0"			\
 		: "=m<>" (*addr) : "r" (val) : "memory");	\
@@ -192,12 +200,12 @@ DEF_MMIO_OUT_D(out_be64, 64, std);
 DEF_MMIO_IN_D(in_be64, 64, ld);
 
 /* There is no asm instructions for 64 bits reverse loads and stores */
-static inline u64 in_le64(const volatile u64 __iomem *addr)
+static __always_inline u64 in_le64(const volatile u64 __iomem *addr)
 {
 	return swab64(in_be64(addr));
 }
 
-static inline void out_le64(volatile u64 __iomem *addr, u64 val)
+static __always_inline void out_le64(volatile u64 __iomem *addr, u64 val)
 {
 	out_be64(addr, swab64(val));
 }
@@ -206,12 +214,12 @@ DEF_MMIO_OUT_D(out_le64, 64, std);
 DEF_MMIO_IN_D(in_le64, 64, ld);
 
 /* There is no asm instructions for 64 bits reverse loads and stores */
-static inline u64 in_be64(const volatile u64 __iomem *addr)
+static __always_inline u64 in_be64(const volatile u64 __iomem *addr)
 {
 	return swab64(in_le64(addr));
 }
 
-static inline void out_be64(volatile u64 __iomem *addr, u64 val)
+static __always_inline void out_be64(volatile u64 __iomem *addr, u64 val)
 {
 	out_le64(addr, swab64(val));
 }
diff --git a/arch/powerpc/include/asm/plpar_wrappers.h b/arch/powerpc/include/asm/plpar_wrappers.h
index f2b6cc4341bb..084533f03905 100644
--- a/arch/powerpc/include/asm/plpar_wrappers.h
+++ b/arch/powerpc/include/asm/plpar_wrappers.h
@@ -18,7 +18,7 @@ static inline long poll_pending(void)
 	return plpar_hcall_norets(H_POLL_PENDING);
 }
 
-static inline long cede_processor(void)
+static __always_inline long cede_processor(void)
 {
 	/*
 	 * We cannot call tracepoints inside RCU idle regions which
diff --git a/arch/powerpc/include/asm/ptrace.h b/arch/powerpc/include/asm/ptrace.h
index 43c633a8f289..4e2c0a73f6a6 100644
--- a/arch/powerpc/include/asm/ptrace.h
+++ b/arch/powerpc/include/asm/ptrace.h
@@ -188,13 +188,13 @@ static __always_inline void regs_set_return_ip(struct pt_regs *regs, unsigned lo
 	set_return_regs_changed();
 }
 
-static inline void regs_set_return_msr(struct pt_regs *regs, unsigned long msr)
+static __always_inline void regs_set_return_msr(struct pt_regs *regs, unsigned long msr)
 {
 	regs->msr = msr;
 	set_return_regs_changed();
 }
 
-static inline void regs_add_return_ip(struct pt_regs *regs, long offset)
+static __always_inline void regs_add_return_ip(struct pt_regs *regs, long offset)
 {
 	regs_set_return_ip(regs, regs->nip + offset);
 }
@@ -255,17 +255,17 @@ static __always_inline void set_trap(struct pt_regs *regs, unsigned long val)
 	regs->trap = (regs->trap & TRAP_FLAGS_MASK) | (val & ~TRAP_FLAGS_MASK);
 }
 
-static inline bool trap_is_scv(struct pt_regs *regs)
+static __always_inline bool trap_is_scv(struct pt_regs *regs)
 {
 	return (IS_ENABLED(CONFIG_PPC_BOOK3S_64) && TRAP(regs) == 0x3000);
 }
 
-static inline bool trap_is_unsupported_scv(struct pt_regs *regs)
+static __always_inline bool trap_is_unsupported_scv(struct pt_regs *regs)
 {
 	return IS_ENABLED(CONFIG_PPC_BOOK3S_64) && TRAP(regs) == 0x7ff0;
 }
 
-static inline bool trap_is_syscall(struct pt_regs *regs)
+static __always_inline bool trap_is_syscall(struct pt_regs *regs)
 {
 	return (trap_is_scv(regs) || TRAP(regs) == 0xc00);
 }
@@ -305,23 +305,23 @@ static inline void regs_set_return_value(struct pt_regs *regs, unsigned long rc)
 	regs->gpr[3] = rc;
 }
 
-static inline bool cpu_has_msr_ri(void)
+static __always_inline bool cpu_has_msr_ri(void)
 {
 	return !IS_ENABLED(CONFIG_BOOKE);
 }
 
-static inline bool regs_is_unrecoverable(struct pt_regs *regs)
+static __always_inline bool regs_is_unrecoverable(struct pt_regs *regs)
 {
 	return unlikely(cpu_has_msr_ri() && !(regs->msr & MSR_RI));
 }
 
-static inline void regs_set_recoverable(struct pt_regs *regs)
+static __always_inline void regs_set_recoverable(struct pt_regs *regs)
 {
 	if (cpu_has_msr_ri())
 		regs_set_return_msr(regs, regs->msr | MSR_RI);
 }
 
-static inline void regs_set_unrecoverable(struct pt_regs *regs)
+static __always_inline void regs_set_unrecoverable(struct pt_regs *regs)
 {
 	if (cpu_has_msr_ri())
 		regs_set_return_msr(regs, regs->msr & ~MSR_RI);
diff --git a/arch/powerpc/include/asm/reg.h b/arch/powerpc/include/asm/reg.h
index 48a6358ff010..ad1cb7de3958 100644
--- a/arch/powerpc/include/asm/reg.h
+++ b/arch/powerpc/include/asm/reg.h
@@ -1402,7 +1402,7 @@ typedef u32 ppc_inst_t;
 #define __MTMSR		"mtmsr"
 #endif
 
-static inline void mtmsr_isync(unsigned long val)
+static __always_inline void mtmsr_isync(unsigned long val)
 {
 	asm volatile(__MTMSR " %0; " ASM_FTR_IFCLR("isync", "nop", %1) : :
 			"r" (val), "i" (CPU_FTR_ARCH_206) : "memory");
diff --git a/arch/powerpc/include/asm/rtas.h b/arch/powerpc/include/asm/rtas.h
index d046bbd5017d..fe007b358db7 100644
--- a/arch/powerpc/include/asm/rtas.h
+++ b/arch/powerpc/include/asm/rtas.h
@@ -343,7 +343,7 @@ static inline uint8_t rtas_error_initiator(const struct rtas_error_log *elog)
 
 #define rtas_error_type(x)	((x)->byte3)
 
-static inline
+static __always_inline
 uint32_t rtas_error_extended_log_length(const struct rtas_error_log *elog)
 {
 	return be32_to_cpu(elog->extended_log_length);
@@ -354,13 +354,13 @@ uint32_t rtas_error_extended_log_length(const struct rtas_error_log *elog)
 #define RTAS_V6EXT_COMPANY_ID_IBM	(('I' << 24) | ('B' << 16) | ('M' << 8))
 
 static
-inline uint8_t rtas_ext_event_log_format(struct rtas_ext_event_log_v6 *ext_log)
+__always_inline uint8_t rtas_ext_event_log_format(struct rtas_ext_event_log_v6 *ext_log)
 {
 	return ext_log->byte2 & 0x0F;
 }
 
 static
-inline uint32_t rtas_ext_event_company_id(struct rtas_ext_event_log_v6 *ext_log)
+__always_inline uint32_t rtas_ext_event_company_id(struct rtas_ext_event_log_v6 *ext_log)
 {
 	return be32_to_cpu(ext_log->company_id);
 }
@@ -389,13 +389,13 @@ inline uint32_t rtas_ext_event_company_id(struct rtas_ext_event_log_v6 *ext_log)
 #define PSERIES_ELOG_SECT_ID_MCE		(('M' << 8) | 'C')
 
 static
-inline uint16_t pseries_errorlog_id(struct pseries_errorlog *sect)
+__always_inline uint16_t pseries_errorlog_id(struct pseries_errorlog *sect)
 {
 	return be16_to_cpu(sect->id);
 }
 
 static
-inline uint16_t pseries_errorlog_length(struct pseries_errorlog *sect)
+__always_inline uint16_t pseries_errorlog_length(struct pseries_errorlog *sect)
 {
 	return be16_to_cpu(sect->length);
 }
diff --git a/arch/powerpc/include/asm/synch.h b/arch/powerpc/include/asm/synch.h
index d0e9765dee28..a6701b755123 100644
--- a/arch/powerpc/include/asm/synch.h
+++ b/arch/powerpc/include/asm/synch.h
@@ -12,7 +12,7 @@ extern unsigned int __start___lwsync_fixup, __stop___lwsync_fixup;
 extern void do_lwsync_fixups(unsigned long value, void *fixup_start,
 			     void *fixup_end);
 
-static inline void eieio(void)
+static __always_inline void eieio(void)
 {
 	if (IS_ENABLED(CONFIG_BOOKE))
 		__asm__ __volatile__ ("mbar" : : : "memory");
@@ -20,12 +20,12 @@ static inline void eieio(void)
 		__asm__ __volatile__ ("eieio" : : : "memory");
 }
 
-static inline void isync(void)
+static __always_inline void isync(void)
 {
 	__asm__ __volatile__ ("isync" : : : "memory");
 }
 
-static inline void ppc_after_tlbiel_barrier(void)
+static __always_inline void ppc_after_tlbiel_barrier(void)
 {
 	asm volatile("ptesync": : :"memory");
 	/*
diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/include/asm/thread_info.h
index 1e069a2e7ce8..c849c50b6499 100644
--- a/arch/powerpc/include/asm/thread_info.h
+++ b/arch/powerpc/include/asm/thread_info.h
@@ -165,13 +165,13 @@ void arch_setup_new_exec(void);
 
 #ifndef __ASSEMBLER__
 
-static inline void clear_thread_local_flags(unsigned int flags)
+static __always_inline void clear_thread_local_flags(unsigned int flags)
 {
 	struct thread_info *ti = current_thread_info();
 	ti->local_flags &= ~flags;
 }
 
-static inline bool test_thread_local_flags(unsigned int flags)
+static __always_inline bool test_thread_local_flags(unsigned int flags)
 {
 	struct thread_info *ti = current_thread_info();
 	return (ti->local_flags & flags) != 0;
diff --git a/include/asm-generic/mmiowb.h b/include/asm-generic/mmiowb.h
index 5698fca3bf56..cb2c85b2880f 100644
--- a/include/asm-generic/mmiowb.h
+++ b/include/asm-generic/mmiowb.h
@@ -32,7 +32,7 @@ DECLARE_PER_CPU(struct mmiowb_state, __mmiowb_state);
 #define __mmiowb_state()	arch_mmiowb_state()
 #endif	/* arch_mmiowb_state */
 
-static inline void mmiowb_set_pending(void)
+static __always_inline void mmiowb_set_pending(void)
 {
 	struct mmiowb_state *ms = __mmiowb_state();
 
-- 
2.53.1-Meta


