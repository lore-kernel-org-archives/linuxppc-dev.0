Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A053606A31D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 01:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPHcJ49Z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlt274QjLz30Yb;
	Fri, 11 Dec 2026 12:55:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::732"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796954127;
	cv=none; b=IORyug3HpVXaz5TSIzNiTypquQArTKARJO08yxtQuK5gwoR/1PK77rRzHULj+suhhdXor20wYRnxhQSi9PNak/DHZBORx7EDlo6QFOcgm8wpFuQGuz3PcevXeNoN3QYNWO1NtvbiIQQ4fVdDR7MEy6mwRF2tZCUiEIluNa+I0edSXk5fzP0PAK3bn1ih5iH4aXmmbr32JR9FNP+ntvj631Fuit6ItCx5rZMtCgF66w7TDAm1K8IKgcEaUqpIeJf7eMzHDKhquewpf7nvRAgBNaVEsk5UWtPkZvu3EklA+CnavcOX0WT2crDoieNuUQ8TPO604XdW8LLNqKJ5Tl5cnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796954127; c=relaxed/relaxed;
	bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=Tv1F3AKgw/I1Cg5/l7WXTVH7ruFtL7uODCOHWHamIRPH1v3ldhx7CZWTMY3i2UhxCLe94zy/VROTH6N5XQCXfim0Zv82NzHXFzsPpaZEG4FDdzsNFmPBISjH+sfZkOMgZhXiZnZFmebI/0zwJfR0nQE7XwvJvz21g4P6cerZ+9KKoVBAhi/aA6vYbRtg9J6S392sGsjlRQ1mBR+HneX2h0n4kFYFF6bcx9DMLWJodnUesDqOWnv7fMsNx15AHQ3MWbawDqHjEiDslkHWXvGAT7nGW4WwT7usTIv//YMzgo5bQmO68KZfI87zgHd+uCUEQEIwDJWTQIRkJOE6DZvN4g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPHcJ49Z; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::732; helo=mail-qk1-x732.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPHcJ49Z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::732; helo=mail-qk1-x732.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qk1-x732.google.com (mail-qk1-x732.google.com [IPv6:2607:f8b0:4864:20::732])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlt264zNmz2yYY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 12:55:26 +1100 (AEDT)
Received: by mail-qk1-x732.google.com with SMTP id af79cd13be357-93f2049ea7aso31695385a.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 17:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954124; x=1797558924; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
        b=NPHcJ49ZdD9XDkcOK0AS6V+t9SXNiV3CdlardAgpc8SjDVOgP/e3FzmlFmSh93dDIB
         LoE4Fsqkah/AvlW35RyUjqzLtuwp9QOjrZ9sg+4mDqbAsMGiGcjedTwV/8Pq2SMTvFu0
         0Y1sTuY7BUoVMkhn2B0DOLIMeQZrZ5mzJ+r58RO3mY5s5b7B5ghsxhj4SlSXPNOWNvlV
         qGeJsGcvhBcGMXwEpozsPdRRWdh+ROr8lzhAN22ywwHWJ00OorekFezxrx5OcmEP+a5T
         +9EW+URyYsymLHHRWRcHFlqkN2oG6sAn6I5dhortfUA2VxnkUHC1W9jkadbht1j0UnyL
         aytQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954124; x=1797558924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
        b=gbtN57k5ik7OjIaHOIAC8QHvRpRu7hOoWNkc1fW4DidCPoPUa9OyT5x1Be/I0dbPf7
         5WYVBhIk3RryLgJCjtihGfHzBz/wro2dEP8xYeGH9EtHcYuV4huLlTerkhOWDmY1Tmji
         kNJskFF0UinP7l8IIGtpmTbtB/mJ9LDX02iLi8b7ieQyrY3KW9h/2Ei4zDEnC6y+5e0n
         Ub/Wb8zjJ9OZJkK3VqVNk5dZ9uRrlqmNXdrBHDnnnQ8SiDvQnp1CVgiVd4pIxoQrOMwU
         4+t2Tv0RtAL+qYan46W1tdQz5y4iZDYm4IrrYV8iStFyev1w3u6OKO5AHwUE7Ox58noL
         g2pQ==
