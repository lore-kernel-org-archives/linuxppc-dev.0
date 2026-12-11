Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE7460A2638
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 08:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elNd849b
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm2tJ6R3gz30VF;
	Fri, 11 Dec 2026 19:34:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796978056;
	cv=none; b=ChU8b8QUasRI9vgR5BJ82TRc9VnKKadtuxe8oV68Kav7tD9iibeSWbKd3jjHYhY0OEkA6HWfPX5N5aDMzKmJ8XGXzWyjoIRYy+IcJNu+tdRVq0iI1z+uMN8ujDmnI1nK7doLHHKqPZziLTWJPCsFGORZZwyjSIKa/g/jGiafClj5umJQVrCi8oMCSIsBp+YMR+0jBT71B5+9i1mfBXjwMoJ8DVV2n8puof6rJKaAgK4bjFCDDWv4WdgRGHttpQZebNFpLLYc+q96V6Gb/DOqftBVVrg11hCChCOE2y74BJoyDLhi7lbpzL9434HpF20w0+UpaSnQDmCXvM0Fvt9dvg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796978056; c=relaxed/relaxed;
	bh=dnspEFAKeAY2Cjls9chL0k1OPbqlNEZDvtdbMMzf1Vk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=PrS9ofVeZrsAJ91vSh7SkW0hVP90jNzgHsrpWPzzuJQGNcGy0i1xgjqaxy93D8cy6vdHQN4UXvn6fHE0yYsyN/OqOkVdfxNGi9XsexcmELd6jPk738KeNyN7pgll8FAIz//zHxoPr1bEKU1tbSNI2eOH3w06QZbb6kTYCOdHZH24DV0Kblkmm7OwMdLzL5/KRDNLMJ8pwFddvLKqaYBPV6Xxgv5sz+XJWXj95+P9Yr+ZK827lNWQ0ESYjMOlXv5oBriBg4np+U/Xa3WESw8cRQEQKvZUrzQLQYrMjL9sehQwHegB/hUfpp8394al8rXUOmPLZyW8ClmqHZ2B23RhWQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elNd849b; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elNd849b;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm2tH5ryDz30V1
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 19:34:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C034B605E8;
	Fri, 11 Dec 2026 08:34:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF6F21F00A07;
	Fri, 11 Dec 2026 08:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978052;
	bh=dnspEFAKeAY2Cjls9chL0k1OPbqlNEZDvtdbMMzf1Vk=;
	h=From:To:Cc:Subject:Date;
	b=elNd849bWOGyD6oYcNOej9xIx3HJubYQYZL09ORr2IbgjnqV7oIxikEbxONi/Mx+G
	 E8vrMEJ/z6x1MY1+cnxSVv5ypBytDQOmduTSp8ty0CGtapEIrn0KBy5D5jAWehgvBi
	 fl3+K47GsOEwC1sBGrRl4RHlOJIxrTAwUr/IualGFQld25s8vusK4fFxDQZPXyMcpV
	 VQAw6l/c2CcexuSA7PuFA6lRmrEfDA5jDgv1qwmq6SGkwE6nvxzAL8UEZVgWpTPA8r
	 dL5p13G9XrjB4AQjQ5i2JiTrlbUJ8JEVSCY6XI7Pt3nTrcm9z7Yummh/kYgTUez4Xb
	 gxf43xP55apzg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>, linux-arch@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v4 0/5] kprobes: Fix optprobe cooling, reuse, and enable_kprobe() when disarmed
Date: Fri, 11 Dec 2026 17:34:08 +0900
Message-ID: <20261210225710.74479-1-mhiramat@kernel.org>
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
 https://lore.kernel.org/all/20261210152924.65352-1-mhiramat@kernel.org/

Changes in v4:
 - Patch 3/5: flush cur->unoptimizing_list synchronously in
   disarm_all_kprobes() via flush_unoptimizing_kprobes() before
   releasing kprobe_mutex in wait_for_kprobe_optimizer_locked(),
   closing both the enable_kprobe() and register_aggr_kprobe() races
   without modifying opt_pre_handler() or arch/x86/kernel/kprobes/core.c.
 - Patch 5/5: update commit message to drop the reference to
   opt_pre_handler().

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
   `enable_kprobe()` even when `kprobes_all_disarmed` is true, and
   synchronously flush `cur->unoptimizing_list` in `disarm_all_kprobes()`
   before releasing `kprobe_mutex` in `wait_for_kprobe_optimizer_locked()`.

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
 kernel/kprobes.c                   | 284 +++++++++++++++++++++--------
 16 files changed, 235 insertions(+), 121 deletions(-)


base-commit: be4c8222d931dc63b69d242b843b44b46fa0b193
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


