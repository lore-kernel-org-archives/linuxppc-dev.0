Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B189C606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 06:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzGo0tey
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg4mW1JVkz2xL4;
	Thu, 03 Dec 2026 17:42:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796280123;
	cv=none; b=XEj8AnlR1GYG4o5FMUI9aVXuAxemoiQMEi0DszzjqWLZdhGTuk4vNx8nryzmKrWSwQD9W26XCh/mu/FjYksqnysgJ0zu9Cjb3AqpQC3dzPOVciJG5pg+QGHNmTxKCYn691HqS039jewlfQPoa0v+oxGA4kUio1wMfQNiwAhAsjRnD4Ic9NXv9hwEcrJtW5JUC2dPRCgszRD3X424aIHBI+hI801boR62m4oiU6dI+v+sLASk3iO+nSAbDuqI8uDDONCenxqbYTp3lfCcN2cQOS45QeQAsR4PDbtcIrelDaEaUTA870uTSsSIImA+dKsD0+5U6YgfBU8hKlrh4rjOgw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796280123; c=relaxed/relaxed;
	bh=Gc9K21NLGpNHpQvg8ghxEr0IMIK29YcPJ2MyIRcSlj4=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Zl3fF/aOA4EzuCe45uUbeFh/dj6YU4A5tLJxllbX9NIzRcAmx8Dp0SJw8048WjeU0nnuUXKgW9eBLANPxmIxS2+3m8ZtzeKmFLnNqtSTHr0f/XwpBB0P77pKlQtW0mMR1BFSITPRZ2E0biUimX3hMjTIhrG8raCiuTHEP1VhJb0OJzQlwQ5cwDgwkOaVTX1P+ZkFCM3lSBOf1d0+42+mB/+BTqwIGo32PAV0rDhmgW2G9mQn6bG2mHerhhuhkhTZ3zdbMjXYRhxwCmxH2KXW+JXR8B7DOXKjTDDtMPu0y6BCCb9OkN/35ES83Tqwn9s+W8uY3Il8B78XHqmuUliY5g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzGo0tey; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzGo0tey;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg4mV16Rbz2xHX
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 17:42:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 753D9456B5
	for <linuxppc-dev@lists.ozlabs.org>; Thu,  3 Dec 2026 06:41:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C2011F0089C
	for <linuxppc-dev@lists.ozlabs.org>; Thu,  3 Dec 2026 06:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280119;
	bh=Gc9K21NLGpNHpQvg8ghxEr0IMIK29YcPJ2MyIRcSlj4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AzGo0teykz4qz+AkljG7mg091pTO72xOwCqYZGW2cQohUkp5MU86DHr4jLLZnJm6f
	 tnSJsYp4s1pSQbFLysABHqqPq6wNXeT26L4uPTBoqB6ObaPyncRW1LwVf2S4NYXFYK
	 BSv/uOsF3nihZ8+j/WNpRhRiPgbXNnb7Q73zlB7jWPQ+3TPwVki8rTP79FtlLmhhUU
	 YXYJymVcT4wCHYmi2xuGyuGjIrSCT8sn7KZsZ7c2+alKkMoC34f3jujjU1wN3g9P/5
	 xw/9wt9DBVfk18c4t0BfueD13mj0CBETYvHRGNYTtsH1JSusaEWWsyBgfmJtiai1mt
	 nZI4iFkan0Bkw==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f20b304c0so1247596885a.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 22:41:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTCms3vKMyagjyLPPDKZam8485NFXRxMw56pmeJ9z9Oiibx6YuyBohsqYAeRyqwigSbHRvLpVI15fDODM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9CGz6UAXKC+cKowvbn+XDz68Sr6HiUHEeHJPTNfeigMCeJjpqj
	ILPq3ap5syszY4NJAJrYVquSL/mgD7cWGDW+6S93vI7G5wjse8MvQSK/4UqqyHn4OL78zscFI74
	OTHLEZqA36m/Ky/pagjjKrhesK45iYdk=
X-Received: by 2002:a05:620a:72c6:20b0:949:bbc8:4965 with SMTP id
 af79cd13be357-949bbc851b7mr5448041485a.60.1796280118513; Wed, 02 Dec 2026
 22:41:58 -0800 (PST)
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
 <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com> <20261202225643.0004cfb1@pumpkin>
In-Reply-To: <20261202225643.0004cfb1@pumpkin>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 22:41:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW4xRuQBwV6vJB3NJ9j16nkzzAQUhCc_YPVWF9GGgmD=VQ@mail.gmail.com>
X-Gm-Features: Aa3M54qw8-Bp7v8ylApu1SOGFbXPrqcjRkX3pylXqS_2-pWG_dmnqxr70LRv-Jo
Message-ID: <CAPhsuW4xRuQBwV6vJB3NJ9j16nkzzAQUhCc_YPVWF9GGgmD=VQ@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: David Laight <david.laight.linux@gmail.com>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, rostedt@goodmis.org, mark.rutland@arm.com, 
	peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, 
	paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Wed, Dec 2, 2026 at 3:56=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 11:12:09 -0800
> Song Liu <song@kernel.org> wrote:
[...]
> > To clarify, the motivation is not to trace functions marked with
> > "inline". We observed the issue when we want to livepatch a
> > function marked with "inline". If the function is actually inlined
> > by the compiler, we will livepatch the callers of it, which works
> > as-is. However, if the compiler decides not to inline this function,
> > we need extra work for the livepatch (basically apply a bunch of
> > s/inline/__always_inline/). This is not too difficult or too much
> > work. However, I still don't think "inline" means "if not inlined,
> > still not traceable/livepatchable".
>
> Well, the compiler can inline some (but not all) calls to a static
> function and also inline calls to a non-static function.
> So unless you force everything either noinline or always_inline
> you'll always get multiple copies.
> Not to mention the 'constprop' alternatives it can generate when one
> argument is constant.

Yes, it is possible that a function can be inlined at some call sites,
but not at other callsites. This is very confusing for tracing. But
this is not an issue for livepatch at all. The binary diff algorithm,
used by kpatch-build and klp-build, can easily figure out which
functions need patching. For example, we have func_a called by
func_b and func_c, and it is inlined in func_b, but not in func_c.
When we livepatch func_a, the algorithm knows we need to
patch both func_a and func_b.

With current code, if func_a is NOT marked as "inline", this
livepatch works fine.  However, if func_a is marked as "inline",
the not inlined version func_a is not ftraceable, and thus not
livepatch-able. This is the issue we want to address in this set.

IOW, with current code, the following livepatch works:

static int func_a() { ... } /* we livepatch func_a */
int func_b() { func_a(); } /* inlined by compiler */
int func_c() { func_a(); } /* NOT inlined by compiler */

But the following livepatch does NOT work:

static int inline func_a() { ... } /* we livepatch func_a */
int func_b() { func_a(); } /* inlined by compiler */
int func_c() { func_a(); } /* NOT inlined by compiler */

The compiler makes the same inlining decisions for both
cases, but the "inline" annotation makes out of line func_a
not livepatch-able, because "inline" includes "notrace" at
the moment.

Does this make sense?

Thanks,
Song

