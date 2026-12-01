Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95839606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLR7ni/r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf3LT2W1Xz3bmR;
	Wed, 02 Dec 2026 01:34:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796135665;
	cv=none; b=gtHsqvNSTLwD0Ylz0dTKk/Mfbs8Km9EIhzUqeCgTMRawY5OUQ6bHsvQoULRAQdMCJvXcYMLIiKGtRaT/laeVLqOxFqK2IBhzv9RMr8XCmLKQTyNlhAO05XhMX7Q5s13b7WcD6NlqGGoOIVQdr9CudeYNqd/d+wazkLwUzUT9X7H/901hAtysdkq0l5UarqJ+eQIEgMFJ0J1VtvccR0/TeYVkQRgx1+gk6wrHn5vby3Z4VvzXMTSwto/lVFD/6SMfEZNu3dOZR3nDbAKRHzW3+anhJaido/G5+RlPNzoIyU2dFj5Tfx5whux3nztBJof6U6aiQ66yf6xe2bD3gAFIVw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796135665; c=relaxed/relaxed;
	bh=OLlCtOqaNAl0Rp8544mqW3QYvYhZSggHv6GP0SizPXU=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=kn6A63Wj/WPFufK39DTY2Hob4hmPlb4ES+sXEn/uaTjyAVfT87fPFWryaGMYOJbpDq4nOOkjscuMyszTxThCOmmi3i5m9MMm3l8rMx7OkBtj0JIltUp1qKgN3bidJ6W6Fh/jyZQbwTaH1LkRdoyluCbZazWJc7mR7fX5Tv7hGL3Ny7pMxN+PLYzmBhLQdWh0cULVrikT9S5q5/3MCy/kvgO5sJZJwLK5F4OgQAgKabqz/3ZgkwUgTqnBExy3/dhinq/2xoTCr+eIzlDwWI078qgzqT+ShU1bAHDV2LFDgRrpzecpq5nmIwp6pJdMA+r6bPfIU0ExzJ4YDDxFxfHBmw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLR7ni/r; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLR7ni/r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com [IPv6:2a00:1450:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf3LR2qDcz3bhG
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 01:34:22 +1100 (AEDT)
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9150643f8f.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 06:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796135654; x=1796740454; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OLlCtOqaNAl0Rp8544mqW3QYvYhZSggHv6GP0SizPXU=;
        b=JLR7ni/rhC50WJr+ZSBgAT93WDQeGA3aUMm0cXAmw5bMFsU72C5bZ63+MMN68a5TBq
         lcw0kv25mJDbqVUIe917N1xw/DoQtofzvz1NQcOX5o3GDwtdlfU1gAIuhWvV9MTmXbqP
         M7qxv3MS3pAPOhatabDoh2o+YXLdTapplAAD0BtP23RhetNaqy5r1BQlfM/BSsMaR+/b
         32DtHjF24u2hml5M3m1B402WNldEqmAa81xwoBprcVm318MCMSX70pxFM5wqif1EsqjS
         ZIIGSmQ7qEg0w0nZ3NgYObLDsOA4mEWxgllOCZ+EaUth6rfhHOVxTlCsjAQhT8SbRLNQ
         V5sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135654; x=1796740454;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OLlCtOqaNAl0Rp8544mqW3QYvYhZSggHv6GP0SizPXU=;
        b=QucCm77Eesk1XPwwa+6XrsEgi0NZWkiUyfoXKjQjRvh//F1F1VLOob6VytxQaMwjmX
         Qh02f5mp5D1739F9ledgTOrAicGVFIyoW0X2wcZPdhVn60D7x8pHm4HRgqbOWI2VL4jn
         ckD0ihnmJPMXi9LAA77jfGXSMGja1WT9zmCIPRzz4h0pBwYSYCkjNes1O8l3iVRCSB3I
         VtiMJ9o4VatiHv9iYVMtn4AagKNabssMu0makpfcogHnYEw3HtMzkTOFp3hnNwLFdHMO
         MDR85c7lkR/fR88RrVut78NqIlAcH/EE9ira74TLontCmCr58xz/+ppuAs8UUmZ80204
         2DBw==
X-Forwarded-Encrypted: i=1; AL+hErF+h30TUn86piz7hJ4zVdOHiRIXsBqjl91O9ByWwAbVhrHsTJ6KvEAGIyS/I8aoQEIITBBFKdpf0NCGFyE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8Fa6HJ0gAaFvgv5n7TUP5fY4Bs7ngoBk147gbC51Sd+X2xWqv9
	vKgaAXSjDbiBVurrUiGn7W+z49riF8N4yubJSUl3dJzm/eU4g2YPUYG8
X-Gm-Gg: AZFdTZcBnPVfJkdsZz1h/6R0jZxhFV1Xrydeh9XFyEf4Fpi1wKvVB60DVhp0S6XFq6L
	gAtkI+5r71srXuPbkxKVb7/wLvLBwGGmsg7j2KPaA4IpLF3YsGMoP1yUVQ5YVi5gXozOo+Vs5uo
	R18f8u7e7pBY4GvDGyT9l+b9n6qQERct7NgUDnK7lh5kE3jZbPS3qUqWu8QN2vWIiTZWDNIqHrt
	J1TnX923BcCx/qgO1PurgyKw0J+Fx0ADDpYs3ltWlRskK+onmfDDfnqwlNmI4yfjMHaV9jUAB6+
	W1p3SivY+W9VGMWSJbBlde9f6ZOEoVsMsWkyIn0Mt97NEjwbvC67m9MRLkXa85972QlTStK3jn8
	gVUtok8VqjmkVBXJUoML4AeKnSgtBkluNKbQoGNPi1WTDyxe/gp56o7LIyQrgwcAAub9iFv090M
	bvf6Rr0+vngOT6ecjlIlAix02uh6f6Gd+P86Gf6Lc80QLOhE+9pNxbiWKyGnCiaH90jNIJyE8G5
	0weEruIGN92dWV216p5hnUO/LpybTfg8q1qepc9OlauQKCZ5W4IIpyLQs9pLlrZR+Lo6lsijaBV
	baZwQyEgi45y+7EDp0ePT/UcrfNfEHXbbyKUTAW5R/cBIOr8xole2bDfwA5TN4C79TOwc5OuCCG
	TSW7Ne3gX7w==
X-Received: by 2002:a05:600c:3e1a:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bb8881921cmr731408625e9.25.1796135653734;
        Tue, 01 Dec 2026 06:34:13 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm164232855e9.1.2026.12.01.06.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:34:13 -0800 (PST)
Date: Tue, 1 Dec 2026 14:34:11 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 linuxppc-dev@lists.ozlabs.org, Jeevitha Palanisamy
 <jeevitha@linux.ibm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde
 <sshegde@linux.ibm.com>, Nathan Chancellor <nathan@kernel.org>, Nick
 Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
 Justin Stitt <justinstitt@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson <andreas@gaisler.com>,
 Usama Arif <usama.arif@linux.dev>, Kevin Brodsky <kevin.brodsky@arm.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261201143411.18a66710@pumpkin>
In-Reply-To: <aw6-J9gtWTeRN-JS@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
	<aw6-J9gtWTeRN-JS@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 18:22:33 +0530
"Nysal Jan K.A." <nysal@linux.ibm.com> wrote:

> On Mon, Nov 30, 2026 at 06:58:11PM +0100, Christophe Leroy (CS GROUP) wro=
te:
> >=20
> >=20
> > Le 25/11/2026 =C3=A0 18:40, Nysal Jan K.A. a =C3=A9crit=C2=A0: =20
> > > +	exit_mb							\
> > > +"2:     mr      %[t],%[r]\n"					\
> > > +"       mr      %[r],%L[r]\n"					\
> > > +"       mr      %L[r],%[t]\n"					\
> > > +	: [r] "=3D&r" (r.full),					\
> > > +	  [t] "=3D&r" (tmp.full), "+m" (*p)			\
> > > +	: [ptr] "r" (p),					\
> > > +	  [ol] "r" (o.low), [oh] "r" (o.high),			\
> > > +	  [n] "r" (new)						\
> > > +	: "cc", "memory");					\ =20
> >=20
> > Why a memory clobber ? Is it to get a barrier ? Otherwise I see no dire=
ct
> > hidden memory modification in the sequence.
> >  =20
>=20
> Yes, to act like a compiler barrier. I see a similar clobber for other
> cmpxchg implementations in this header file, so took the conservative pat=
h.

