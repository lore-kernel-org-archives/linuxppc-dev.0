Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8A2606A334
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 22:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDAUakso
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjxkC42jmz2y71;
	Tue, 08 Dec 2026 09:34:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796682899;
	cv=none; b=C1YffUn0k7Ew+kDlP2lHRmZ2EenGjNZxoKNvIrMFI8e5C2AQqC2AnkivYBJsl7MyOmms6L3IIdYoPUcmDZ1WHGCH4r/9Nxi2YfMhx+GmvdE1gyNBgnWpKi//hyL9QGqKJpGhf61ATXyVP3oM6NnHZvLne1ZiDYv5PpE2vZGKF1sro9FKidtkq9tqbYQ7AMFm71Ymcz456idP1DZkZLPK0jD6lOJOd46G4au+o4qU0xTy+0Aa8u96y17/uMTi7xPyyyhltwU93L6znd+pY8UzO6OiDaUDB/KGXegicWUljWTovWWYuGzdeyCrjCjx8VdXIAThtXgz/2PWIWeVh+EVRA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796682899; c=relaxed/relaxed;
	bh=1kaSQbNuQhFLmwHZtV616hIbfBfAMddirRMtFfOBRQU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=a23wGHxsz0dkA1TOUz7/Srdz/9UloZmZglY9k8VpeF6pokxYptVWU8WBH0wUy8CEQ0KtuzXFgaYx2YWQSboRSU95qzjrhEqgY+BHEvwtYfwzew5fqJNuPxoRkJFTxbF5JH6glNUhr5kmzkS3uaQ3eUbc3s8OnHQ5Af8BPtOFIQkEhe1ImwwNdQ/pnP6l5cD3Xgf+xZpEVHddYEMVobmnXJ8Kcx6+JAA+NcnyUZ9+s3H2ltVsBUQJBhlxoDZkY0NOMVYXoaOav3Y4ALs+lbv0Qc2uEE1uys+H7xbxg7BJqGULTCtA5ThNIoRsB8u+hb8Z0Ti5J96nSUtOrAA9Xf8/PA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDAUakso; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDAUakso;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjxkB4ThJz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 09:34:58 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4DDEA622BF;
	Mon,  7 Dec 2026 22:34:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6305F1F0093B;
	Mon,  7 Dec 2026 22:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682895;
	bh=1kaSQbNuQhFLmwHZtV616hIbfBfAMddirRMtFfOBRQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IDAUaksoFhezTyQjUn5lj+ECuE0qt/OEv+6BH6yZPejS8lnCF1gG44pbI46/A9ySP
	 RCP7sM0IdrpytZ0lzfa8uO3Ok+StNX9lhFt8qjwI9Un0xsNU+fDlO6XGKi5r7W50GT
	 6wCy81e86k7OzqajV5pK7M3RLJYUDF5e2unC/OjxtMQHAX/8rgJmcG5zpEyK5LFP9m
	 bBXLosOhjlSFzJB5GjnM3Qd9AeR3yPN4pfAOplwHz6rjmbW9fxVbCaJA9y4ROqveEu
	 ao0+HQvsxJLmVMOlbh+GS/YgQZDiB+zTxc9Xm3btoeR2G0k97jZ/2HQVzh5ymc1Tk2
	 fUPxAp1noPFGA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, x86@kernel.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Huacai Chen <chenhuacai@kernel.org>, linux-trace-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, loongarch@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] rethook: split arch_rethook_set_return() out of arch_rethook_prepare()
Date: Tue, 08 Dec 2026 07:34:49 +0900
Message-ID: <undine-1796682889471022974-577a3ba78fc15dad@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261207210534.47295-2-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com> <20261207210534.47295-2-evanfengff@gmail.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon,  7 Dec 2026 13:05:33 -0800, Yifan Feng <evanfengff@gmail.com> wrote:
> arch_rethook_prepare() does two things: it saves the return address and
> the frame of the probed function in the rethook node, and it replaces
> the return address with arch_rethook_trampoline.
> 
> Move the second step into a new function, arch_rethook_set_return(), on
> the five architectures that have rethook, and let it store the
> trampoline address with WRITE_ONCE().  rethook_hook() calls the two
> functions one after the other, so nothing changes yet.  The next patch
> links the node between the two calls.
> 

Hmm, can you merge [2/3] and [3/3]? To fix this issue we need both,
and this does not only split but also adding WRITE_ONCE() for ordering
the operations. Thus it is natural to reorder the __llist_add() too.

Thank you,

> Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
>  arch/loongarch/kernel/rethook.c    |  8 ++++++--
>  arch/powerpc/kernel/rethook.c      |  8 ++++++--
>  arch/riscv/kernel/probes/rethook.c |  9 +++++++--
>  arch/s390/kernel/rethook.c         |  8 ++++++--
>  arch/x86/kernel/rethook.c          | 10 ++++++++--
>  include/linux/rethook.h            |  1 +
>  kernel/trace/rethook.c             |  1 +
>  7 files changed, 35 insertions(+), 10 deletions(-)
> 
> diff --git a/arch/loongarch/kernel/rethook.c b/arch/loongarch/kernel/rethook.c
> index db1c5f5024fd..0ae0714d2f46 100644
> --- a/arch/loongarch/kernel/rethook.c
> +++ b/arch/loongarch/kernel/rethook.c
> @@ -18,11 +18,15 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
>  {
>  	rhn->frame = 0;
>  	rhn->ret_addr = regs->regs[1];
> +}
> +NOKPROBE_SYMBOL(arch_rethook_prepare);
>  
> +void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
> +{
>  	/* replace return addr with trampoline */
> -	regs->regs[1] = (unsigned long)arch_rethook_trampoline;
> +	WRITE_ONCE(regs->regs[1], (unsigned long)arch_rethook_trampoline);
>  }
> -NOKPROBE_SYMBOL(arch_rethook_prepare);
> +NOKPROBE_SYMBOL(arch_rethook_set_return);
>  
>  /* ASM function that handles the rethook must not be probed itself */
>  NOKPROBE_SYMBOL(arch_rethook_trampoline);
> diff --git a/arch/powerpc/kernel/rethook.c b/arch/powerpc/kernel/rethook.c
> index 5f5f47ae82cf..70bbdf055549 100644
> --- a/arch/powerpc/kernel/rethook.c
> +++ b/arch/powerpc/kernel/rethook.c
> @@ -32,11 +32,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
>  {
>  	rh->ret_addr = regs->link;
>  	rh->frame = regs->gpr[1];
> +}
> +NOKPROBE_SYMBOL(arch_rethook_prepare);
>  
> +void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
> +{
>  	/* Replace the return addr with trampoline addr */
> -	regs->link = (unsigned long)arch_rethook_trampoline;
> +	WRITE_ONCE(regs->link, (unsigned long)arch_rethook_trampoline);
>  }
> -NOKPROBE_SYMBOL(arch_rethook_prepare);
> +NOKPROBE_SYMBOL(arch_rethook_set_return);
>  
>  /* This is called from rethook_trampoline_handler(). */
>  void arch_rethook_fixup_return(struct pt_regs *regs, unsigned long orig_ret_address)
> diff --git a/arch/riscv/kernel/probes/rethook.c b/arch/riscv/kernel/probes/rethook.c
> index 5c27c1f50989..b69c0dbf4242 100644
> --- a/arch/riscv/kernel/probes/rethook.c
> +++ b/arch/riscv/kernel/probes/rethook.c
> @@ -19,9 +19,14 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
>  {
>  	rhn->ret_addr = regs->ra;
>  	rhn->frame = regs->s0;
> +}
> +
> +NOKPROBE_SYMBOL(arch_rethook_prepare);
>  
> +void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
> +{
>  	/* replace return addr with trampoline */
> -	regs->ra = (unsigned long)arch_rethook_trampoline;
> +	WRITE_ONCE(regs->ra, (unsigned long)arch_rethook_trampoline);
>  }
>  
> -NOKPROBE_SYMBOL(arch_rethook_prepare);
> +NOKPROBE_SYMBOL(arch_rethook_set_return);
> diff --git a/arch/s390/kernel/rethook.c b/arch/s390/kernel/rethook.c
> index af10e6bdd34e..ce651b66eb4a 100644
> --- a/arch/s390/kernel/rethook.c
> +++ b/arch/s390/kernel/rethook.c
> @@ -7,11 +7,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
>  {
>  	rh->ret_addr = regs->gprs[14];
>  	rh->frame = regs->gprs[15];
> +}
> +NOKPROBE_SYMBOL(arch_rethook_prepare);
>  
> +void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
> +{
>  	/* Replace the return addr with trampoline addr */
> -	regs->gprs[14] = (unsigned long)&arch_rethook_trampoline;
> +	WRITE_ONCE(regs->gprs[14], (unsigned long)&arch_rethook_trampoline);
>  }
> -NOKPROBE_SYMBOL(arch_rethook_prepare);
> +NOKPROBE_SYMBOL(arch_rethook_set_return);
>  
>  void arch_rethook_fixup_return(struct pt_regs *regs,
>  			       unsigned long correct_ret_addr)
> diff --git a/arch/x86/kernel/rethook.c b/arch/x86/kernel/rethook.c
> index 85e2f2d16a90..15ec718d4bea 100644
> --- a/arch/x86/kernel/rethook.c
> +++ b/arch/x86/kernel/rethook.c
> @@ -120,8 +120,14 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
>  
>  	rh->ret_addr = stack[0];
>  	rh->frame = regs->sp;
> +}
> +NOKPROBE_SYMBOL(arch_rethook_prepare);
> +
> +void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
> +{
> +	unsigned long *stack = (unsigned long *)regs->sp;
>  
>  	/* Replace the return addr with trampoline addr */
> -	stack[0] = (unsigned long) arch_rethook_trampoline;
> +	WRITE_ONCE(stack[0], (unsigned long)arch_rethook_trampoline);
>  }
> -NOKPROBE_SYMBOL(arch_rethook_prepare);
> +NOKPROBE_SYMBOL(arch_rethook_set_return);
> diff --git a/include/linux/rethook.h b/include/linux/rethook.h
> index ba60962805f6..bf2f8e38c4ae 100644
> --- a/include/linux/rethook.h
> +++ b/include/linux/rethook.h
> @@ -68,6 +68,7 @@ unsigned long rethook_find_ret_addr(struct task_struct *tsk, unsigned long frame
>  
>  /* Arch dependent code must implement arch_* and trampoline code */
>  void arch_rethook_prepare(struct rethook_node *node, struct pt_regs *regs, bool mcount);
> +void arch_rethook_set_return(struct pt_regs *regs, bool mcount);
>  void arch_rethook_trampoline(void);
>  
>  /**
> diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
> index 87a27f3aa4a6..0ccb4b7c76d7 100644
> --- a/kernel/trace/rethook.c
> +++ b/kernel/trace/rethook.c
> @@ -197,6 +197,7 @@ NOKPROBE_SYMBOL(rethook_try_get);
>  void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
>  {
>  	arch_rethook_prepare(node, regs, mcount);
> +	arch_rethook_set_return(regs, mcount);
>  	__llist_add(&node->llist, &current->rethooks);
>  }
>  NOKPROBE_SYMBOL(rethook_hook);
> -- 
> 2.39.3 (Apple Git-146)
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

