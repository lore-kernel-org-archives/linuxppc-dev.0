Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F4A606A338
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 05:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1tksGBg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvyg129Sdz30P3;
	Thu, 24 Dec 2026 16:51:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798091517;
	cv=none; b=CtSCRX8qYCVRUrVbp4EcfV5pP4TbK1OybfvsH0Zvx0wy97+qk2T6Wr8SqyzaDOpSiAo3Sgt6x23U2Fb2c5Z0khOnlsVcn+XPQCgvhNyOUzs50Y+x31SZYg5IF/0zmb7XPUV5sJWPfRRIBi7MWwnqPsp4AvUXkqbslSc725tpNg8xXyBTaLeMBlLxSiYIgs0vuet8qwFzb3kMPHShZ8jdEHYRbbkrZaybJzIajYcYU2BF2uy3rICuSuXt0ENDKjL6AksfFHU5958MbjEBBRpK+POAaAPU3Rz/Ckbp8Q/BdYjkKh50jV3GIMFqM6rnxAMLLDGofO9iyGa//K0OKpjIcw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798091517; c=relaxed/relaxed;
	bh=vsdngoJouH75Ut6ti55TnqNIB3yWVzGnqvTMz7oOgBU=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DHYPecM9UAOf6l1Dva5lqacvMfF399HgZMBIwa18lGCmEn8Z3YiOjwa2jiLIoZD2DaB4FK5LwpqyRIXphKGog9Z2Hwa4YdvcD82AWzbFtFsNVj9z74rpILL6WtgnbyPacv5NQqADF3+FGR15DIeMeO6MKNbXC02Cq0Su1OP8q/mmhPiUbgjSgRcC2Bk47CLTyd/g9zyaBtGd+6DtQfaRfrapfuADeClITiK7ec84GsoobQZCZ76UXcdBzjv/y7hJ+uWlKReU9DuKRaKYSf0b4RXGTkabWAwYcq8h6D/PpXQ+gr7dYerF5WpdHKELevHFEXlGzq5d+UN3AdGItx9fdQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1tksGBg; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1tksGBg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com [IPv6:2607:f8b0:4864:20::132c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvyg056Zjz2ySS
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 16:51:56 +1100 (AEDT)
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38d1f92f073so182559eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 21:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091515; x=1798696315; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vsdngoJouH75Ut6ti55TnqNIB3yWVzGnqvTMz7oOgBU=;
        b=U1tksGBg8f2WwliOGq8H8rDuvSDLvkssRBNzPgg7utwaK0LD4QMkugxEUe+7lSrg1c
         NRkffYJXWWDQoQR4U2WsuImuPTM8WSQUA97E3FsObxHhjQUj88iwpNeSNQ1wQQ3BgLcQ
         cOYe2zUixV8YHTOoMWpDps3o3CcQElvP0/cahjrdHk2LD8GbNSsvIwC9u/GZXTalouCt
         8wJ5+uuMsTYcGv/s/c3slM6AORheUQKmiN6wfZRPIgfODtSZyAc2s8ubRb4M5PbJNUwN
         RVv43GIcs4gM8dOZBgbKOu9jc0eh5edb38en7E6ouXoS8/KBKAi8BkSs/F0dhy1jGc0r
         6/6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091515; x=1798696315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vsdngoJouH75Ut6ti55TnqNIB3yWVzGnqvTMz7oOgBU=;
        b=H24jEyUT5sKFCnifz3Yz3Yd1kvc+IsWyyGb9O4l0lpsI+aj7ISYE09Kfrp9P8ApAcT
         BA96VmtMQtI0iWWp+mEyAHpvGkeBSGxvaVU0X9GC5oFEzBgdS6+g+UdJhV7uB12tcp3m
         RfeIjeH2OQdDPb9LociKMBC5wjnZz6Z7cooKYAIF8YBI7P9EOXjeSe0DVV/wn+TrAOee
         qmZYOPeU9qX7nZmHLSR3tPNdfoi9f9N29+Xd6E/AYWHGdWDhYrxYTj7qWlm8UCZuLIjn
         LrHG/glGLFz7RiMCCfPgKj+U+M99c+GRro7cno+1zYyCKZ0ZlseRH7GO52fIKehTF9X/
         XkMA==
X-Forwarded-Encrypted: i=1; AL+hErHDHSinkKj7SWpJqdBcFUIYZ7dxZ8jtDS8TZ6geynM6ZCSvu1JExfaHmH0ySQioDT3yH2rEilm5edN85ik=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF9wpwZHPCcFvzXX2WcUwXvy60g+J4BwL/LcodxmAjxufSDAdwK
	tTucSNASMzPhKnd7/0YuR0HvUeS/EOMrGLb64KJPA4KnHGzolylxokDe
X-Gm-Gg: AZFdTZfwPHWqYlm1TamcJqae28fmCQT1PpUWBHQ7vylRwyeR6WkIjyD2HfK2TRoUvh+
	dEqfDdFiv818zV3XNabHyYZppgEYtJEyr11x5TqJAZHahWIfalDXr03xY3PJDvowPl+u0IAcuIu
	0wPETmaZKmT6SPqIHvmPFFjw3n0ydbEjXoWADKjh+E0jv7ySpwcq1cHm7bvVUcTi45vGvI30ZOo
	czBeTThqJo6zwNAQMfZ9zl4MYA80VSnIWh2jNr/OgIzKOGo+D691aI1t1ElJ2kxdfIYc3AzDVgb
	ldDAJuBRxdUU4gmQ8EsvK+PLbHPiAjZXfa2nAR0/LsOT0MUSpU8EuxOHWLKWurGSmBmBr+nrvAA
	rO/VYh4LNj2r4U7Hyo5fcd7vnyrcXOlCRGyjSDTJ1781FJBKCih8XZWHYWNOU+2bRH+YdYgkhb/
	tqvVV5Bpsq7ullTzq9hPoGBr3qGaTiVUL1SSrDVkJu158FzB6tTe4KdGPuD0fT5b/PO3fnIk4wu
	NA9ZZ3JWw8Ojp+EW57qmRvFthGx0ERFkOx0w7ZQR5G8tbypvhuM6MZFlRA8HLyd0EbJItkr2PNl
	fkr7kP1pl3V4IO24omUNUHEG/pOPUn1fJCvaACb3uavoEYpmt2NKfM0yGa5Q8OlPeV3TNLWBoa6
	IAMHhPjdJ742/to3LYnUA3IsNkJystiBEYpJBKmbLA9Vl4h/N
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr13655509eec.2.1798091514543;
        Wed, 23 Dec 2026 21:51:54 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm279565eec.27.2026.12.23.21.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:51:54 -0800 (PST)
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
Subject: [PATCH V5 1/2] powerpc/time: Keep decrementer positive across deferred hrtimer rearm
Date: Thu, 24 Dec 2026 11:21:37 +0530
Message-ID: <20261224055138.2742845-2-mkchauras@gmail.com>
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

Once CONFIG_HRTIMER_REARM_DEFERRED is enabled, hrtimer_interrupt() only
sets TIF_HRTIMER_REARM and no longer reprograms the decrementer. The rearm
is left to the interrupt exit path.

On Book3S and MPC8xx, SPRN_DEC is level-triggered while negative, and
timer_interrupt() often does not write it because should_hard_irq_enable()
is false. If interrupts are enabled on the exit path before the rearm,
a spurious nested decrementer interrupt is taken. Under CONFIG_PREEMPTION
this can preempt the task before rseq_grant_slice_extension() runs.

Write a positive value to SPRN_DEC in timer_interrupt() before calling
the event handler, unless it is not needed (no deferred rearm, BookE, or
already written). Use set_dec_or_work() so that irq_work is not lost.
Factor the PPC_WATCHDOG-aware value into dec_positive_val().

KVM BookE calls timer_interrupt() with MSR[EE] clear, so irqentry_exit()
skips the deferred rearm and the vCPU can re-enter the guest with hrtimers
unarmed. Call hrtimer_rearm_deferred() at the end of
kvmppc_restart_interrupt(), as x86 does for KVM.

If a deferred rearm is already pending when a nested decrementer
interrupt arrives, *next_tb is still stale, so the event handler would
run a second time. Skip it in that case, using the new
hrtimer_rearm_pending() helper; the pending rearm reprograms the
decrementer.

Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
---
 arch/powerpc/kernel/time.c | 65 +++++++++++++++++++++++++++++---------
 arch/powerpc/kvm/booke.c   |  8 +++++
 2 files changed, 58 insertions(+), 15 deletions(-)

diff --git a/arch/powerpc/kernel/time.c b/arch/powerpc/kernel/time.c
index e00dcda8240b..abed5c1fb6e0 100644
--- a/arch/powerpc/kernel/time.c
+++ b/arch/powerpc/kernel/time.c
@@ -559,6 +559,32 @@ void timer_rearm_host_dec(u64 now)
 EXPORT_SYMBOL_GPL(timer_rearm_host_dec);
 #endif
 
+/*
+ * Ensure a positive value is written to the decrementer, or else some CPUs
+ * will continue to take decrementer exceptions. When the PPC_WATCHDOG
+ * (decrementer based) is configured, keep this at most 31 bits, which is
+ * about 4 seconds on most systems, which gives the watchdog a chance of
+ * catching timer interrupt hard lockups.
+ */
+static inline u64 dec_positive_val(void)
+{
+	if (IS_ENABLED(CONFIG_PPC_WATCHDOG))
+		return 0x7fffffff;
+	return decrementer_max;
+}
+
+#ifdef CONFIG_HRTIMER_REARM_DEFERRED
+static inline bool hrtimer_rearm_pending(void)
+{
+	return test_thread_flag(TIF_HRTIMER_REARM);
+}
+#else
+static inline bool hrtimer_rearm_pending(void)
+{
+	return false;
+}
+#endif
+
 /*
  * timer_interrupt - gets called when the decrementer overflows,
  * with interrupts disabled.
@@ -568,6 +594,7 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
 	struct clock_event_device *evt = this_cpu_ptr(&decrementers);
 	u64 *next_tb = this_cpu_ptr(&decrementers_next_tb);
 	struct pt_regs *old_regs;
+	bool hard_enabled;
 	u64 now;
 
 	/*
@@ -580,20 +607,9 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
 	}
 
 	/* Conditionally hard-enable interrupts. */
-	if (should_hard_irq_enable(regs)) {
-		/*
-		 * Ensure a positive value is written to the decrementer, or
-		 * else some CPUs will continue to take decrementer exceptions.
-		 * When the PPC_WATCHDOG (decrementer based) is configured,
-		 * keep this at most 31 bits, which is about 4 seconds on most
-		 * systems, which gives the watchdog a chance of catching timer
-		 * interrupt hard lockups.
-		 */
-		if (IS_ENABLED(CONFIG_PPC_WATCHDOG))
-			set_dec(0x7fffffff);
-		else
-			set_dec(decrementer_max);
-
+	hard_enabled = should_hard_irq_enable(regs);
+	if (hard_enabled) {
+		set_dec(dec_positive_val());
 		do_hard_irq_enable();
 	}
 
@@ -614,7 +630,26 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
 
 	now = get_tb();
 	if (now >= *next_tb) {
-		evt->event_handler(evt);
+		/*
+		 * SPRN_DEC is level-triggered while negative on Book3S and
+		 * MPC8xx, but not on BookE. With deferred hrtimer rearming, the
+		 * event handler no longer programs the decrementer, so it could
+		 * stay negative until interrupts are re-enabled on the exit path
+		 * and cause a spurious nested decrementer interrupt. Make sure it
+		 * is positive before running the handler, unless it was already
+		 * written above. Use set_dec_or_work() so that irq_work raised
+		 * since it was drained is not lost.
+		 */
+		if (IS_ENABLED(CONFIG_HRTIMER_REARM_DEFERRED) &&
+		    !IS_ENABLED(CONFIG_BOOKE) && !hard_enabled)
+			set_dec_or_work(dec_positive_val());
+		/*
+		 * If a deferred rearm is already pending, *next_tb is stale
+		 * and the rearm will reprogram the decrementer. Don't run the
+		 * event handler a second time.
+		 */
+		if (!hrtimer_rearm_pending())
+			evt->event_handler(evt);
 		inc_irq_stat(LOC_TIMER);
 	} else {
 		now = *next_tb - now;
diff --git a/arch/powerpc/kvm/booke.c b/arch/powerpc/kvm/booke.c
index 46cedbfe5268..33c1fb3b154c 100644
--- a/arch/powerpc/kvm/booke.c
+++ b/arch/powerpc/kvm/booke.c
@@ -17,6 +17,7 @@
 #include <linux/module.h>
 #include <linux/vmalloc.h>
 #include <linux/fs.h>
+#include <linux/hrtimer_rearm.h>
 
 #include <asm/cputable.h>
 #include <linux/uaccess.h>
@@ -976,6 +977,13 @@ static void kvmppc_restart_interrupt(struct kvm_vcpu *vcpu,
 		kvmppc_clear_dbsr();
 		break;
 	}
+
+	/*
+	 * The handlers above run with MSR[EE] clear, so irqentry_exit() sees
+	 * interrupts disabled and skips the deferred hrtimer rearm. Do it here
+	 * before re-entering the guest.
+	 */
+	hrtimer_rearm_deferred();
 }
 
 static int kvmppc_resume_inst_load(struct kvm_vcpu *vcpu,
-- 
2.56.1


