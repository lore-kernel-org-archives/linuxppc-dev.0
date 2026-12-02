Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8AD606A32F
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKPRw8/+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jflm14zP4z3cMg;
	Thu, 03 Dec 2026 04:55:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796234129;
	cv=none; b=Pg/P2OJJzGZJGNhraa1okPt9FuCutWwDwE/iT39o0Lt3m1qrnL0BLPZfKDUwAJXX4Ydu8dsFHoBGoSo0/s3UwVgqORqnRXufMjcSsJAmJNuOCPOYcmtdpVD1MoPUeM5tcQ+SYATRTvHM1qSdgGsFc1YUZxpivJYhFgYhC1tHGtwTulcX1ZtHZQ0QCJT/8Doav/DyGSvfe7X50DmeqSRdUPi4lvTVMqJ6MnB0Bgv3RH631wEQBG2WO+D5Tyg+k8faMztEdCBz51c+rVlvTecTTsw8mCpIGatt3H/kt0HQpVwTvtQ1ARIcvFXOjvHH9LjLhMo0Qdcqut/lKQhXwDitxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796234129; c=relaxed/relaxed;
	bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=dgBIRPiKUHi9MP2NqBYiP5rUvuIIM9F57oOyzkYvOKoHa9fWc4LL09/VeGvwK081jeBfUrroTLMl4UULBMp/4b2iU8KounEgQ1sKpI9zhQ1xJ67NboxDsH0fdtxh+RRVDnYYmV1epP1n9bkoH1foTO2Cf1g5tqydnpfL5VfmNaq3OYKjDojXKvyGWd6w3KY/DZLE3f3rSV7f1s3JWLAzru2sGFKk0a6xGZNXV/s3yI0khltZ2yDEedPT7jT8mjj2vVZ1HoYwNl3tQxTSCiaEzCLTO7h9b1GlHdi2+YtB+yYbXV5itXqXAndtBcbd7DA/OIEv+wV8phabZiJhLxFleg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKPRw8/+; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKPRw8/+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com [IPv6:2a00:1450:4864:20::32b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfllz4VXvz3cGw
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:55:27 +1100 (AEDT)
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so107311215e9.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 09:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234124; x=1796838924; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=tKPRw8/+B+yVThJ1x48ayX9b/LwNW2BRs32CqGIoUfoZ7dGGK3Gk9F0JUVNnu6qXSd
         Hb1KdHMvF42pqyDaNoxpT69A7Yl3VyQOq7lj/CvxXVKR5McChoAdh5yH6DkZ1Cie7hqt
         Il88JS3fU3cPZRprvEcoVcRIsXgAHx6mlr8h4WwAiEiuAu1vygt6ygWYjnM6M6uySiVe
         k4+Nq0SQYwkUKtx91mKVwAa8me5+7pV3JaBVt8DdauQewwjYXwM0gl07qJNNhxuYacr+
         Fo1ZI66c7RaplRUFIcsre1yIpXrHtNiWU3sJOssngkzFoc+onZcUKtFGrLKjpoqS44p7
         bnpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234124; x=1796838924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=WmLBd54NxsEren+1YgfcT7hMhOY7VE9sriARtHoL37h74cZOZKRByypVJ4A4nWFAs9
         /Ot0J+hcul+D15Kh9Ul37Xof2bRZhCt0x8/yR5SgzrLI8fd9CpOgEk0/fO9GPaMFvS1U
         7sHDpNSwqskvPHGUt5D3upUDyUACCKGzDsS2PGqn1mLfhzS5NKTat71Ft2s0d6u0IAgp
         13g/KgWZ1LxKECOUY+FiAxdNmF11C+2Jltd1+jXxn858ZyQ0QumfOMnva9Ko56LfFCBH
         Bsm20NC742YDVex6QbD+Us+ZcP9GwWcteeI2miZkkv8/0c3bTmwAF5YK1VJ6Fd5R282d
         QXzQ==
X-Forwarded-Encrypted: i=1; AL+hErFXznqXznX56Z9Mfw1+3+p/EVow/I+y2IrEchDXU8MvO6Y+UewJ4l5SxNOsJRVgarQpqakDWNpgLKYhJD0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9lllqX90bNTm6topjmFJM7DbpcD0yjapIldP1bnb/8SKPbG35e
	9f20k9hV/TjWHGoTA1JFKB+BwPUiNIwYCjouT32ExvRGJYz+x1qHNb+6
X-Gm-Gg: AZFdTZdplTt6mEp2RrplOKRE0iCWgxaeeSEcviwIiZ69z4UJsF2nfVciC4Oi0Elr6BN
	RSug+IcDQABiiTaMCshSDpQUfUVy/meQ+Dm1zYTs2B4mrqHxtKsdECfUKAKGesi3Lw4z45k9kJJ
	0ZyehVqrIoqqfV6YEvUHRwOd4mC+WPMGRMnx8MVwAxHqvgYu+ov39506cYYqiBYmxuSM6CIpQrY
	hSqhuK3u7xhoRi0zfDdgVFNjLLVqA3dlfhtfoirc3Q332OlNmuCDU+cXd3Szne8Ga1UZPC6YWKZ
	qwC9ZXOOEGAmLhkMGQVIuXp+T8diU9dXwxZErh/BMJo4QAw+Ul/qhF2aq/n6kZpBRucvF7goLOY
	x+rjFP2RwWwEil71RFvfEE382g2ujaTF5xpV6UQVr43dfLBlqi3QowRcI87ueXh+QcIoHwkpP4d
	9buPqGxlnbNUoxDtGYCwXJ8heK2Pf7ccgIkgk03I5kKnKikZ6BReYu3DuVIMFenNcD4+O5A5rmy
	C99ENyr/pihiEmSvx1Ys1Kxs1p+JCqQfBegvXXKL+JPZwLKZmdomOw20qQNsBMAb+ino3UyqVFC
	npFkwDXlZutzAisN5xUnGEYz4V3yaSpyvFeGSUN/lgLuIO8mvny833e8MEEbyfN8XhUO+lM/BwP
	TQNHdzaUR0w==
X-Received: by 2002:a5d:5887:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ac085bb48dmr76337620f8f.45.1796234123552;
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm137461f8f.41.2026.12.02.09.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Date: Wed, 2 Dec 2026 17:55:21 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user
 accesses without an mm
Message-ID: <20261202175521.7e07b477@pumpkin>
In-Reply-To: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-12-jthoughton@google.com>
	<20261202123552.32c99eef@pumpkin>
	<CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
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
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 11:53:43 -0500
James Houghton <jthoughton@google.com> wrote:

> On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Wed,  2 Dec 2026 02:39:18 +0000
> > James Houghton <jthoughton@google.com> wrote:
> > =20
> > > With masked user access (x86-64 and powerpc), mask_user_address() and
> > > masked_user_*_access_begin() take the place of access_ok(), so the
> > > NULL current->mm check that the previous patch added to access_ok()
> > > doesn't cover these paths. =20
> >
> > Ugg...
> > This adds a conditional branch to hot code paths that are pretty much
> > carefully arranged to not contain one.
> >
> > The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> > than others).
> > (The same is true for the previous patch.)
> >
> > Adding tests to the unusual call paths is one thing, but not to the
> > normal paths which always run in the context of a system call for a
> > normal user process. =20
>=20
> Thanks David, yeah I think I'll put the checks back into the copying
> routines and leave them out of access_ok() and the masking routines.
> Christophe and Dave had similar concerns[1].
>=20
> The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
> measured it[2]. Let me know if those results concern you.

Try one of the architectures where it ends up being a real call.
IIRC x86 manages to use an undefined instruction and then do all
the work out of line in the trap handler.
The issue with a real call is that it reduces the number of registers
the compiler has for the enclosing function.

David

=20
>=20
> Thanks for the feedback!
>=20
> [1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@inte=
l.com/
> [2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBi=
D4-AcysFkw@mail.gmail.com/


