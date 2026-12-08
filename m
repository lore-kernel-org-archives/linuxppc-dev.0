Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F5D606A33A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 00:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zs/72Vuu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk0mb3HGGz2y71;
	Tue, 08 Dec 2026 11:52:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796691135;
	cv=none; b=iA1QKv4JmKtnzWN0uNpjf2UlCJcyxyam9siPYv2t+2TLJVNTDZIbcQ91HHjXw0UV7KuPyUETX8Gd8IvuyRApxMvWqnPQd7+zYrbZIxxK5acnLpGoj40XW8aqeB7rTjwfAVkLX8xYn7wV5Cj8tNzB0SUxfXDuyndxb+NxnyIUGZNXlc1j37v1lSzj9qU+41CwM3rVEi6Admkn7SYKxRSI10vhrLSZ1SMxv2x4HgztpjKSch1LWSpGhhQP+l8+l5u4OaBZnO970SPV6b5/0fnGtbgOPhD/mVcHrUGIo6oNFTCSqUtx4g/fyqFOiXy3BTo7PXCzFjEful0NKXBT9o1dbA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796691135; c=relaxed/relaxed;
	bh=wwEsgke7vZiXqiVe4BLn0G02JpStVeEMMD3uX1D3XcE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Z/S9QZqo4hjj68GlJZuxvOLHuegkSV1w6jlgEdg8LCMChGrdHRa+1j4D6HJRDQzsFfqtMQSqnzK91LuyOF7MjlRXMzxMG/6HO2k565tkFAA4AFmRGH7gKsDmrjUib2wras5JyL96N4MH140TXlD8NCgwnUoNxEIQEGr+E1t6c1GjSDTp81COnwMRBMv23q1brs5aJJr94srztNVi/h0OLkYCqjaqWm6KWEQRl/23Osa+Bj4SvsxsFqT8ehRotAtLHQLb2O+9NbSRE90/q6gizd/7nfrWUrWecmKv5y9eQfdYTwu5xP4k9ZHfMGxJddLQOPwQvQfgGZk0E3ZtInfseg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zs/72Vuu; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zs/72Vuu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk0mY73Phz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 11:52:13 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC2D7600AD;
	Tue,  8 Dec 2026 00:52:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 083921F0092B;
	Tue,  8 Dec 2026 00:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691130;
	bh=wwEsgke7vZiXqiVe4BLn0G02JpStVeEMMD3uX1D3XcE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zs/72Vuu3Y9bxhFHziv/O6wzOKTInDHYXLppQa23oxUTUCOaUWIAl8WpLSDOvGJ90
	 HGOWDhrYFhpeNmDNPtwfiIuK95YVQmQciYTjR+Y5Sb3D0tlUc2F7+0nH3mqKBTniSY
	 AEhnWp0b0YIq6Y2b/baTIlZert9dGJ+TdDXX0vJ5wdOYnxJS6PTN4nciq881ORyp1H
	 wnHs3KF2YvPdhaO5G8PdJ+KMbwmTYI7yNVHimjgej/juQK56+ubf9pctEOw1fIVEIR
	 rQtHevR5cCnmNDL2eIzn0clx6gQd23sgzXr/nV3wDGMHLKpgyegBsTJWIjnjsH1W9s
	 QawTnSiTV95og==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: song@kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Tue, 08 Dec 2026 09:52:02 +0900
Message-ID: <undine-1796691122241716059-d89128f96377d57d@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local> <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com> <undine-1796398914565982910-3410a3bada702b0f@undined.local> <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com> <20261207150759.0c42485d@gandalf.local.home> <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Song,

On Mon, 7 Dec 2026 14:56:45 -0800
Song Liu <song@kernel.org> wrote:

> > You shouldn't need to look at the kernel/trace directory, as that's
> > something that shouldn't be bothered with it.
> 
> To confirm, we mostly need to look at ftrace.h and trace functions in
> arch/*. Is this correct?

Not only ftrace.h and arch/* trace functions: we also need to cover the
inline helpers in non-tracing headers that are called from notrace code
or before ftrace's recursion protection is acquired.

For example:
- tracing_gen_ctx() / tracing_gen_ctx_flags() (used before
  preempt_disable_notrace() and recursion checks) call
  arch_local_save_flags() and arch_irqs_disabled_flags() in
  arch/*/include/asm/irqflags.h.
- trace_test_and_set_recursion() uses current / current_thread_info()
  before setting current->trace_recursion.
- is_kernel_text() (called via core_kernel_text() in MIPS
  prepare_ftrace_return()) calls in_gate_area_no_mm().

> > Well, notrace shouldn't need to be part of __always_inline as an inlined
> > function is never traced ;-)
> 
> It appears to me that __always_inline doesn't guarantee there is no
> out-of-line version of the function. There are multiple reasons for this:
> 1. An __always_inline function can be called via a function pointer, for
>    example, tcp6_gro_receive.
> 2. An __always_inline function defined in .c file can be called from another
>    file, for example, current_obj_cgroup.
> 
> Therefore, I think we still need notrace in __always_inline. 22/22 of v2 here
> actually includes this change. WDYT?

Agreed. If that happens, keeping notrace on __always_inline preserves the
existing guarantee that those helpers stay untraced.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>



