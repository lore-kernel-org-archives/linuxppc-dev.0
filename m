Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C89606A33F
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hL56+Lt4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfk9T3rcrz3bV6;
	Thu, 03 Dec 2026 03:43:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::62e" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796229837;
	cv=pass; b=VdEFPhhXG7IUHOctxPLk0GOAKqxUa3y015aC90ioyHwg3VBgD/EBomxdfvbPnQZPR3lYwuJGuG5QQjsGGHAEwA3O8cFXVLa5iNfp8+IA532arYVd5BMIj7R5Svo3W/DZ6cIZobfIyk/VXUSb82uUF9lypXC6jh24x3IeUzB5KS6Js8Jo8ipJBqKgqA8+VYoW3TLTJn68NxPS+7g4uplmA2GudEilClxZtxSxx1IPXONI5S1HBltNQnR/GKhypLYIhrTo/mjk0CFSkcSs2AFw+VvT+v0tXUHkFrNpfnBMPDilJjJkKPIwyBkklygAVTNa6qo7JEGCws4jP60/KnjslQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796229837; c=relaxed/relaxed;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=hc4k5U2enDRx5HY3UCkiWnvJB/f8OBQDh0lIQOJVq/Sv9P5AwxQ6qsbYshgrSI/1CxV6QrqlPv64FBQ3WqN8EsZ8ZIFpgbLayLOky3VBw+j46wu5nrd5FgvqTPUbHd0kVjXfA//IPXsrCEtCoRKmVu+EdlSSgXvhDCPJhUsG62pvb6cD1bwUIq8gA55HYTHucYpuAIYFYJ3ol0QN3VIIhKCU75ykvgk6fhQVhrQ2l5smRIP91EHeFojzflVkJ9Zy1B3fp9ibqbYQMcTfs5+qDtw7/Z3ihjIImKfMAFzP9SFWeHqoZDbxJFMotgm62ryOYa4vMMWYjuc+F+wWTTPkwA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hL56+Lt4; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hL56+Lt4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com [IPv6:2a00:1450:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfk9S51c3z3bSy
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 03:43:56 +1100 (AEDT)
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2266011966b.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 08:43:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=OPMPUV91vu+CY+JIwWGjL4h2cyPttqYqCikMQz4YQtg99iGd+wTXxSK6PRLBvFec4s
         Sj0+mNzZpV4vbjr140lqSgxpZIAgVqarVxQyIEpbDztHxMnM/FtTa6HYdf41DVWC+8tA
         2Qk/AR8rTxET6RDxQT1EmBXXHD0QBQB6lIESpsnn4uCGPf1bWvApcpL46Mrc0McvPadh
         UnJyV+Jo5dfRjkC410b/MbkOIaGb882YOv/bBJraNAUnlwW7xrzGKA7v3EKKf9rfzDAe
         +OUljrFaznmIbtKoXml+uyzex8xCqZFjVenEh/VKUrINWqe/cV1NGzI8h6Fc63w48az7
         FeKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=OEE3CkevxdOwPpXyvsNY3Rsg+evpixleEhj+YyoJLeM=;
        b=s9ENBXjzVQ+DjhVMfGI6QA8mfkpxVRBGYMKSHiUOX5Jb9Ni2vDB5BgkH2xGc/fhycF
         fU1EYVsrGQxVcGh5HfuAvcmHJpMEoBh/2eOSqD0C9nQ8UMIeaftbmfXfV7p1iSzG+QvN
         cnKDQ6PrM8v5ZiKki1l7TMyNgaqz2Q8xjayp88Sc5FKXGyfA0rHzAti676sWWwQDE6Wt
         arb5aljaTyJ5wK1D4PyIxZiw6CtEDqcAroGsjQCxDUo37xrbbppl4j2jaVcTSKzINcNQ
         d2IxtgOyttdySyc8if9bKmDlI+tiQUrrG/d1/BlPg+bTWe8UXWrsTb+ivMu2dmmIPGH+
         lUyw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=hL56+Lt4WSrA/rD0pRgcXJq5AsLU/5NKVtg56MCfQdARDoI6b3CgZett2Wgsmcyue8
         hxpMfcKncb3VW5JDdWAT4F3DCgz/wuMNe9S7I6/aLqo/Pa74Ixj8ZU3Jghccj574ceuz
         KCMdiQ0vx9Uf0zblNYLdjQlEI+UX32J/NGvFUvT0TdKoYa7XTp/NTGIdJTWkTvyRHLBM
         nzTE9XdlZNZaDMIB6zLzkFWgmAcV1jp3+L4YDDJg/NIHy+aZDHOWmJq89EO5x1vw9a+9
         qaovD00NeTe8FpNXgCXWeR+s20uRjat1lO2vKCDR1TL7vI6reomoqkX4fZMwU7QzniXd
         4WeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=dzGfWZ8oDXrPZgw/QKb8kvB+JelFh93ahJfAeojUBIe9QBjl8kZuif1EKp8/syvKXk
         EXluLzR1vJeQZDZK4nQgANWTj0wcZD+E4szCfwBeDLIwdZmf2VFtgWSgusDsU9sCnDLs
         7u/Q7LawPNs5hLIL8jJ4QIxw3eOJxqKxNq/pM/5ecGOZJCTicc2tXR9Qb1mdgWwYfk2k
         +zHDiCRMWeDtk2F0vO9DGm6DsjhwqBO6Nl76/xUNSJngjFaWG1bzRd6uZRyRxCQpkO34
         QSbHj2DRCCXeoiWLa7w+bHG6NnnUsIFjFpdhbsuBhbugQy+wV+DmYqQkcQZ9OPNyJKHd
         QvBw==
X-Forwarded-Encrypted: i=1; AL+hErHE4L0Nbr/R97I7YZPGCVhaQe6hTSsfxt0HcAQ5GVuZVOXHMkgIieYo01OeS57j+ZVWxGcZNev3uEeSGq8=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+y00V7qebfJh1JjoNw+pHjhg5esl4p53uiZWrEBHTUuCGhIcDf
	+5wWvAGWnPXqzX1hIsXixlp5x7hdKl1kBhSTnZB+UULp25Oarcb1JelFE8f3/oYg3NzZ1dd1BmJ
	EUhv0am05w+npjw7UOBdQMR8bhl7xyYMuQd6L/rXE
X-Gm-Gg: AZFdTZe5K7xjreXWPgLm9/JyH4jKwUDUyQwQZDb/oWKzzsToSO2Bj+Yirr5yQG+is3Z
	Xry3ToM1fShe/gLsue82raApSrgcRPiH7hcBWXYD3elAPuq+mABkNaxq/j7mGvWEDpTI/6ID0vR
	C9VHAdFzIYzsKlJcWO3pwDm2Z2Zit/9NL1HQMqSW4o2c4kpKcM8z9IM035OQzuXrx7W6dbU3/0X
	ZQFyzRgEtJLr9iOOZ0tNyY6mGdhvS/pV6R0a7qBBy4MH1ZPvUjsosL2CRLIk/uz0CRmhg+DsuM0
	jNqvQRtK4cPSXm2rohkAnQk22rhn8/6znAPbvE6ynhQIVjx+9Ey18UauMH5+sWdG5cM5IBIH9Rx
	DqDPtyJ+w7wcgLWxCjKVnbOCVOzjtITeJfxxWPesEwq0/Nedisquc8Y3xkQ9orT04XRIQN3OZHp
	dEyUxqo13bkojiDXoCd76xgcp2m/1KyBJU96ktZIf40aTwWM88N9x8Iv25yJMwiMp0pTa6NIX0V
	ze/1QHf
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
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
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/

