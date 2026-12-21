Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5CF606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXu6BuFb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtJBs3wbDz2xHX;
	Mon, 21 Dec 2026 23:55:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1229"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797857717;
	cv=none; b=Jy767TSNzgNxZIRqvka7Gu48LgXrF03YzjEwrBeT4yb2cnczV0p8o4tcn3WAlhfjpYn2bH0AEt1hV0rNg/TH5bvf8siRuS05/9JvF+KGWhVqlYArhpkAax9kqj/IL7f+MMKCe4OYsX5I7g8RuMkh2mTRopmHsal9FLx+IZUpT+oNQr2/D0DIfrBAQTWBplnwg7elFtRGl3doBTenELgWVqEN/RlK6AAXTvyjgBWRaAjw8vRTIx5WAUNJc4tHRtPNxObpkgjOdp8rgdwh1ts2X39htQxzoVmc0WQFiu/Y6hRBGzzekXZBYpdNkY7Z68wwCtvTreWJgE578F2rqW/qPA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797857717; c=relaxed/relaxed;
	bh=YRRv4tuss8m2Nx5h3gWBhh49zRC/zg5YmYrtnlF1Y8Q=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=RoHNfdpMsSDHLpoyYfZhf1vrEroA09sflDMje3ddmgEUwvPUtmkdjtsIrfHhwkbZlm5SqIFTLUfCdfF8+IMVSU/5/8bP1hcWMAUhENO8zgwaenJa7Zr9bClEX7nxT6MpjKDYU4e1HIarheKqB0hlBGCiTybAW23uoOchV2Tk3LqffMq5NSS1evO1NzgQGwS3cHVB0Mhb5QB80GWBcpKTXrJCWTjpfzTozjwxJIDphbXvKQ8/5kqQRLj1RxBy30NoH8AYDimqDOySeNofAiRGNx2cVVJTksJpXtUc1uzr7llmekVwUssSiGfbdMlv3saSv8dLueut0bPMvw97FqKnkQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXu6BuFb; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXu6BuFb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1229.google.com (mail-dl1-x1229.google.com [IPv6:2607:f8b0:4864:20::1229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtJBr0SFyz2yST
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 23:55:15 +1100 (AEDT)
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1c00498b961so4517499c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 04:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797857713; x=1798462513; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YRRv4tuss8m2Nx5h3gWBhh49zRC/zg5YmYrtnlF1Y8Q=;
        b=hXu6BuFb7CwZx8+dm8f2iW/ZJYFJ6ojU2J2Q52VarjaLZexXDi0l2cwtL9xDP7Slro
         ocE3mSIka2ENpxLS1/t2wkpGQRIksWhOyUBJcuJbQ634X6sQP4hiLDP7ggChnm4hU9PI
         AOj4v8eFEePo1UMtppB/A2NtHQ2xEts/gWaqm/VOnkvxidxx6HbVcqRNSkX73UAtEQij
         aHPEgateCtDK4YG1GAappiCnl/r8gSTpwfOhNb8OVEze+MQaEuUD4c0fqe/mwBU2dwWv
         CODhr3LN0zlkFPQqBMQ83l0DpCJsJDA4ijRiuGSDjR0qFQjPFy/nDFEsq6YOEnEn1AJI
         xskw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857713; x=1798462513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YRRv4tuss8m2Nx5h3gWBhh49zRC/zg5YmYrtnlF1Y8Q=;
        b=J4oZS3gkISsDdJY4Jt63xriOmAfGhEOHbq31bRHDi2HoOflDgjn51uHhzR6BEDKVhE
         AGFjn401O+oQbOyPWkEgCYB7caJ4SrjD1Hwurk5Hu3/ZBJHtLpeTIx6aogbE16X2Ka7Z
         QEAnBFrPlB31WMOvI8bG0c5pp2onEO4XnA9Njs9kEHzMV4Op7AW4aeD/sRjyelLED+61
         jnWObsGlCRq5ysVHQk1hKWJ8XkuhTzmUJkTwB7s3kqXk4skk9ksXRAcNeQtVobn+3u2S
         LaRN4KpgvXbmEftYxTNiUtCFeE+P3fyq0q09m8N7qMvIwEYtvyPQE/U+rPu3DxpeYhhS
         Cs0A==
X-Forwarded-Encrypted: i=1; AL+hErHEZ4jAaWelkG2sg3X73G3ABAg6n7GG369egN2R3W8QoImzFFgdBrDlBUuEAs/LqPQcDj5c2svpiEPJ55w=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEJe186kg6sINKbuJVo8W91wrt2mlDA1UOKWhLOR+J6sQAFEO+V
	Fl5oxVjqoDpmbgDk526mp4pcYTzNHWOiz33nidermAnPbwYdM7bMaBiA
X-Gm-Gg: AZFdTZeywm2kB9EHe/KGZ9vTUJQrm4b+cr/b/uRKYWgAT/Y8jDDrs6CsAQot+FQKf9c
	TXKc+KiynRZGIZjovs//bXkA0P57niNE39r8npH6K+bX5tOJ1Cl0+nxutnSM7wgllICM6Koizp5
	RhvFXYrUCq1wCOzOqcJqLTzo7qZUhGTYaWmAbIU7RYLzpF7s2j+6ln4OL0PDjUebrQChsFvtOMu
	pu3NfMKEhXuzw3c771xJG6Gv48Cfr+YmRZSibauSOHuuftVV7C4BMhIFAUubu5C6UulVPtoUs3R
	xAHXIxDktkplDsiJEithNRm/usesptgXFFRyIO+wr7shwtVjWkPlp8Yl2QNOc7lLgvom5prHBEQ
	gE7y3qWeONYlRdnYBtsrDuu55fnbUlC1D0CWVfmx9TOZ+tQF9UKinJAKu+c24rUs4f3X/+P5lO8
	1Ou1PDU17av2QGwmmNbw9EuDtrxkyskzmlH2Mh8AN9/4ZeAN6mofexauYOOxEh5rOQoXGYXas4g
	+zIW+hHlpSYLAbJ+fGBFbJnvfafPxGcE9kXULEhi+uWc1l8ZUSfBLRiI6ObvhVq26M0GLlMymzw
	gFE6yq2m+MpPqN00S1ev8T2QtUKXsaVL//JTBEO15IrpNWKEvOy3+kMdDE5++oDzMHqfcrBmZLw
	Y2Z6g2nj/mYS56q6d0nA+jCcB7V+WF/M9LL7/Q/XKEUI=
X-Received: by 2002:a05:7300:220b:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-38a9cf769fcmr10430089eec.12.1797857712802;
        Mon, 21 Dec 2026 04:55:12 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm24271304eec.28.2026.12.21.04.55.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:12 -0800 (PST)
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
	atrajeev@linux.ibm.com,
	renzo@cs.unibo.it,
	agordeev@linux.ibm.com,
	bwiedemann@suse.de,
	mchauras@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH V3] powerpc: Support for generic TIF bits
Date: Mon, 21 Dec 2026 18:25:02 +0530
Message-ID: <20261221125502.609880-1-mkchauras@gmail.com>
X-Mailer: git-send-email 2.56.1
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
TIF_ELF2ABI, TIF_POLLING_NRFLAG, TIF_32BIT, TIF_SYSCALL_RET) are
renumbered to start at bit 16, which is the reserved range for arch use.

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
  * tools/testing/selftests/timers/hrtimer-rearm.sh -- deferred=1
    events observed; no new dmesg warnings
  * Boot and basic workload testing shows no regression

Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
---
This patch is applicabe on powerpc/next-test

