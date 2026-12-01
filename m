Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DC4606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2+WuA15
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdntW1bfYz3bnv;
	Tue, 01 Dec 2026 15:27:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796099267;
	cv=none; b=gWmhOCUO+xFiFMuN+vvh44+FtSetB9m5p+8CGuXxE3aFXW0zQadmDP5O5m+cHrmjlFbMuWIW8EaplZqwxCsBVRcMJmhF/F0KnJrnoZThignjJH+ItNZT1hIfqZO0TPsHqnay7rl1u+wjRBbLZon8V9ujseEethLuGJWAD6ItmxKwLFYLTWeqsReoSFBANAFpSiPEzmD9xSlZZm3bYDhY++L+JNQ66cz2UpHfrRzdn5EhcA3Jj9o6V7rzpAsAC/mSMsOnBtocIMJfQ/8aTmdx8BH4dTKCrOK2iyL9PVuAxBKrXS8AwcqY0weKCVZT0I2+lKPLc56DL0zxUKM9hByoXw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796099267; c=relaxed/relaxed;
	bh=yKqnrKn4RW+HA8NjdXBlHxhvtAIbXGQzzZrxoeoc0kw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZdMYIGBm65aN4H9XdRwz7faPQmn7Q63CdvhUMMoxxESzbeh+qyNPXmH1ToUa7PIdfL9oaEIn8v1oeOh73BuaDnYtUw8VL/Wz2TN6nKzzSPNrtTkgXan0AcfO4VIceXwYpAvTCt3L1KLgS746IVth+oTh2u65oFXLl2GaPkrx92XdE5K4Sq4xwcQ2h3RzBBOnQRgWx8DUZkYYcQtkSJIIOsCxQExLKoeYKZC+SEbxsUBRplUIUbrVcX70SizOw34VnUbK5BUwnaT6U3bnwhwDjsLbiAswryRh9o/MfaA4brwJkMr1SF5BSRQfOzy8qux/ciWkoVtUrmt2KPoQkc9gDw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2+WuA15; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2+WuA15;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdntV3FQjz3bnm
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:27:46 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 91C03618D3;
	Tue,  1 Dec 2026 04:27:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E8F21F0089C;
	Tue,  1 Dec 2026 04:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099263;
	bh=yKqnrKn4RW+HA8NjdXBlHxhvtAIbXGQzzZrxoeoc0kw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B2+WuA15eeH8JQYqD/NXXbI09vHcJRxurqXgY7VGhMl39w2xIzmfX248jbr1hX2pS
	 UIYBUrbYY/aVt2Ne/Irpx8xaTunJgMYg6SmxVm0oUNMhKZuykJtXHaRXq9z1em1sWV
	 U6vLSfNTp52ZerESFqo5LeVY9SDoDOXHYDDcqMH3Dkpg3epbAUztb4AjU6PvFZCikI
	 nscNjyNakLWMm9K7ichiEii0sCcs5oBm5XFTHn+cKcRnIF1Fkfb7EaYak4JYIIfL9e
	 6lHkuTnhqvZvDHxg4p5a15beGxsU1aKv0eSuntTRsuLhL5odBMYcev0ozW5oVlD2n2
	 lc+fU7ORrrBzA==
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
Subject: [PATCH v3 18/22] arm64: Mark helpers called from noinstr code notrace
Date: Mon, 30 Nov 2026 20:21:57 -0800
Message-ID: <20261201042201.3199928-19-song@kernel.org>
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

Some arm64 noinstr code calls plain inline helpers at points where
tracing is not safe:

 - el0_ia(), el0_pc(), el0_breakpt() and el0_softstp() call
   is_ttbr0_addr(), which reads TCR_EL1 with read_tcr() to compute
   TASK_SIZE, and arm64_apply_bp_hardening(), which reads the per-CPU
   offset with __kern_my_cpu_offset(). el0_pc() also calls
   instruction_pointer(). This runs before arm64_enter_from_user_mode(),
   while RCU is not watching.

 - __sdei_handler() calls system_uses_hw_pan(), cpu_has_pan(),
   arm64_kernel_unmapped_at_el0() and __kern_my_cpu_offset() before
   irqentry_nmi_enter().

 - The context tracking code, irqentry_nmi_enter() and
   irqentry_nmi_exit() use __kern_my_cpu_offset() for per-CPU accesses
   while RCU is not watching, and the noinstr sched_clock() read
   functions raw_counter_get_cntpct_stable() and
   raw_counter_get_cntvct_stable() use it too.

 - The alternative callback kvm_patch_ich_vtr_el2() calls
   is_hyp_mode_available().

 - cpu_idle_poll() calls cpu_relax() between ct_cpuidle_enter() and
   ct_cpuidle_exit(), while RCU is not watching. The other function it
   calls there, tick_check_broadcast_expired(), is noinstr.

With clang, an arm64 defconfig build has out-of-line copies of all of
these helpers, called from the functions above. The copies are untraced
only because inline implies notrace.

