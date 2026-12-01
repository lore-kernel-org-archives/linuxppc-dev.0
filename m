Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D80606A33C
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 05:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChxZLLlu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdpnS3f0Sz3bnJ;
	Tue, 01 Dec 2026 16:08:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796101708;
	cv=none; b=leK0cq3M+qGLwE56TyB33UQj1Lsi4g85cx93yg8yclnKB4eSseZecuHcJ2LLdJmhaOYi211oHJJLIaMj2D+CVK4BsbDpTidcXOJUzVlRq4H94GhdXWvvZNUVpH5jFDXRHkN62DZYw8oxJRIirKgyCeyALVWMQMsxIIlU9Dicp4B1Z9Yin9/iR7Eo1+VlQWCk2a2nVouB+KfLxtUtpX3vaTHNXiHEbHVzB0t5LqvEZpnB4HSxPAhg0fdy41IG3SB7uhOYUUqM5omjU5Hxrha8N6QnNYQX/VSMdObc7CQwprWI23u0agiYvrISwK4NmdQGFJlovFpkuWTcaMt3XIysqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796101708; c=relaxed/relaxed;
	bh=0ynI58Ooi1TWhJIV5sL1rb2Bi294gQ+a+cOfmpaHl88=;
	h=Content-Type:MIME-Version:Message-Id:In-Reply-To:References:
	 Subject:From:To:Cc:Date; b=AT2cwSHtYZ194TzYAHTqhMuN2oq98ZxDKx1XqOWnpTN7JfRdh9Obxb+G+w+4Lc4tGLTKGdNlGykLdMIaWy4yXyncMx8P0bAZ2/oWpBw/mugz1wLS1CSrgUxLc0mZpW+AmI1bt4fITvQgSJeMX58JnxRZgiU8p57ikCh3L86GHn22MthN/EW5sKOzlZGoWxH6BFU4dZD2K2cl22pzIdi1BD8mnRFmZJHkOQj6IKSa5HHctBbEB9EC/0mFL2lDvqoTtcA74lxx+3NhUXd8Izwd56DhjAj58fF66995QgYK59iqCC9POLrTz1nPXAsgVblsPHrMf5MvHrNfwkbekjviGA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChxZLLlu; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChxZLLlu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=bot+bpf-ci@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdpnR4wPNz3bmQ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 16:08:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C309C611AA;
	Tue,  1 Dec 2026 05:08:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B4F1F00897;
	Tue,  1 Dec 2026 05:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101705;
	bh=0ynI58Ooi1TWhJIV5sL1rb2Bi294gQ+a+cOfmpaHl88=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ChxZLLluG5v1Kw+lbCNfzEE/iP/bJ1PrKfFLNjLEkV7vvke0dQTIc4g3MPMkUDeaG
	 E2hy3glK9u2QodzmMGi2d4aekFyxm/lSiqcZsO68qwoHdjN4LVVCORy65NwxryoZlu
	 sorCsDP6UBGajxRrpSEcVW8IyY2Du5P8aLy4f3yGXZ6eIsRW3bruRK/F9xep4hF9Ru
	 k4C3gY4ZFv0H35AlhC2+aFCsJM94JD/KMQcNFDBvW2p9NCO9LeRd0fhsEWGl84MZpU
	 ft9ESWBq5mlzbdd3o9IEovUtARCRTGDLtAx5AzfQ3uTdUyJ1Uy0XYkYY+D4MktSPHY
	 PhxojMz+w6Abw==
Content-Type: multipart/mixed; boundary="===============2380474698485578607=="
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
Message-Id: <3dd6b7d0de023189488bafae726a17478821c03b0c52210fcaf44fddd24e9d40@mail.kernel.org>
In-Reply-To: <20261201042201.3199928-23-song@kernel.org>
References: <20261201042201.3199928-23-song@kernel.org>
Subject: Re: [PATCH v3 22/22] compiler_types: Move notrace from inline to __always_inline
From: bot+bpf-ci@kernel.org
To: song@kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,live-patching@vger.kernel.org,linux-arch@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linuxppc-dev@lists.ozlabs.org,linux-riscv@lists.infradead.org,bpf@vger.kernel.org
Cc: rostedt@goodmis.org,mhiramat@kernel.org,mark.rutland@arm.com,peterz@infradead.org,tglx@kernel.org,frederic@kernel.org,paulmck@kernel.org,catalin.marinas@arm.com,will@kernel.org,maddy@linux.ibm.com,mpe@ellerman.id.au,npiggin@gmail.com,chleroy@kernel.org,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,ojeda@kernel.org,kernel-team@meta.com,song@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:08:22 +0000 (UTC)
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2380474698485578607==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> compiler_types: Move notrace from inline to __always_inline

TL;DR:
- notrace in compiler_attributes.h may break the powerpc boot wrapper build
  (unverified)
- dropping notrace from inline may allow ftrace recursion on microblaze,
  x86-32 and other architectures (unlikely)

> diff --git a/include/linux/compiler_attributes.h b/include/linux/compiler_attributes.h
> --- a/include/linux/compiler_attributes.h
> +++ b/include/linux/compiler_attributes.h

[ ... ]

> -#define __always_inline                 inline __attribute__((__always_inline__))
> +#define __always_inline                 inline __attribute__((__always_inline__)) notrace

Is notrace defined everywhere compiler_attributes.h is used?

notrace is defined in compiler_types.h, and its definition depends on
CC_USING_HOTPATCH / CC_USING_PATCHABLE_FUNCTION_ENTRY.  The powerpc boot
wrapper only gets compiler_attributes.h:

arch/powerpc/boot/Makefile:
    BOOTCFLAGS += -include $(srctree)/include/linux/compiler_attributes.h

