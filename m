Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB06606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 12:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aunCsu/L
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvW2n39ZMz30VQ;
	Wed, 23 Dec 2026 23:07:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1032"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798027649;
	cv=none; b=m2tUv7LxGzdgND6jRinZqcetJ4V5iYLciWjri7DRQcZf/UdufYNgogwA4rLn5yUInUtUQgcnWGDzX7dEVSutZ9UAWU3wsc6+HL5i1WOtE7YNdrQsoanAKjj4cd+9DBiq/9O8c1Cz7bkju0LTjyXxFPqv73Xp2fmnC2JbIyTY3OYPNO0/NMf+nJaIs35kAFiJxLiH0XuJ8u54SolcU8nM7BHjibJJgAz2NWGMSZs/y4SiWcNhUpK1Pb1naWRevUxCDDw2MKd9loP863jkiDs9HKMn6BDJrlc3mif3FZ10rD5e/Wd5jFlNAq4hpTxvCtt5Wf5jDoGV1l0Lde5GLnFZSw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798027649; c=relaxed/relaxed;
	bh=vY1Zd9fWnTYSFW/ivHE24fBXyaVTx/zvm3jXqWN7V04=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=oIhoKfHuZO+7RsNNjVbS3vtduhsqOGUsdNVU99/d803/NQ6YVwucDTp+f/0kl1hE0VsRLGGRecrBuufuHFnimcK5hRH/V3JKDZ+W4G4WozM6bqtPbzwZorwLGVpm2tvKLmESl7p+ikW3T8eszkDCLecz4XRFZrqvP/qmRCyjfjE2wy+s7Qi4WyKOO2TwSHIUT0lPU3UsNlffyHa7u6AHYL4wt1Bkqou3lkBTIOQlzvif6K4YlE7PQX4mwGT98OfyQO9lmGmSmbILWwrBztIR4q/IF9RzjlDFk6yIKv+VZ9RtttCcfXfvdkOx5NsU2X6N1GUA83BsBvLsfseqevJK3Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aunCsu/L; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1032; helo=mail-pj1-x1032.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aunCsu/L;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1032; helo=mail-pj1-x1032.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1032.google.com (mail-pj1-x1032.google.com [IPv6:2607:f8b0:4864:20::1032])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvW2m5D7gz2ygJ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 23:07:28 +1100 (AEDT)
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so255753a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 04:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027646; x=1798632446; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vY1Zd9fWnTYSFW/ivHE24fBXyaVTx/zvm3jXqWN7V04=;
        b=aunCsu/LqGEJeeJUZW8N77OP4H0JT9KX/82gKJ/XwVfGihy0MSdS1Nb4ZBCslS0Poy
         U1+E4oYkhYGz9lbFH6qvD4WBg9yP1mZ36p4wAzeVm4a73vaGDrqiMSbbjCZmCH+ZMVnu
         Y+/f9KFDOT3BJ6OUD6O0Vo5VPYwJatMb0PQWAuXNTxHcqcPJHeH7+EI9VYtjxm1UyCF+
         bl9ef48rSLyu2ljGU8XovxJ0KCClDP2Wr0l/ZMIzO2+Y+8EH9XFhCLnKNLAClzpaMrhS
         wLHbeamgLkTvfbfYOLJEqgJUsil5zMLaS7XxdIOplnBmY0KAz7cJX/NeX5sXbohIF2gw
         Nw8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027646; x=1798632446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vY1Zd9fWnTYSFW/ivHE24fBXyaVTx/zvm3jXqWN7V04=;
        b=fyNp/XIO/cmnbrcN20NWg6JKxicQZbPQOKmK4GG51+le2o6Wc/qwC0sKnKI8EC3BJp
         /9eoDdB0m+KduXxbq5+0jVgxvezvCtJCT2gESRC/GXliQvpERwqcft/gfw+UJ8MQZmYb
         slbtfrS0AUaG+nmQ3vVs04fckYzkVJ9UkRmc0nEh+asqbbuKlaO9RJEW+GmU34iyzz1S
         4GQo3FPbSux4g/ZAuRuyH2/ZPEFPthExvYky7k55lE8H9Sj05X/cl2Eq1L8AGalwq2fT
         46+WTtvB9KZpzFisWislaVzi8KPdLvA/UOfpNBDgyqZLMXkDXNnRtdM8T28Q0SsPHrPs
         V5vw==
