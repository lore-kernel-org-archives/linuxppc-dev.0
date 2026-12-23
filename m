Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4022606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 12:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wb1PPNu0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvW2v5BF9z30DY;
	Wed, 23 Dec 2026 23:07:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798027655;
	cv=none; b=GYW+RExsCf8X0WwLjgFNFfF1MrrZ3b0WykLyM8LnpBox84ARmnTq9dpCIDCu0zZTuF7SP03EFsPB1A5gRDVJ5kLESlg+3NDJkYSyqLmdoEaJ/7HyHyY4+dShz8o34qQxR1NeGkm1AD5QkObaBVsugXzEOphh0IwAW0yn7UyE9uOV9lPIaGPTdSduJrqlDmdMrZxGdBYiji07BokdGG1DXsXLYvRTOleSCOmfba6CMIM5SmgD7Rm/DF6lVtRzwBMjapJm2Px7uPtxnWMinxOJZ0dLTY7c0ybv7n7qIhFo7dRlGhTYgACSLFvYKqdyWmSxE+9Q1S/Gmhs2gaQBXT/0DA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798027655; c=relaxed/relaxed;
	bh=drfSNILjoVY60UxHAqAOjcgWPLmRv4tzpHT0+oqIVqA=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WxLdOI+cjVIJwR/y/9WZcjJKjOHGemA+7qaHfmv2mfr2wxNQJG48KbfZer2ImOfO4ilSQYfOOEt7QkIYdv0jFWb8/v2V2KGRPl9ExXiM+WGJpkhXYJXcgECbI3UXS3aQQXITHNodGBiRPFdMvlvz2GYzbGA/CvNU9eEvKdKgBxZ53Of+xOs1ZDD04HIyZznWpXHlhv3lPgMHLGptYmrUyZir345KuwDc73lSW84mBLNDHQcWGYcdDEfiugjd8ZJoA4uGKWnVCmwaTI0IMc210IPcsovq/59Rfmp/fEE5EJ24S+uDnjIYev7Y5M30ohTKqaLVBUeJz8+LzDUYMn5j2A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wb1PPNu0; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wb1PPNu0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com [IPv6:2607:f8b0:4864:20::42c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvW2v0z9Kz2ygJ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 23:07:35 +1100 (AEDT)
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so869289b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 04:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027653; x=1798632453; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=drfSNILjoVY60UxHAqAOjcgWPLmRv4tzpHT0+oqIVqA=;
        b=Wb1PPNu0XKYOT7jxRWKz7oE7TU9ABb3njlHCfvojOht2u5Fz0RqfhD351Fr6LoTHuW
         tgwpyu7pnRC0YOtG17fSNhiwl68Nv2+GJwOPlvkbWY6iY784mqescEoVDqAwikjhXXov
         7q42PIpgcS34M2R+2OyJT+GOJUappS9w+4YzEpWGUgnBe0RYNLtK6+npARSVE7IRp0LV
         U1LUOzFc5Op7MjrXgHQ1/JTJfe9AMMYv6y94fsR+bVqYEHZKfZg8pDwH4XAm0Hx3CWnZ
         pIxCgiJk4/giAMgVT3eU8Kxe2JKc2hIOg40k2tJxMJFNIM2hPg5Wqs1CVvdgoE7rtqQe
         Yy2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027653; x=1798632453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=drfSNILjoVY60UxHAqAOjcgWPLmRv4tzpHT0+oqIVqA=;
        b=MoDcCmhlzFMw8XdoUe+wooX+Er08Q5uhUtDXg853DPKf1iF9e6pK2lEbgJGuYFAvJ1
         rs9jewtRq0A6IXHzR6EFeG33od+BgpRmjaoroT51tW1hVs82Ea87P56v5Wwq/CVlv4VY
         sk+aCigxckLWr6XPqRZQKFzg27YkfpaJNm0geFbJNxN5CGLtOZGnmccSgkPu5KYIWQ2y
         wdqunUjdkY1rxngLtD6aRQyvTj03n4RRYa0I4ilzLrDDpBfVPQLgpw+B9BrTFJBhqqS0
         u8Ax/yCA4kjSiW2cgpTbZNsRiYibVGDyBCxE7Hfkdehew7BI85GUimfPD4mxi7TZiEQ2
         fiLg==
X-Forwarded-Encrypted: i=1; AL+hErGXBQv3bjIgXec39rfQ0s6tmeNuXseEQLnPhqsyerYte1Yq/ik2vlztys7ZRjaVwK71TvpfYLirlj9PI/E=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGgRwOfyKS51JskdmIiG8IcyG/d0D8i0qNRDvPRoT/nL4M0fgIi
	cj5ufFpaFL3RfSoK21dssLQrVeLLrMpCL0CEgDWiS1W2v7kd8tzWJb6I
X-Gm-Gg: AZFdTZd1I7Phk6a7DThOlBxyr5QRjoEuIlBRRQJvK0a0KVqB7GPePQECWyfHB5wkcPM
	5EM+tGQ+rB7kfuAwDF1DYkvo3/ynn1YrfNWwBR/w8UriWJle4jlxdSn+Sp++vGvki/0MnEJR/kF
	8uRxEV0cdRi8ciTdA+QfpS7FbrJBfRT7mF0tc8uZK3zUETM9EyNqLCH7tSa04THJ9Bzm/DJICPq
	HKAuAFKe3opsMZsp0iGY6NWoDOfgfV7VtClO+BSPpQhkzzBOPxmOOR77tRY/9l+2YPXlbteMH2W
	d0XWrjwsucKBTsb2Rm9JtZcPky/Rtr0vujlO1ZYDBT62HuRpX6vfWE55fBmqJszngW4zysCme5b
	kqsz+noixdSc98zIJiJt5DlBHWxLbvV9yNOZCsBOxC5FR5hHckc5VOinICVK16OdJ8XH+mBricQ
	3JMhihxc9vGjwfd/AGVJNvC4x7zeKP+0x0WoLnufpXr6WULZmJB7hne+T2ISEYKYIQ8nBqSw3ap
	2x/j+Gf7G4FhuZ+A852UnK3SEMOq83AC6wjS/XjX20fSYvLCXLKNYb0UTwEz+Wm2u0ItQab8Ggy
	AhyeQnhMaXRNFH60je23y+BRFnqfg4TQOVEIt1taniBQuadsT+lqdSr/Rqab1De9IRFPuMZNkLR
	Ic00OFfIoYu6E9gqJVZB+2vWwSGlmn/wf6Ug5nslUxFrcAdz5
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr963882a91.8.1798027652896;
        Wed, 23 Dec 2026 04:07:32 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm15982865a91.15.2026.12.23.04.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:07:32 -0800 (PST)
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
Subject: [PATCH V4 2/2] powerpc/time: Keep decrementer positive across deferred hrtimer rearm
Date: Wed, 23 Dec 2026 17:37:08 +0530
Message-ID: <20261223120708.1426612-3-mkchauras@gmail.com>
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

On Book3S (64-bit and 32-bit) and MPC8xx, SPRN_DEC is level-triggered
whenever it is negative and MSR[EE] is set.  timer_interrupt() only calls
set_dec() when should_hard_irq_enable() returns true, which is false on
PPC64 Book3S when no perf counters are active and unconditionally false on
PPC32.  So far this was harmless because hrtimer_interrupt() reprogrammed
the clockevent device, and with it SPRN_DEC, before returning.

With CONFIG_HRTIMER_REARM_DEFERRED, which is enabled once powerpc selects
HAVE_GENERIC_TIF_BITS, hrtimer_interrupt() only sets TIF_HRTIMER_REARM and
leaves the clockevent device alone.  If the timer callback sets
TIF_NEED_RESCHED without raising a softirq (such as every hrtick), neither
irq_exit_rcu() nor hrtimer_rearm_deferred_user_irq() rearms SPRN_DEC
before interrupts are enabled again:

  timer_interrupt()
    should_hard_irq_enable() == false  (SPRN_DEC stays negative)
    hrtimer_interrupt()
      hrtick() -> resched_curr()       (sets TIF_NEED_RESCHED)
      hrtimer_interrupt_rearm()        (TIF_HRTIMER_REARM, no set_dec())
  __exit_to_user_mode_loop()
    local_irq_enable()                 (MSR[EE]=1 with SPRN_DEC < 0)
    <hardirq 0x900>                    spurious nested decrementer trap
      irq_enter_rcu() -> hrtimer_rearm_deferred()
      timer_interrupt()                (now < *next_tb, second set_dec())
      irqentry_exit_cond_resched()
        preempt_schedule_irq()         preempts before rseq slice extension

This turns every rescheduling hrtick, or other softirq-free timer
interrupt, into two hardware exceptions, two cpu_base->lock acquisitions
and extra SPRN_DEC writes.  The same spurious trap also hits
preempt_schedule_irq() on kernel-mode preemption when it enables IRQs.

Under CONFIG_PREEMPTION the nested trap interrupts the exit-to-user loop
before rseq_grant_slice_extension() can run, so the task can be preempted
out of its RSEQ critical section and later resume with stale ti_work.

Fix this by writing a positive value to the decrementer in
timer_interrupt() before invoking the clockevent event handler on the
expired path, so SPRN_DEC is never left negative.  The deferred hrtimer
rearm then programs the real expiry later.

Factor the existing PPC_WATCHDOG-aware set_dec() sequence into
set_dec_positive() and use it for both the hard-enable path and the new
write.

Fixes: 81a38bdb8890 ("powerpc: Support for generic TIF bits")
Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
---
 arch/powerpc/kernel/time.c | 39 +++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/arch/powerpc/kernel/time.c b/arch/powerpc/kernel/time.c
index e00dcda8240b..4b8090e11721 100644
--- a/arch/powerpc/kernel/time.c
+++ b/arch/powerpc/kernel/time.c
@@ -559,6 +559,21 @@ void timer_rearm_host_dec(u64 now)
 EXPORT_SYMBOL_GPL(timer_rearm_host_dec);
 #endif
 
+/*
+ * Ensure a positive value is written to the decrementer, or else some CPUs
+ * will continue to take decrementer exceptions. When the PPC_WATCHDOG
+ * (decrementer based) is configured, keep this at most 31 bits, which is
+ * about 4 seconds on most systems, which gives the watchdog a chance of
+ * catching timer interrupt hard lockups.
+ */
+static inline void set_dec_positive(void)
+{
+	if (IS_ENABLED(CONFIG_PPC_WATCHDOG))
+		set_dec(0x7fffffff);
+	else
+		set_dec(decrementer_max);
+}
+
 /*
  * timer_interrupt - gets called when the decrementer overflows,
  * with interrupts disabled.
@@ -581,19 +596,7 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
 
 	/* Conditionally hard-enable interrupts. */
 	if (should_hard_irq_enable(regs)) {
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
+		set_dec_positive();
 		do_hard_irq_enable();
 	}
 
@@ -614,6 +617,16 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
 
 	now = get_tb();
 	if (now >= *next_tb) {
+		/*
+		 * SPRN_DEC is level-triggered while negative on Book3S and
+		 * MPC8xx, and should_hard_irq_enable() may have skipped
+		 * writing it above. With deferred hrtimer rearming, the event
+		 * handler no longer programs the decrementer, so it could stay
+		 * negative until interrupts are re-enabled on the exit path and
+		 * cause a spurious nested decrementer interrupt. Make sure it
+		 * is positive before running the handler.
+		 */
+		set_dec_positive();
 		evt->event_handler(evt);
 		inc_irq_stat(LOC_TIMER);
 	} else {
-- 
2.56.1


