Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3C8606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 23:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=fJVsQwBO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv9hW0ZHdz3cPN;
	Wed, 23 Dec 2026 10:05:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797980731;
	cv=none; b=HPFgQgQTnGjpE6VDMwX8jNEW+09Vb7l+CVNJRkjFJGS//niP2r6eb4Z6kr0zP3AbD2fMsZfTIBSZiUTkA6BX752l1qv22TtIivJ9bvlj8VYOFlD73PLmKoDuiCVXlD2CxlrU3pBeDeXHCqWo+2LOvoFhhRcjONuRFs0SB0SlsepkM0YwwqZU5/uGwTrZAC2UMoXvXmntVz1eEmucIUzddO0wBCMrsJyg2X7+cD05hPrGW39Gj/Jj9fB+qizdHY8DO3Uig00iw27bieEE59Sb4p92A/hYjJImSrHXn+GnFg1Vf6u/IZrkalGKy8/qzA1g7xxkcpZYN2q/qsrcIak/BA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797980731; c=relaxed/relaxed;
	bh=ICzuDNJkMD58Zbnqk40iYJ8yeggPPZc1hUQlZbCK1gU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=DTKru9zP3HYni+2rEgyEg4/Yt1f1EBjJsGzHP8V8Xuk3j/yw9Nb7ZQZBkU7KQ81M8OwqDWKsujIhiYPILi9jGf11a7suZF2tk9J7oNL21DIXR/7V3a4XVvy/D9tKOBXwPNOyOE5rFpS+CVbX3vFuF26K12Ak7k0Ona/5y+a4MdD5hH968aEIFGgVKLbJD45pIQJGCDMFkWnxP0Ej1QE6jZFMNmPVaPm3YxjX/jnMazO0zGMpyvN5v0Pe7W1D3b1e9bn0qMPyQvtURaijy7JxudtW4o9YrLfxV0kUWgaJVHmfqtlANzxZkZxKkHaKxFJZhgrBCOHMDvkF+/cpuEgDng==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=fJVsQwBO; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=fJVsQwBO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com [IPv6:2607:f8b0:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv9hV2Q6lz3cPK
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 10:05:30 +1100 (AEDT)
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f775b08c86so7188975ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 15:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980728; x=1798585528; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ICzuDNJkMD58Zbnqk40iYJ8yeggPPZc1hUQlZbCK1gU=;
        b=fJVsQwBOPRno1Dg9TH006oqXrQRrHDwHn3Z9H1M8BEaMmAO91BHP8SgZKH9xz1SLYp
         XtfLJVNwrv4uE9xGvEUw4Q0ARwi4c0/w1X43cK4luHY1NLJqbZEn9sc68ylnojKDZZ8d
         H+c5kTRKToK54FQHr3a9Nje0VF7FOJ3Pg8YmLnWEPuBWy6WPzbeatpFf5PrbnQp6XzOu
         GWKIonjboA+WmocmxFWU1Aiz9aP1dIfNCw/KiOp98JdLEbXxTC+9UqP2hCpI3mTKYCU/
         7TovxVjHjjKpDvRlhr/yXQKh87GpGpbviWsdq5xRmrl4a7HhhgJdiniRM8SHpNB27oQQ
         Y/kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980728; x=1798585528;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICzuDNJkMD58Zbnqk40iYJ8yeggPPZc1hUQlZbCK1gU=;
        b=PYlGY0i1eCxPvbH4KWrZoDY8xlMyYUSTcSci1cFm1MX9p5x7gx989b9csaH7E9C8rU
         OMLqxACM5ZSoeTrTXTjeIx7Kmwm94p4w07COqsCC+nRO3Trpxs/3Y330BfDMMpLNzYzH
         FTQb/SXxbj9Au5HHJ02PRO1oExbsp0M/hnzbnOeN8k3aZrd2un1VyaH3RXn4xLQCiKnx
         P5IBaKpb5lWdS+wEznCc6kT8lIySHLUd9iT11dQ3v5Hevsdi2ymTQQ2kKyUaWo7yWqIn
         wxkwOxuorPBfu68n3BI/kgSHFKqkAfvcFvdibOXt7iVEh44XC+x30CaHEfq9iC0OaN47
         f1TA==
X-Gm-Message-State: AB4q+uHiGUXNOz+yLkILdkoGxGsyY/rGhViMRnq0J0ltdE2Mn1bjlp9C
	yBQl2aJ84msT9JxY7SXoZB++/b8c1YJh5rLQSgOknbJyb2cvoyGkKV+//LP+XXB9BH3PjYIqgZg
	inAkGv3cROw==
X-Gm-Gg: AZFdTZe9A7314/Qat72r6xYSm4mSv+mwLp+MqEpoI4h17aBgI0EzZiUHFDdX7ko+sYM
	S/O/Ugs/eG68Ro8J7j1Y76KJZuaRm0/YDVSjkaWfG319SifFt8XhBRzR3yct9QNOML7lGJp9EmN
	Kw1cizPSCCI+7W8T56Xw2gZkBCt1YuGTeqrdDJkOKC1fDuf/uVkrq+uSFJap0VRCL30jQvgzc3x
	Un5AOc1Mm5dRMlyx0A/2h5bXcab3Wi1RJ8uUlbh8tUHrKZ6WjId6lDpYgh25gG+tOBt7qJvp0Hy
	F6OD9SLqE9sKop2ntwwAK7oK9lx0r73zyqFMZwsYr5vvX98D5o76KGzqiQTCBwrugqslAn1vwfJ
	Fi8LsgZxi+k6+K60J1BpfXKLIopGGOcf4VnakojMQeFSOo2Di+X76YsO+oo+OdrrqZ4VPnkk/G1
	Ztcm/u5KpCEzHACcsku3yiRLEou3SmHw1kwEbVWAGBoeFEk5SMEjv0ZBQvoPMret98JBJfKC1tq
	1/Z6IxgjHUKosuZpEUtxqN0Z+yRCjqpIPEcaGEXl9vP/1RrW9vsSKmxVS2poyxjY58vrE0pvqKA
	A/Ai33tzaOnU9OlRxpDqBcWNT3k4q3HpIcCIFFt53bMlLNMjAyx5+3C3+hWWWU84j+ec7ulYWSt
	IOgTLbC1sxvCnAk+DgI4xQIzrmvrge9DEf49cLADxQC3kP1se3E892kUIKFS3Yp0JFZjWc01Ikx
	w9sUavIEA8PykudsE=
X-Received: by 2002:a17:902:f687:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f77237ad7emr26985385ad.17.1797980728138;
        Tue, 22 Dec 2026 15:05:28 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:27 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 6/6] powerpc/swsusp: Don't restore the timebase in an LPAR