Mark them notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/arm64/include/asm/cpufeature.h     | 4 ++--
 arch/arm64/include/asm/memory.h         | 2 +-
 arch/arm64/include/asm/mmu.h            | 2 +-
 arch/arm64/include/asm/percpu.h         | 2 +-
 arch/arm64/include/asm/ptrace.h         | 2 +-
 arch/arm64/include/asm/vdso/processor.h | 2 +-
 arch/arm64/include/asm/virt.h           | 2 +-
 7 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/cpufeature.h b/arch/arm64/include/asm/cpufeature.h
index 7d7b8eb7f72f..e1602d5de94f 100644
--- a/arch/arm64/include/asm/cpufeature.h
+++ b/arch/arm64/include/asm/cpufeature.h
@@ -774,7 +774,7 @@ static __always_inline bool system_supports_fpsimd(void)
 	return alternative_has_cap_likely(ARM64_HAS_FPSIMD);
 }
 
-static inline bool system_uses_hw_pan(void)
+static inline bool notrace system_uses_hw_pan(void)
 {
 	return alternative_has_cap_unlikely(ARM64_HAS_PAN);
 }
@@ -955,7 +955,7 @@ static inline bool cpu_has_hw_af(void)
 						ID_AA64MMFR1_EL1_HAFDBS_SHIFT);
 }
 
-static inline bool cpu_has_pan(void)
+static inline bool notrace cpu_has_pan(void)
 {
 	u64 mmfr1 = read_cpuid(ID_AA64MMFR1_EL1);
 	return cpuid_feature_extract_unsigned_field(mmfr1,
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memory.h
index a2b7a33966ff..e9a89fb32d50 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -223,7 +223,7 @@
 #include <asm/sections.h>
 #include <asm/sysreg.h>
 
-static inline u64 __pure read_tcr(void)
+static inline u64 __pure notrace read_tcr(void)
 {
 	u64  tcr;
 
diff --git a/arch/arm64/include/asm/mmu.h b/arch/arm64/include/asm/mmu.h
index 5e1211c540ab..0889a37c4299 100644
--- a/arch/arm64/include/asm/mmu.h
+++ b/arch/arm64/include/asm/mmu.h
@@ -55,7 +55,7 @@ typedef struct {
  */
 #define ASID(mm)	(atomic64_read(&(mm)->context.id) & 0xffff)
 
-static inline bool arm64_kernel_unmapped_at_el0(void)
+static inline bool notrace arm64_kernel_unmapped_at_el0(void)
 {
 	return alternative_has_cap_unlikely(ARM64_UNMAP_KERNEL_AT_EL0);
 }
diff --git a/arch/arm64/include/asm/percpu.h b/arch/arm64/include/asm/percpu.h
index 3cc316091d66..0cb3a02b1f5f 100644
--- a/arch/arm64/include/asm/percpu.h
+++ b/arch/arm64/include/asm/percpu.h
@@ -37,7 +37,7 @@ static inline unsigned long __hyp_my_cpu_offset(void)
 		    "mrs " dst ", tpidr_el2",				\
 		       ARM64_HAS_VIRT_HOST_EXTN)
 
-static inline unsigned long __kern_my_cpu_offset(void)
+static inline unsigned long notrace __kern_my_cpu_offset(void)
 {
 	unsigned long off;
 
diff --git a/arch/arm64/include/asm/ptrace.h b/arch/arm64/include/asm/ptrace.h
index ad0ad30b36cd..5927ccfdf6b5 100644
--- a/arch/arm64/include/asm/ptrace.h
+++ b/arch/arm64/include/asm/ptrace.h
@@ -360,7 +360,7 @@ static inline unsigned long regs_get_kernel_argument(struct pt_regs *regs,
 struct task_struct;
 int valid_user_regs(struct user_pt_regs *regs, struct task_struct *task);
 
-static inline unsigned long instruction_pointer(struct pt_regs *regs)
+static inline unsigned long notrace instruction_pointer(struct pt_regs *regs)
 {
 	return regs->pc;
 }
diff --git a/arch/arm64/include/asm/vdso/processor.h b/arch/arm64/include/asm/vdso/processor.h
index 7abb0cc81cd6..4b246882d41c 100644
--- a/arch/arm64/include/asm/vdso/processor.h
+++ b/arch/arm64/include/asm/vdso/processor.h
@@ -7,7 +7,7 @@
 
 #ifndef __ASSEMBLER__
 
-static inline void cpu_relax(void)
+static inline void notrace cpu_relax(void)
 {
 	asm volatile("yield" ::: "memory");
 }
diff --git a/arch/arm64/include/asm/virt.h b/arch/arm64/include/asm/virt.h
index a5bde8cc5df5..6b5e557b8ba2 100644
--- a/arch/arm64/include/asm/virt.h
+++ b/arch/arm64/include/asm/virt.h
@@ -104,7 +104,7 @@ static inline bool pkvm_force_reclaim_guest_page(phys_addr_t phys)
 #endif
 
 /* Reports the availability of HYP mode */
-static inline bool is_hyp_mode_available(void)
+static inline bool notrace is_hyp_mode_available(void)
 {
 	/*
 	 * If KVM protected mode is initialized, all CPUs must have been booted
-- 
2.53.1-Meta


