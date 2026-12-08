Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12FE606A330
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaDSIyd/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkX4J37nbz2xqv;
	Wed, 09 Dec 2026 08:22:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796764960;
	cv=none; b=gEqBajHRKhMGlt0w45XKivLmEQ8LPF6W1xlgH3avcy+cpTjVHqt0w6tB9ddIPogHdNXUDjOtVSBB/SJc9FGwXGqj5saQblaXxjDIN3NYYAYAjgqEIAn5PT7IUp8+zi26DaLSjViiJ5+g/v4bZNAKhtbori53YXz1caLtbIsf3aG3mdISw5wN0SN5EPPP6Iqz6m7HlqsF226Ai2aIPqr7ip2JnWBDpY8tgrI15uAPxQYYW3bXKGSMN2OsAshTFoR0bdUY56cwmeuZcbaaOxy3nt0lYy25TVFFiQK1LwOH+i62sLwH/U8L20gEB5b2LbKY8T0UTsN6FnGseNjfUpsyzg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796764960; c=relaxed/relaxed;
	bh=hsl54qJ2mdLxqZLuuqJgBnAV2M7Khb4Zinxc4MGIovM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=X9bXyzuetGQeTk0M155OAMY4GC0HfQNkdqyWBkxuBn8+sevLZi8gyyaXBnVKpaHcjAGlqXrK0xfrGA7QpVrltzM+xfOOjcsqSCP7VgxCtwRKwN2DSu/jUgBG/4U+7WgUziDEvHdTkwvDsUO9tltIqhcSDmvOysv+DRMgR0cpR2V6wmy+1UT3lbR5Rfa1fjCfIaFL0EEEIxxMAgpm0fo9T34f1Ej010cJFSLpl2W4fgtuEOAuv7W+TJoGV1AZl6lnh3QQIht+40C11DXBeh0cJKZfv/z2Ahds4dS41Z0/u+glgMyh56FxwzascitZYSwxK4A9DLUYJUaep2V5ak+Rwg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaDSIyd/; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaDSIyd/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkX4H4q2Wz2xjh
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 08:22:39 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA27043EB9;
	Tue,  8 Dec 2026 21:22:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED021F0092B;
	Tue,  8 Dec 2026 21:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764956;
	bh=hsl54qJ2mdLxqZLuuqJgBnAV2M7Khb4Zinxc4MGIovM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NaDSIyd/KyKYp0ZBLrr46ghzlMsmx21/NTtWutiv4YWWXx0sRhfh/fP+DfwBwBzLO
	 aN/NbzupdBsv1Kp7ZFauu76R7WHa11QixTFonPU3qG8lOojWHOOGdOpcYAYHvGBZgR
	 RvXDAOEn03cwFNJm3ZcB/tTmcMFK0idBNXlyK4uB3LnmAj0RltWFIy8PjRgpYBMq+Q
	 /22oAx/DJ9U0AnE/f6NvrECmVgKuCEuCItQPlPB47PwKm2tYfY4mOoIdkjP45Z8hti
	 zEvLX7nfUt1JaJU+XK4R0yv+lq7tb4GuekymyuMD8rtLWrUWvL/9iyTvg3EthfQy/e
	 d2LE4mFK0PjMg==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	loongarch@lists.linux.dev
Subject: [PATCH v4 21/31] powerpc, loongarch: Make the livepatch IP setters __always_inline
Date: Tue,  8 Dec 2026 13:20:13 -0800
Message-ID: <20261208212023.2149318-22-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

klp_ftrace_handler() is the notrace ftrace callback that redirects a
livepatched function to its new version. It calls
ftrace_regs_set_instruction_pointer(), which uses regs_set_return_ip()
on powerpc and instruction_pointer_set() on loongarch. These are plain
inline functions, as is set_return_regs_changed(), which
regs_set_return_ip() calls. An out-of-line copy of any of them is
untraced only because inline implies notrace.

Make them __always_inline, which implies notrace. On the other
architectures with livepatch, ftrace_regs_set_instruction_pointer() sets
the register directly. No functional change.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>
Cc: loongarch@lists.linux.dev
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/loongarch/include/asm/ptrace.h | 2 +-
 arch/powerpc/include/asm/ptrace.h   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/loongarch/include/asm/ptrace.h b/arch/loongarch/include/asm/ptrace.h
index 2a7ed442d905..ed9def8a003d 100644
--- a/arch/loongarch/include/asm/ptrace.h
+++ b/arch/loongarch/include/asm/ptrace.h
@@ -48,7 +48,7 @@ static inline unsigned long kernel_stack_pointer(struct pt_regs *regs)
  * sense on LoongArch.  We rather want an error if they get invoked.
  */
 
-static inline void instruction_pointer_set(struct pt_regs *regs, unsigned long val)
+static __always_inline void instruction_pointer_set(struct pt_regs *regs, unsigned long val)
 {
 	regs->csr_era = val;
 }
diff --git a/arch/powerpc/include/asm/ptrace.h b/arch/powerpc/include/asm/ptrace.h
index d53c4dd4d8b6..43c633a8f289 100644
--- a/arch/powerpc/include/asm/ptrace.h
+++ b/arch/powerpc/include/asm/ptrace.h
@@ -174,7 +174,7 @@ extern unsigned long profile_pc(struct pt_regs *regs);
 #define profile_pc(regs) instruction_pointer(regs)
 #endif
 
-static inline void set_return_regs_changed(void)
+static __always_inline void set_return_regs_changed(void)
 {
 #ifdef CONFIG_PPC_BOOK3S_64
 	WRITE_ONCE(local_paca->hsrr_valid, 0);
@@ -182,7 +182,7 @@ static inline void set_return_regs_changed(void)
 #endif
 }
 
-static inline void regs_set_return_ip(struct pt_regs *regs, unsigned long ip)
+static __always_inline void regs_set_return_ip(struct pt_regs *regs, unsigned long ip)
 {
 	regs->nip = ip;
 	set_return_regs_changed();
-- 
2.53.1-Meta


