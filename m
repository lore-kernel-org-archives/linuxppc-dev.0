Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41165606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFdElwZ8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkX3X73LMz2xqv;
	Wed, 09 Dec 2026 08:22:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796764920;
	cv=none; b=bEyL+0TpFUBW+WDy7kPBISG96guSNwGAMTeg+n2rvQYtyJpFNveeVQGcK/bdWqI+0liLoKjVXINl/51sZgr8z+49dVMRucWzB2+bS4CRvag2baFZVhMsYKwVt/FALGEEro2QCoyjOzF9ZwftaCXtJQf9xZFYILv6jCqRxh3H1pNoMWyZAGN3NMndPeP+e186/NkkmHFx9uDHIct9UYHYoekNbosDZwnCj+Ytw0oMzwBQ2gNjxvDuiHISBvRta9mBJ/k3jlqNGkf94xYaQgUhI8hGydXwrKgxiJOETXQQvpFavVVGsru5iZfJSxk3NBFipW+JU6UuhyQdsUVqZHOgHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796764920; c=relaxed/relaxed;
	bh=YLhIkSG/e+2IMMjLWzPmg0arWcfS9RClxVZ5HTifhd4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PQ9FNxLguFILoibXIJW0SLBVdwhlZYZ/KOX5W/+fMOxeB0iiU58oCdxcRIE4uZp9KW7dlyDkCKP6bw2vmDHEMUca6zzKRD5OUu4k2wW1FLOs8Y/nbDB/uYw6KDmkn8TOTb/9oAlgSO5sOopmsJv2fT00BWYc/7AwlLlKZt4DhhCMZa8SVIw3u/rR9561QjTs+exrSK174b9MC2Y9F3r3P9sc+VYrqOBBV72niULb64VVrRgSAjaGpgDwmNaq+h5MHu+94Ohcdwwz7sopPiwC0Z7OTQYzeC+/KPCt1QEawkvVXIALgACIwxnFvioP/1m045zYNa6h4WvBB66mAk6wqg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFdElwZ8; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFdElwZ8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkX3X1yN0z2xjh
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 08:22:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2288C43E34;
	Tue,  8 Dec 2026 21:21:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C29731F0092B;
	Tue,  8 Dec 2026 21:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764918;
	bh=YLhIkSG/e+2IMMjLWzPmg0arWcfS9RClxVZ5HTifhd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TFdElwZ8vgJ0kbHrECcdrQZ+WBt40JxA1R49+LNi4sCiq0U1bHlrEWi1D3fsgbRaP
	 KuQouPOH9tQVJN0EuB9GUe8ChF9uO7ysLKSaaPfiJr2M6vfcwHBO4CBBBtmK/IU6B2
	 3/RMIJSDy52P6u4BgWElxfoEcMiLal2NLMFlicTJVi0Fdf9QPCF/6mjwkN/lhKoWJv
	 EfWrq5ZQLp5Rv5i22/gQVDlrW15bh1CUxVjgBDvP4Dw8GoRaFWREm9XFMrU4qsjVo/
	 muJp409vrbp3hSGacgI+JofdUjPNCE+H0KTgxyszhJnkftciRLrFbEsArcdN8R4EPy
	 IJPEb1kVxht0w==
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
	Guo Ren <guoren@kernel.org>,
	linux-csky@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org,
	Yoshinori Sato <ysato@users.sourceforge.jp>,
	Rich Felker <dalias@libc.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	linux-sh@vger.kernel.org
Subject: [PATCH v4 14/31] powerpc, csky, mips, sh: Make the current accessors __always_inline
Date: Tue,  8 Dec 2026 13:20:06 -0800
Message-ID: <20261208212023.2149318-15-song@kernel.org>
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

ftrace_test_recursion_trylock() reads current->trace_recursion before
it knows whether it is safe to trace, so reading current must never be
a traced call. On powerpc, get_current() is a plain inline function. On
csky, mips and sh, current comes from the generic get_current(), which
calls current_thread_info(), and current_thread_info() is a plain inline
function. An out-of-line copy of any of these is untraced only because
inline implies notrace.

Make them __always_inline, which implies notrace. On the other
architectures that support the function tracer, current is a register
variable or get_current() is already __always_inline. No functional
change.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Guo Ren <guoren@kernel.org>
Cc: linux-csky@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>
Cc: Rich Felker <dalias@libc.org>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: linux-sh@vger.kernel.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/csky/include/asm/thread_info.h | 2 +-
 arch/mips/include/asm/thread_info.h | 2 +-
 arch/powerpc/include/asm/current.h  | 2 +-
 arch/sh/include/asm/thread_info.h   | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/csky/include/asm/thread_info.h b/arch/csky/include/asm/thread_info.h
index fdd4f8ad45ac..a253a1e7d14d 100644
--- a/arch/csky/include/asm/thread_info.h
+++ b/arch/csky/include/asm/thread_info.h
@@ -42,7 +42,7 @@ struct thread_info {
 #define thread_saved_lr(tsk) \
 	((unsigned long)(((struct switch_stack *)(tsk->thread.sp))->r15))
 
-static inline struct thread_info *current_thread_info(void)
+static __always_inline struct thread_info *current_thread_info(void)
 {
 	unsigned long sp;
 
diff --git a/arch/mips/include/asm/thread_info.h b/arch/mips/include/asm/thread_info.h
index 2707dad260dd..9c7ad32177f6 100644
--- a/arch/mips/include/asm/thread_info.h
+++ b/arch/mips/include/asm/thread_info.h
@@ -64,7 +64,7 @@ extern struct thread_info *__current_thread_info;
 register struct thread_info *__current_thread_info __asm__("$28");
 #endif
 
-static inline struct thread_info *current_thread_info(void)
+static __always_inline struct thread_info *current_thread_info(void)
 {
 	return __current_thread_info;
 }
diff --git a/arch/powerpc/include/asm/current.h b/arch/powerpc/include/asm/current.h
index bbfb94800415..035cb715b75a 100644
--- a/arch/powerpc/include/asm/current.h
+++ b/arch/powerpc/include/asm/current.h
@@ -12,7 +12,7 @@ struct task_struct;
 #include <linux/stddef.h>
 #include <asm/paca.h>
 
-static inline struct task_struct *get_current(void)
+static __always_inline struct task_struct *get_current(void)
 {
 	struct task_struct *task;
 
diff --git a/arch/sh/include/asm/thread_info.h b/arch/sh/include/asm/thread_info.h
index 471db5173036..55b2b12c321e 100644
--- a/arch/sh/include/asm/thread_info.h
+++ b/arch/sh/include/asm/thread_info.h
@@ -63,7 +63,7 @@ struct thread_info {
 register unsigned long current_stack_pointer asm("r15") __used;
 
 /* how to get the thread information struct from C */
-static inline struct thread_info *current_thread_info(void)
+static __always_inline struct thread_info *current_thread_info(void)
 {
 	struct thread_info *ti;
 #if defined(CONFIG_CPU_HAS_SR_RB)
-- 
2.53.1-Meta


