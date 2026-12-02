Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0893606A330
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLZ8Zp9m
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfmBL4JcNz3cYh;
	Thu, 03 Dec 2026 05:14:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::635" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796235290;
	cv=pass; b=ejRrhBrRD7YaP30HvBdCSlcqJTQb8CTxEWq3i2JtPYA3gVlRE7QzA3WHWounu4t7Z1RdACK10a47gc9aCFpf38zLYc3Yv1c0f4QaXuO2OJaPwXD0Z8igNPR7Ld1b26mvTbL69ztoOnwfHfdQHGyfAXAOFtWtgDh5scBoYRydMi+BxA7NFX175imIzwo7hic6KN2PcoWciwBjOPsuvFqqSFtidNGWfTlly41vWrIDSWHcBNP8fq+9IntTSYgM0W9GmtPHsXdca80VkzYrcdChDKfoqXdq/yP5ePbUFICX+CFjan7OlWdLhcyRrvQkQ5h4IFqYVGbni2zR+gzXWklzfg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796235290; c=relaxed/relaxed;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=MlvlBvUNnY+Z0x9ZnqUXXT6Bi4kw4UNjqU6nR84MqK16BArriXiJkgwkC4A/dR5OMDzyHuootsOrKDQe3AeSFvbRwU+YPOFqjSBYTD6y5RBB7x+uK4AdiM0CMtWII/NJ+iY1/XVGeQvQ9ZfPtvZl1UvpXmN+5pO/ZTVhWOojjzB99khkYlCT8Zn7qej8uTl3xDKPXfA5oFuWHpKlZN166MfUCE/J+JvDcYXEANpRLoMuRml2+aDExpF27XP9J5nDqVAnsBGhofkXd58w3j7H1ezgv4RENRMWVxJr6DsqVrOS/6lYMISey2idyi2onxuy01YQnXUwAWhoaawkjrI6xg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLZ8Zp9m; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLZ8Zp9m;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com [IPv6:2a00:1450:4864:20::635])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfmBJ6ScRz3cYf
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 05:14:48 +1100 (AEDT)
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c51c294cef6so740037866b.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 10:14:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=Wt4ykJC8IHXCJg3l/Y8LKNrRa93YD1rTXSW6OOdA8WsbVan52MS3sUr880U+Mp1yr5
         lCXQ8ZqybfuyGl3tkasO4gVKryO19PpEB+zNxe6SqFaG4X+QMdD7obCFuZBOT+Z6Ipbb
         TNLxQyPeaITFnp7H7Hqy7z+Jso6mUe48uiDSnVfWAvlF36OVmeNX4+CjAZgHGK1JStzs
         kex4pxO+M5e3rApNkOVchWtQnvZ/BcepJdXttyG/+pkOXvgH4Q2pWFDrRP17LyBgSRdk
         rtQTu7GzjkmBcgieMC1WWSPd8zeY9mGAaFCE3VLsE5PNybVNsPLrCQg8YNyPBvRhwU7A
         uwcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=lJxmW5uv+g0GFt7xRW6IO9EbP1yy7ulNlNFvk9R9K+Q=;
        b=S9ZpFaEgvoymeHtoZqIvLSxiuF8gwNs9SC8KX0TZWecwtiSocf54250Dmu21WEUOA3
         h99t/gfX/58q59PFy2eJ5ehCqpulZxSGkH0IEKA3cYLzud9aWFiEpZ4wKzMX+jLqzpB7
         LEpM8Kve4EL/sYJdXyuQaVe3tj11Zqd1+JdD6DQLU7zY9S1yTRTd25lfvUFbZRuAiv9v
         /4BdbfKr0vBuT+36K96XzpCJcyydhdr2+A5nOIqZYzrng5auIvW0ntMt0Ql6bOHSFfm0
         1xdWyTELDoP6rpVBPTYe7dTllo2LglQn56nfGvhmMnelKLVnEf+4sLJH61IOjgjyCbIm
         BkHw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=qLZ8Zp9m+rJfoZl6YFvazWfRP0gRSfAwV6eybxKY2CI85VpixNky3Vi4WocKwc9evW
         8dCQYXyos7Zh8Z5/k60sgiEkfQWw3RiVfaNoUVJKNJe35QrJlD84H3qq63IbeP5q87wv
         8VENDH1ey1Cvvih2c1gw9Vbss8Tom7LZ+8Z5+VVPNkiNJNWUJ6IQoicNQ9egKkktxSBk
         XHdUPTYTiseBpX9sNtEGmKmxvZ4GxNdC3OAGvVBkA9Aw3VN1qkMmHn1q9cOwcoDPphTz
         bJksS+uup2tQtUjk6O04ixZpOLp2s2VN2aIGO8WQgHSLr1qiyljIlA7uRreRfF2q+u3+
         tvqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=ntAPm1l0AS2NPzDdsKpDe137Kqt2PfWPyVle/IJFB84+H3bz1R0u6Hx0mW5v5R4J4t
         5mQN7XI9BYSgWsHWJFlcRt/olbAD05gp2NBU4JgO0KaeBlK4zzekfgV61cKLrC9pTeDE
         UfK8nlqsZG+yfFwNjfgOLNk3pXNc3cEKmr/qBpqeljVEjZlYpDD6T594zNSN+FC657yD
         CScFheOdJffLuygI8h+zU9AY8LMAmkqFueVFZZzfzUnpCjXKewnMMZhjUP+xXCJlDN1A
         g5Cc36D65wTRu6vtiqcyoe/V8jEaoxKbM1klHtgP0A0OoDjTNOqT7UKdsOmGdajWB9Ad
         v1Qg==
X-Forwarded-Encrypted: i=1; AL+hErFWFS2q287+ksjXI2OieQGZGwHwOMx9tP6av2MgA3u1mcZIRbJht58wf5PPMUd6nj9ngtdguH6dDPy90Sk=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/znYQmW8quskl+GmlZ1ThqVDXX7bSLDBrIZOMX0vl3b5WlvhmN
	NuSPjC8sFvbrCzfhc6piWmbzktH7iJdlYbXL6fy0zNuRwOSl87aJ5p66qofji2v9qVTZQ+dr1ZU
	NhBDhxH7JUYpqgWMOoaTQO7Bxk7VfpMULgh61leTG
X-Gm-Gg: AZFdTZes1SshEjwM5bJaUKOWx0BEwmXeQdrRDeQVemSWWCGqcKApz7oodBNZTs6Xb0o
	IsoM2UhwuxuJ637jBzsMzP1cXHUohI89EeS+3Mu/LMKH+6zE94eAOB/lOBc9EgnDA/aqwlFyuo+
	Dfn0ZAijwgmV9/YGRb5QwGvVRQmb5X9nkz4AWtW7FfXb4+4NAcFDRYgSgDh+qiwaYw2x5lJeUV7
	KHVQrMuAfDw3Iik9LXdwPDrylr81RFsCUHZIshU+4pcqE9ONAuJMefqdcDnKrkClhdhx6E+zcHG
	Ewr/oQSIgK5XYBeO7CKOs0iQRkWDXgU1bQdTLW2GOkFrkKwEL6WIdCXRIcqo2C6yFgdvODdxI7s
	WE01ovxY3QdWD/9LrpUf8ZrdLmiegduzUDS3T3KszEh0PTGCe3Y17B1Ii7qqIr63FfxCi8ONOYx
	mU7fH61k0R8gRKMKBqkEtIsxR7/COr6J/rcvz188UOEHn7cgidmR+FBkSKg5q3nxsT74gre43ZO
	Th75Mm6
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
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
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!