Date: Wed, 23 Dec 2026 10:04:45 +1100
Message-ID: <20261222230445.35663-7-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

swsusp_arch_resume() puts the timebase back to its value at the time
of the image with mttbl/mttbu. That was written for the PowerMac G5.

In an LPAR the timebase cannot be written, and the resume takes a
program check at the first mttbl. In a QEMU pseries guest, under TCG
and under KVM HV alike:

  Oops: Exception in kernel mode, sig: 4 [#1]
  NIP [c00000000015395c] nothing_to_copy+0x60/0x104
  LR [c00000000033d710] resume_target_kernel+0x190/0x230

Skip the write in an LPAR. The timebase then differs from what the
resumed kernel last saw, by any amount and in either direction, so
make up for it: swsusp_arch_resume() passes the timebase saved with
the image to do_after_copyback(), which has
hibernate_resume_timebase() move boot_tb by the difference so that
sched_clock() stays continuous, and restart CPU time accounting with
vtime_reset(). timekeeping_resume() already copes with the
clocksource having jumped and reprograms the clockevent.

Nothing changes outside an LPAR: the timebase is still written, and
nothing is adjusted. Whether writing it is right under OPAL, where
only the resuming thread's core gets the new value, is a separate
question that this patch leaves alone.

boot_tb loses __ro_after_init for this.

running_clock() subtracts boot_tb from the virtual timebase where
there is one; this patch does not try to keep that continuous.

With this patch a radix guest resumes: all CPUs come back and its
NVMe, network and USB storage devices work. It is the last of the
series for that reason: the two patches before it deal with what
would otherwise damage the memory of a guest that got this far.
vtime_reset() is empty unless VIRT_CPU_ACCOUNTING_NATIVE is set.

Tested in QEMU pseries guests only. PowerVM and the PS3 are LPARs
too, and are not tested.
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/include/asm/time.h    |  2 ++
 arch/powerpc/kernel/swsusp_64.c    |  7 +++++--
 arch/powerpc/kernel/swsusp_asm64.S |  9 ++++++++-
 arch/powerpc/kernel/time.c         | 23 ++++++++++++++++++++++-
 4 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/include/asm/time.h b/arch/powerpc/include/asm/time.h
index 7991ab1d4cb8..95047392ad3f 100644
--- a/arch/powerpc/include/asm/time.h
+++ b/arch/powerpc/include/asm/time.h
@@ -33,6 +33,8 @@ extern void generic_calibrate_decr(void);
 extern u64 get_boot_tb(void);
 #endif
 
+void hibernate_resume_timebase(u64 saved_tb);
+
 /* Some sane defaults: 125 MHz timebase, 1GHz processor */
 extern unsigned long ppc_proc_freq;
 #define DEFAULT_PROC_FREQ	(DEFAULT_TB_FREQ * 8)
diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index 562ea7e51f55..7124d8215521 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -14,10 +14,12 @@
 #include <asm/mmu.h>
 #include <asm/tlbflush.h>
 #include <asm/interrupt.h>
+#include <asm/time.h>
 
-void do_after_copyback(void);
+void do_after_copyback(u64 saved_tb);
 
-void do_after_copyback(void)
+/* @saved_tb: the timebase when the image was taken */
+void do_after_copyback(u64 saved_tb)
 {
 	/*
 	 * SRR0/1 are not part of the image: they hold what the kernel that
@@ -38,6 +40,7 @@ void do_after_copyback(void)
 		slb_flush_and_restore_bolted();
 	}
 #endif
+	hibernate_resume_timebase(saved_tb);
 	iommu_restore();
 	touch_nmi_watchdog();
 	mb();
diff --git a/arch/powerpc/kernel/swsusp_asm64.S b/arch/powerpc/kernel/swsusp_asm64.S
index a9d7646799b5..94b5abdafc97 100644
--- a/arch/powerpc/kernel/swsusp_asm64.S
+++ b/arch/powerpc/kernel/swsusp_asm64.S
@@ -254,7 +254,12 @@ END_MMU_FTR_SECTION_IFCLR(MMU_FTR_TYPE_RADIX)
 
 	RESTORE_SPECIAL(CR)
 
-	/* restore timebase */
+	/*
+	 * Restore the timebase, except in an LPAR, where it cannot be
+	 * written. hibernate_resume_timebase() makes up for the difference
+	 * there.
+	 */
+BEGIN_FW_FTR_SECTION
 	/* load saved tb */
 	ld	r1, SL_TB(r11)
 	/* get upper 32 bits of it */
@@ -266,6 +271,7 @@ END_MMU_FTR_SECTION_IFCLR(MMU_FTR_TYPE_RADIX)
 	mttbu	r2
 	/* set tb lower */
 	mttbl	r1
+END_FW_FTR_SECTION_IFCLR(FW_FEATURE_LPAR)
 
 	/* restore registers */
 	RESTORE_REGISTER(r1)
@@ -322,6 +328,7 @@ END_FW_FTR_SECTION_IFCLR(FW_FEATURE_LPAR)
 	sync
 
 	addi	r1,r1,-128
+	ld	r3,SL_TB(r11)
 	bl	do_after_copyback
 	addi	r1,r1,128
 
diff --git a/arch/powerpc/kernel/time.c b/arch/powerpc/kernel/time.c
index e00dcda8240b..ff7ff16bdd56 100644
--- a/arch/powerpc/kernel/time.c
+++ b/arch/powerpc/kernel/time.c
@@ -56,6 +56,7 @@
 #include <linux/processor.h>
 #include <linux/mc146818rtc.h>
 #include <linux/platform_device.h>
+#include <linux/vtime.h>
 
 #include <asm/trace.h>
 #include <asm/interrupt.h>
@@ -137,7 +138,8 @@ EXPORT_SYMBOL_GPL(rtc_lock);
 
 static u64 tb_to_ns_scale __read_mostly;
 static unsigned tb_to_ns_shift __read_mostly;
-static u64 boot_tb __ro_after_init;
+/* Moved by hibernate_resume_timebase() */
+static u64 boot_tb __read_mostly;
 
 extern struct timezone sys_tz;
 static long timezone_offset;
@@ -682,6 +684,25 @@ notrace unsigned long long sched_clock(void)
 	return mulhdu(get_tb() - boot_tb, tb_to_ns_scale) << tb_to_ns_shift;
 }
 
+#ifdef CONFIG_HIBERNATION
+/*
+ * Called after a resume from hibernation, on the one CPU that is running,
+ * with interrupts off. @saved_tb is the timebase at the time of the image.
+ * In an LPAR the timebase cannot be put back to that, so it has jumped,
+ * forwards or backwards. Keep sched_clock() continuous across the jump and
+ * restart CPU time accounting. timekeeping_resume() deals with the
+ * clocksource and the clockevent.
+ */
+void hibernate_resume_timebase(u64 saved_tb)
+{
+	if (!firmware_has_feature(FW_FEATURE_LPAR))
+		return;
+
+	boot_tb += get_tb() - saved_tb;
+	vtime_reset();
+}
+#endif
+
 #ifdef CONFIG_PPC_SPLPAR
 u64 get_boot_tb(void)
 {
-- 
2.56.1


