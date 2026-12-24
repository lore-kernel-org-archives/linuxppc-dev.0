Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD41606A31F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 05:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VW5XLeWD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvyfx6hP1z2ySV;
	Thu, 24 Dec 2026 16:51:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798091513;
	cv=none; b=lK+HbWaUGcs7x49OLZeH2FYK80tvUyUhgWidIb1BrXlXBUBszfJT+zDm6yKNKjVtzs9rVu0FCuRTlO6L9RKmGxSr03HJeINQdubnyf0pKYy2RqdFgLBGfaZ6QHIYFiKq0/5Zb0T/86D2yY/eC5Qr1k4OVjW9T/LJigd+AiUUPkGejfqkzjRYMUIYg4De3qLD0yDZvvoW+L3haEzzMhKROXT1obION4tpYhpasilrhxREb+/WL1nMmnK7zg4emAt+FRWfSFjUYeYqM1lc52b9soS7JOSShd9Ed1U0gEffUYaQgIQZW7MwgpUE/CkhH32csrcrjHggsxd3DtlQwJkezw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798091513; c=relaxed/relaxed;
	bh=lTLN3jBGfBQXNA+Mk8BzDtQyoYsm/sRFA1cJw2eBKfU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=cG34puIxrstLPw+uLk1WKxp1mPffkGk07fL//UpaFrVjdGJJtLQDnOkLwISKwiG95yWxy5ijkk7mncfIxmANhGHGDiGhC3Ep+Xw5BC21W8vGXx/+/JwPPVD7WmrASUbjBWJ8omihlKOvZobJlBfsGrryccZj06d6k+NtaE8X+V7Z1PSWpfzs8Uqdt9tx5Hpl6/VtCaAAoGr0tXVbnYRbRn3QhT33v+1LkqTXk/T4PpYG9oB+WYGY5lEtOYphBbEjbhQ3cz2oOzruGWaPjYMQfQsfC0zY1G3DUFxqUeywcIsMFJ/hs5HqzWm/R8JnGa/4p23Men7xJAFy17keKUiiPw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VW5XLeWD; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VW5XLeWD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com [IPv6:2607:f8b0:4864:20::132f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvyfw1Jclz2ySS
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 16:51:51 +1100 (AEDT)
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-387486ad5abso4566774eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 21:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091509; x=1798696309; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTLN3jBGfBQXNA+Mk8BzDtQyoYsm/sRFA1cJw2eBKfU=;
        b=VW5XLeWD1YzX4mz9qgTCNoNsP+NTSFQ552Lq+fba3ZIDiTQIGiKiyU01nAEmLc68rG
         rl88T970VxhGWFDMLNEziyTvKl0/sTm1JFG5/+c4gRgFxM84HMEs2tocnNTOv1NrLCOe
         RmrTdenJ0wEYHpOm4sJ8Pnmq3WhGg3Rs2eKOgu290kPVvfMDcKJfF7o/BufFmw0AuY2Q
         JtBw+bH7ZavBgqs0eqsaFOQ1fOwBn1z/r4N+xsCejkwsznmWucnpkPtqcLx4K8KrYvn+
         kCtvO5dgUP3nexrLQTaCqGjB7QOeI/F5VSdDJodw0IxGWjveFqkZn2qhr2W8a4rN/MLa
         KRWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091509; x=1798696309;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lTLN3jBGfBQXNA+Mk8BzDtQyoYsm/sRFA1cJw2eBKfU=;
        b=HkUyZOSrM0/kImjlL2S768hfpBNHm4ySa8sF49QIfwwzZIn8iQcRlmsQ3B606fhj+m
         SMv/M+cfwumhoLzY+GABRO4lVUyluj4iDL/N7SCAtWUqgTkDMzIG+gv0WbYZca/mj8WM
         CL+S783DDqkqb3WBGRt6BoDMrkaWFOm8IpFja3XoSenbCUk5q6g/4eczttl2dcjz/mMX
         0WAPKFYKigNVGEtZojQahhtGjJCIiDe7WYYLXr8/749Smrye20tk9z/VYJjsYdNz8P49
         r/AjQnijRR6oo1LDAeOYLjv2fuUeylU2aJ3aNBbwg+91jPJFMqa9yJ4YfdCc4D3G7tuc
         tmsw==
X-Forwarded-Encrypted: i=1; AL+hErHJc1bvbRmj/HXtf9HN89H5QgvdMAdx9C3DjDd+nTRi20dHdivYPrxT0O63ZiVhCnl2adS/gERxhvgeTJw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH/JZ+l6QDqnnwx5QomzVDZN3NHaRIG36Ek1MVFNIyGMmhi3KE7
	7dCfiq7Zb+2Mlvf9WH4lioEzOl8+hWDSYj2SqRpEEtKiIm1OS7PMV0vz
