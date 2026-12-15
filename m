Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEF7606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 00:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF/iakXs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpJQg2zCsz30Vf;
	Tue, 15 Dec 2026 11:51:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797295899;
	cv=none; b=BjbZNI5xB6TX+IJCLONuCkhmCvhAxudnDB3J1FF02XgDh0CRQuU/S5K1LlZllXfYmdTzKc4lJSqAy4kF9b6bSkfIU4Dr66cYCdykSuTpThOQTK+y7nvA+JrU2mClaVG+u+1qdVYt5+FWK6M+08aCnAhSYUULV/9V+PmxpcmOjKZYy5cEe4aap2+MK7IhsUA0n4qYhDBlJc3zDgqONfNoR1m/AAeSdfyNivGeWTjV2KekKusgove7iNTr7kScidFSkT0zWwuXAOks0QyRgypQRATaemOLgpwspZNN/qna14PDKG6VnNoJ+g/ZSiaGPgp8+CS5Wwv/dXa9ViocsH6mBw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797295899; c=relaxed/relaxed;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Ht3jnJLi2EwXm2w76c/W1D8DqAnopl5TtCXgOxe4jPCI7GbUWVWHk50u2ar+0RfgXcGjzCTlc/xrmnsAU8ZppjM9kvNi388xpJ9S4yD3rkFYD+JHk8WR28C+Y0tMvozq5zkOyk2cU26PezVzPlp1d5DE3YHMs80SpICR1n6weleRrTLO5Eu2qyCijlIEPuUT4rvxsXqKEgi7dCsXZpnFlW2Nyb2l89rhOgeZoOlhZ7dRxqYATJzSWwYxTSfQoMmT+ooENG+fcE6FLPptvXONyq2QKQFxYjSNJ3huraFzacgc6cY1U81eQml6OFvOEfo55/mFbmvkUBSNVBILDxEStw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF/iakXs; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF/iakXs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpJQf45MYz30Vb
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 11:51:38 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C3ED745693
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89F601F01573
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295896;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JF/iakXsNqK5ON0UIl8lUXq7AoAkKE9g7CDs8DudGWZzKctTIUqKsgcrBx2ZU2lt+
	 RFRRuOWP0MdfZ++QaGrv+jO/X6Te4ijBZ9xOFCeq79D4kJdbtR6so7NdNmdR2ZSU/l
	 Sy6VpAMKbur3AdGete219XTkQHdUEjMbnTwurhgZ7THobUPT4IOrLujwBEM7j6+hcL
	 /RDe6rSpaV9QyJU3hMs4C0ew9MrTre3m49G/tjDG+ESC36ggcPVD+HQzmevcThDmMq
	 B/Wt0RjQNbm0slJT0nFjOBleTu2M8zW1wNj1BWBIJ/Duupriz8+D0G+w4rUMXEI3Hc
	 DNSgQoNF9LZIg==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c95320a9fso24458585a.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 16:51:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFDtILaWrf6tx7XsYQXganVkJk0LxT+4IIKFljM3oEU+9oCQYVfJZhUd7LVYIrMldQtESbeI0cE3fUK4T4=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9C1scygrMIBWrZ4TISqCkxgbgSGT4bPyQcOeDU95e2XMPQ8Ah0
	l58ExqGpAW99XnZLOB/eKgxBnE6br4lDHLeJdx+ohoUa/C1d40591GImX/XvlLhvmKXYW5G9XEX
	xt0E1VLhcAxdCtIENtfFjPRUB5zi7yJA=
X-Received: by 2002:a05:620a:f04:b0:94a:73ca:671f with SMTP id
 af79cd13be357-94cae950cb8mr106202485a.38.1797295895525; Mon, 14 Dec 2026
 16:51:35 -0800 (PST)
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
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
 <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com> <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <20261214152708.56270e66@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:51:24 -0800
X-Gmail-Original-Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
X-Gm-Features: Aa3M54rXRvxKqTK49oF27tMHIieTKEgGc6g5_1XsZSw7plf6g0nL-IpKR9xcWAQ
Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steven,

On Mon, Dec 14, 2026 at 12:27=E2=80=AFPM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 14 Dec 2026 10:48:15 -0800
> Song Liu <song@kernel.org> wrote:
>
> > On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrot=
e:
> > >
> > > Hi Masami,
> > >
> > > Could you please review this version?
> > >
> > > Hi Steven,
> > >
> > > How should we proceed from here? We are already at 7.4-rc6. Shall
> > > we add this to linux-next soon?
> >
> > Hi Steven and Masami,
> >
> > Could you please share your thoughts on the plan for this work? If we
> > decide to delay the set, maybe we should land some of these
> > s/inline/__always_inline/ changes soon?
>
> I would rather have each of the subsystem maintainers pull in their own
> changes. I could take the ftrace ones now too.
>
> If they do not and they have no objection, I could get this ready for aft=
er
> the merge window and make a release shortly after -rc1 or -rc2 comes out.
> Then we can give the maintainers the rest of the release cycle to complai=
n
> about it.

Some patches (17, 19, etc.) in this set apply s/inline/__always_inline/ for=
 the
tracing subsystem. Shall we apply them to 7.5?

Thanks,
Song

