Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BEA606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 05:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2tk3GSF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdpnG3wfKz3bnJ;
	Tue, 01 Dec 2026 16:08:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796101698;
	cv=none; b=hn8hFiQ7WqMBKkyLtTGABe+C5md8V+3/BHeI7gknPabriHP5qNgI0tEF6o9CFwxZyn9LcpDPROSOe3OFQbpy7iX66LHZ9NI1yh0FN+0d/cU5rFYTaFxUXZmvI9gxRSWfrIkKG2vt0rAixx1Z1P6wMdot4+bEApL7KoID2Aw3LrIYrikc5E6ChEPel6e4QGbDl196YJiZiO3b5M66D8t2/AW5BT8xFxTyRb/ANK3P8YMWIqayOQjt/Y2ggThe26Gm4fyAIGfrFKfVo2bcrj2qnLA+kmfFG17j2dSXex6nfkE+Ypp/I8ibV5CExQLdqblKB9+o5jfoQy/Ax0DWEz67HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796101698; c=relaxed/relaxed;
	bh=fe/PCCGRv1HmD0PFjrAZXTDg3TWdqAD3CqFVeF3gD9w=;
	h=Content-Type:MIME-Version:Message-Id:In-Reply-To:References:
	 Subject:From:To:Cc:Date; b=gL8U/BGryK6V2tNzTFdBqMcZALxkcx80WZVl8PCHt5qC+s+mzVUUXjEm2xDLoYN1FNAl2SfR6MdW6LzXkRFbiXp0a3a3DZ2hF7vt7TqxMlS6PATlW5o1MEfGZSAKPENEL3K+7tt15L3sDq/Y1TP+Ey3QRHRRyoZAdWlrbux3PHywILwDBW/i4PiKNqpWyl++oZaSzj9RBMVkDSKhsl7m3SJMQeT0H8evY7DQiTfFxL/BwBpSBaGS7Ln8IkrNXKgBDwO8bZZyvgwi19dJ9ZrsbzdTxAc3Fk+nq0E5TrI9Fskx6eQApH71k1RzxRrJkFaW0cDNxrJp8tWv751UEu0/bg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2tk3GSF; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2tk3GSF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdpnF4sNfz3bmQ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 16:08:17 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8B931613FD;
	Tue,  1 Dec 2026 05:08:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7B41F000C1;
	Tue,  1 Dec 2026 05:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101695;
	bh=fe/PCCGRv1HmD0PFjrAZXTDg3TWdqAD3CqFVeF3gD9w=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=h2tk3GSFmPBwe31po8j5FqLVG9u8jb+UGJG9eHlS77BmR0iW2IIs3rg35WJLIn8Nl
	 ROTH7I48kKsHlMYY6iCtYyQmm9hdmFjniLf02Gj0M86QTITCB22GE5zZCLpQbi3BTw
	 3Ic2PUBNXcDoSb+RsG9a8vSket8XIlv0r6EUg5gpkgukEBtKrh9JNMvzJ5/hZ3wbNt
	 wHA1bu3J8XpMDm7x5r9jyBCli+9HkA9dwnP+HEvizkhDcUET1IpQZyFBumspu2dNku
	 XU9O7X9FiBVJR7NRCnhdgA8bvo3h+dG2JTwJht31/8eK1afKGMV7cyEN6taG68ODcz
	 kD6RTOPGx9RZw==
Content-Type: multipart/mixed; boundary="===============6543000562624551542=="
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
Message-Id: <df58688b80602d9a0bec24b41712d781c3673607217bb750fe9f13adbc94f756@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-11-song@kernel.org>
References: <20261201042201.3199928-11-song@kernel.org>
Subject: Re: [PATCH v3 10/22] powerpc, csky, mips, sh: Mark the accessors behind current notrace
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:08:11 +0000 (UTC)
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6543000562624551542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> powerpc, csky, mips, sh: Mark the accessors behind current notrace

TL;DR: Microblaze's current_thread_info() is not marked notrace; once inline
stops implying notrace, ftrace may possibly recurse without bound before the
recursion bit is set. Should it get the same annotation?

> diff --git a/arch/csky/include/asm/thread_info.h b/arch/csky/include/asm/thread_info.h
> --- a/arch/csky/include/asm/thread_info.h
> +++ b/arch/csky/include/asm/thread_info.h
> @@ -42,7 +42,7 @@ struct thread_info {
>  #define thread_saved_lr(tsk) \
>  	((unsigned long)(((struct switch_stack *)(tsk->thread.sp))->r15))
>  
> -static inline struct thread_info *current_thread_info(void)
> +static inline notrace struct thread_info *current_thread_info(void)
>  {
>  	unsigned long sp;
>  

[ ... ]

Microblaze also selects HAVE_FUNCTION_TRACER and does not select
THREAD_INFO_IN_TASK, and its current_thread_info() is still a plain inline:

arch/microblaze/include/asm/thread_info.h:
    static inline struct thread_info *current_thread_info(void)
    {
        register unsigned long sp asm("r1");

        return (struct thread_info *)(sp & ~(THREAD_SIZE-1));
    }

On microblaze, current is the r31 register variable, so this helper is not
behind current.  It is behind preempt_count() though, because microblaze
uses the generic include/asm-generic/preempt.h:

    static __always_inline int preempt_count(void)
    {
        return READ_ONCE(current_thread_info()->preempt_count);
    }

The recursion protection reaches it before the recursion bit is set:

function_trace_call()
  ftrace_test_recursion_trylock()
    trace_test_and_set_recursion()
      trace_get_context_bit()
        interrupt_context_level()
          preempt_count()
            current_thread_info()

preempt_disable_notrace() at the end of trace_test_and_set_recursion() also
reaches it through preempt_count_ptr().

Right now the helper is still notrace because inline implies notrace.  Once
a833438864c3 ("compiler_types: Move notrace from inline to __always_inline")
removes that, can an out-of-line copy of microblaze's current_thread_info()
get an mcount call, so that tracing it re-enters the callback before the
recursion bit is set and recurses without bound?

This is the same condition the patch handles on csky, mips and sh, where
current_thread_info() is behind both current and the generic
preempt_count().  The arm64 patch 4a65f9d5e118 says the generic preempt count
helpers are __always_inline, but they depend on the arch's
current_thread_info().

No commit in this series touches arch/microblaze.  m68k, nios2 and arc keep
a plain inline current_thread_info() but do not select HAVE_FUNCTION_TRACER.

Should arch/microblaze/include/asm/thread_info.h get the same notrace
annotation, here or in the preempt count patch?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46577721107
--===============6543000562624551542==--

