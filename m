Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A969606A334
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 15:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf2pWH9k
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgwjB45Zzz2y2f;
	Sat, 05 Dec 2026 02:42:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796398926;
	cv=none; b=EjHR3cuk1CuAbsdNYAegd5HMbRj+IT0PWwm25qPVcso255OgVgOy4yMdt+bT5b6GzRtAmnOiUyZgEIkRvP8LUACWpEgiZ0TTzNRSFpXU6PCOKGA3aJFJADbFMt0vp/KaPi2i4KqHHjiBdDkKJ/9DoUHwn9oX605+BluGydsVeEs6PxX5H0MizqpeuDat8jr7efAT/nxPBS7syIntGNvkm7hXxGp06hD1uHJyCpLvTn/hIPmpxaMNJVDfpKL/ku1+mPGfbkZ2HiTDMBwkbV1iBdZL/2DIU54aOhdJPWjuMG5JpgZT8y9WgqlJpHuf+PU06d0VeGslgpMxDqup4Y4u9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796398926; c=relaxed/relaxed;
	bh=Ju4RNZqBtpACv8P+jAiHJx+xECSlns6LMVoqOff0Ikc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=QfmPC9XX1XPfRN2f91nJk6SS2UU6TfyBOmmv2AZIJVEbCpS97vICnktrX8TuzaWDditETQezM7el5h4fyWZkjy3gM+dK6jz8Ek1EkC/6iYRSGNUfPrc/Uzghbmitjt6s4dDaKISTqpFKYWLe9uWmCEDTTc6jCqt+mvRCOm0IPBCBpqWUH7aTGo1Z3jLW69gO9GAtoKY0hWizw1ov38kgssXxE+gTU23UPe3YYQTSoIKHzEpRJdh1wiONu67EoQSW16U9Sk5Rz/HMgTYibNvg8sXSiD97+7ITJulQQbtpHrfW+btqWYt6vPYQFuAaO/flQFgWPqPrlaCtPE+nl4Ipug==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf2pWH9k; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf2pWH9k;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=mhiramat@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgwj9498Cz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 02:42:05 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A8D9140A13;
	Fri,  4 Dec 2026 15:42:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427951F00897;
	Fri,  4 Dec 2026 15:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398922;
	bh=Ju4RNZqBtpACv8P+jAiHJx+xECSlns6LMVoqOff0Ikc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jf2pWH9kNaoW0rVGOFBwu/oJwDiAsjusp/p45IUUQtIW8JmyUKP+KEoSkOcOQw0vZ
	 QH3jzU4DEA1A8rnxRmSFikhrOxXfXCbTGiN1CkqYc8RHw9S1TFfyahPCuWAU+4tZPz
	 dRWeFhQpeoPO3yTYjg7Z+3rFtLHiJHYy/gLNceW9MYJaxH/1QufhJH/lBrsALBJyv1
	 P73mKGKbVGjOWuTiODbyn8K5F0EipbBlL91H07nqmuMZkGRAg6JpPeNC5h+3TGBhVx
	 t0fy4BrMgHdW9nNlZf+JIGVuiZihyorMUZjLbN23qAg6eGlDP7a/qjA3nyGzLRhAtM
	 5M7wrI+m0XmLg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Song Liu <song@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Sat, 05 Dec 2026 00:41:54 +0900
Message-ID: <undine-1796398914565982910-3410a3bada702b0f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local> <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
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

On Thu, 3 Dec 2026 20:44:17 -0800, Song Liu <song@kernel.org> wrote:
> Hi Masami,
> 
> On Thu, Dec 3, 2026 at 6:28 PM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
[...]
> > On the other hand, if notrace is removed from inline macro without static
> > verification, an un-inlined "inline" helper called from notrace or
> > ftrace pre-recursion paths has no such safeguard. That is why I believe
> > we need compile-time validation (similar to noinstr checks) before
> > changing inline globally.
> 
> However, it appears that we are using "inline" as "notrace", which
> seems wrong. IIUC, recursion avoidance is the requirement for the
> tracing subsystem, but "inline means notrace" applies to the whole
> kernel.
> 
> Shall we review all the "inline" uses in the tracing subsystem, and
> add "notrace" to functions that cannot be traced. Then, we can
> remove notrace from "inline". Would this work? AFAICT, we may
> or may not need a static analysis tool for this.

Yes, I think that approach should work. In any case, I believe it would
be better to introduce a post-build tool that performs static analysis.
Steve, what do you think?

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

