Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDEA606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dxI8+dyc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfjkM5V7fz30dj;
	Thu, 03 Dec 2026 03:23:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::62d" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796228635;
	cv=pass; b=DA94lGL/Pd1J//9gBEZJUhLlkY5xn//6s+K3hroMHjuH/goZsm53D+1JwqFNgooHzkL9dJxosEAM8EKrfAtxdnyL8WopEk+q5Fnq1QuhgpVVVpHXPm8IhlkjwctVyfJiQcIx1SgXexP/6fiVhpK+AUCO74bDqzcIBlLcaAgkdsiaoW3/1JIIg2enbhEoPRfu25S6lbWNu6xOpFi7tPBXcYnstGYMeLo2Mvzahw/s7PE2c0qqQGy2vpXIlV5jNLbYsMPGFSwqIu/5Wkp0SLQxOYR7IkztWReh7aPZLejXHyHF/dUj6YgrKHMmg5TqSikcfFPVrIf+EYhkeihB+UHCkw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796228635; c=relaxed/relaxed;
	bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=dZn5kB9lATN6v1aHm1KvWfcvpvXPQQRcU+arptDHnCnvL8DeqVZ1gsG5J4hsuRq4SABArenHYVtdaQERiO+stzR3GejpjN08jYJG0sPT0goUd1FGryLUy2Sn0GUJbVZV6ljP/YjcGaWwOcZWWdZXhbtQ8ltkkAgWBpaJImjhkV7BOSpZtha/qa5xhI3ShK7/dWQFfw4T+dpep8Cgn9WNcFUXrUTL0xprcNZqlqJTDkNH97Akb4duyhf76dNXGdx+HQQ22lY20axuZvOYIQRyt+XwS+1hoEimpJmC20bQE6Tju2n+1Ck4ZS9W7TefMIp93ajWxb+8ZE1N8Twn3M8l0A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dxI8+dyc; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dxI8+dyc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com [IPv6:2a00:1450:4864:20::62d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfjkK75mXz30WT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 03:23:53 +1100 (AEDT)
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c51d016c75dso896900766b.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 08:23:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228625; cv=none;
        d=google.com; s=arc-20260327;
        b=Yef4Jgz8aybtEIks8MhlpekOw1cInD4QeD7hz8M3Vq+kGY66NP1bTPNIRGTNZmfshi
         KN1bDeF4iao1WYNqpp8CiEEv8oLwu73bnvPTmJCvitBRKhTY6jATDViJNeY5YqKKNKwp
         b4GN2CZeQkdfmNxHtRizPzJcF7+/chtMmmumjiXqDjn8ZmN4DmfiK/G2NBljMlPgP734
         QiM4EMznAoJ1gZNcAaNZabuLjweF9d6LTgusvfaOCG16bG4ZmzRIZMD3gZ7wcMi3SSb4
         J5QFN9xa6LahN3BTZOKmoJusY+pYb37Jy39CJJwfUfYjgu17YXxvdWhSlz6MoGrqqF5F
         9MjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        fh=ZiP7y2F96yNFWD7mQA+o4p3KtKHGSorQYukYMzYN52g=;
        b=H6UwSo3VAGHKvhfrmqTUNpTl5HbgfVO6GCUHsnmeOTHZ1FR7/OPQ0PQG920CN0OC+q
         GUjyAknFjmMW3IJ27HN/O1rAczgUPhU+n8iDykRbQZtUgwaUxIjn3J7T44UnlLgkjzL7
         ckIUqNj+DwkgyjBE9Pqra9mTi14qssx6qLbyCjY34+MkU9Fa4vGYNYiGQyswAWNXaypg
         qOhbyGtgOM+oUg99PVYsvwgnZ3Tg+8e3OZw/TA8eEeqB5soYNx/NFCDRSuY1H8lEXmAE
         Y0EsppACfWUzIsmfagxem09mN/yud098qFFa8rIO/Xc1dZGt0v/oi5Xs+KzYd8sl0l8G
         cUig==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796228625; x=1796833425; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=dxI8+dyc3KWKEv8/N6BL1UjRWLEQc6Qj4ydEMreZL4AJS2HshLzHPv16orxBesZmoG
         MdxPcKAMWuinlgcI1BAI74vMxsEirq55HTjX/9QCskccVOPvAqYVexWDltwU1f92URMC
         YsiYc0rnN/vWPpJ4dwfsW08AcmhhA2sAmAOZ17T5AlcaPA27Y2JspVOtPJn5tatthTHA
         jxq0+BEt/sjA3Q1FbSjlaoz+339xHtvg9Owk2O7etSBIQlb99mfX+Jz7jzfyXEeV2Bxt
         0Yc+Aup5gGDPL6u0y2EF9p2PnJ6zKPQno4FQ2u4EiLnAKYDEW6piL+Yy02/AqQRTFCGq
         PtNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228625; x=1796833425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nvtj0v7+Gzq55mWQPTinxInJ5tOMlCEXKhf1us/IlCM=;
        b=Jq5cfRFKjTc7kjjAj59Md/mJqNd2Smx1oiaFtCTsZQCTeq+daijO1mVZ05a4Z9/IMR
         h2EGiVJV7pkzL8U9JqNNP97bjOvamnETOIP0AGWb1DvexDQCV/sXbCIwwr2NnKAS5OC3
         pcm2muaCBX+JvdwEIMr+46MIuGY4rO+rHTKgCaZ6BxZZe/CwFe5Jr/V9Rn0O73pyFI3c
         jNeRaDBMKIhLgREcxBQ3O8b2nVnFOs/FrvQwZ0LYFWMby1ok/ID9Kb4tELA6UC63S6lr
         OHEI/B07GTinNrUe91n5Pg0/C4CPPm0uBKeZiuSM1v64SqgoGPc2dx7MMXRgTBcIR1Qh
         ivaQ==
X-Forwarded-Encrypted: i=1; AL+hErGYtKESjQ91KC5FJtJwV7xm1PXWqzje1BLoWAAYVbvbfyZHySaW0BXXxZIQf4DtztoVaaCyFpAUWJPPPCM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9J6zvBTcHlfiPMkFiGjIvQuFzNOOFLeRLF012gtAtNX2O3c4G+
	CRZkEc3Jb6mzp6598WKXSwmqgst34spKTy+hBKYmYNsS6KU0S/LSWNTWcRel7/f0KNVQfx/9EJx
	dAVc6G6puQ0u2YwgwetzR3Yx3kdof+ChUdRmdyCmg
X-Gm-Gg: AZFdTZe+jAT/ZHV0UrFmK5oKYYaHhoIDDabumIOKjZP/LCoonVSkLT96lQ7BxNlHpyL
	AEjkvWsTLHoxRPrZXaWUF+tGAGAidBOb54Fac+dmcyYZTkMRYPmEN1XeAudAM7WkPS79qOgIUaB
	vANDp3FGvSJcbYcKmZB/toWd8gW7t3p1iQGeeXi6tn9J4hCbugJKDYDpRCbdv8O3m7RWxCotE3p
	a2EW3yCEEsPiI255dtr95kyZS6vcfBqPyCT5RWpQ98/uBGqUZ3AmrYQ0bd+dtKEVdaBRtPDAzB6
	Gq+JDWOutA7l95zpLRwGStlntjdy7UhohI19Ewh9GfqneBbtCVCmGP2+wpu6rczOMiMa9Lj1NqV
	mxsJ+AdLvJilnbnQ/ic7xSPsUteZJlD/Pq+0GysLByNMS+rO+wVfA/uFv3lcCUMevgByFOJtrDe
	DLzWl5ggTeikGlyXfTyJ0ami1ahFJsuF/hbbOJYSLnsuv+SCEhAUuUqdjVfJ1bm5uX8RmfF2Nuw
	jNUerXx
X-Received: by 2002:a17:906:1d47:b0:c46:8063:220c with SMTP id
 a640c23a62f3a-c513a84df53mr1996816966b.11.1796228624521; Wed, 02 Dec 2026
 08:23:44 -0800 (PST)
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
 <ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org> <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
 <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
In-Reply-To: <a62ed9dd-743f-46e7-a7f5-05ba1ddc23b5@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:23:07 -0500
X-Gm-Features: Aa3M54rEzvucN-exrgwhQS48oEb8NB6TYWHteVRBx0lM_B4ZxbNrnUKuFgGcF1w
Message-ID: <CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4-AcysFkw@mail.gmail.com>
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Dave Hansen <dave.hansen@intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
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

On Wed, Dec 2, 2026 at 11:06=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 16:24, Dave Hansen a =C3=A9crit :
> > On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
> >> Also about the masked user access path, the principle of that path is =
to
> >> be branch-less, the whole purpose was the remove the test/branch from
> >> access_ok(). With your new check it is not anymore branch-less
> >
> > Branches themselves are OK. The problem branches are around access
> > checks because they potentially allow transient execution paths to skip
> > the checking.
> >
> > In this case, the new check forces a return before any accesses happen
> > or any bounds checks are done. If the new check was incorrectly
> > speculated, we'd just have transient execution doing what the
> > *architectural* path is allowed to do today.
> >
> > I _think_ that's OK, at least from a spectre v1 perspective. But it
> > could definitely use some more eyeballs on it.
>
> Thanks for the explanation.

Hi Christophe, Dave,

Thanks for taking a look! (I didn't know that the masked access
functions were intended to avoid spectre issues... interesting.)

I am happy to go back to how v1 was doing it, putting the checks in
the routines that actually do copying (and already have branches). v1
also added the check in __scoped_user_access_begin(); I won't add that
one back.

I could put the uaccess_ok() check behind a Kconfig (that perhaps
depends on CONFIG_DEBUG_VM?). What do you think?

> >
> > I do agree with you about the code size concerns.
> >
>
> Behind the code size, my worry is that for a simple get_user() with is
> more or less a simple memory read, we end up with 3 memory reads because
> we first need to read paca->__current, then paca->__current->mm

For what it's worth, I did some text size measurements. :) From the
(quite long) cover letter:

   With defconfig + KVM, patches 10-12 grow vmlinux by +11,702 B (+0.027%)
   on x86_64 and +65,428 B (+0.15%) on arm64. v1's last patch, which moved
   he warning out of line, is dropped: it would save ~25 KB of __bug_table
   on arm64 (but add ~4 KB of text, and ~3 KB overall on x86_64), at the
   cost of warning only once system-wide, and of fuzzers like syzkaller
   reporting every such bug as a warning in the same helper, instead of
   in its caller.

I did some measurements of v1[1] as well.

                        inline WARN_ON_ONCE()    out-of-line warning
    x86_64 total       +5,884 B (+0.014%)       +9,714 B (+0.023%)
    arm64  total      +40,948 B (+0.10%)       +24,609 B (+0.06%)

I was quite surprised that v2's text size increase wasn't *that* much
more than v1's. I'm probably going to go back to v1's approach given
the feedback I've received so far, so if v1's measurements are also
concerning, let me know.

> Other point, is current->mm =3D=3D NULL the only problematic situation ? =
No
> risk to have ->mm not NULL yet not the right one ? Isn't it this that
> had to be fixed by commit 2520694e6048 ("KVM: Reject user accesses to
> guest memory if current->mm !=3D kvm->mm") ?

That's right, current->mm =3D=3D NULL not the only problematic situation;
current->mm can just be wrong. I don't think there's a good way to
check that generically. In the KVM case, the current->mm =3D=3D NULL check
would have found the bug, even though it was *also* possible that
current->mm could be non-NULL and wrong.

[1] https://lore.kernel.org/all/20261026215226.3713941-11-jthoughton@google=
.com/

