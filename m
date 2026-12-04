Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F55606A330
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 02:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPod/d05
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgb5Q0Tx1z2xns;
	Fri, 04 Dec 2026 13:28:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796351305;
	cv=none; b=iEeTS1jyu/Tjr3b03A2MwuhKPf1cQCOMqKeNOkvTDqGfccardv16zmmQw/2MfSQpNXH1yxD5crIdPFk09cEgNzwplpYH8TZfiN4k0HWP1Zm+K4VLiw/A9AOpcmOuG5Z/EiPTDm5gzi6StBJuaRn6TB6SEGkYHdiQLJQpjcAAeJlOeZHTCfU8Y4GUR/wO5YKIC6x8Vh0TnW8ro20r+SZ6RJf5k1clcE7UwovHw1QO8L5jETofrhsBJanvLTBTgvIg4DL5Rhk24KwyKwvp5uU4wEMjKFqKGb1oMmmtj9Gq1+ae5p1JLRWzR8xUOMSHNUTiz4kTvvBwgeSGRDZpLzkVjg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796351305; c=relaxed/relaxed;
	bh=B2iw6l0hs9vi1yTgrvseq0o7b5tN3BDNrI9eraLPyww=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Srh2vYsaIPn6i/WE5byEeq23oIu6S3UxrTbnvPBr//ndIJtXJNY1yu4CV/l1jkWRHkiDavv0IQbKyYjQ5uGeCXoqy5BySS2Qy99dVw13HG4WS3NG+PsUjKvTR7gNi2780stE7t4nc3NoK4bIOr8Fd/SbjC/y/dsBifJoRrRB2blmW9AeIY9nTg09v5a0o560HtaS+nO8H9pKYNU76w7rr0eYqPUylZSgms36HdydZrl0Du0aBym7FOFIBCaooxFLhRvDEk2yaUTIRFBdkHDRDkDxocRMgWD2KVRKvfGvG5eeiE+FutjxGKKBHQSrRTM5fLiHjLzucYlt33m7kKpREQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPod/d05; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPod/d05;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgb5N3njtz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 13:28:24 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7EBF760DB0;
	Fri,  4 Dec 2026 02:28:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D160F1F000C2;
	Fri,  4 Dec 2026 02:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351301;
	bh=B2iw6l0hs9vi1yTgrvseq0o7b5tN3BDNrI9eraLPyww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nPod/d05FCZrT7yrLhtgkINU8oMPlAOD0k4/XRLIf/6SWH6FkBD7RwNSgjdBvxkTi
	 biVOKPZKNycax4WbpdH4Lnc1Jsbiry2t2jSIIewsEhuLOjGvFfldud3l4IEdwh2Nl5
	 N6t2INrDdKCpGOXcu+LukD/tkktRc9svLlTUUtl5dReIM8UB7KA705e1j0D7GvynkJ
	 JsQGEMf2nw/7+NoWyNawdM2f4+gpRK3hmR/wRcoGQQqqtlHoyuEEQxwhMy6Vq3yyPp
	 zo/5MwNUm4C09E6Hv31Y2EyIsv3We3Mx7MbbR5QBUReGnmgJLAu9Y7FZ3DJ3eybZdg
	 Znij/7YpUEAlg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: song@kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Fri, 04 Dec 2026 11:28:12 +0900
Message-ID: <undine-1796351292985256604-4bff1b4983af2813@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Song,

On Wed, 2 Dec 2026 22:49:34 -0800, Song Liu <song@kernel.org> wrote:
> On Wed, Dec 2, 2026 at 6:33 PM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
[...]
> > As David mentioned, depends on the optimization level, normal
> > "static" functions can be inlined silently. Maybe what Song need is
> > a config option to set "-fno-inline". :(
>
> Static functions being inlined silently is not an issue for livepatch.
> The binary diff algorithm will figure out which function(s) really need
> livepatching.
>
> The issue is "inline annotation" plus "not inlined" (compiler decision)
> means not livepatch-able. The proposed fix is to make inline
> annotation does NOT automatically include "notrace".
>
> Does this make sense?

Yes, I understand the livepatch issue you are describing: when a function
is marked `inline` without `__always_inline` and the compiler generates
an instance, the implicit `notrace` on `inline` prevents ftrace (and
thus ftrace-based livepatching) from patching that copy, so you have to
convert it to `__always_inline` or drop `inline` for such cases.

My concern is that modifying inline macros globally could lead to the
exclusion of inline function calls, including those within the internal
execution paths of ftrace and call-graph tracing, from tracing (via
`notrace`), thus there is a risk of the loss of protection against
recursive calls.

-----
For example, `tracing_gen_ctx()` / `tracing_gen_ctx_flags()` (called in
`function_test_events_call()` before `preempt_disable_notrace()` and the
recursion counter check) call `arch_local_save_flags()` and
`arch_irqs_disabled_flags()`, `trace_test_and_set_recursion()` reads
`current` via `current_thread_info()` before setting
`current->trace_recursion`, and `is_kernel_text()` (called by
`core_kernel_text()` in MIPS `prepare_ftrace_return()` before
`function_graph_enter()`) calls `in_gate_area_no_mm()`. Across
architectures without an objtool-like static check for `notrace`, any
remaining or future plain `static inline` helper on those paths can
break silently.
-----

Also, regarding your earlier question about `__switch_to()`:

> Hmm.. Do we really have the protection today? For example, on x86,
> __switch_to is marked with __notrace_funcgraph. But __switch_to
> calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xtra
> is actually traceable.  Is this a problem?

That is actually fine, because __notrace_funcgraph on __switch_to()
is specifically for function_graph's current->ret_stack tracking across
the current task switch, not general ftrace recursion.

In __switch_to(), raw_cpu_write(current_task, next_p) updates `current`:
if __switch_to() itself were graph-traced, entry would push the return
address onto prev_p->ret_stack while return would pop from
next_p->ret_stack. On the other hand, switch_to_extra() is called after
current_task has already switched to next_p, so `current` remains
next_p across both entry and exit of __switch_to_xtra().
This consistency is important for function graph tracer.

On the other hand, if notrace is removed from inline macro without static
verification, an un-inlined "inline" helper called from notrace or
ftrace pre-recursion paths has no such safeguard. That is why I believe
we need compile-time validation (similar to noinstr checks) before
changing inline globally.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