X-Forwarded-Encrypted: i=1; AL+hErH9HXd59/9gg3gJ8E2QR9EW1rJTQYOQhw0KB5S6ktR6i9ih9dejW5P055LlxMHQU0rIX9FNrqZ2pl7FUBM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFXrbAzjMnivlbzP7824M/24BRfdt2lbiMu8MJuQ8aA4hukP5pp
	HfFgjFQ+xIinv4SJBRa9QQUBI9Tj60AGMw250asblk738xFBwi0I+mQD
X-Gm-Gg: AZFdTZc93av4yHBAvZY1Slp0Q6rzE84xUnjAeiZIzXgKO1tV/IUtd/h4qHZfiU/6g4m
	RDJRkmL3+1c1kdSEWfYXCSYUJJeyE2rJd+yZAIqjlSQaEyuCGoHhIx/zPgqgIVifJxZNG9dKzZR
	b3ZHfnZE2DTF6ier+Nv46tyRPLIEKurdtHyspVthH8+G3phH5g7ErpEtzGa+S6FJbPcI0ByQIKj
	Sa0vooeuO8J9GcPJvvEGqH0CInGJhAYPuAVyaa0fvKjC2cMKb4reaAT8goHXNLfbWNpDZA39fYe
	COmIYPrTW36ij/3R+ZXR8KPYFVsG8LJJxk6hz3ppq1pzOqZbKMsBWKDKZEQUinsMJOei297oOrb
	IOw4BXHyeMFRYZVtHpsC83KxcM1uWyC3S3INHruueHH7WUBX4/9SkxYue9+FweSE7fejebdj4Md
	rkJLJH3OLpBher9ui8fcFW6+c+o1J9m2dIp8F+nhRTXG+ck/8iGxNATfrsssvJW4u6twIgIkNqQ
	Xmi+kiaUzw+bv6e3XTM9OjRdOTyGLZHwpvk54bFyniEY3VTqtcjzg0iUYUVjik5PD/eDF3kYZ9t
	yBD1FHS6uUCQkdQoQkHg1clW9UL/b9aDASvuNvWmeTff48V4SEjYxiydEyV5LJXB4HNCGZuL6kZ
	PPE9/6CgkPU2ShUSqShJNCksazgE=
X-Received: by 2002:a17:90a:10c2:b0:3bb:f56f:e19 with SMTP id 98e67ed59e1d1-3bbf56f143amr334878a91.22.1798027646408;
        Wed, 23 Dec 2026 04:07:26 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm15982865a91.15.2026.12.23.04.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:07:25 -0800 (PST)
From: "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	mkchauras@gmail.com,
	msuchanek@suse.de,
	yeoreum.yun@arm.com,
	renzo@cs.unibo.it,
	mchauras@linux.ibm.com,
	bwiedemann@suse.de,
	agordeev@linux.ibm.com,
	sayalip@linux.ibm.com,
	frederic@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH V4 1/2] powerpc: Support for generic TIF bits
Date: Wed, 23 Dec 2026 17:37:07 +0530
Message-ID: <20261223120708.1426612-2-mkchauras@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223120708.1426612-1-mkchauras@gmail.com>
References: <20261223120708.1426612-1-mkchauras@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

powerpc already uses GENERIC_ENTRY for the irq entry/exit path.  That
means the generic entry code handles all the arch-independent
thread_info flags (TIF_SIGPENDING, TIF_NOTIFY_RESUME, TIF_NOTIFY_SIGNAL,
TIF_NEED_RESCHED, TIF_NEED_RESCHED_LAZY, TIF_UPROBE, TIF_PATCH_PENDING,
TIF_MEMDIE, TIF_RSEQ, TIF_HRTIMER_REARM, TIF_USER_RETURN_NOTIFY) on
behalf of the arch.  The only remaining blocker was that powerpc defined
its own bit numbers for those flags, which conflicted with the layout
required by the common header include/asm-generic/thread_info_tif.h.

