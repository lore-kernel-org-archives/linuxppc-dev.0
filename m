Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1925606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 13:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOn+4Yl0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmnV81SDKz3c1C;
	Sun, 13 Dec 2026 00:34:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797082464;
	cv=none; b=Tj9j/JWHz9EkCZXFXHyRLBotIl+iuZQ2lsZzzih77OJCZiXmFAjkB4LpBK9HzqX2WnZV2l9pRVmnf9jrbf9S6kEEl2qBaBFi3tRWV9OberrDmaO3oDIoNH95sUZ71MU6WIN6q7P6j+IIjaVevdX7V3yGzIyYVE6/o3QSrbBxFyn/TmtBWfam7xX0uiOBGplNVYIylUaCpxueUR6xhA9SV97cQAzEAcZumQFcRN1CnMZmtSl2qR2q7XTarcvJrBY+ZUYLbrmL//14JEGjgsP4xkcnPs4KASWsh4iGcN5eytVhPGJXV+ZvL382pavjTAdutRwYcJeoB7J6AGhlvQfT7w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797082464; c=relaxed/relaxed;
	bh=iRpCOrb9BLp+kt1F1Whp0pUmloDq5RV79FbyMSVH+hI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=GxdtdOHcuN40aJX4citm4RF8ystFroHWac00EasKO8jsMNACKRDF2S3MHL0nCthHY+rOzlpuHjlHe+SI1OL01i//j0GGezisBAoqMHzyQstLUlZ1qYgVCY6KZwtLcqHYFBOJgLgmiybqjEtQTNipW+fVk2FGiLlUud79/k5kegyj9smDpwGplJ50PjM4uuGY4IThB/HKbLhTlaDfc1dzWYJV0vbHFquwIHMsVDW/m93Ha86+Zgb9rnHk3QbBae9aNSGJCphX0Eb+sEoxuC+uVRWWpn2Z6iFz3/sL8mueLWPp5QuvjzF0yyGJHsaCyH1GH5tPaR5nox76MvChdaMp1Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOn+4Yl0; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOn+4Yl0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmnV740dqz30Bd
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 00:34:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3AAE41E58;
	Sat, 12 Dec 2026 13:34:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD751F01562;
	Sat, 12 Dec 2026 13:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082460;
	bh=iRpCOrb9BLp+kt1F1Whp0pUmloDq5RV79FbyMSVH+hI=;
	h=From:To:Cc:Subject:Date;
	b=KOn+4Yl06Al43/FNSlBysgDk3iqAccym8w7k9JNQvsYNQxna8h11yzoupfKgFVBWC
	 Mvrpk9FSRJDSZdBTu1nvqAItuP6zv0XzqXwTxotf4Q64E7niRsv+5rmbRTcAjSZeOG
	 69oWgG8rSmHdvL2aW4FanRks2HgcJwo8HIFxdYs5kx2iqGcvALCPO+E708aN6NpJbl
	 NP+WZpSIAtMixE6GvfOzNB1Ou+sqi+0OCSnmii47kna/ACGzXiFVxBnpOijKbAwDZe
	 M6tgBGymqa8s+xs9964ABDV/KExnWqeHyRl73eipCmfT+BrSg67ZaIw4GWpPyE0r/t
	 nbqBSM7wd/UdA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>, linux-arch@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v6 0/5] kprobes: Fix optprobe cooling, reuse, and enable_kprobe() when disarmed
Date: Sat, 12 Dec 2026 22:34:18 +0900
Message-ID: <20261212110432.59937-1-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series fixes three corner-case state-transition bugs in kprobes and
optprobe (kernel/kprobes.c), followed by O(1) optprobe queue-state
tracking and inlining of dummy arch_trampoline_kprobe() definitions.
These issues were found while formally modeling and verifying the
kprobes/optprobe state machine in Lean 4.

Here is the previous version:
 https://lore.kernel.org/all/20261211154039.55657-1-mhiramat@kernel.org/

Changes in v6:
 - Patch 1/5: update Fixes tag to a30b85df7d59.
 - Patch 3/5: use synchronize_rcu() in disarm_all_kprobes() instead of
   holding kprobe_mutex across synchronize_rcu_tasks(), wait in
   wait_for_kprobe_optimizer_locked() in enable_kprobe() and
   __register_kprobe() when kprobes_all_disarmed is set, and serialize
   arm_all_kprobes()/disarm_all_kprobes() with kprobes_enabled_mutex.
 - Patch 4/5: reset op->queue_state to OPTPROBE_QUEUE_NONE before
   arch_optimize_kprobes() in optprobe_finalize_generation().

Patches 1-3 are bugfixes (tagged for stable), and patches 4-5 are
follow-up cleanups/optimizations.

Thank you,

Masami Hiramatsu (Google) (5):
      kprobes: Cool optprobe when dequeuing from optimizing_list
      kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
      kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
      kprobes: Track optprobe queue state in struct optimized_kprobe
      kprobes: Inline dummy arch_trampoline_kprobe() implementations


 arch/Kconfig                       |   6 +
 arch/arc/Kconfig                   |   1 +
 arch/arm/probes/kprobes/core.c     |   5 -
 arch/arm64/kernel/probes/kprobes.c |   5 -
 arch/csky/kernel/probes/kprobes.c  |   5 -
 arch/loongarch/kernel/kprobes.c    |   6 -
 arch/mips/Kconfig                  |   1 +
 arch/parisc/Kconfig                |   1 +
 arch/powerpc/Kconfig               |   1 +
 arch/riscv/kernel/probes/kprobes.c |   5 -
 arch/s390/kernel/kprobes.c         |   6 -
 arch/sh/Kconfig                    |   1 +
 arch/sparc/Kconfig                 |   1 +
 arch/x86/kernel/kprobes/core.c     |   5 -
 include/linux/kprobes.h            |  23 ++-
 kernel/kprobes.c                   | 309 +++++++++++++++++++++++++++----------
 16 files changed, 259 insertions(+), 122 deletions(-)


base-commit: be4c8222d931dc63b69d242b843b44b46fa0b193
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


