Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B53606A322
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYG5uKmB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jflhf3pKwz3c05;
	Thu, 03 Dec 2026 04:52:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::334"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796233954;
	cv=none; b=DoXvG8ZELTCbsPbX2q60GPPbKaHQYnXbhve2VDL/vaBs0Ki4BMWDqf3c6OMH4sQMpCuNMbcKoq3IlqlTQxMR+a68Qj2/YkXv2SvDiG1N5yJgkXMapxBLRE5H8wezA3eGbiV3jVk/p112KW4+VEfVSWXlr99f/3BbZxyMVlpuQ5UwOyugVMP2A5r8YjiFwpwUyoiCiMkSbn6pTeJWoeBSi1600flABBmYvA/Xq/QtEM5nwgkHYk7Tr9aLP7l97u1F+JszoydcTOLF7BpimCN5h90OzulXW0bjx4S+8CONh8VuMkFyuzLMBacP0MKvd4jSjhZtApqsVmcxjYnDG+YjoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796233954; c=relaxed/relaxed;
	bh=ooN7LWd2/Oot+GtAZAuSg6pIqoHZxWRvkEziR3/kiEU=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=f6LFv8il8R0EI8sdcCltGY9aFucS27gSthXAgB6sSa4Sj7NBuLDyVYU4mOX8KTvJBoy774eTIk6h/CQNutqKZJScv0BRQ64shGCowDydmoWCOzzajper1f0jmgNyxOyV4hCK0/41XOEuNJXY59uyibnOkVmqP/cARNhMIq5n21gqnIFklt15bxsIqg6e8afSCc80YJm5uPPuCspVrqX4DUkTvXNFYYpsRNfsO8JaPBugjeLqkIw20Z0y+CsKZum31Qdr9s8d9dNRvoMeNv2Mg2n9xqQ2Lx/O4SOpFPBWlr2x95yrRzd6ccLa/Oq6b/W3lM83QvEQEWofBXoCbhZURA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYG5uKmB; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYG5uKmB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com [IPv6:2a00:1450:4864:20::334])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jflhd2LyPz3bxM
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:52:32 +1100 (AEDT)
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so1068455e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 09:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233949; x=1796838749; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ooN7LWd2/Oot+GtAZAuSg6pIqoHZxWRvkEziR3/kiEU=;
        b=dYG5uKmBG9li2t+5aupGzKhqAX3dsbEGD04XW/mGSU+j0RvXQ3Xcgz6CQcO02zdcYs
         yYdT662I4NkxjhPZjtv1ilHz/ynvvURhaVhCSSqS5/OBgRc+a4lim8KsuSQDpiPRCMbC
         Qtv1m6PDUIDTL0raLbRflWFMyDDC8CETfUMe7PA9kmk6fpxJM59oTNXNJPDVi/S+uDl6
         M8epyzDdTNbdmbhpzzU07R/u7AHCypWpVa+epSQqGPyeEbKdjBn7etmIraCli+7sgS7a
         oCP86NvORiVmneQInG8k5llsoL13GMm0/YlMZD7R+RG6opcH5WEE3G0bbd+AntblYNJj
         aocg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233949; x=1796838749;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ooN7LWd2/Oot+GtAZAuSg6pIqoHZxWRvkEziR3/kiEU=;
        b=gL5O4SZ/tMNkgnMZuAtg7YAaJdlQc9DqBXdK49XWi/ZQl785I1J3NJPHFKU2xZMAOH
         58PbOfQ4f/uZ5drw4VWYWl5mTyPraFokpw4xKDCl3A2xqxo+dxMfrxBqOOinjACUlqEJ
         YgMvdqntqrsoqi/4yRKCfPfSZMHGzZEHfSHlgKh4XJVBUf09nCYMRHPQfISNZnwNb27l
         HWaUFWixa50Vmh4BCJq86iHq2Qu1g/wETWYYmOBM5LQMjqSvqGVcUiuklbkd7CuuXtMl
         hDDYI0IkZD0Bln/SIho/AcLqoI17PJId71XkuSKFhsvHZqwFp9SoDsfqxMzCODTdxUQj
         5ysw==
X-Forwarded-Encrypted: i=1; AL+hErGqyf7OFLy5l7hGcLXhNMx2DacEfPjesIKop9CNwwG+s+AgPvFXbYolJQPIIO1trXGkxtmL/0AG1lkJs4s=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9rqJBBJdUo0fL3djUt09DxEL0wdEIi7He+eyLcNxioJCSs4v0M
	DnAbSXjlIOn6B15HUgKvLPPhCiPyivAaOg3CV70e8hTll7U7JxwmdCEF
