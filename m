Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BF9606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 11:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2sLBOx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgC7V5dYxz2xqt;
	Thu, 03 Dec 2026 22:28:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::435"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796297334;
	cv=none; b=jMEp8t5gu1rJI/RGoKFr2PxKlOxdNEtSdYWZ4Pz2B7BNSaDq6G6E+OGMXz0rtpWlyjBrvmPz6zBcft0E92WIUu+qtiKfAdvBioxAQ/Njp0LwbIZbeh3jg1pXWs6+TnLqSRZzC/tub4nKN29cU4PgVX8caZZMSxKx+2lR8EWx94mcqP5kEex8LKYIWrzjb4S5uUncASN/Givr8t/bAGf7ylc2l9IjLv+CH8kvR8fClp1/RYWJwyHykt79WMmL9XxcJfxQLhe+biSVeZDFx4nM8YqVStMyRbzjB/yQFV07coRTYV48m8DDYjV6xYjGL8flAHyQjvZgc3dLrhUyuA39tg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796297334; c=relaxed/relaxed;
	bh=gy0adwlkoJczzMZFHQgJQdO7yLRFt37m2lU09tLvYSw=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=ondaY2OHx+qP+R172XtbM5kCEV2NzjZKQJNZrwqqn4Xd0HdSxbBJ5b0IYZYxR0Qf8YDDrQfia8IM65DyhcVm5R3yjUyPlqaASuyiqfpVgHZ8fTYFlcBFb2YKgXyV1xwiKYmnXI/cwv67N/KGVXZ8tOID6MbjtAowyvWUdneRFQhFCoRi0XEnbiMp/WMPJ2L+8f2TfMvwj3R5Dkgxy8TVa09D4rWEIikF6lequzIeQvHXoTMM7TRXdUKhufC5ZM2fqVBpWqQZLYnqCthiL1UUU5U0AOuUe8cpbv9Bmmvbw1OWFRyLugbriKCEvfmimIsTF3j1EnIOeMVq0bzDZQjRDA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2sLBOx; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2sLBOx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com [IPv6:2a00:1450:4864:20::435])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgC7T1gBnz2xL4
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 22:28:52 +1100 (AEDT)
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-492690dd5daso11011585f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 03:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297323; x=1796902123; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gy0adwlkoJczzMZFHQgJQdO7yLRFt37m2lU09tLvYSw=;
        b=hZ2sLBOxGA9Q75U++9JQws21cNXl4uSvEKH/NgTfO0O6QS1DC4BlSz7N+PzF9JMw1+
         wh/7sy0RAQ3u4mvY5ZnylD8u6m1nt77dknMuK4UWQWIAIgJAV+CVhlnky1sFe/hTOrUz
         LmT6NW1T6kvzPeOa2UPkgsSnRld+eXaWp9M8ZEaVgIwFLiX2cnr8AT25oky/osZcxS+K
         JL+NWHggTsVr99V3q3bokdmPgqEy3CedkCoaYiU4G2gvyl9RMqZF/HITBYUn7ioiHfZ1
         V5prgPJkhhpuGGQ+SXHgfKBdpGNls279qJMN0jdmYUlA/0ZNmnqNOMsd3YKE41u1AsZC
         3zKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297323; x=1796902123;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gy0adwlkoJczzMZFHQgJQdO7yLRFt37m2lU09tLvYSw=;
        b=ld9YMuFjA989PDiXd1t3djrtEozzVgexSMzMp3rctlVy0IngM7EFgLRjABKD3J2fd7
         rl+yMs33TFdnquGDXmuzIEJBbuNKBL0DUdTQaDBj5lLk6K65ycHOWe19wyyMka/Ef8HO
         0Ll9kOl/a7N9lcJ8RM4pu6VTQ8TRiYcr9czCEh64g5dnRNgGzau61Yossla5sWxsGs//
         zt57vZL8wmvq/RyGThlx14Mpw0MkwB9kkNFn3G0LhWIIb5Kl3VH4N2XfdYu1JoKWWZs7
         t/d6E08uqU+uGxzh5wwkjnJYQciAo95EjMDixs2YBcZbhwHkc/Ltgij7YKGtI8S28wc4
         jT3w==
X-Forwarded-Encrypted: i=1; AL+hErG+mCgZKMRvs1QiZT9ZLoUfWs0PsEKmra6ZH0txi2P9SGMIjhsEi+Mnoe3NszJ4HnkYnNZ0OLgpwgZTUy0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+44M9xeb6eaqMh2HlqwDoMV1KCLpgi+PBS+cQJ+MESBoee4JNM
	a/JjouPRNT7btmHDT+sYNLGrHUoLa10PqktlZYI7buOgjTKlf0ocmEmI
