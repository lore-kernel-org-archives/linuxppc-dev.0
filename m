Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD43606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSXvywMw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlcDz1PC9z30W9;
	Fri, 11 Dec 2026 02:33:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796916835;
	cv=none; b=IWh3RVET0HSkgw8M3YCnikDjVPCncXPK/8Q/3oYZcrp/yNndxo/qUR3KOPv2eLqnAdq3zVCtrsDcjrZ4VykuAqrFJjSitgxQ487NbbasdO0Nc8+7o8COqS7wKS4JDn4XqqtmevLAozkOeGWi5CbFoTjEURFDZrJ3AGjgN3lJgSzrtO+Czc61a/q+SIGynNH3Mpu6grgPSFhjFNtgM+GR9y1cpz/3tAGfqSYMGZGiHuwQ9pJQsnpA18YurR5VJ+lIpmEq4ZZEA7HMmphaV5HxZrKGcwVMP+hSm32gMUVsJC1QNtWBjycAijD/NMeAPpe8rqLyjCL/6RaD/n2XSRfIBA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796916835; c=relaxed/relaxed;
	bh=QUv+JjoRqzagJK/9p4Oa7ldpYcebqwDligZMPE7krzU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=NktueJt1VKYMlP3TL1aSjI/nXziKpKVhvutOeRx7QXO6W7SJ5q6HRiTDxEPD+z/MtIakpSBSMB9DKEyEekQd28HWb5aCXhC38nxoLnJJLCcZ6QYHbc39V1JDh4iKEm4XrnTiJNz2rNzafH6hgnE/FejqyRkcOEFxOyFiCLFx2DN2RP13sGhSX9pRJsCb9Q9aDWoiWI3s2kWenxvV7pMUCK4OLuGaKgeyaMrDZb+OnGejL+6sVgXPVpXywgEVQM1nIqqrXbxPeo+W3pijngYUTW9dftQb6ruMBrgi2ItTMMLPbGdQZ9eO392TceE59W2fpgT3fAUwK9X96M0jahQgZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSXvywMw; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSXvywMw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlcDy13lNz30Vf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 02:33:54 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 476CF62E53;
	Thu, 10 Dec 2026 15:33:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C51531F00A12;
	Thu, 10 Dec 2026 15:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916831;
	bh=QUv+JjoRqzagJK/9p4Oa7ldpYcebqwDligZMPE7krzU=;
	h=From:To:Cc:Subject:Date;
	b=PSXvywMwhHEQoYpnel6c2pX4rSzeWHxCGZHTojHcOPQtfBjYanf5Lnspvcx9bbUA0
	 0UsI2hqc3A/FxPHQI142Ktp8JOpkGF8o6mYkzcBonu/BfK947TDLz7v4GKQK+sCKZZ
	 NsENNWAdseKnWSADm6rpd5pv95ohGyAyUrDAzg8O8REp4VGZVSvellD8Xl1Ba8D6rc
	 ORnpdChjWSI/I1Qv3L2eMiTt9z4F6X4vg+Zb5tfXZyoH+aO22DiE5wgvvXOkRpj4pE
	 4lZJeWuxh579r1Z6PUWwXPdJCb9pP5jnhTRrE8KeAmGSIbDlqxpzczOCWfyu90VevA
	 7OzJcFq7mYjvA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>, linux-arch@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v3 0/5] kprobes: Fix optprobe cooling, reuse, and enable_kprobe() when disarmed
Date: Fri, 11 Dec 2026 00:33:48 +0900
Message-ID: <20261210152924.65352-1-mhiramat@kernel.org>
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
optprobe (`kernel/kprobes.c`), followed by O(1) optprobe queue-state
tracking and inlining of dummy `arch_trampoline_kprobe()` definitions.
These issues were found while formally modeling and verifying the
kprobes/optprobe state machine in Lean 4.

Here is the previous version:
 https://lore.kernel.org/all/20261209133028.65491-1-mhiramat@kernel.org/

Changes in v3:
 - Patch 2/5: guard kprobes_all_disarmed with !arch_trampoline_kprobe()
   in do_unoptimize_kprobes() and unoptimize_kprobe(); also force
   unoptimize/disarm in reuse_unused_kprobe() when kprobe_disabled(p)
   && p->post_handler is set.
 - Patch 3/5: check !kprobe_disabled(kp) before smp_rmb() and
   READ_ONCE(kprobes_all_disarmed) && !arch_trampoline_kprobe(p) in
   opt_pre_handler(); add NOKPROBE_SYMBOL(arch_trampoline_kprobe) on
   x86.
 - Add patch 5/5 to introduce CONFIG_HAVE_ARCH_TRAMPOLINE_KPROBE and
   inline dummy arch_trampoline_kprobe() implementations.

Summary of changes:

1. Cool optprobes when dequeuing from `optimizing_list` in
   `unoptimize_kprobe()`, and promote already-unused `cooling_list`
   entries to `freeing_list` on dispatch for single-grace-period
   reclamation.

2. Fix `reuse_unused_kprobe()`, `do_unoptimize_kprobes()`, and
   `unoptimize_kprobe()` when kprobes are globally disarmed or when the
   reused probe cannot stay optimized, preserving PowerPC's trampoline
   kprobe and disabled-first perf/tracefs reuse without calling
   `arch_disarm_kprobe()` twice.

3. Clear `KPROBE_FLAG_DISABLED` on the target probe (or aggregator) in
   `enable_kprobe()` even when `kprobes_all_disarmed` is true, and guard
   `opt_pre_handler()` with `smp_rmb()`, `READ_ONCE(kprobes_all_disarmed)`,
   and `!arch_trampoline_kprobe(p)`.

4. Track optprobe queue membership in `struct optimized_kprobe` so
   `optprobe_queued_*()` checks are O(1) instead of scanning all
   generation lists.

5. Introduce `CONFIG_HAVE_ARCH_TRAMPOLINE_KPROBE` so architectures
   without a kprobe-based trampoline inline `arch_trampoline_kprobe()`
   as `return 0`.

The patch 1-3 are actual bugfixes, and patch 4 and 5 are follow-up
patches for performance. So the last 2 will not go to fixes branch.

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
 kernel/kprobes.c                   | 269 ++++++++++++++++++++---------
 16 files changed, 216 insertions(+), 125 deletions(-)


base-commit: be4c8222d931dc63b69d242b843b44b46fa0b193
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