and deliberately does not -include compiler_types.h (see commit
77433830ed16 ("powerpc: boot: include compiler_attributes.h")).

With CONFIG_KERNEL_XZ=y, arch/powerpc/boot/decompress.c includes
lib/decompress_unxz.c, which pulls in lib/xz/xz_dec_lzma2.c:

    static __always_inline void rc_normalize(struct rc_dec *rc)

This now preprocesses to:

    static inline __attribute__((__always_inline__)) notrace void rc_normalize(...)

Nothing under arch/powerpc/boot/, lib/xz/ or lib/decompress_unxz.c defines
notrace, so should decompress.o fail to compile?  skiroot_defconfig sets
CONFIG_KERNEL_XZ=y.  I could not compile this to confirm.

The comment at the top of compiler_attributes.h also says that attributes
which depend on a configuration option or on other attributes should be
defined elsewhere, e.g. compiler_types.h.

Would it work to leave this definition alone and add notrace to
__always_inline in compiler_types.h after notrace is defined?
Alternatively, the powerpc boot wrapper could get its own empty notrace
definition.

> diff --git a/include/linux/compiler_types.h b/include/linux/compiler_types.h
> --- a/include/linux/compiler_types.h
> +++ b/include/linux/compiler_types.h

[ ... ]

> -#define inline inline __gnu_inline __inline_maybe_unused notrace
> +#define inline inline __gnu_inline __inline_maybe_unused

Can the removal of notrace here cause recursion on microblaze?

ftrace_test_recursion_trylock() also reads preempt_count():

ftrace_test_recursion_trylock()
  trace_test_and_set_recursion()
    trace_get_context_bit()
      interrupt_context_level()
        preempt_count()

On microblaze, preempt_count() reads current_thread_info()->preempt_count,
and current_thread_info() is still a plain inline:

arch/microblaze/include/asm/thread_info.h:
    static inline struct thread_info *current_thread_info(void)

fs/pstore/ftrace.c is built with CC_FLAGS_FTRACE, and pstore_ftrace_call()
calls ftrace_test_recursion_trylock() on an ops without
FTRACE_OPS_FL_RECURSION.  If the compiler emits an out-of-line copy of
current_thread_info() in that object, the copy now has an mcount call:

mcount -> pstore_ftrace_call() -> ftrace_test_recursion_trylock()
  -> current_thread_info() -> mcount

and the recursion is unbounded because protection is not yet held.

The neighbouring microblaze irqflags helpers are already 'static inline
notrace'.  The trigger needs the compiler to keep a one-instruction helper
out of line, which is unlikely, but the series applied the same standard to
the equivalent helpers on csky, mips and sh.  Should current_thread_info()
on microblaze be marked notrace too?

Similarly, the riscv patch in this series marks the arch_local_irq_*()
helpers notrace because ct_idle_exit() and cpu_idle_poll() call
raw_local_irq_save()/raw_local_irq_restore()/raw_local_irq_enable() while
RCU is not watching.  Both are generic code in traced files
(kernel/context_tracking.c and kernel/sched/idle.c).

Several other architectures that select HAVE_FUNCTION_TRACER still define
these helpers as plain inline, so their out-of-line copies become
traceable:

arch/arm/include/asm/irqflags.h: arch_local_irq_save/enable/disable
arch/loongarch/include/asm/irqflags.h
arch/mips/include/asm/irqflags.h
arch/csky/include/asm/irqflags.h
arch/parisc/include/asm/irqflags.h
arch/xtensa/include/asm/irqflags.h

For example:

arch/loongarch/include/asm/irqflags.h:
    static inline void arch_local_irq_enable(void)

s390 noinstr entry code has a similar gap: __do_pgm_check() calls the
plain-inline set_pt_regs_flag() before irqentry_enter().

The commit message says the previous patches mark notrace "the inline
helpers that relied on inline implying notrace", but the noinstr audit
covered only arm64, powerpc and riscv.  Only x86_64 has objtool noinstr
validation.

Were arm, loongarch, mips, csky, parisc, xtensa and s390 checked, for
example with a clang build as was done for arm64 and riscv?  If not, should
their irqflags helpers get the same notrace treatment?

A subsystem pattern also flags the following as potentially concerning.  On
x86-32, HAVE_DYNAMIC_FTRACE_WITH_ARGS is only selected for X86_64, so
ftrace_get_regs() ends up calling the generic plain-inline helper:

include/linux/ftrace.h:
    static inline struct pt_regs *arch_ftrace_get_regs(struct ftrace_regs *fregs)
    {
            return &arch_ftrace_regs(fregs)->regs;
    }

The x86 kprobe_ftrace_handler() calls it before taking recursion
protection:

arch/x86/kernel/kprobes/ftrace.c:kprobe_ftrace_handler() {
    struct pt_regs *regs = ftrace_get_regs(fregs);
    ...
    bit = ftrace_test_recursion_trylock(ip, parent_ip);

arch/x86/kernel/kprobes/ftrace.o is built with ftrace flags, and
kprobe_ftrace_ops and kprobe_ipmodify_ops set only FTRACE_OPS_FL_SAVE_REGS
(and IPMODIFY), not FTRACE_OPS_FL_RECURSION.  Once inline no longer implies
notrace, an out-of-line copy of arch_ftrace_get_regs() in that object is a
traceable function called from an ftrace callback before recursion
protection.

The helper is a single address computation and is almost certainly inlined,
and recursion would also need a kprobe placed on the out-of-line copy
itself, so this seems very unlikely in practice.  Would making the generic
arch_ftrace_get_regs() __always_inline, as the arch-specific versions
already are, remove the question?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46577721107
--===============2380474698485578607==--