X-Gm-Gg: AZFdTZeCpcjpeXaMFW6Rsk2huWMCp2Yj8X+C6WCrZGgX6RP0bg3nWkRXVm543TXLkZa
	E8bKcQzrykxG6K7ghKbLxMQyUVP+tW6rGyRBvhZRlDpzEpeffJfcrra+ds7WJ+NOid521AQsSEt
	5Dgj4hUfi5Xw77re4KZJJPdEBiNyGnWiW6UFGr3lyV9ET6VhGMxTqhXCDQSRdOfnJP3YfFrjH9O
	KbORmvx9MNc39ezuHJbRhgCOkQjJPR6c8zKcfgwSUKgzHhBLIVXYa8sICRzx3hNmc7QJhqQJvEE
	FiT8JQqrVswYsbt5FrCO6tg4mbYY11zpSzDDZt5ixF2UOc/jqVybIwwTvUjBG/Pj15ipcUNsC9m
	m/5Yd8mXmO7mj9iocI9mYvSHTu2N3EUp/h4y+xX9uG/Mt6acSyHZoHpjEIt2p1HabzR0/jcA+rh
	IgojJh6q4a3pOKS7nZkAdy0pnErA5RqkUnLBQ2sJXcpeHwgFAOYXCjFgrj1pKA1bd2IaWPgpgyH
	wAb3/fexiklm8LYju0mAgNv6dm8S0sA3ObX+phn4hJEuQ1okIKE8pC73fMVsrdHf+yGQxEcx1z1
	5aEOpXrJX7XvFwbfOhKVhFyE/tq5jJPmxE/dbMHphi8QXyE3Z4HFGosu/jNsghTslii8RMC+rnO
	v8bR0tSuSjBY=
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bb88829115mr898409695e9.35.1796297323235;
        Thu, 03 Dec 2026 03:28:43 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm74525675e9.5.2026.12.03.03.28.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:28:42 -0800 (PST)
Date: Thu, 3 Dec 2026 11:28:41 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas
 Piggin <npiggin@gmail.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson
 <andreas@gaisler.com>, Usama Arif <usama.arif@linux.dev>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261203112841.29d4d09b@pumpkin>
In-Reply-To: <30fbd121-8ada-4619-bb61-08ded9af6268@kernel.org>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
	<20261202095747.0009eb79@pumpkin>
	<2b03573f-da09-479c-a87d-6ac41737caa8@kernel.org>
	<20261202175227.68aedaa6@pumpkin>
	<30fbd121-8ada-4619-bb61-08ded9af6268@kernel.org>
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

On Thu, 3 Dec 2026 10:41:27 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 02/12/2026 =C3=A0 18:52, David Laight a =C3=A9crit=C2=A0:
> > On Wed, 2 Dec 2026 11:13:24 +0100
> > "Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:
> >  =20
> >> Le 02/12/2026 =C3=A0 10:57, David Laight a =C3=A9crit=C2=A0: =20
> >>> On Mon, 30 Nov 2026 18:58:11 +0100
> >>> "Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:
> >>>     =20
> >>>> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no
> >>>> direct hidden memory modification in the sequence. =20
> >>>
> >>> I found something horrid during testing:
> >>> The compiler (gcc) will spill the value of a memory operand to stack.
> >>> So:
> >>> long f(long *p)
> >>> {
> >>>       register long x asm("r3");
> >>>
> >>>       asm( "opcode %[x],%[p]" : [x] "=3D&r" (x) : [p] "m" (*p));
> >>>       return x;
> >>> }
> >>> compiles to:
> >>> f:
> >>>           ld 9,0(3)
> >>>           std 9,-16(1)
> >>>           ori 2,2,0
> >>>           opcode 3,-16(1)
> >>>           blr =20
> >>
> >> What 'opcode' is that ? Because powerpc is a RISC processor, there is =
no
> >> way ALU operation can operate on something else than registers. =20
> >=20
> > A memory read would do.
> > I was playing around trying to get the compiler to generate addressing
> > modes that lq doesn't support.
> > The point is that the asm block isn't given a reference to the address
> > it expects.
> > It also means that the size of the variable has to be right.
> > If it can do the same for an output then asm blocks that try to do
> > atomic operations will do them on a copy.
> >=20
> > Or consider (with -mno-altivec) this:
> > u128 f(int xx, u128 *p)
> > {
> >      register u128 x asm("r4");
> >=20
> >      asm( "lq %[x],%[p]" : [x] "=3D&r" (x) : [p] "m" (*p));
> >      return x;
> > }
> > generates:
> > f:
> >          ld 9,0(4)
> >          ld 10,8(4)
> >          std 9,-16(1)
> >          std 10,-8(1)
> >          ori 2,2,0
> >          lq 4,-16(1)
> >          mr 3,4
> >          mr 4,5
> >          blr
> >=20
> > A little contrived and the byte order is wrong but it is failing to
> > do the expected atomic read of the 128bit value. =20
>=20
> Looks like the "m" generates the copy.
> When you use "+m" it doesn't.

More likely 'it hasn't been seen to do so'.
If it can spill an input memory argument to stack I suspect the
logic is there to spill an output parameter as well.
If you try really hard I bet you can get it to do the double copy
for "+" as well.

> By the way you should use "+Q" instead of "+m" I think.

For lq/stq you definitely need to use "Q".
Both "Z" and "m" can generate 'reg + reg' which they don't support
but gas doesn't actually reject but treats the one register number
as an immediate offset - which only fails because it didn't use r16.

>=20
> With:
>=20
> u128 f(int xx, u128 *p)
> {
>      register u128 x asm("r4");
>=20
>      asm volatile("lq %[x],%[mem]" : [x] "=3D&r" (x), [mem] "+Q" (*p));
>=20
>      return x;
> }
>=20
> I get
>=20
> 0000000000005490 <f>:
>      5490:       78 23 89 7c     mr      r9,r4
>      5494:       00 00 89 e0     lq      r4,0(r9)
>      5498:       78 23 83 7c     mr      r3,r4
>      549c:       78 2b a4 7c     mr      r4,r5
>      54a0:       20 00 80 4e     blr

Indeed - I tried all sorts of combinations.
But there isn't anything there that actually stops the value being
spilled.
So constrain the register allocation further and it might still
spill the value.

This also means that code that uses a 'fake' "m" argument to indicate
that some specific memory is accessed by an asm block is fundamentally
broken because that "m" argument can refer to a copy.

If the asm is in a real function it is likely to have been checked once.
But if inlined it will depend on the call site - and 99% could be ok.

David

>=20
> Christophe


