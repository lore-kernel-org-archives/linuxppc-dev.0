Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52533606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 05:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfjUfcIG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvyg71PCtz2ySV;
	Thu, 24 Dec 2026 16:52:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798091523;
	cv=none; b=TrXTMtXL4qSFE89V4DWFugEDnwp0Zisn42mI9bnPz3D8tTdkRo54Qg6FCdRC0Q+mM6SYzrpQjAhz44kWKi5vJ8qe8CiIDrtsL5j7aplvExfdV3mxP8s9lFvfWYYIQrodnuH00iXl31mlYtlIO45UpQNCgZ64ncBFZ/tKBBq6F+gyFDVncV40hinvfQ5iz1lxKctUvyYef2n5iEWuVihhlyUj+qE/q9hXj/Np/E+zePtGK6S15P5v5wjDbbNm+ZdjT2z8C1EiHGhTU9cLb9bBbxjuH+pphdMVh6ZZIbbGo6aylAmPpGic8u9R+Cj7iQuQLE1w/KNok3xA3nVWpRm/3w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798091523; c=relaxed/relaxed;
	bh=o84ErMjTSJqoq6+GzuxcpkQe3e97PSV1xR/z3LysY5U=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=OIDSxuApUcF/WY2SE5S4oB3s4MKc4v0TGNuDng/hoNC1ORNcg3eOhDZPJLSKV9ZabgQ1SzUz4YJbF2TwutF7/2lN4XT1G4Lcqz4t/2IYR5FWt1CzKfv/Y2kdmkt3OOm8HJK5RpoAgpX/6MzBdTX6QNHM8KGlJrcWhFGqCa/WZuF5NSxC9wXiSpFY8Ojc22/ZMAIAIM3NIX/B/23ywRGc3DkbpBIqLCi+WNfNwcWDZ+k+nQEVNHjBFioitZmsevZl45xOfkhjSg+j895jM+6ozXR+roI44qOwd5/hu3tsodZ+ks9u+CLe3Sks5y66SspOKgB/THWbcBuzc7odLcKnfA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfjUfcIG; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfjUfcIG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com [IPv6:2607:f8b0:4864:20::1331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvyg63Q9Wz2ySS
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 16:52:02 +1100 (AEDT)
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-38af265f23cso5050529eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 21:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091520; x=1798696320; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o84ErMjTSJqoq6+GzuxcpkQe3e97PSV1xR/z3LysY5U=;
        b=MfjUfcIGLsZvGZG2bnaTFU5eUyYlS8i0T7zP/RruuBFMQNwY4co0dGyzHmEfmT9n3R
         ol1j1UfpQqfI1+EAQRcq8jYWb5tyhFy2wR4JaasxGUJD9dkipn3GvhTIoO40SLemInbZ
         roP3nD6JiwUqdzwQqrFrijYS7pQnxki0gBHMpAklFJMwDUAqKuKISNOTy8RZcu4//ZUn
         qWHT8Jz95pVIyG+iOmj5ovlHBVYK6OQhtsX67l9VJHnP3vYRR3FH/kLMsXU58MC8spez
         rBNd8HuEl2jF3IkTsINLCKimgprJoqkQAjibzFAokira0dCoka8kuMuxw/Z3kLBHvFrk
         gVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091520; x=1798696320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=o84ErMjTSJqoq6+GzuxcpkQe3e97PSV1xR/z3LysY5U=;
        b=BlLCsnCo0gSikUaOqdXhUcqk/vdAwQnujlI3wegzKUyxQKQhQiHcR0IbNXHArz0e3B
         XTE0x6v2MmuOBVQS3+p9bVmIg/AHF9zJ26xxpziwAmcJFefd7STSoDWOnQXS8AN2HmL+
         RlADZ3pQj9mN7/03F2DzKDbVgiGnO9ROv5np7A4t4V8+LFu6TyVazYfjxpxRR6Ued6nO
         Go39LfUlVQpfoB++GcBGKaG5hR8ViFbUJJ45rdOsIjnzIY5wUCcPfqWfd19A5FVLbXyf
         BU2ViKW7ikW7nhaqTCKICtMGpTFEeW9ZvFKmtTOKm22bBVtp2te88O2ih4hJIVPHRJND
         w8ng==
X-Forwarded-Encrypted: i=1; AL+hErGqOoL/8rtj5V5TiFVufdTfIOg2WWjl6RlOdxZxkeugVEjj7QrU2IRT56ntok77HqQ5q6OdCE1zq580dmE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH03E2ALT+GFlOE0/VtrM93ICpJZdlvhqtw8VXKjYpgqcJW2yXH
	XzVf9n0LA94J+NhgdDDoV6vH6b+8jzZk4E9B8hCA6PTd6nER1Q2Jcu8o
X-Gm-Gg: AZFdTZe1VWNvODH2QjaZWHFGUSPIxhu35VALs9Gek5OCPwBB2Q5MEbTbVVhP4JIEiE5
	+a2g/iK3X4wGrXhy4R18OB1uG0YWEsuLY2arBYlgh9Xp7TpcbRmg6PrGJzfBlCMsDGt3jDLy700
	x/CZby0E6MihylUq03/hvLwPdDjpnqDPVIBc/i8q8EMY0qy7/PkjqrFzWy4TEJaYZp4NuUEVOps
	10KgJJQ+JmSZi/WQo+FjhBNNpuITJvXrgXGecUU2jn/tHUSEXalTCKVHxkhrDs6IhNWkJnxzRpi
	0GOhTQwP2H3iFdSd29AaqvxcrM3bHTaSJnYZDoIuEkKaan+y78vyAyq8rFX1B7r7MklIFhWADfi
	QZ3HT+r+dKg8+oLJ7gybrC2RBJuGA8FMN41Ln6FnPRBZ4VT5FFqZb8FylZDKZkjeBeJxVl+wUO2
	mzYLiyh0jBhD/6ZtUUgUNfMGGm4viIspNs8WhgLXi02fd0eNB/8V36BEWhX403NCL1Lt0zXOTqp
	38u+3gVVGl+pSAsb1ZM2NrL9WcJ5nxqCtWWOBM7I34eBHkFb9xpXyU9kFWqCvaLgIpTrHSCmxGw
	VB02kV55tsiUzRc0v/FXIworK3I7+mOYj04b9ZHcyelrtfXJiXkmiWfJVu38+uu3UAshSLM/1tA
	8VB4d4LlIP4a4P/vLzztqEaijqxQ=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr10239354eec.7.1798091520300;
        Wed, 23 Dec 2026 21:52:00 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm279565eec.27.2026.12.23.21.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:51:59 -0800 (PST)
From: "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	mkchauras@gmail.com,
	msuchanek@suse.de,
	yeoreum.yun@arm.com,
	bwiedemann@suse.de,
	renzo@cs.unibo.it,
	mchauras@linux.ibm.com,
	agordeev@linux.ibm.com,
	sayalip@linux.ibm.com,
	frederic@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org
Subject: [PATCH V5 2/2] powerpc: Support for generic TIF bits
Date: Thu, 24 Dec 2026 11:21:38 +0530
Message-ID: <20261224055138.2742845-3-mkchauras@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224055138.2742845-1-mkchauras@gmail.com>
References: <20261224055138.2742845-1-mkchauras@gmail.com>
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

powerpc already uses GENERIC_ENTRY, but defines its own thread_info flag
bit numbers, which conflicts with the layout in
include/asm-generic/thread_info_tif.h.

Select HAVE_GENERIC_TIF_BITS and include <asm-generic/thread_info_tif.h>
for the arch-independent bits. HAVE_TIF_NEED_RESCHED_LAZY and
HAVE_TIF_POLLING_NRFLAG are defined to get TIF_NEED_RESCHED_LAZY and
TIF_POLLING_NRFLAG from the generic header. The powerpc-private bits
(TIF_RESTORE_TM, TIF_SINGLESTEP, TIF_RESTOREALL, TIF_NOERROR,
TIF_EMULATE_STACK_STORE, TIF_ELF2ABI, TIF_32BIT) are renumbered to start
at bit 16, which the generic header reserves for architecture use.
TIF_MEMDIE is now provided by the generic header as well.
No assembly code in arch/powerpc refers to these bits.

This also provides:

  - a dedicated TIF_RSEQ bit, so RSEQ work is only done when the bit is
    set instead of aliasing TIF_NOTIFY_RESUME and forcing the slow path
    on every return to user for RSEQ-registered threads.
  - RSEQ_SLICE_EXTENSION, which depends on HAVE_GENERIC_TIF_BITS.
  - HRTIMER_REARM_DEFERRED, which depends on HAVE_GENERIC_TIF_BITS and
    is enabled by default once its dependencies are met.

Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):

  * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
    param_test, basic_percpu_ops_test, syscall_errors_test,
    slice_test via run_timeslice_test.sh)
  * Boot and basic workload testing shows no regression

Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
---
 arch/powerpc/Kconfig                   |  1 +
 arch/powerpc/include/asm/thread_info.h | 36 +++++++++-----------------
 2 files changed, 13 insertions(+), 24 deletions(-)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index 42ae97b0d16d..b51ad7d47980 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -262,6 +262,7 @@ config PPC
 	select HAVE_FUNCTION_GRAPH_TRACER
 	select HAVE_FUNCTION_TRACER		if !COMPILE_TEST && (PPC64 || (PPC32 && CC_IS_GCC))
 	select HAVE_GCC_PLUGINS
