Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DCD606A333
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 22:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMXqIHHE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjyCd55j1z2y71;
	Tue, 08 Dec 2026 09:57:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796684221;
	cv=none; b=nG9d0IHq9yCh/NwRA2JF2oKxtnt87CES3NyisFpAnnW45Br0JjhSbItQZ+3huhPlO2AabveHOpI6pkfF3v5oGqp5ZMxEVdDlr0opA1Nz8gVB4/BBPNOQ6myadswYq6/FRmfACGfolfs7Db1y9TqTcF5oCnaj4ZXT+V+gpN8S0JfJQxPGeAapX20u+fGy/famHPzrXBPluaQ8UpA4fY4bQ1/EpY7vu8WJQEKWG2vGJw0IzeeFIC/capWvJUOJEkcJn1lPF5VyHyXQIu1VgrQpkEgKirW/WYa8UlUSbikBeDL/fjfiigRiMJF9Gi7pgLIEXcGn0RWp4XHplJ8XA2JHvw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796684221; c=relaxed/relaxed;
	bh=H9DnxuIb2FD7oEk5ToV3Bt1nsCILvKLu9WtTShx5BLs=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=S0F7Vs1rWhUikGu8YJsS73wvA0oWy4iRT96S9m/HTaQxjbQVrarToZmHNZoIna7HKi1S67SaY5z7eIJm0VRpWVLU+3eclg76CLhGuWhjZVo/9poyZZndEWhqbYEOCeVDSzXtnjWjeCVm3HyciBQtCaVJQggPQemu+drQEAlOwWoR2lU6nc2XCv1CP2SFbecu/NcOw2B7vl0c4Ao58G4/PGv0RWKZcE8ITQfBZVjUHVR6EekGoA2LJBE1D6VMvpjSCIIPzXGbNl+x2ISeNSeccUX/5SJ1VYV5GO29ZV90hOsAG2PZ0E8M4rbuwGly8NHl2YJ8Vn+PB+nDAi+qMsEr1A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMXqIHHE; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMXqIHHE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjyCc56J4z2xSF
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 09:57:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B183454F9
	for <linuxppc-dev@lists.ozlabs.org>; Mon,  7 Dec 2026 22:56:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827B51F00936
	for <linuxppc-dev@lists.ozlabs.org>; Mon,  7 Dec 2026 22:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684217;
	bh=H9DnxuIb2FD7oEk5ToV3Bt1nsCILvKLu9WtTShx5BLs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LMXqIHHEQXOE6JIicfRb001iR4pQpSrKF9yGj6ZbWSJcE5NaB7zBDiK2/5wKTBJxc
	 D+jMqv3Z4XoMXtX4GxhT+zTkWRYyIHNfKIivYT9Vsy/ZAoCX6X1vEA9eMiks+fBAyw
	 m8aGXvAkgV+5+FmxFq8n2C4e+QkeM3RUxRMjJDFXqs1y+gtU04QGguEVp2/iA3LJ6O
	 LcOD6hPtLaYEk7BofUuGKfK7df+NteNBb+UhJOT9PUjBBGpv9G+FVjqApzeLIgMzmG
	 3A2M7LYcHwXr58tGwhJj4qoORTXDc9rkZxVTiqpfp/8D4WOJUvO7mvGMywQl7IlqFH
	 FsNcXH+i31JDw==
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921d18b2fdfso29473636d6.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 14:56:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFhlYjkNlgMGBMEpme8bTMYwLykA8x9ilxNHlo/N4hffAjqixRcsh6PyzkbDecqQBZMWoNkmQ0qcGxpgLw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH+28gCkGZKqifZZb9RwNdkGOd8BbVqg0ehUc+FQhUIvmkFi2Bm
	DuFWqBkUZetBtdFA7jreqhVa9HRIPqrt/zfWJhDsH9F9ATS5UBpGL0+RqyE9kNfZAkf3c1RGE2d
	pboJgS5cb6/EAl6oZE8+wJ7GvvtwGI9U=
X-Received: by 2002:ad4:5aac:0:b0:921:d697:9f51 with SMTP id
 6a1803df08f44-921e267fd2bmr167203346d6.48.1796684216672; Mon, 07 Dec 2026
 14:56:56 -0800 (PST)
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
 <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
 <undine-1796398914565982910-3410a3bada702b0f@undined.local>
 <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com> <20261207150759.0c42485d@gandalf.local.home>
In-Reply-To: <20261207150759.0c42485d@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 7 Dec 2026 14:56:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
X-Gm-Features: Aa3M54oUNi3y-EbRvpXI653lfcq5z1PL9fs4LNShBwGBy6AUA93cHi4GfiEMbhc
Message-ID: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, linux-kernel@vger.kernel.org, 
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

Hi Steven,

On Mon, Dec 7, 2026 at 12:08=E2=80=AFPM Steven Rostedt <rostedt@goodmis.org=
> wrote:
[...]
> Note, all of kernel/trace has notrace by default, unless you enable the n=
ew
> config CONFIG_FUNCTION_SELF_TRACING, which does selective enabling of fil=
es
> in the directory and makes sure all functions that should not be traced a=
re
> marked with notrace.
>
> There are likely a few places in ftrace.h that needs no trace that
> currently has inline (like function_graph_enter()).
>
> > > Yes, I think that approach should work. In any case, I believe it wou=
ld
> > > be better to introduce a post-build tool that performs static analysi=
s.
> > > Steve, what do you think?
> >
> > Thanks Masami!
> >
> > To ensure we are on the same page, the next step would be:
> >
> > 1. Thoroughly review all instances of "inline" in the tracing subsystem=
.
> >    Add necessary "notrace" to functions that should not be traced.
>
> You shouldn't need to look at the kernel/trace directory, as that's
> something that shouldn't be bothered with it.

To confirm, we mostly need to look at ftrace.h and trace functions in
arch/*. Is this correct?

> > 2. Move notrace from "inline" to "__always_inline". This is just like t=
he
> >    set does now.
>
> Well, notrace shouldn't need to be part of __always_inline as an inlined
> function is never traced ;-)

It appears to me that __always_inline doesn't guarantee there is no
out-of-line version of the function. There are multiple reasons for this:
1. An __always_inline function can be called via a function pointer, for
   example, tcp6_gro_receive.
2. An __always_inline function defined in .c file can be called from anothe=
r
   file, for example, current_obj_cgroup.

Therefore, I think we still need notrace in __always_inline. 22/22 of v2 he=
re
actually includes this change. WDYT?

Thanks,
Song