This patch selects HAVE_GENERIC_TIF_BITS and switches powerpc's
thread_info.h over to include <asm-generic/thread_info_tif.h> for the
arch-independent bits, using HAVE_TIF_NEED_RESCHED_LAZY to opt in to
the lazy-preemption flag.  The powerpc-private bits (TIF_RESTORE_TM,
TIF_SINGLESTEP, TIF_RESTOREALL, TIF_NOERROR, TIF_EMULATE_STACK_STORE,
TIF_ELF2ABI, TIF_32BIT) are renumbered to start at bit 16, which is
the reserved range for arch use.

Enabling HAVE_GENERIC_TIF_BITS unlocks the following features that were
previously unavailable on powerpc because their Kconfig dependencies
could not be satisfied:

  1. RSEQ_SLICE_EXTENSION (CONFIG_RSEQ_SLICE_EXTENSION)
     Allows userspace to register an RSEQ critical section and request
     a limited time-slice extension when the task is about to be
     preempted.  The kernel grants the extension (via the RSEQ shared
     data ABI) so the critical section can complete, avoiding the
     thundering-herd problem where many threads spin on the same
     lock/resource after a preemption.  This feature requires a
     dedicated TIF_RSEQ bit, which only exists when HAVE_GENERIC_TIF_BITS
     is set.  Depends on: RSEQ && HIGH_RES_TIMERS && GENERIC_ENTRY &&
     HAVE_GENERIC_TIF_BITS.

  2. HRTIMER_REARM_DEFERRED (CONFIG_HRTIMER_REARM_DEFERRED)
     Defers re-arming of the hrtimer interrupt to the return-to-user
     path, using the dedicated TIF_HRTIMER_REARM bit.  This avoids
     redundant hrtimer_interrupt() invocations within the same tick
     period and reduces latency jitter for high-resolution timer users
     (e.g., PREEMPT_RT workloads, audio, real-time tasks).  Depends on:
     GENERIC_ENTRY && HAVE_GENERIC_TIF_BITS && HIGH_RES_TIMERS &&
     SCHED_HRTICK.

  3. Dedicated TIF_RSEQ flag (fast-path RSEQ handling)
     Without HAVE_GENERIC_TIF_BITS, TIF_RSEQ falls back to aliasing
     TIF_NOTIFY_RESUME, forcing the generic entry slow-path to run on
     every return-to-user for all RSEQ-registered threads.  With the
     dedicated bit, the fast path can skip RSEQ work unless the flag
     is actually set, reducing overhead in the common case.

  4. TIF_USER_RETURN_NOTIFY
     The generic bit for the user-return-notifier subsystem
     (kernel/user-return-notifier.c).  Used by KVM on x86 to lazily
     restore guest MSRs; having the generic bit available means future
     powerpc KVM work can use the same infrastructure.

The arch-specific bits that do not exist in the generic header retain
their private numbering in the powerpc-reserved range (bits 16+), so
no existing powerpc functionality is affected.

Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):

  * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
    param_test, basic_percpu_ops_test, syscall_errors_test,
    slice_test via run_timeslice_test.sh)
  * Boot and basic workload testing shows no regression

Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
---
 arch/powerpc/Kconfig                   |  1 +
 arch/powerpc/include/asm/thread_info.h | 37 +++++++++-----------------
 2 files changed, 14 insertions(+), 24 deletions(-)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index c3b6cd655606..46e4b8398aa4 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -255,6 +255,7 @@ config PPC
 	select HAVE_FUNCTION_GRAPH_TRACER
 	select HAVE_FUNCTION_TRACER		if !COMPILE_TEST && (PPC64 || (PPC32 && CC_IS_GCC))
 	select HAVE_GCC_PLUGINS
+	select HAVE_GENERIC_TIF_BITS
 	select HAVE_HARDLOCKUP_DETECTOR_ARCH	if PPC_BOOK3S_64 && SMP
 	select HAVE_HARDLOCKUP_DETECTOR_PERF	if PERF_EVENTS && HAVE_PERF_EVENTS_NMI
 	select HAVE_HW_BREAKPOINT		if PERF_EVENTS && (PPC_BOOK3S || PPC_8xx)
diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/include/asm/thread_info.h
index 8ea422efcff3..c0cfee663311 100644
--- a/arch/powerpc/include/asm/thread_info.h
+++ b/arch/powerpc/include/asm/thread_info.h
@@ -93,43 +93,32 @@ void arch_setup_new_exec(void);
 
 #endif /* __ASSEMBLER__ */
 
+#define HAVE_TIF_NEED_RESCHED_LAZY
+#define HAVE_TIF_POLLING_NRFLAG
+
+#include <asm-generic/thread_info_tif.h>
 /*
  * thread information flag bit numbers
  */
-#define TIF_SIGPENDING		1	/* signal pending */
-#define TIF_NEED_RESCHED	2	/* rescheduling necessary */
-#define TIF_NOTIFY_SIGNAL	3	/* signal notifications exist */
-#define TIF_RESTORE_TM		5	/* need to restore TM FP/VEC/VSX */
-#define TIF_PATCH_PENDING	6	/* pending live patching update */
-#define TIF_SINGLESTEP		8	/* singlestepping active */
-#define TIF_NEED_RESCHED_LAZY	9       /* Scheduler driven lazy preemption */
-#define TIF_RESTOREALL		11	/* Restore all regs (implies NOERROR) */
-#define TIF_NOERROR		12	/* Force successful syscall return */
-#define TIF_NOTIFY_RESUME	13	/* callback before returning to user */
-#define TIF_UPROBE		14	/* breakpointed or single-stepping */
-#define TIF_EMULATE_STACK_STORE	16	/* Is an instruction emulation
+#define TIF_RESTORE_TM		16	/* need to restore TM FP/VEC/VSX */
+#define TIF_SINGLESTEP		17	/* singlestepping active */
+#define TIF_RESTOREALL		18	/* Restore all regs (implies NOERROR) */
+#define TIF_NOERROR		19	/* Force successful syscall return */
+#define TIF_EMULATE_STACK_STORE	20	/* Is an instruction emulation
 						for stack store? */
-#define TIF_MEMDIE		17	/* is terminating due to OOM killer */
 #if defined(CONFIG_PPC64)
-#define TIF_ELF2ABI		18	/* function descriptors must die! */
+#define TIF_ELF2ABI		21	/* function descriptors must die! */
 #endif
-#define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
-#define TIF_32BIT		20	/* 32 bit binary */
+#define TIF_32BIT		22	/* 32 bit binary */
 
 /* as above, but as bit values */
-#define _TIF_SIGPENDING		(1<<TIF_SIGPENDING)
-#define _TIF_NEED_RESCHED	(1<<TIF_NEED_RESCHED)
-#define _TIF_NEED_RESCHED_LAZY	(1<<TIF_NEED_RESCHED_LAZY)
-#define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
-#define _TIF_POLLING_NRFLAG	(1<<TIF_POLLING_NRFLAG)
 #define _TIF_32BIT		(1<<TIF_32BIT)
 #define _TIF_RESTORE_TM		(1<<TIF_RESTORE_TM)
-#define _TIF_PATCH_PENDING	(1<<TIF_PATCH_PENDING)
+#define _TIF_SYSCALL_AUDIT	(1<<TIF_SYSCALL_AUDIT)
 #define _TIF_SINGLESTEP		(1<<TIF_SINGLESTEP)
 #define _TIF_RESTOREALL		(1<<TIF_RESTOREALL)
 #define _TIF_NOERROR		(1<<TIF_NOERROR)
-#define _TIF_NOTIFY_RESUME	(1<<TIF_NOTIFY_RESUME)
-#define _TIF_UPROBE		(1<<TIF_UPROBE)
+#define _TIF_SYSCALL_TRACEPOINT	(1<<TIF_SYSCALL_TRACEPOINT)
 #define _TIF_EMULATE_STACK_STORE	(1<<TIF_EMULATE_STACK_STORE)
 
 #define _TIF_USER_WORK_MASK	(_TIF_SIGPENDING | _TIF_NEED_RESCHED | \
-- 
2.56.1


