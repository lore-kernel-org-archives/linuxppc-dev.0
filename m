Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A5D606A32D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 18:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjrgm4kR2z2y2T;
	Tue, 08 Dec 2026 05:47:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796669252;
	cv=none; b=b3bQsDxNcmZ43VVsvLCcSa+Cc4zfkvwUhcSn+2u52LXvfy82kI+JaEiKVRrgr5ihGjji6h2TS9N+mW3EXggymngHsR/AYmAvK6I3juoZH+NHEzEa23IGhs/5ojr/bD6+TGnC+S2DCweWEGu5ajDg9hIbrdzeMb2uAmRlEHoXyic8NtZ6EY1aTMDltRZs/71Q7DB/gC4+4eEilLjbuUuCntz7+0JwFc4w1EWE4dMm1EpTMwwxugFDUSOXqrwERHgfZ3odzSsQGFJmf5pLSaQN9u0K6nobb+9PGGXn+9PCNzapbHgBErORZ8ux+79JZQT5zYM2HWZaSG2s0SSnOoOR6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796669252; c=relaxed/relaxed;
	bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=A81tH7sbPUYGRT12xe/45RDunAVI71dyUViaO1JxSKsKcae3KoHlGtOcFFbX5Kp82I7UcPLcXZIhAlFQkadDnGlkrXH2dT9vAKu1lWROfKIP9BwkFcJwfsl3OoLvO1hlh+7d4KK0TxAfz1l0BjndurG5v6FWhXUCQSNHaFspO7e4Gj6CstjS4Ztn3dw80z/VuUWWfW9lVFvmoRqXWJXNCsLqTklBfN0+a5AuEVE+iif8Kl5BABkO5HDeTgnNjrXZyNeFxj7txiw4AaFCZL+Oc2iaz0m+G3fXP0G0ooU0a7f8G6FTjsv3JdSyBiDHBfeDoUOji+8je/MhgaNrVp62uQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjrgl5p3Qz2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 05:47:31 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D9EB9453C1
	for <linuxppc-dev@lists.ozlabs.org>; Mon,  7 Dec 2026 18:47:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBD8B1F00A15
	for <linuxppc-dev@lists.ozlabs.org>; Mon,  7 Dec 2026 18:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669249;
	bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g09wD2drTYhTqcFGvBzUuBEw91dUt2VjyKHWLY6qBJNPo7JMWa3tBntFQLrhDUKml
	 OK9PZWNkMro4JGD6JB40PW0c9gZznXUGSWafiQVIJXaTjkQIRkEkHJc9RmmeHJ/2lt
	 2wFyOKDqM9LOtV3e0a8CpqzonkY8nvWBbldXH+zM2MmOwOmFYLoJNIGth6oL1egu+6
	 rCMLHVMng+JYRVDNWzSlaEf8lq6L89oI53iO71gfqjYHgJ1A7IXXX2Oe9xgP+Sgdin
	 ibVeoK5Xj5e5+0u+mqNjQCZhYOOV1AMg5v9tBhV5Ik4MR9VYItOmnG/qPTVDNN6oTe
	 oFLrkIGFIJ8Zg==
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d556c05dso1856606d6.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 10:47:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZXkRiAY2GuTMNWA9UHy/LqT27CuSOlZHZXaPo4BwAxMAnLiI/PLNw7E2v6yYaivdj8MYVkcGA+gSmAXM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHRnDX8xRZjjSkUJ70FwwuzqAOAJ0FmvbJ4tu+x2Nnhvjibr1wa
	vvXjy1QkMh4wies3nkNG5bD68VKMQyEtyy5QOh/HyMPB+yCkv8WgCttMgdghMN33Sl8bZRxmDZ4
	IGC90jNO3nzZQMRcDcQ28tFjJGDsRHk0=
X-Received: by 2002:a05:6214:21a4:b0:921:7c22:8187 with SMTP id
 6a1803df08f44-923b47b1b40mr6443296d6.2.1796669248978; Mon, 07 Dec 2026
 10:47:28 -0800 (PST)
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
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
 <undine-1796351292985256604-4bff1b4983af2813@undined.local>
 <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com> <undine-1796398914565982910-3410a3bada702b0f@undined.local>
In-Reply-To: <undine-1796398914565982910-3410a3bada702b0f@undined.local>
From: Song Liu <song@kernel.org>
Date: Mon, 7 Dec 2026 10:47:16 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
X-Gm-Features: Aa3M54oezBwpJIIr_hWUgj-vKbff3FolV4PwI8-1ds9UTOFT_h4tW64dyEBCyHU
Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 7:42=E2=80=AFAM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> On Thu, 3 Dec 2026 20:44:17 -0800, Song Liu <song@kernel.org> wrote:
> > Hi Masami,
> >
> > On Thu, Dec 3, 2026 at 6:28=E2=80=AFPM Masami Hiramatsu (Google)
> > <mhiramat@kernel.org> wrote:
> [...]
> > > On the other hand, if notrace is removed from inline macro without st=
atic
> > > verification, an un-inlined "inline" helper called from notrace or
> > > ftrace pre-recursion paths has no such safeguard. That is why I belie=
ve
> > > we need compile-time validation (similar to noinstr checks) before
> > > changing inline globally.
> >
> > However, it appears that we are using "inline" as "notrace", which
> > seems wrong. IIUC, recursion avoidance is the requirement for the
> > tracing subsystem, but "inline means notrace" applies to the whole
> > kernel.
> >
> > Shall we review all the "inline" uses in the tracing subsystem, and
> > add "notrace" to functions that cannot be traced. Then, we can
> > remove notrace from "inline". Would this work? AFAICT, we may
> > or may not need a static analysis tool for this.
>
> Yes, I think that approach should work. In any case, I believe it would
> be better to introduce a post-build tool that performs static analysis.
> Steve, what do you think?

Thanks Masami!

To ensure we are on the same page, the next step would be:

1. Thoroughly review all instances of "inline" in the tracing subsystem.
   Add necessary "notrace" to functions that should not be traced.
2. Move notrace from "inline" to "__always_inline". This is just like the
   set does now.

Did I missing anything?

Steven,

Does this plan look good to you?

Thanks,
Song