X-Gm-Gg: AZFdTZdK1Uvj0LrSlItNys2oBpWQWmBrIbKNLQdScXE9OGQ8xHMHK9XSLMNJZYHHnQT
	1BRstULDPoMxwdFG6p2E7Fa/chKuvxyQ76dflHGk7hehNKrQG8jN7W9+sRSaYqi31ithPhYIgQe
	HUywUZN3FOc9K7uRVwgJR0IVnZNIsIsWeLfIGn2rZv+Ebl1fUY7xURwqxITbdJJZ/8ekZ9j92fY
	J4YgM2UrpSrIIB0dO+vk1egpj9KMjGlq5kVNShIChCAALxcqSgEPMRmj0PzQN6EYKHnqoOQec42
	3sdBKqnkGeA50Wf45q3/305K7Ql/zV8t0fMDYM+2VTuSJJZRHCLbgW8pDhUXkLpLDWWbatX2P0g
	38zCuQSKSig9f9QTSqIUjlH2zwWY6hUf7V0Ow6syLdsLckDBnt6j8tgblF3qfWl7yPHp0sz1A64
	OIvh8jGSh/rz7etT6D4k+i8hpJv6RTRQ+81RMRSqhzungvznsZtAlnYKB6pypTCrdoehP/gi+JO
	2m50erd4zD1pgzRF8ISMJOHNxiDMeVG0xoAKs/XeSDk74euaL5r+O8khMuvNJdl7naAogXjwzOc
	Xs/VucUQV6rJJg/2hdeAdugODvEVkf7Bwwc3fuVB8AnmSghwnua/qon3IufKZOExNSpEeQnQXma
	2Vil4bqcSmdtIjx2Fp1XAARk9nxA=
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr10178458eec.8.1798091508809;
        Wed, 23 Dec 2026 21:51:48 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm279565eec.27.2026.12.23.21.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:51:48 -0800 (PST)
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
Subject: [PATCH V5 0/2] powerpc: Support for generic TIF bits
Date: Thu, 24 Dec 2026 11:21:36 +0530
Message-ID: <20261224055138.2742845-1-mkchauras@gmail.com>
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

Patch 1 prepares the decrementer code for deferred hrtimer rearming
(CONFIG_HRTIMER_REARM_DEFERRED), which patch 2 enables.  SPRN_DEC is
level-triggered while negative on Book3S and MPC8xx, and timer_interrupt()
does not always write it (e.g. when should_hard_irq_enable() is false).
Previously hrtimer_interrupt() reprogrammed the decrementer before
returning; with deferred rearming it only sets TIF_HRTIMER_REARM.
SPRN_DEC can then stay negative until interrupts are re-enabled on the
exit path, causing a spurious nested decrementer exception, extra
cpu_base->lock acquisitions and, with CONFIG_PREEMPTION, preemption ahead
of rseq_grant_slice_extension().  The patch writes a positive value to the
decrementer in timer_interrupt() before running the clockevent handler,
skips the handler if a rearm is already pending, and calls
hrtimer_rearm_deferred() from KVM BookE, which runs timer_interrupt() with
MSR[EE] clear and so never reaches the generic irq exit rearm.

Patch 2 selects HAVE_GENERIC_TIF_BITS, includes the generic header from
asm/thread_info.h and renumbers the powerpc-private TIF bits to start at
bit 16, the range reserved for architecture use.  This unlocks:

  - CONFIG_HRTIMER_REARM_DEFERRED, which defers re-arming of the hrtimer
    interrupt to the interrupt return path via TIF_HRTIMER_REARM,
  - CONFIG_RSEQ_SLICE_EXTENSION and a dedicated TIF_RSEQ bit,
  - TIF_USER_RETURN_NOTIFY.

Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):

  * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
    param_test, basic_percpu_ops_test, syscall_errors_test,
    slice_test via run_timeslice_test.sh)
  * tools/testing/selftests/timers/hrtimer-rearm.sh -- deferred=1
    events observed; no new dmesg warnings
  * Boot and basic workload testing shows no regression

Changelog:
V4 -> V5:
 - Swapped the patch order so the decrementer fix comes first and the
   series stays bisectable; HAVE_GENERIC_TIF_BITS is selected last
 - Call hrtimer_rearm_deferred() from KVM BookE after timer_interrupt()
 - Skip the clockevent handler in timer_interrupt() when a deferred
   rearm is already pending
V4: https://lore.kernel.org/all/20261223120708.1426612-1-mkchauras@gmail.com/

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
  powerpc/time: Keep decrementer positive across deferred hrtimer rearm
  powerpc: Support for generic TIF bits

 arch/powerpc/Kconfig                   |  1 +
 arch/powerpc/include/asm/thread_info.h | 36 +++++---------
 arch/powerpc/kernel/time.c             | 65 ++++++++++++++++++++------
 arch/powerpc/kvm/booke.c               |  8 ++++
 4 files changed, 71 insertions(+), 39 deletions(-)

-- 
2.56.1


