Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A81606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 04:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SK/WBn38
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgf6V3WyNz2xns;
	Fri, 04 Dec 2026 15:44:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796359474;
	cv=none; b=OUKg8r7X5JNANMvQkYUPl5NbZnF/FapITj9DwnlU/M+ZBKjOrjgSdebm26qfvgfon+U6lOOnkXW7l4jV8V2BwMSfQEcKFUSYDhU9Z+dxfuzE3KL5/1Qlz475wA0meVVv+AAKcwFm33HuCi+9ojzyjGQNzPTZdfNWBYA9BPptFny2kaSf1bVcphrMqOwJJ0HEXzK1uPC6/q2E9dZSoiAT8o8I/mFCG/NGTIPGivyu3G/4M99dUVgOog4++Zxxkbax0rBefzw0HX4kgrhuwFGiFg9UhGelRsDnyOwG7TXtYvZ52h5Qd1quw68ktboz9tzpxwzMFmbPjSEPxZ8awXeMxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796359474; c=relaxed/relaxed;
	bh=5PRs/i2tuPWnrnMo0DYTg62LfLn1rKNH28GRhrP+5Ck=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=CdoyZAqVa1lg5GpvJvMfjfheregSPy/sIh6qgRBmmmMsTJ8oPyRkVnmiuBigYrM7ZfaZPfKH2LwagELZUctqNXs9LzaZkylyF5Y5eun6eqf993mwwoJmDJUbj1K3GPphFmQKPV4iXWYoU+Svuw631iZyTtSliL7vCudx5MoDN/Q45041FCsud73gTteuW65/QsgF3j0Anx9vLxV4a6wxPD3R9TipFI9naMnwJ0fTZPgm+X01KKHYZ1t4ko7RMrNYU1ToN4IAczR6agJVA41VBP53gpck9BQvlJKg6cgQb1im0HOUr6N3u6l6KzyPIqyPuIpaEqo/jQeEF3BjZeWYDg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SK/WBn38; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SK/WBn38;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgf6T4x1Sz2xjM
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 15:44:33 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4015A609D1
	for <linuxppc-dev@lists.ozlabs.org>; Fri,  4 Dec 2026 04:44:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED31D1F00933
	for <linuxppc-dev@lists.ozlabs.org>; Fri,  4 Dec 2026 04:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796359470;
	bh=5PRs/i2tuPWnrnMo0DYTg62LfLn1rKNH28GRhrP+5Ck=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SK/WBn38dqB7gOr46EKn7y1HJRBWilffH/lT7NZ6YGP4nwe7icJAX3aGFLKe7uD/M
	 BLEKztI+UrIRojKEIGjVDHAj+HkSOyAaJ3sorHF3mZOujwbeEV1TnBNaIs/CuD0a/j
	 64AcKp63wN7BdgRYuGtMbnj/09wWCrV+7GBWCbVT5lsKQPHlIl+6JCWywalsMtzHle
	 SSSKcmdkyYhIzoOsEgnfqH3HBzRGZr6mYaMUfjPgqeWRBT8e4dqG8lhXm3eJ1w1JG/
	 F4jqCvfgSYrpTmupN/l4Zq5L/AOpt64c1cf1Z+RW0yca2G3XVC2Ot2OD5Zvd2E8HRu
	 2qFI4oOzDGMvw==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94961ed97bcso50899685a.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:44:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHGPah3OmyxHyJ7lwHYg+HlbLjb+v9g4pE3TDk4ZG7cEbxRCBF5RnxXjZlDcDMphM6EBYqb6qPxabdLGOU=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z89EKqUB8JG3h1GGm5MIEekztzRtMkyEtHJ3mTG3kMZz1nv87PQ
	whHm//0Qxca0Qk+PwQJ9waVrrgPzUlyqxCKlfIjZB/Uyw1GGvqlJL4PhJ2Vf2MHA/7Cmn2kCVjv
	0BoGvGNHFT0/apjv0MK89iLKzuRHDfGY=
X-Received: by 2002:a05:620a:468f:b0:949:6d95:f63a with SMTP id
 af79cd13be357-94a82f179e3mr137129485a.78.1796359469233; Thu, 03 Dec 2026
 20:44:29 -0800 (PST)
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
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local>
In-Reply-To: <undine-1796351292985256604-4bff1b4983af2813@undined.local>
From: Song Liu <song@kernel.org>
Date: Thu, 3 Dec 2026 20:44:17 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
X-Gm-Features: Aa3M54qzHdML2ey9EJpKWSmcRDb7YjeeKZ4J0JhPJ36NEj4bYZhLLWKkE5YU6NM
Message-ID: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Masami,

On Thu, Dec 3, 2026 at 6:28=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
[...]
> >
> > Does this make sense?
>
> Yes, I understand the livepatch issue you are describing: when a function
> is marked `inline` without `__always_inline` and the compiler generates
> an instance, the implicit `notrace` on `inline` prevents ftrace (and
> thus ftrace-based livepatching) from patching that copy, so you have to
> convert it to `__always_inline` or drop `inline` for such cases.
>
> My concern is that modifying inline macros globally could lead to the
> exclusion of inline function calls, including those within the internal
> execution paths of ftrace and call-graph tracing, from tracing (via
> `notrace`), thus there is a risk of the loss of protection against
> recursive calls.
>
> -----
> For example, `tracing_gen_ctx()` / `tracing_gen_ctx_flags()` (called in
> `function_test_events_call()` before `preempt_disable_notrace()` and the
> recursion counter check) call `arch_local_save_flags()` and
> `arch_irqs_disabled_flags()`, `trace_test_and_set_recursion()` reads
> `current` via `current_thread_info()` before setting
> `current->trace_recursion`, and `is_kernel_text()` (called by
> `core_kernel_text()` in MIPS `prepare_ftrace_return()` before
> `function_graph_enter()`) calls `in_gate_area_no_mm()`. Across
> architectures without an objtool-like static check for `notrace`, any
> remaining or future plain `static inline` helper on those paths can
> break silently.
> -----
>
> Also, regarding your earlier question about `__switch_to()`:
>
> > Hmm.. Do we really have the protection today? For example, on x86,
> > __switch_to is marked with __notrace_funcgraph. But __switch_to
> > calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xt=
ra
> > is actually traceable.  Is this a problem?
>
> That is actually fine, because __notrace_funcgraph on __switch_to()
> is specifically for function_graph's current->ret_stack tracking across
> the current task switch, not general ftrace recursion.
>
> In __switch_to(), raw_cpu_write(current_task, next_p) updates `current`:
> if __switch_to() itself were graph-traced, entry would push the return
> address onto prev_p->ret_stack while return would pop from
> next_p->ret_stack. On the other hand, switch_to_extra() is called after
> current_task has already switched to next_p, so `current` remains
> next_p across both entry and exit of __switch_to_xtra().
> This consistency is important for function graph tracer.

Thanks for the explanation! I can understand the concern here.

> On the other hand, if notrace is removed from inline macro without static
> verification, an un-inlined "inline" helper called from notrace or
> ftrace pre-recursion paths has no such safeguard. That is why I believe
> we need compile-time validation (similar to noinstr checks) before
> changing inline globally.

However, it appears that we are using "inline" as "notrace", which
seems wrong. IIUC, recursion avoidance is the requirement for the
tracing subsystem, but "inline means notrace" applies to the whole
kernel.

Shall we review all the "inline" uses in the tracing subsystem, and
add "notrace" to functions that cannot be traced. Then, we can
remove notrace from "inline". Would this work? AFAICT, we may
or may not need a static analysis tool for this.

Thanks,
Song