I think you need to use "=3DZ" for the memory operand (allows reg+reg but n=
ot
reg+constant).
All the register swaps shouldn't be needed.
(I suspect the compiler is only passing the low 64bits? and you are
picking up the high bits from r+1 because that is how they get passed
on a function call.)=20
AFAICT lq and stq put the high bits into the even register and the low bits
into the odd register (thus matching %L[xx]).
But you may need to ensure both halves of a 128bit value are explicitly
passed in (probably except for the __mode(PTI) ones).

Since with:
	register long r4 asm("r4"), r5 asm("r5");
and
	[r4] "=3D&r" (r4), "=3D&r" (r5)
you can use %L[r4] to reference r5; the asm instructions can be the
same with and without PTI.
You just need to tweak the variable definitions and constraints (you
need the extra one for the odd register containing the low data.

I'm also not sure it is worth the two scratch registers to avoid
a conditional branch.
You expect the compares to succeed, if not you are already on a slow
path and a mispredect won't do any extra harm.
The asm code might then be (I was going to try testing compiling it...):
1:	lqarx	%[rslt],%[mem]
	cmp	%L[rslt],%[old_lo]
	bne-	2f:
	cmp	%[rslt],%[old_hi]
	bne-	2f
	stqcx.	%[new],%[mem]
	bne-	1b
2:
For non-PTI would need something like:
	register u64 rslt_hi asm("r6"), rslt_lo("r7");
with the matching:
	[rslt] "=3D&r" (rslt_hi), "=3D&r" (rslt_lo)
(instead of [rslt] "=3D&r" (rslt.full))

David

>=20
> >=20
> > You get much better code if you leave the last three 'mr' to the compil=
er,
> > something like the following IIUC:
> >=20
> > diff --git a/arch/powerpc/include/asm/cmpxchg.h
> > b/arch/powerpc/include/asm/cmpxchg.h
> > index efd7261a4a53..1770d48a11b9 100644
> > --- a/arch/powerpc/include/asm/cmpxchg.h
> > +++ b/arch/powerpc/include/asm/cmpxchg.h
> > @@ -651,9 +651,7 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old, u1=
28
> > new)	\
> >  "       stqcx.  %[t],0,%[ptr]\n"				\
> >  "       bne-    1b\n"						\
> >  	exit_mb							\
> > -"2:     mr      %[t],%[r]\n"					\
> > -"       mr      %[r],%L[r]\n"					\
> > -"       mr      %L[r],%[t]\n"					\
> > +"2:\n"								\
> >  	: [r] "=3D&r" (r.full),					\
> >  	  [t] "=3D&r" (tmp.full), "+m" (*p)			\
> >  	: [ptr] "r" (p),					\
> > @@ -661,6 +659,10 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old, u=
128
> > new)	\
> >  	  [n] "r" (new)						\
> >  	: "cc", "memory");					\
> >  								\
> > +	tmp.low =3D r.low;					\
> > +	r.low =3D r.high;						\
> > +	r.high =3D tmp.low;					\
> > +								\
> >  	return r.full;						\
> >  }
> >  #else
> >=20
> >  =20
>=20
> I have something close to this in v2 that I'm working on. David suggested
> something similar as well (to use arithmetic, I assume a shift left + or
> operation to merge the low and high 64-bits). I'll test both and see what
> works better. The swap in C does indeed produce better code when I did a =
quick
> check on godbolt. I'll do something similar for the fallback path as well.
>=20
> --Nysal