X-Gm-Gg: AZFdTZeAJH59IuTkIrTlAp8fsGR31ZZkn2yDUPHj1JnNW2N1q5y9/SZV2Rxq5YhkuXC
	VIgpX+PLOaG+gnhJsCGfTotXCC++WE6LBA6roYiVfxCNWA5gG68vfQwFwjkaIcgN/KYV133gOXQ
	hyt80TB95p6jx6rVv7NcCDL+/UiQqxL3rtjTQ7M0Lr008g3EKbPkCAuJPauHcWPC9emaTtC0WeD
	IKnrWnLBqC7hMNXldYk1aCEAV+UQjNiVNzNwe4OUHuA5dZwqbO0eFLjvOwHcQIx2mbRg9YxD4ry
	RIsziF7l7zr8V0PqKJ53eOOfuo5wds/tilBDQrWpMTrPmz9caSgD81UG3V3LtCLvADkq43djt6N
	I2NGuriqDfFaZpUAVVl62+imG1zjXs23Nzr+aQqItL0zRv4ZT3n/zOQm+H4FEjzsnF4ZQysT81j
	m9aUQw0KsbJmRLrsy51H3+LeTgzOWt/6b/dURsIVOH+yVqGut6KeLAxrJ3M4yEhz9AWKCEy3mPb
	nvrXiP9rQgycHo15e/w7fkWm6dSQ/Ac8TGR5a4AbU+Uz5t46laPGjV0/Bsn0a0UYTaoAk666wt6
	L/eGyCbpc4lT1mHUzfwRBOFO9g0+6X/7vtKqh6Fy0oJEZiZJIVvSWLtb20KW39RC
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr34441425e9.14.1796233949361;
        Wed, 02 Dec 2026 09:52:29 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm3196845e9.12.2026.12.02.09.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:52:29 -0800 (PST)
Date: Wed, 2 Dec 2026 17:52:27 +0000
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
Message-ID: <20261202175227.68aedaa6@pumpkin>
In-Reply-To: <2b03573f-da09-479c-a87d-6ac41737caa8@kernel.org>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
	<20261202095747.0009eb79@pumpkin>
	<2b03573f-da09-479c-a87d-6ac41737caa8@kernel.org>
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

On Wed, 2 Dec 2026 11:13:24 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 02/12/2026 =C3=A0 10:57, David Laight a =C3=A9crit=C2=A0:
> > On Mon, 30 Nov 2026 18:58:11 +0100
> > "Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:
> >  =20
> >> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no
> >> direct hidden memory modification in the sequence. =20
> >=20
> > I found something horrid during testing:
> > The compiler (gcc) will spill the value of a memory operand to stack.
> > So:
> > long f(long *p)
> > {
> >      register long x asm("r3");
> >=20
> >      asm( "opcode %[x],%[p]" : [x] "=3D&r" (x) : [p] "m" (*p));
> >      return x;
> > }
> > compiles to:
> > f:
> >          ld 9,0(3)
> >          std 9,-16(1)
> >          ori 2,2,0
> >          opcode 3,-16(1)
> >          blr =20
>=20
> What 'opcode' is that ? Because powerpc is a RISC processor, there is no=
=20
> way ALU operation can operate on something else than registers.

A memory read would do.
I was playing around trying to get the compiler to generate addressing
modes that lq doesn't support.
The point is that the asm block isn't given a reference to the address
it expects.
It also means that the size of the variable has to be right.
If it can do the same for an output then asm blocks that try to do
atomic operations will do them on a copy.

Or consider (with -mno-altivec) this:
u128 f(int xx, u128 *p)
{
    register u128 x asm("r4");

    asm( "lq %[x],%[p]" : [x] "=3D&r" (x) : [p] "m" (*p));
    return x;
}
generates:
f:
        ld 9,0(4)
        ld 10,8(4)
        std 9,-16(1)
        std 10,-8(1)
        ori 2,2,0
        lq 4,-16(1)
        mr 3,4
        mr 4,5
        blr

A little contrived and the byte order is wrong but it is failing to
do the expected atomic read of the 128bit value.

David

>=20
> With xor as opcode I get:
>=20
>    11              		.previous
>    12              		.type	f, @function
>    13              	.L.f:
>    14              	.LFB0:
>    15 ???? 00000010 		.cfi_startproc
>    15      00000000
>    15      017A5200
>    15      04784101
>    15      1B0C0100
>    16 ???? E9230000 		ld 9,0(3)
>    17 ???? F921FFF0 		std 9,-16(1)
>    18 ???? 60420000 		ori 2,2,0
>    19              	#APP
>    20              	 # 5 "toto.c" 1
>    21 ???? 7E030278 		xor 3,-16(1)
> ****  Error: operand out of range (-16 is not between 0 and 31)
> ****  Error: syntax error; found `(', expected `,'
>    22              	 # 0 "" 2
>    23              	#NO_APP
>    24 ???? 4E800020 		blr
>=20
>=20
> > That really isn't what was intended.
> > (I suspect it can also to the same for an output.)
> > The only way I can see to avoid that is to explicitly pass the address
> > in a register and use a memory clobber.
> >=20
> > I wonder how much asm assumes a "m" operand references the
> > 'obvious' memory area.
> >=20
> > I'm not sure what the 'ori 2,2,0' is for.
> > I also tried casting the pointer to a struct with a 'char x[]'
> > member - that generated an ICE when it tried to copy it.
> > Using volatile makes no difference.
> >=20
> > David
> >=20
> >  =20
>=20
> Christophe


