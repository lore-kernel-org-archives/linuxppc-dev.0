Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB31D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 12:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6RjiXP3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvW2j12rlz30DY;
	Wed, 23 Dec 2026 23:07:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798027645;
	cv=none; b=K4ekmfR/UEu87/S142nbP3iygzs8LbJUHh+MJymtRN6pSrKCobJeP//6srxC0IJLVA3+BvGXX76KAxV6jw3BYoZnaUD2Pr8167z/2Hm05m12O9Hn68vBjKM0B1oqxqcw45ph99SYhlb7k6dgvEOWpspgRxU6vUPSSOe7RwX3xENv8g0+c9jmjbb/gmxv2EDhMhqpzNZItpNhd9ROsTdJi85Ea95NVV6ZJsgr1b4ONxSMDw6VGaPJSwvtus5OFl9za24o2Tdg1Sf3o3tCkKZ/W7ykjhQG8YNXXjOtPWKCSnn6bGePLV4uWcUOFh4b9rdlZykiwfjJtGIoQM2TgnU71Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798027645; c=relaxed/relaxed;
	bh=yKzsT1JFTNb2GT2cVhUALcJ95oL9FiYBA25lYC4vIBw=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=HnaDEzDw9iw8nZwDdCFo4oO1pExiTqwOYWLry5yQxv9AdkS6NybQL8dE34glcgFh0AEddhT2Aao4cn3ScLgf6aZwlHda5q3HCpZ4S7i8wWJdnARo2p0Xtw2FIF5wMf4b3+g1CdYK9Bc7aZg8Xk0aoitwmOe/OH89g3wtMC+pruJ9HzL1ud8/7PQtivSPuLfKwfK4BpMmrD0MMyftK26XsVSyEf30A7uezomZhRRbyujsOSKDBdLt+VTtR90EnG9t4DDWRZrQXj2+XgNENvoMHtB/XxAZ9eUuw4yIWkPfQ9jrD+MgMtthUoXI9QDFwTmapBeMwMXIPLGOMAimXYKKHQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6RjiXP3; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6RjiXP3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com [IPv6:2607:f8b0:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvW2g48xGz2ygJ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 23:07:23 +1100 (AEDT)
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so645812b3a.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 04:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027640; x=1798632440; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKzsT1JFTNb2GT2cVhUALcJ95oL9FiYBA25lYC4vIBw=;
        b=L6RjiXP37/ml/1VbVU8gQny/mzEcrhIe2TVaY5QohLQNZPVOBO76bV5s4u7c9N8XhL
         IcZ+svaJwdAzMImQgQTetECt3na46WYxvbLECebgZs9hAY4Y79/wihaI8jTRniror0xZ
         MSbZPc1H1UqeIguuoef8CzHba8HwdnyxPxW5smjWB1gYq2BTXW7+NUI8/kHA/WdRoaAb
         hEw7cIFnjQ161XRGWqc2ryIxby8sa58/+MmMzxgG1uJQmUTABTSureVX8bQUYtrVurAt
         LdBXzeEJNm5WuizYYnApdUK3e/a+EWU96jGmzgdtQKLHAfuZVOeG0NySO+QCp4Nc+LWC
         lFXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027640; x=1798632440;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yKzsT1JFTNb2GT2cVhUALcJ95oL9FiYBA25lYC4vIBw=;
        b=FMkOFGx6/NyQexHv01KFns99ByhVLtvc+LouGNVlliKuudQb6FgJvp40Xm+FhPRAo9
         1uetql+u/wRWwHWch1dxTKRJCopTsldd+i3mH0Mj0sT8EfvkJmQ2jWC9x+jBbUouiNiI
         WXLfgKaCJ99pi9LzhQJ2bwKdC3y049skSzjQhzd3llZmjK8Akukj8wnn1CZcA4lcIhbn
         B/XEvGn877oXIcmD8H/6Khw5WBiHZq3kt0tHJIhePTxImNLVMrnrzElWuqd9vHD4WQiY
         dT/KYFHVpOMuiIxCDqG1eYEVeYTEPG+LrBSS4ygR0Dew0KQSs4mXAxhZbqFHmbMgf5My
         XRGw==
X-Forwarded-Encrypted: i=1; AL+hErGh9rd/A2FXX1yTyic31ljerhHORJjwSByS1nCQdQYRk42GPpAHfKDC0qyPRdCflauQCBPQXFO8zvkN0PM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHugpO3ARHaHNu0jaoaDmBwRZ8dbiTSh3pu59VEOGgU/a56RI8a
	b8U6iSzGuA0S8ECA+fNgS2PHeoS+v/YSS3kUCFwOQIAmZHj9d0E5gUFi
X-Gm-Gg: AZFdTZcHELrVBai6GXwFJOPPDZToBSXOG2YBCPy9DdmPby1FZ6H3opIxLtPiPWbe1c0
	FZ5tsWcbKXY+RrvcONSB5Pubzgwn3RMA113uFkwe0tXsI/q14X6lmyzU+eMrRcYlKk5NhAwRJ3c
	jOyj5h6xp3TvlhxVJBsN0w/hV31eT56WMoBRFVgzI6Tt9McOhsznz5Ck4JWhy3AO6aqew4RHSD8
	ckFb28A7qz6akLfscFlWUqNikgqe+5xDdI6UpShDIEyaCLd1iczP7UDOxwjiFQJcDQSLk1LFi7N
	tHzC01uIMJRDjBh0fT0Ros6ZBxp0Z0oGEEfIo5l4bm7xziTZvWzRhL7cDTfca0OySPzeU2M/SX3
	q7k5XAJ8meUgHqRlRXDU5aQGjkI5pv1jhKeDvkCOuilMxyAOa24hrBg9hAfBcov6KiubC60MJX0
	cpUlX/Wj2DmnIM2pVdBUlmPtNrO821In320oIg7PLuMpM72V/k2eNNxo19q3SmNCAVyIhTxGUZ1
	/bdOD7dxy6b7FBaDa6Dj0BHzXADpi0Uo++M71ZeniXBYqnYPcsUX/0eV+eFsKS0II7C/bAy+SwL
	igCLlRzYGMC6nHGWkqDxroh47y1ZuxeUJnmnvZk06F82Zgo1KNbCYdTx4M/2QDKeUdsz7gUCnt3
	B4DZeVLUc3BFnZfW5JaYeN1McA2E=
X-Received: by 2002:a17:90b:390a:b0:3bb:9913:8d8c with SMTP id 98e67ed59e1d1-3bbbb6b90d8mr5150913a91.55.1798027639943;
        Wed, 23 Dec 2026 04:07:19 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm15982865a91.15.2026.12.23.04.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:07:18 -0800 (PST)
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
Subject: [PATCH V4 0/2] powerpc: Support for generic TIF bits
Date: Wed, 23 Dec 2026 17:37:06 +0530
Message-ID: <20261223120708.1426612-1-mkchauras@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series switches powerpc over to the generic thread_info flag layout
(HAVE_GENERIC_TIF_BITS).  powerpc already uses GENERIC_ENTRY, so the
generic entry code already handles the arch-independent TIF flags; the
only blocker was powerpc's private bit numbering, which conflicted with
include/asm-generic/thread_info_tif.h.

Patch 1 selects HAVE_GENERIC_TIF_BITS, includes the generic header from
asm/thread_info.h and renumbers the powerpc-private TIF bits to start at
bit 16, the range reserved for architecture use.  This unlocks:

  - CONFIG_HRTIMER_REARM_DEFERRED, which defers re-arming of the hrtimer
    interrupt to the interrupt return path via TIF_HRTIMER_REARM,
  - CONFIG_RSEQ_SLICE_EXTENSION and a dedicated TIF_RSEQ bit,
  - TIF_USER_RETURN_NOTIFY.

Patch 2 fixes an issue that enabling deferred hrtimer rearming exposes on
powerpc.  SPRN_DEC is level-triggered while negative on Book3S and
MPC8xx, and timer_interrupt() does not always write it (e.g. when
should_hard_irq_enable() is false).  Previously hrtimer_interrupt()
reprogrammed the decrementer before returning; with deferred rearming it
only sets TIF_HRTIMER_REARM.  SPRN_DEC can then stay negative until
interrupts are re-enabled on the exit path, causing a spurious nested
decrementer exception, extra cpu_base->lock acquisitions and, with
CONFIG_PREEMPTION, preemption ahead of rseq_grant_slice_extension().
The fix writes a positive value to the decrementer in timer_interrupt()
before running the clockevent handler.

Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):

  * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
    param_test, basic_percpu_ops_test, syscall_errors_test,
    slice_test via run_timeslice_test.sh)
  * tools/testing/selftests/timers/hrtimer-rearm.sh -- deferred=1
    events observed; no new dmesg warnings
  * Boot and basic workload testing shows no regression

Changelog:
V3 -> V4:
 - Added patch 2 to keep SPRN_DEC positive across deferred hrtimer rearm
 - Used generic TIF_POLLING_NRFLAG
V3: https://lore.kernel.org/all/20261221125502.609880-1-mkchauras@gmail.com/

V2 -> V3:
 - Rebased to latest powerpc/next-test
V2: https://lore.kernel.org/all/20261027074710.129819-1-mkchauras@gmail.com/

V1 -> V2:
 - Commit message updated
V1: https://lore.kernel.org/all/20261021144453.232372-2-mkchauras@gmail.com/

Mukesh Kumar Chaurasiya (IBM) (2):
  powerpc: Support for generic TIF bits
  powerpc/time: Keep decrementer positive across deferred hrtimer rearm

 arch/powerpc/Kconfig                   |  1 +
 arch/powerpc/include/asm/thread_info.h | 41 +++++++-------------------
 arch/powerpc/kernel/time.c             | 39 ++++++++++++++++--------
 3 files changed, 38 insertions(+), 43 deletions(-)

-- 
2.56.1