X-Forwarded-Encrypted: i=1; AL+hErHc22AYx7BSLEKx03gazCwfUWkjte7j+E2FaGqDESXw/hPvVGHn/GggUayOqCFiHWc7AIjRlSrQLdQL34o=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z++sgKWgHZ+u2dDCYcDGQlf0jGGTvPC0Hjz8IJVsYIJys5GU6ap
	F/I48oRT5J9ssaPn3P9QAHeGeggwT8SKhisfrEGVb0BHVUhfu00vUzxq
X-Gm-Gg: AZFdTZf/Nc1M08JgL28K8C6JrniilBICok9/cODJOKTShXzBSaYPfOsr7Yk4rhOdCYI
	67RtFR5i2ydUUDG+YVklLK8QJFHUnC1itKBWGyoyeAYAMdcc4pDzzWfq9xpR0bS/SwlwD3l1tC0
	mKUXAVm0BRYFCDuGQmp++O9L+QQ9+4Wh47FcDJczfAiOfgM9mjD4uQ6RyVwyJ22dXM05ktvNfLf
	nUgpWxFvSpZo8YE/D/EiA0dJsyeX6Gw+ntcjALyKftr2u6l8c128aNLF9f8vWWgaEC/TOOpjipG
	zHieH7Er2PK2qLte7PS44pmgN7sr0UzdljqumDo4dc6yjFtM8XQkAGQFnW6BSpO7iETmNLqPzKP
	nOAWv6NKt5iu/rwuWFbC71LaT5R/xfcZPc7KEQOq6JZy7S81MqV4dQ0PW5tDviZbxLIS+759Sar
	Oc1aWP+WUk/1K3PRVEFjpfAlVvye/qiPed1Q1m4P180OOFaixqoeQH1zgoV39ja0alhrgzv21Bo
	z8mL1hIpCyWD3CICQ44EuH7JOTbusEouRwUr9wk0C8O8Q6Bkxvm/nzBOQVapALa3e3LMHQHz3i/
	Alf5EQkuR90PG7CpjY3jN+oSu/kEuN5LJTR4X01uxVUt36RC2l9cJbnWMJH+J5Z2uxZRGG1NklU
	9lK3kFU4e/TkAoB1LLFgEu8v74oNTNldW5Q==
X-Received: by 2002:a05:620a:25c6:b0:949:bba7:5708 with SMTP id af79cd13be357-94ae6deed4fmr142698085a.56.1796954124070;
        Thu, 10 Dec 2026 17:55:24 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:23 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v3 2/2] rethook: link the node before replacing the return address
Date: Thu, 10 Dec 2026 17:55:02 -0800
Message-Id: <20261211015502.55084-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline, and only then adds the node to
current->rethooks.

A stack unwinder that runs in between, from an interrupt or an NMI,
finds the trampoline address on the stack but no node for it.
rethook_find_ret_addr() returns 0 and the stack trace ends at the
probed function.

arch_rethook_prepare() does two things: it saves the return address and
the frame of the probed function in the node, and it replaces the
return address.  Move the second step into a new function,
arch_rethook_set_return(), on the five architectures that have rethook,
and let it store the trampoline address with WRITE_ONCE().

rethook_hook() now fills the node in, adds it to the list with
__llist_add_local(), and only then replaces the return address.  An
unwinder asks for the node only when it finds the trampoline address,
and by then the node is on the list.

__rethook_find_ret_addr() walks the list for the unwinders.  Let it
read the list pointers with READ_ONCE(), which __llist_add_local()
requires from a reader that interrupts the writer.

Fixes: 54ecbe6f1ed5 ("rethook: Add a generic return hook")
Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  9 +++++----
 7 files changed, 39 insertions(+), 14 deletions(-)

