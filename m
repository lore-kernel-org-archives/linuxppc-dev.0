Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2939606A336
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 15:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPeR+1E9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmDT31Flbz2y2f;
	Sat, 12 Dec 2026 02:46:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797003991;
	cv=none; b=e2VQtIP1/uhCaeEDpeUwEt9B9G6Y9FNba1qQCG9q9MLKAkLrdxl/Cl/VwNvp+beNH/E3ImOCLIZAF10d/d1ol+6VUtdPqmlJG/VC+/zNump0RRhvLN6fCsimg4+kdkRHdmFJSFcro1efqipjjOCPypb9DMjUq81m5HXqlMh7gKDd6+kb+dcPDio2Ul9Du0jaMuQ0hVUHCtWlWZMpnlhpO8kSWtAzX5gmfW9DD/T+JoEV+R28SFvsKscUhIxm7iHU14zEL/Kn3sIDNcR6bnbrjy8jtXGzHWZ04jrVMDxdS8KmYNPloNYMMzJygIQ5WclmvzeDuUpzp8W23CDBnDVatg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797003991; c=relaxed/relaxed;
	bh=re2zDmahqskgdfBKIzWfILP8giAupDxNTW1heGGgKDs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=boF9G9mYKcgOifY2/TBiG2s4uhhfMT2nn2JLwQ+n2h0Yof/8Rmh+xLUK5CL6DdUEx3eh/H28N6+h3+LNJSdTrmdEMX4sPB6pj+niTVI1tbotdgHoS0hyDYx7RLxPna3coJ/IgQV43uX0RU4n4J0MOTcmHk/5Hns3c08wYvjkZ9VA51YqnT6dex/U8Phed8STAxgGYfP8jDCJL5g8Z0K0m2jzTElkg5AQKw06Cs2O1ILPVloI1w+UT1rl5aM5wULvzsrv/RYawMW10576CNBd5JkFZHPL2pZkdlU5cOxgV/zvdxhZadptcIljlvJrIDFss1NaU5TvF6BnnPJl8K1lhw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPeR+1E9; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPeR+1E9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmDT22cXFz2xjQ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:46:30 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B00DB43A2D;
	Fri, 11 Dec 2026 15:46:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9A6F1F01568;
	Fri, 11 Dec 2026 15:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003987;
	bh=re2zDmahqskgdfBKIzWfILP8giAupDxNTW1heGGgKDs=;
	h=From:To:Cc:Subject:Date;
	b=kPeR+1E9huZHFDz1/X+vmvAB1+sGN7XgAZ7/GEmDiXtYQoGGABIc7WQJL50cChkvF
	 7+YLVSvTHIeOHo5XD9R2GLzTSC+i1AKW9ZnZj32g+meYP7sfMQ03Gydnuz0oF5cl8R
	 EHIzoxLGMMlxw1PubnmhRrGhedZ/+Hlb5k4yuFLia1Z8o3PrmjrTK2bzvawc23/2XO
	 89l6a1J7TV+zXr96q2gQ8bqiXrgOPU5GakmyIWj0rfK6VfdOVjE5VbB/+RIq1G/bFE
	 rC21DKtSHLSARulHqkfBqfickNUR/4k/sWPHrlbEKSEKpno25zSRBlBbx6PbKy0NIv
	 kQ0t3KVS5gpbA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>, linux-arch@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v5 0/5] kprobes: Fix optprobe cooling, reuse, and enable_kprobe() when disarmed
Date: Sat, 12 Dec 2026 00:46:24 +0900
Message-ID: <20261211154039.55657-1-mhiramat@kernel.org>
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
 https://lore.kernel.org/all/20261210225710.74479-1-mhiramat@kernel.org/

Changes in v5:
 - Patch 3/5: call synchronize_rcu_tasks() in disarm_all_kprobes() right
   after flush_unoptimizing_kprobes() while kprobe_mutex is held.
 - Tighten commit descriptions across all patches.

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
 kernel/kprobes.c                   | 287 +++++++++++++++++++++++++++----------
 16 files changed, 238 insertions(+), 121 deletions(-)


base-commit: be4c8222d931dc63b69d242b843b44b46fa0b193
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


