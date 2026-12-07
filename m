Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AF0606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 21:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwSuE5mR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjvll6bkZz2xSF;
	Tue, 08 Dec 2026 08:06:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::f2e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796677571;
	cv=none; b=Dc7vPkAghjQcdtFyNcfP739o85m6b5RQP46J59JiAMy3BjiDHn04hRa2lWi+P9cCxedq1ZheSpIwcTkPQRkkszH+H0UBrON+hapGELep8vGeZRE7zmQ1eX6pT+Zwc6PJ4JWNn5WG8vXhd7N7YxOiV1A7P8L/n89dpjo8bVWeb/zK1smJJorUzlW+EI21yBDfPFcjtoRZOCnk7y4ZBPKGY57+G6DTh4AWSN9GdRXsGP+raSm7/x0lUgp9C8qSvdBG74Zor0Ijx7JCZJnBezKzJOKsr59a354E4VVMZT9Xj6Drc9qCOAbRpe6alJ6+YuFA4Apr27yyKtyEFeQJ0xiUeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796677571; c=relaxed/relaxed;
	bh=Xwm695OCZ/qkOBgX0t+M3NsLBLh2uN2YNNC7T4YsU+s=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=hEg/cvlELzdpW0e+FDCChj9lRF7FtSPmj5MJxO2fQ4Y83yh0JSc0bVIa7AMdcTUUrvKN0z4lJZ0J9Txhj+qZSKKV+CqJRQjP0V0Q2h7gOmKPaCUseY8BzdaZeDXU/uePt3Z95DT4OySkljTfUJfbCGUDva9YtZapypJgKZSYVFQyyakYAiZ0f7j8wqBjQ40/odTuZO14IYsBDXaBAFoZ2pEidqo8EEMdqscsBvr6SAyhKnDmMmKe6iR4BgOGVRqHOwS5zsaT8E/5bQlIlwDAZG0SFBpmmiQS76w8JmvWhJmSn9sQYzpbmesxbmq1ljMyylG9xSVNECNhWEWA8+HCAg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwSuE5mR; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::f2e; helo=mail-qv1-xf2e.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwSuE5mR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::f2e; helo=mail-qv1-xf2e.google.com; envelope-from=evanfengff@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qv1-xf2e.google.com (mail-qv1-xf2e.google.com [IPv6:2607:f8b0:4864:20::f2e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjvll1Q7Jz2xLG
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 08:06:11 +1100 (AEDT)
Received: by mail-qv1-xf2e.google.com with SMTP id 6a1803df08f44-92110499585so35482926d6.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 13:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677569; x=1797282369; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwm695OCZ/qkOBgX0t+M3NsLBLh2uN2YNNC7T4YsU+s=;
        b=NwSuE5mRkSc5y009YKaT6rLk7nriPwakxnYwVFy19ToWMTUj34njFvGrx+ItfPbjiL
         A75l0O2n2C5V8xk7IvjTX+o1llaCQ8qxVgEUSgLUI82epf/Dd3CWbBcEvz2o0VanecrY
         Pf52aVDNVjMf1XnKRz+2n2AY4j1qp9H76+d00Jj7Tva6z/h0TCDR58pHIRnbu3s6zPkc
         +M2MKlQ/AxWWHBIaiuczj0WcZcHzpimph7QTzdZhNQR9lZHvadDZeEiINXmWCs66xiBM
         Gq46kZxWIZUXEKvs957IR5ir+LVNPcVa2oPyan0sxiqOyrrB6phf7UUGu87NhXCP4fG0
         wCKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677569; x=1797282369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xwm695OCZ/qkOBgX0t+M3NsLBLh2uN2YNNC7T4YsU+s=;
        b=L7beX4jdJRXD76nosaZfg6ZF6BKT1YVMsQchvByr0p1aZAEEvF4TSMGEMxCwhs6sv7
         QuzEQhcTDWoEyDsjIxqo0/ITiiR+ld4kT70BU3uXvi041iw/nTcbhIiOegu+j0Yb3Ufe
         lzZ5PGgwZ5FBiV2Jet1TzLptSpozuqFjcg2ZweHpyflql8eToploVoHdRQiC243mVarP
         j8WoAIZ4Bptm8KqhKpamTgbXrk430KzQ0P62IhtpTs0JUA+47EhzrQubE5mzHc3mJPfm
         wXgEfemZeUbUF5s71tJ/WStUUZHyjeHSdG//sKNNnjDSk06t33pVYsEBRImZgSDaiKfo
         S+HA==
X-Forwarded-Encrypted: i=1; AL+hErG2LTtFSO8BuNbHwEeCZYDG//L9EwBBjKCAMp0EbFy/KeHEV/LlfnhSSw+QvKj5QCQmPTul9ovNatl5Eg4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEk8Mlfa8nCSp4fDckm82GXDg85XlVVUIQVMqqDixTBIcTdoTUl
	xCHryFLs5r9oReXowl0ci8dGB6JTPlnPOpLD7TTdp0iesOIreWdDNkyK
X-Gm-Gg: AZFdTZe12ietdnQoMVM3KR+dLgpOj9sdASCZQBOaNOjvQ4kNIWw8IgOBq6POHTIb1kj
	5zwXd4ws4vpIOCfS7+yUAquTwF8MKBCpyO4kfixiEleG9gx8lCZuttn364MM8TE3yw4DnSW5OtY
	TzHQG5E+OQ3aSYAbuIyO11H5eQuc+YWthLREDxKt+1qDd5UqwMyL7TxhI9rMw7AWO7gfeP4bZUR
	mC5q3SyMLi8hN50Z0HU0hUVpPEr0wT8VORpMu/gN/7YeqdjxOzgLsblRz8Y76wfcu1sTIi8tBbp
	ZO/7dxGwt98QCQE00SCmX35qF0gvDa7UFPrFpwDLw7wHh2MgBC2/HSY0dtaAqXl+Rn5C0ne1dXi
	sCeY5x2VL71ce8jwuyGNHVMjxDQR/6/ufXqZWly9ICZ75pyB0jhVN1GVF1vuwODI1nHrVf0+kyR
	m0mpXFeHymBUUrDHex3i/ItQvBrAW3GVVEw3x0FXnzLLkrvH+9Zy62l4xkw36xRBtKMZ24rIaiY
	jy+wLf4rzV8i1DBHTdBix+C8Ngny8XDRQamSbxwIkTJUs2q1/7G+zgZr6COB2XbvNFoDpLBb9x8
	3Gywcf78dStQduFk3UHEj4+IWAYL8mYCbgucTDNidmkhrlE/+u93tzzxGjlluWKtlo8S4Snl9/W
	p1erjXB51LliTuZuvkT+DvLTy8Yx0o0QuQOmvpg==
X-Received: by 2002:a05:6214:c4c:b0:921:d7e3:afe2 with SMTP id 6a1803df08f44-921e23b0760mr179143376d6.8.1796677568499;
        Mon, 07 Dec 2026 13:06:08 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.06.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:06:08 -0800 (PST)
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
Subject: [PATCH v2 2/3] rethook: split arch_rethook_set_return() out of arch_rethook_prepare()
Date: Mon,  7 Dec 2026 13:05:33 -0800
Message-Id: <20261207210534.47295-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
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

arch_rethook_prepare() does two things: it saves the return address and
the frame of the probed function in the rethook node, and it replaces
the return address with arch_rethook_trampoline.

Move the second step into a new function, arch_rethook_set_return(), on
the five architectures that have rethook, and let it store the
trampoline address with WRITE_ONCE().  rethook_hook() calls the two
functions one after the other, so nothing changes yet.  The next patch
links the node between the two calls.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  1 +
 7 files changed, 35 insertions(+), 10 deletions(-)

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
index 87a27f3aa4a6..0ccb4b7c76d7 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,6 +197,7 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
+	arch_rethook_set_return(regs, mcount);
 	__llist_add(&node->llist, &current->rethooks);
 }
 NOKPROBE_SYMBOL(rethook_hook);
-- 
2.39.3 (Apple Git-146)


