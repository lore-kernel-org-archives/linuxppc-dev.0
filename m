Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5028D606A322
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 22:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWKplVIQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jftRm0G0fz3cGb;
	Thu, 03 Dec 2026 09:56:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796252212;
	cv=none; b=mR+DT3aFUF5gp0G0SYYdRoPo+Ds+SyndwJH9LxuxsJ0ElQqSETDumvfQ1kO9N05scuwn71XOvhBX5tu4zGpOGGUoaEwJsG5apBoEtykFaznvonG4RIazItuvY430IyupgFVIEOpeJzTGxlmuxCOOPmUuFEa+WpSc4z3dRE5bmIOmvmCGSsa51cqPB0acBbKZIptyj5DCVtf1qnnuFYHWYXTcMneFI2OckZbTjGRTyb0/RHdy5kU9zqqygwCgHYo5wD5ixMaXdXASvPRcf5zo1vVsgLGgGx+9CfMQfsg+QCM3XaIjbQqGSctoTufkdRHPuWVkwk5feKrXHRxj0yha9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796252212; c=relaxed/relaxed;
	bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=llvPTdvGL4Gp3t+J2jX8DRYHIaYTe31EYEnyHFvAKQIuyMJugsQWc2qHfJ143iSnCElthFAQA8ZWwJvhitNQArHYy1UdJFIhQuykLR10ToxcQDqmcpTyWqZlGIjj26jz61WbB6Cd+LJtcHCXVhdQEAt+5ckWLLLaw1MXcQJv9sz215Iyg9QRoD05nif/rNGOkkf9J2ZOEimsNjm4E/FOCzOQLP+ljU6yhs687zV/ziF612+2Yj3iim28cXaqrzqynwgLDtPQuIOI75Q9eHM7Rys0rGc+Fid4uiqr+RZOuIcSbvBPPIOMHJeklVsbbTicdbc8ZuBC7NXrFEf4uxeiFg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWKplVIQ; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWKplVIQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com [IPv6:2a00:1450:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jftRk6QxCz3cGR
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 09:56:50 +1100 (AEDT)
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso12197689f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 14:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252205; x=1796857005; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
        b=KWKplVIQqQxbIvkuHAjHuVKC1/bF4DwK6YthmDxUCJz+haKR2jVyI2w7hLC1xh9lC1
         jiGMj7IQ6ip00n3q6Zcf1wsFH3aSTHaWssbVPV7I+4RaPe+BdXa0wSmblJ4ZeVc96OIs
         zaF9Q1nhz9JiNcLfa5TnQ3yUzM53XLvQ2VY/AceFamQo/crRseBnkJ3mAm1aOfFJNgHb
         1ddNZxWHoA5UEJtuaXOr1zNpDbRCMvrUOhsXs7IrlqPAg0CsDzFwSZfrzMGC6JXUuFNa
         VWX8bT2KVpvBFeMV2SKtL/1MLNonIJijUDdOWn6Vf4cEBkZ0tnJZg99rbSdEu/auyGXw
         lI9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252205; x=1796857005;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
        b=Gg9naPQgi8uk0tAeNVXGHAevef3LyuC/Ok17RjXwzyjd5B2HpVVGkdWHA9o5wG6+v0
         sfmjK9Vv8PP4oZRPHfT3/pJj+D7M+6/Q4EMlxBPOnkmKaVQPtpTc2ArPHuY4GMBDMniL
         hR2InfUSlLFNYANqFNcwFQBS+nAWMK3qd/n1cmaVQdO0vnpRYcOroPD8CegXY0VRaVab
         raHV/jSvqjBc82n/e85lbPPwOhSNx/bgaDJzyHlAAFmNQsz9t/56q0faCRY0/G/rp0La
         umx1Np1cbjvZ7DUpofXMSPzw3xw59zIgYaNqMk2LLsUSC6K2qmb5qQh9JHIAX8olVwb7
         Opnw==
X-Forwarded-Encrypted: i=1; AL+hErEOXx1c4EO+A82i2oOJOlY24SIPFsT94Y0/RpkJ+I7Z5NgxP4ax9MlTkvOyLWKNnz/0L80+FmV6Zf0AMQ8=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z937Ft/mEOZBvdOJn6XTjxfHnq/AJbCvUhpGJAQTYEKBlHGk0ma
	akbL/NOjamaWZjk8kfzqqV8lqOx6O0DBdly8faa3tpeewxESZH5eZtVQ
X-Gm-Gg: AZFdTZeZmxrtn5XTc6cCM/eTY0Fe6xufkH/0w7i8TUaRhknouEZiDVnO/iHoEkXsrW+
	SMEInCJg770igN1jQMCbUr5oxnMt/7MleO443xoysLAIXR7hNKf1egjLkS/62VrVudmrvu+2PQ/
	alqUyO6wUSOf2IWZrVUeiIPAWYBVTsI6wu1lnyvJgzdqQlClOmSo4KjTsEbvO8if7VJJ7VuM1Rr
	f8RuaFKOEfvheND2gZQK9jYhsjaE80OtrBJvv70aJzQEqfSvx4U8unEp7xVSSAUYmLAnbI6difQ
	ae7NKn23SQF7QECBcby+BOsHuuhbRyeZJ86z/B7HTIHuS7FLAdGdw6udMnHLyNUEuuW5nDPEP1+
	j2vLLdJlMQpvaAvBeiQzCeU5MrdHtJAI/5Vc3CEL+LdwS31tJmbBWvu+BD+klWg9Hs8g7J4nqjF
	ULvvV81AcVCQ6V0PUeN9jT+N9SLcTTvj3qNS3sg/trBunShIuuIYUcQdtntiC+VyhaInvnwCp5y
	INQVAGOF5vO6hg7QM0cTfvzGKdRpB5jRsUPAmUEXVsa/0p20g+I+TX3ZpG8QtfXFzGySVPUbzWz
	r7ls6LL5NiGr4Amd+xOyCqky4+4x4KovkKLvkHdHiH5amESJKjOSk8uljTSKqLveUUJcFfsTA3M
	zbGSBaAXsXQ==
X-Received: by 2002:a05:6000:428a:b0:4a9:dcdb:2e11 with SMTP id ffacd0b85a97d-4abb8406ea4mr84829745f8f.41.1796252205424;
        Wed, 02 Dec 2026 14:56:45 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm79902710f8f.10.2026.12.02.14.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:56:44 -0800 (PST)
Date: Wed, 2 Dec 2026 22:56:43 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261202225643.0004cfb1@pumpkin>
In-Reply-To: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org>
	<undine-1796219381766788557-2cd50063816d16a4@undined.local>
	<CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 11:12:09 -0800
Song Liu <song@kernel.org> wrote:

> Hi Masami,
>=20
> Thanks for your review!
>=20
> On Wed, Dec 2, 2026 at 6:49=E2=80=AFAM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
> [...]
> >
> > In my view, ftrace operates on the following assumption: it is always
> > safe to call a standard `static inline` helper function from within a
> > function marked `notrace` (or from within the ftrace recursion-
> > protection path in code compiled for instrumentation). =20
>=20
> Hmm.. Do we really have the protection today? For example, on x86,
> __switch_to is marked with __notrace_funcgraph. But __switch_to
> calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xtra
> is actually traceable.  Is this a problem?
>=20
> > If the `notrace` designation were removed from an inline function, that
> > function - should it be generated as standalone code rather than being
> > inlined - would become subject to tracing. This could trigger recursion
> > within ftrace or fgraph. If this occurs before the recursion-protection
> > flag is set, it could even lead to infinite recursion.
> >
> > In v3, there are still some problems here:
> >
> > - Patch 12 marks tracing_gen_ctx() and tracing_gen_ctx_flags() notrace,
> >   but arch_local_save_flags() and arch_irqs_disabled_flags() that they
> >   call remain plain static inline on arm, csky, loongarch, mips, and
> >   parisc.
> > - trace_test_and_set_recursion() reads current_thread_info() before
> >   setting current->trace_recursion, yet current_thread_info() in
> >   arch/microblaze/include/asm/thread_info.h is still plain static inlin=
e.
> > - Patch 14 marks is_kernel_text() notrace for core_kernel_text() (called
> >   by the MIPS function graph tracer), but in_gate_area_no_mm() that it
> >   calls remains plain static inline.
> >
> > More importantly, there is a structural maintainability problem.
> > It is impossible to know in advance whether a `static inline` helper
> > function will actually be inlined or generated as standalone code.
> > Unlike `noinstr` on x86, there is no compile-time check tool
> > (such as objtool) detecting - across different architectures -
> > calls from a function marked `notrace` to a function that is
> > traceable. =20
>=20
> To clarify, the motivation is not to trace functions marked with
> "inline". We observed the issue when we want to livepatch a
> function marked with "inline". If the function is actually inlined
> by the compiler, we will livepatch the callers of it, which works
> as-is. However, if the compiler decides not to inline this function,
> we need extra work for the livepatch (basically apply a bunch of
> s/inline/__always_inline/). This is not too difficult or too much
> work. However, I still don't think "inline" means "if not inlined,
> still not traceable/livepatchable".

Well, the compiler can inline some (but not all) calls to a static
function and also inline calls to a non-static function.
So unless you force everything either noinline or always_inline
you'll always get multiple copies.
Not to mention the 'constprop' alternatives it can generate when one
argument is constant.

David

>=20
> Thanks,
> Song
>=20