diff --git a/arch/loongarch/kernel/rethook.c b/arch/loongarch/kernel/rethook.c
index db1c5f5024fd..0ae0714d2f46 100644
--- a/arch/loongarch/kernel/rethook.c
+++ b/arch/loongarch/kernel/rethook.c
@@ -18,11 +18,15 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->frame = 0;
 	rhn->ret_addr = regs->regs[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->regs[1] = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->regs[1], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* ASM function that handles the rethook must not be probed itself */
 NOKPROBE_SYMBOL(arch_rethook_trampoline);
diff --git a/arch/powerpc/kernel/rethook.c b/arch/powerpc/kernel/rethook.c
index 5f5f47ae82cf..70bbdf055549 100644
--- a/arch/powerpc/kernel/rethook.c
+++ b/arch/powerpc/kernel/rethook.c
@@ -32,11 +32,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->link;
 	rh->frame = regs->gpr[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->link = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->link, (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* This is called from rethook_trampoline_handler(). */
 void arch_rethook_fixup_return(struct pt_regs *regs, unsigned long orig_ret_address)
diff --git a/arch/riscv/kernel/probes/rethook.c b/arch/riscv/kernel/probes/rethook.c
index 5c27c1f50989..b69c0dbf4242 100644
--- a/arch/riscv/kernel/probes/rethook.c
+++ b/arch/riscv/kernel/probes/rethook.c
@@ -19,9 +19,14 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->ret_addr = regs->ra;
 	rhn->frame = regs->s0;
+}
+
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->ra = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->ra, (unsigned long)arch_rethook_trampoline);
 }
 
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/arch/s390/kernel/rethook.c b/arch/s390/kernel/rethook.c
index af10e6bdd34e..ce651b66eb4a 100644
--- a/arch/s390/kernel/rethook.c
+++ b/arch/s390/kernel/rethook.c
@@ -7,11 +7,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->gprs[14];
 	rh->frame = regs->gprs[15];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->gprs[14] = (unsigned long)&arch_rethook_trampoline;
+	WRITE_ONCE(regs->gprs[14], (unsigned long)&arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 void arch_rethook_fixup_return(struct pt_regs *regs,
 			       unsigned long correct_ret_addr)
diff --git a/arch/x86/kernel/rethook.c b/arch/x86/kernel/rethook.c
index 85e2f2d16a90..15ec718d4bea 100644
--- a/arch/x86/kernel/rethook.c
+++ b/arch/x86/kernel/rethook.c
@@ -120,8 +120,14 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 
 	rh->ret_addr = stack[0];
 	rh->frame = regs->sp;
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
+
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
+	unsigned long *stack = (unsigned long *)regs->sp;
 
 	/* Replace the return addr with trampoline addr */
-	stack[0] = (unsigned long) arch_rethook_trampoline;
+	WRITE_ONCE(stack[0], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/include/linux/rethook.h b/include/linux/rethook.h
index ba60962805f6..bf2f8e38c4ae 100644
--- a/include/linux/rethook.h
+++ b/include/linux/rethook.h
@@ -68,6 +68,7 @@ unsigned long rethook_find_ret_addr(struct task_struct *tsk, unsigned long frame
 
 /* Arch dependent code must implement arch_* and trampoline code */
 void arch_rethook_prepare(struct rethook_node *node, struct pt_regs *regs, bool mcount);
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount);
 void arch_rethook_trampoline(void);
 
 /**
diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 87a27f3aa4a6..b1cba17c2b40 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,7 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
+	__llist_add_local(&node->llist, &current->rethooks);
+	arch_rethook_set_return(regs, mcount);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
@@ -209,9 +210,9 @@ static unsigned long __rethook_find_ret_addr(struct task_struct *tsk,
 	struct llist_node *node = *cur;
 
 	if (!node)
-		node = tsk->rethooks.first;
+		node = READ_ONCE(tsk->rethooks.first);
 	else
-		node = node->next;
+		node = READ_ONCE(node->next);
 
 	while (node) {
 		rh = container_of(node, struct rethook_node, llist);
@@ -219,7 +220,7 @@ static unsigned long __rethook_find_ret_addr(struct task_struct *tsk,
 			*cur = node;
 			return rh->ret_addr;
 		}
-		node = node->next;
+		node = READ_ONCE(node->next);
 	}
 	return 0;
 }
-- 
2.39.3 (Apple Git-146)


