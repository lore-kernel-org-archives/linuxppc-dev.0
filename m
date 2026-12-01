Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C306606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3n9X4PO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdnvn1gFCz3cLH;
	Tue, 01 Dec 2026 15:28:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796099333;
	cv=none; b=FRZyugibILHAmOY38NXhKdF9Mu8oRTJ8jtzcWrKxbzX5itWeN3rQrqflkWvZSJ2Uc8Yn/zBhCpcK4RztuaVzuMp1ka/5ZTUE3fTxMtZIe0AjTuZOe5HbVu65RwzbpPYgTd54zoxVt/OKI2yA+Mi8BT3rH6LAs5As0Liy3li3mmPb2ABiYeGnElKafY3lvw/1V4NmcSbZfpbO1E5aP2qLE7s+zj9/YqXlMzUGA7FAg2XcQgVxYnNOFJThHlDVgKL6UAAb2x6P7IF2i7rxHPeLzkjACvkALqX90fbatAm6HiIYpYjb53q14uGAON7WkZYUuGSKAHBbTGhIXoRnO8nYWg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796099333; c=relaxed/relaxed;
	bh=y92XPTRyMOgcrKQ5+Bm4vgl3irJIFo1nwoVYOyPgSTc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CBjqIRY90C4ZZM+0QcTmG5qoaupbwz1+gOaEU1pBgLfOzzgR4yval0wnSOyxeVNPNFmyGGJo53275Uh4JlOlReR8Jv10AdVcGjEUZp501IYgQUAtV4V4owSosaCdlMJqBApI1Af5ZOUJwfRtU7f1Bi9RRHowFRG3bKwfL1tl5Tke6c4i/ixqod0++1xraPjo7vFAwc5WfUQNiClbC5y9mxX+RmxCgq+jtRNEUUjBVi9zw5N5ryJfId3XeyPU0wn4tm7xBenKAAzxsHIKmMHy7v61bI1muzKKMJxw3/ojlP+my/MD/61RErw+xrlgW1DMRhE1Jjrfy2Qo/X9Dz8snlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3n9X4PO; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3n9X4PO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdnvm2nZtz3bs5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:28:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DC7CB41879;
	Tue,  1 Dec 2026 04:28:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA1221F00927;
	Tue,  1 Dec 2026 04:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099330;
	bh=y92XPTRyMOgcrKQ5+Bm4vgl3irJIFo1nwoVYOyPgSTc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O3n9X4PO5GfPnL7wAZArM327uwre/LAy0ejoqyTF6YK+mVSLi0afcyVG3SCcSxQwB
	 sJnv+s4U/IZp6Jljv/ht5zB2jmQNRipuwiuzwSWYoasQrDhR0NaY3lpojn06bl8qIE
	 uXxGI26fS+9aPDB2tEnISeYbxU7BbYQriKII46KkG/Q8+aS1jyzMKzSwvavOmdC02Q
	 c0yDIn3pSzh0QiPJvuyd2xPX0J2Q7DNtfrD07VTNg3t3cgYG/z83htQCTBBG6rnX4K
	 HrgoTJxMSWyFGbKOTJkczmD4F9IIO9tAoQtJMRbH+xbf9SYK1kHpEIiNSpvtDtN3bO
	 hSLmBBIGugiNA==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	tglx@kernel.org,
	frederic@kernel.org,
	paulmck@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	ojeda@kernel.org,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>
Subject: [PATCH v3 21/22] riscv: Mark helpers called from noinstr code notrace
Date: Mon, 30 Nov 2026 20:22:00 -0800
Message-ID: <20261201042201.3199928-22-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some noinstr code calls plain inline riscv helpers at points where
tracing is not safe:

 - ct_idle_exit() calls raw_local_irq_save() and
   raw_local_irq_restore() around ct_kernel_enter(), and cpu_idle_poll()
   calls raw_local_irq_enable() and cpu_relax() between
   ct_cpuidle_enter() and ct_cpuidle_exit(), while RCU is not watching.
   On riscv, the arch_local_irq_*() helpers behind these are plain
   inline functions. On x86 and arm64 they are __always_inline.

 - arch_cpu_idle() calls cpu_do_idle() while RCU is not watching.

 - do_trap_ecall_u() calls riscv_v_vstate_discard() before
   syscall_enter_from_user_mode(), while RCU is not watching.

With clang, a riscv defconfig build has out-of-line copies of
cpu_do_idle(), riscv_v_vstate_discard() and several of the irqflags
helpers, called from these functions and from other noinstr code. The
copies are untraced only because inline implies notrace.

Mark these helpers notrace explicitly, together with the rest of the
irqflags helpers and the helpers that riscv_v_vstate_discard() calls.
No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/riscv/include/asm/cpuidle.h        |  2 +-
 arch/riscv/include/asm/irqflags.h       | 14 +++++++-------
 arch/riscv/include/asm/vdso/processor.h |  2 +-
 arch/riscv/include/asm/vector.h         |  8 ++++----
 4 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/arch/riscv/include/asm/cpuidle.h b/arch/riscv/include/asm/cpuidle.h
