Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB42606A329
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GAyM1+V2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfkPZ3Qmnz3bh4;
	Thu, 03 Dec 2026 03:54:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::62d" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796230466;
	cv=pass; b=iAFtaxGsi/yctr0XupNDYTaPP80qMbt7uawHeov0NWZfFTpJDArX9G1WPbSoysFxcL5PwWvrxSXHyHwTbSaLLV5POSKOw2QMogIZAbyA20xaTOYkDilt4u+feGmjqBu9Bge69hd1foiImsxM0h2gjJ6F4hwZksOjBEMPOasuBbKOgYGOKTEDbjo0XB6CSx4zWmRRIPvNLmlYXlgs4wDBajQM+iOi7w7dbwJ1D72vdm31uFjO2iAk7gy2cAM6wk5fpCO53A0mqZdIumj33rrELsVvejL8yJVHPzDxbbzxdkyzBflD5PxnYLDMqCRajWiiD8sn9PTZngnbOhNcIuBUhg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796230466; c=relaxed/relaxed;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=JHwH5VTWq9BdAQ+E8V/iyJFI/HxkADVK4eoVpNWSshpVOS1MezHuNrohbCUMQgRwx3TDVL4DJF2LOBbLQeavHexp4NwLnMSH1I5wdAjIylZTZB3KzJpf9rEycUuQA1AGGBVhV/pc8WRnats8faPQ+ByWstocoeOku24QMGbGP62kAdy8KRoe5k2LIqe/Kgvq96c31gxrmX+qtE00YJoO2BRIfl7cCpbr+B5KShyYfr1DQru+OKc3aJS8AnOqvVcGJQnGVVt+WCdppIF5mDC4TuB+VBYujUS0NdilPVRvIFD5rm10q7a75ALHsj+jGCzqLOe40HAARWKc04XnOqwlMA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GAyM1+V2; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GAyM1+V2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com [IPv6:2a00:1450:4864:20::62d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfkPY1vfxz3bfP
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 03:54:24 +1100 (AEDT)
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so2125359666b.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 08:54:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=NhRbe6qqlGdI3GZwWctp1D/bXiWistP++/jsvg2Dxsy3v/JhDNM4OsO1XQKJEWJe4X
         khmLU5FMmr43Obu8KhYYuc12UbKQoUubnzs0WcvPttdiJtVl5zUaqPsTKISlrj8bMRtl
         SFTWb/mqmIB9cuQBhsaimPoOVu22r7JoabMU+XnZSv6bPv97bcQaNwnHEqo+wUEbN0zO
         hyPp4j9U3hzGkgLJfBfHCOd32t0LmjzI1IP6dPwyKeB9jQBYximZIE7hUOjG535qYsN7
         4Zr/MBKbnBrLhKheTrkyHLNKLx9bWFkPI/UV3yeiNHZcW0d6coso+wFgjwZdAlMxUxix
         lwmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=YUXj9bS+rP4bRBSW7XtAveNRNhxhkZPDONAudRdKh6o=;
        b=kXaAZ1I+cOFYF6iGTzqm+lGBSo+cTV91i6SELZPRPl2rJjpvTtNUcvhpaOxNcV6LYe
         Vjz+ksouQShzgFZ9a4g+S1NO4RCzZambzNwVAZWqK9bzhz7isD88eX5zGHSi5R7b2EEE
         zO/ppK3/sBykc9i0lvrU7ImKlkGKz+Ewtyf0kiqnqdkHwVCdrinEgqyjDMVswj33fBb9
         vWG3+3+OFQ6CezE35CbGH+8JOmkuTDHY67/CH3T34P1p2+xcliCCk19Eb6bCgrSGXpJ9
         WQCYRmuBdlka4gZim5wgy1cz86arUYvaRPeB/uGmjcb5OU6XWm83o+EWRBc0AjA8nqaF
         ktxw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=GAyM1+V2+Fsa+IZrNvP3ydE5sD1LiWYKt3wtWRFey/qF7285NE/87UF10lrdBXOW9R
         Y0dtcRkmBLC1JWaR/9dvM7pOmIpiUADZuuhPPtFIPFcAGEZsPx92XhjBYPzkuxr5aF6p
         T7MPJIQtshNyd2tLwOuca89Z1Ba/YbED65/0LrZimzT6vhWAtnAKObY6xcIj1IytIK/p
         emE47c+mWnVDyj7jFJ5RvlPagWJiZ+RihmLDONQK/3px+R07s/S/46KyVHGypc5X6yBB
         3RlCiNJVMLvS7YxlNKERuNw5Q3lcK6vckilaOTz1CqIBUf1ovJF5k5YevrBD4SwyzCVg
         1/xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=afSrUozyVxeqnss7dUKBkzGlbeMqGRwTdaAdKkMmDPZIPb26jYlKot2DRwjm0pMmw6
         RnQ4n4Oopfs+PosfuLZhMObTrjGHeHph5PPmZdvdA36ZkAUW7AknHXghjxjLt9x1EPJB
         qTmXBtXEHrg1xzNCQsB7agCf4cUztaFaZSneBKzmRilvt2WAjpADewee0XD1pN+Vm0ZI
         c1TF8OZ83SmelPIgg/T3S58wWipxtXvEmj+vappkVA9KnrMd4xPC26oslxnql71sWlXD
         JYxEuu4Hlx9vzfsRt9O0qLfiBFc18lecxyphIDTGsy6ZRbanUfMb3xxqMXO7CUhq0KI+
         bG3A==
X-Forwarded-Encrypted: i=1; AL+hErEPvy1bfsAoIhmHWUYa68eKZ+YEQuc7eldEGQqbJn2IzKDuCijRvJIyD2AK5nO33OQbi2oN9jrEueroLqI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9DW5Ps07lLVLlvPJVh5FTBoX5AzjtanAUocsc2Y8EWktwEUYQb
	cMA/upQrw8c6TKLaylqnlBRTP3SlusgrpWd6IuhuRyfd4qTItSi453tWgAwe829wwLVbj+d4UXL
	5kiAQegdGJCHu16OMIMLMs5o0ui9CBEeUEYqCokuZ
X-Gm-Gg: AZFdTZc7PAbjhisRvkMjSAQQ/pWnh2JFLTNWnin1HHiWvwB3AmkC9aIP8twtO+Unwtz
	pX1DLLoyxZNqVxmgP1KkgZBu5htkcnXFjtI9CZaPH4twYGYX6/gARJNPH/Hlq54QjhlOeY1E912
	irJpkj/xxX2/x6JljjPEVCup8tS01BK0e5SmoXGbJwtkD6VhTZFhFY/feN9PuDD0Vm9fdO6zGRO
	XvWu6GBs8VGq2hTQneKxmcikugupWsj+isugq3s5nBIrL/AloYO6wIdv3nlbgybX/QtF+KGiLbY
	LYjgGmYBedwJ/06t1IB37ydeYnsDC+Ji3xvnMkSb2WTqyGKYVWQj9f6eNrbd5eZZ5dh34kd/oFv
	svHAHrz/NOIvi+3RfrDAwoU3VC1v/3nx6wFmzZR1at/rhhci0k7bwaHAzTTloieHTFGFxekpWwS
	6Ga1b2IM9r0MfpxFOeuV0RPXXHB7fiAsmAiJtYuLEN4VApZ18aD/wEr8+R1B5IMcUxxCjy8Jjaw
	zVBimXF
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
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
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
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

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/