+	select HAVE_GENERIC_TIF_BITS
 	select HAVE_HARDLOCKUP_DETECTOR_ARCH	if PPC_BOOK3S_64 && SMP
 	select HAVE_HARDLOCKUP_DETECTOR_PERF	if PERF_EVENTS && HAVE_PERF_EVENTS_NMI
 	select HAVE_HW_BREAKPOINT		if PERF_EVENTS && (PPC_BOOK3S || PPC_8xx)
diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/include/asm/thread_info.h
index 8ea422efcff3..ffc97d27d338 100644
--- a/arch/powerpc/include/asm/thread_info.h
+++ b/arch/powerpc/include/asm/thread_info.h
@@ -93,43 +93,31 @@ void arch_setup_new_exec(void);
 
 #endif /* __ASSEMBLER__ */
 
+#define HAVE_TIF_NEED_RESCHED_LAZY
+#define HAVE_TIF_POLLING_NRFLAG
+
+#include <asm-generic/thread_info_tif.h>
+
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
 #define _TIF_SINGLESTEP		(1<<TIF_SINGLESTEP)
 #define _TIF_RESTOREALL		(1<<TIF_RESTOREALL)
 #define _TIF_NOERROR		(1<<TIF_NOERROR)
-#define _TIF_NOTIFY_RESUME	(1<<TIF_NOTIFY_RESUME)
-#define _TIF_UPROBE		(1<<TIF_UPROBE)
 #define _TIF_EMULATE_STACK_STORE	(1<<TIF_EMULATE_STACK_STORE)
 
 #define _TIF_USER_WORK_MASK	(_TIF_SIGPENDING | _TIF_NEED_RESCHED | \
-- 
2.56.1