index 71fdc607d4bc..20b34b344451 100644
--- a/arch/riscv/include/asm/cpuidle.h
+++ b/arch/riscv/include/asm/cpuidle.h
@@ -10,7 +10,7 @@
 #include <asm/barrier.h>
 #include <asm/processor.h>
 
-static inline void cpu_do_idle(void)
+static inline void notrace cpu_do_idle(void)
 {
 	/*
 	 * Add mb() here to ensure that all
diff --git a/arch/riscv/include/asm/irqflags.h b/arch/riscv/include/asm/irqflags.h
index 6fd8cbfcfcc7..905ea914521f 100644
--- a/arch/riscv/include/asm/irqflags.h
+++ b/arch/riscv/include/asm/irqflags.h
@@ -10,43 +10,43 @@
 #include <asm/csr.h>
 
 /* read interrupt enabled status */
-static inline unsigned long arch_local_save_flags(void)
+static inline unsigned long notrace arch_local_save_flags(void)
 {
 	return csr_read(CSR_STATUS);
 }
 
 /* unconditionally enable interrupts */
-static inline void arch_local_irq_enable(void)
+static inline void notrace arch_local_irq_enable(void)
 {
 	csr_set(CSR_STATUS, SR_IE);
 }
 
 /* unconditionally disable interrupts */
-static inline void arch_local_irq_disable(void)
+static inline void notrace arch_local_irq_disable(void)
 {
 	csr_clear(CSR_STATUS, SR_IE);
 }
 
 /* get status and disable interrupts */
-static inline unsigned long arch_local_irq_save(void)
+static inline unsigned long notrace arch_local_irq_save(void)
 {
 	return csr_read_clear(CSR_STATUS, SR_IE);
 }
 
 /* test flags */
-static inline int arch_irqs_disabled_flags(unsigned long flags)
+static inline int notrace arch_irqs_disabled_flags(unsigned long flags)
 {
 	return !(flags & SR_IE);
 }
 
 /* test hardware interrupt enable bit */
-static inline int arch_irqs_disabled(void)
+static inline int notrace arch_irqs_disabled(void)
 {
 	return arch_irqs_disabled_flags(arch_local_save_flags());
 }
 
 /* set interrupt enabled status */
-static inline void arch_local_irq_restore(unsigned long flags)
+static inline void notrace arch_local_irq_restore(unsigned long flags)
 {
 	csr_set(CSR_STATUS, flags & SR_IE);
 }
diff --git a/arch/riscv/include/asm/vdso/processor.h b/arch/riscv/include/asm/vdso/processor.h
index c42f95dc8811..a0636bbda765 100644
--- a/arch/riscv/include/asm/vdso/processor.h
+++ b/arch/riscv/include/asm/vdso/processor.h
@@ -8,7 +8,7 @@
 #include <asm/errata_list.h>
 #include <asm/insn-def.h>
 
-static inline void cpu_relax(void)
+static inline void notrace cpu_relax(void)
 {
 #ifdef __riscv_muldiv
 	int dummy;
diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vector.h
index 3381a535abb4..735841258fe3 100644
--- a/arch/riscv/include/asm/vector.h
+++ b/arch/riscv/include/asm/vector.h
@@ -90,7 +90,7 @@ static inline void __riscv_v_vstate_clean(struct pt_regs *regs)
 	regs->status = __riscv_v_vstate_or(regs->status, CLEAN);
 }
 
-static inline void __riscv_v_vstate_dirty(struct pt_regs *regs)
+static inline void notrace __riscv_v_vstate_dirty(struct pt_regs *regs)
 {
 	regs->status = __riscv_v_vstate_or(regs->status, DIRTY);
 }
@@ -105,7 +105,7 @@ static inline void riscv_v_vstate_on(struct pt_regs *regs)
 	regs->status = __riscv_v_vstate_or(regs->status, INITIAL);
 }
 
-static inline bool riscv_v_vstate_query(struct pt_regs *regs)
+static inline bool notrace riscv_v_vstate_query(struct pt_regs *regs)
 {
 	return !__riscv_v_vstate_check(regs->status, OFF);
 }
@@ -272,7 +272,7 @@ static inline void __riscv_v_vstate_restore(struct __riscv_v_ext_state *restore_
 	riscv_v_disable();
 }
 
-static inline void __riscv_v_vstate_discard(void)
+static inline void notrace __riscv_v_vstate_discard(void)
 {
 	unsigned long vl, vtype_inval = 1UL << (BITS_PER_LONG - 1);
 
@@ -300,7 +300,7 @@ static inline void __riscv_v_vstate_discard(void)
 	riscv_v_disable();
 }
 
-static inline void riscv_v_vstate_discard(struct pt_regs *regs)
+static inline void notrace riscv_v_vstate_discard(struct pt_regs *regs)
 {
 	if (riscv_v_vstate_query(regs)) {
 		__riscv_v_vstate_discard();
-- 
2.53.1-Meta