Changelog:
V2 -> V3:
 - Rebased to latest powerpc/next-test
V2: https://lore.kernel.org/all/20261027074710.129819-1-mkchauras@gmail.com/

V1 -> V2:
 - Commit message updated
V1: https://lore.kernel.org/all/20261021144453.232372-2-mkchauras@gmail.com/

 arch/powerpc/Kconfig                   |  1 +
 arch/powerpc/include/asm/thread_info.h | 34 +++++++++-----------------
 2 files changed, 12 insertions(+), 23 deletions(-)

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
index 8ea422efcff3..93e9e03a6454 100644
--- a/arch/powerpc/include/asm/thread_info.h
+++ b/arch/powerpc/include/asm/thread_info.h
@@ -93,43 +93,31 @@ void arch_setup_new_exec(void);
 
 #endif /* __ASSEMBLER__ */
 
+#define HAVE_TIF_NEED_RESCHED_LAZY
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
+#define TIF_POLLING_NRFLAG	22	/* true if poll_idle() is polling TIF_NEED_RESCHED */
+#define TIF_32BIT		23	/* 32 bit binary */
 
 /* as above, but as bit values */
-#define _TIF_SIGPENDING		(1<<TIF_SIGPENDING)
-#define _TIF_NEED_RESCHED	(1<<TIF_NEED_RESCHED)
-#define _TIF_NEED_RESCHED_LAZY	(1<<TIF_NEED_RESCHED_LAZY)
-#define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
 #define _TIF_POLLING_NRFLAG	(1<<TIF_POLLING_NRFLAG)
 #define _TIF_32BIT		(1<<TIF_32BIT)
 #define _TIF_RESTORE_TM		(1<<TIF_RESTORE_TM)
-#define _TIF_PATCH_PENDING	(1<<TIF_PATCH_PENDING)
 #define _TIF_SINGLESTEP		(1<<TIF_SINGLESTEP)
 #define _TIF_RESTOREALL		(1<<TIF_RESTOREALL)
 #define _TIF_NOERROR		(1<<TIF_NOERROR)
-#define _TIF_NOTIFY_RESUME	(1<<TIF_NOTIFY_RESUME)
-#define _TIF_UPROBE		(1<<TIF_UPROBE)
 #define _TIF_EMULATE_STACK_STORE	(1<<TIF_EMULATE_STACK_STORE)
 
 #define _TIF_USER_WORK_MASK	(_TIF_SIGPENDING | _TIF_NEED_RESCHED | \
-- 
2.56.1


