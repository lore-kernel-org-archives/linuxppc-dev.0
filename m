Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE38606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 14:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cWpSAhNf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqGnS5ZgTz3chy;
	Thu, 17 Dec 2026 01:41:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797432076;
	cv=none; b=HXdsJezKPOJfEtYe5qhmhmu4dUibaVRXbDVfupgcC/jsjnOOA8/+VAAMw5kTPNk5W7/ciC0GMgOkZVRwLcNwy9+tyztIrpV0pZdjURnS0qpi/SBY7rHj9SQcTtcMGZ4GICEbQF0wSVDfeKgW4T6zgdheD/A+sUwlonlZoXGhpC0cKgqLJKyt9F3mSVeq4VBVnS6WNjMuPMUqDxsxwgxfP0IEFInrRh14j/6TmcTBY5eCwrutuGtOdOVG6FwVQGdWwLh0AhsxHP+2mv4CP7MGq3Vz/3pcki96fBg3fTI5kx9bZiNz5IdP6I+8/bDADg8lsGpYOGTn9ZEdeR1+3i6ijw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797432076; c=relaxed/relaxed;
	bh=ivzqY5IXy8sJeFxAPrxHoLrCHuqNc94W7MwbqFcOn0c=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=i3201v4RoDNydsDAyaWyz3s5VOH49jbZhzLBtaJitPJFOAi+NYtz76F0h19YPJVzoRbMnRIrzY2IbcFKUfLPDSY/Tr1hVelww06r1kUfrVhK7dMgjTU9ZSu6j83luPg34tyJTyxk6jjrTXeYOzKAzZ7UYaCLsacXI9j5YMSxooN6ZXlxMJJfQEbo31ExebMFsGyEmSTToUqbZVSZIj/5LNHjy6vfModkT+EjYyLJwhcjfW2FGoQUH0jPYrQ1nD61Ln8o13sKSL2jt2MjZ4b47PBeGqcNEuKsc7W/+9Jyg52KAi+7bZyc9UuC7TCP9+mrtEtm/KFr8gVdo0GtK92nsw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de; dkim=pass (2048-bit key; secure) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cWpSAhNf; dkim-atps=neutral; spf=pass (client-ip=212.227.15.19; helo=mout.gmx.net; envelope-from=deller@gmx.de; receiver=lists.ozlabs.org) smtp.mailfrom=gmx.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cWpSAhNf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmx.de (client-ip=212.227.15.19; helo=mout.gmx.net; envelope-from=deller@gmx.de; receiver=lists.ozlabs.org)
X-Greylist: delayed 331 seconds by postgrey-1.37 at boromir; Thu, 17 Dec 2026 01:41:13 AEDT
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqGnP0V3Kz3cfn
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 01:41:11 +1100 (AEDT)
DKIM2-Signature:  i=1; m=1; t=1797432067;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:XGqON3kkkx3qhTLVFyowlummqaHH
   +OxIfoGPG4VOUamkNGMznTfPo8zkeCA/uhLxPde1tFEfwHSSsTe5RvxOoi7fVkd0q8AlUIMKWN2
   0+Z6bjA5/reKxktuPBPi+tGZ86TNJLnuSYaV6zkELA9bwD4onlClNnhW96fVoePYly0yXPTguLb
   KuwNzGUzmJE7nbKE74O/8x2dGvqfd90p1zaj1OqUKg8k8NEfUncWwYMpqRFPyjhAPGOH5RlSoID
   jdHU1r+HJ3c1QEkSdvTOTcDOtbzshLoWc/7T92hHPZU08Y2CcxOMFJXj8E8vkXb0Gf1212vbQcu
   /g0yt+pOfLulOQ==;
Message-Instance:  m=1;
 h=sha256:
   BHUvRZgU1Ltx8zZ5AtveXd/gNTQd+nxKLMx9mhdKugc=:
   ONaB1cT6C0VYSQk5HFT3/Z+/WApr+7ITXYaA5fcrIag=,
  sha512:
   tT0ERfS0d39oNWOTv6sd1zvayvC3arpef3iBNaealGJC9iwFq93SoOyKjMMZY/UbvppucbHrZnWdXygLBUS0+g==:
   BD1U2qvjYiZuMe5BqnJ3q0VAHYU5ULdcYORTm1L8+bGlUmODDjuIIyZdaNMcxr+7fPVdzEqQ8Tfm6QmcgSAXfQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797432067; x=1798036867; i=deller@gmx.de;
	bh=ivzqY5IXy8sJeFxAPrxHoLrCHuqNc94W7MwbqFcOn0c=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=cWpSAhNfIrYXFhtlnD55uiAmkBqC6newKIH05QqEHXSvl3unQmhP3UXc/P9Kj2K/
	 airrzuK/RHEJwVZQ6YANNqpZONYz6gIIyj72clUSFlarU1WhQco+AbCJRmm/+wxrQ
	 kJ81izsppyCFh9nzyosA5Hy+DPfYgWl6kFPLf2RkJZYjm9mdxytDgs+JOM2S0U9fE
	 6xAPX04ui9yNO0yPD8y+WXaXYV97oBCvvhV1adWs5siZs2TyO5rlPD+tfe+Cbvxsh
	 g5NKncuXmBFzTeL1ddZWYxWzME3ZwJIWv7URU+3zbQhrc29xblt+Magahdc2jh8cg
	 60afxIbB6DeA1/RjlA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MSt8W-1xpREk2U4E-00LDiP; Wed, 16
 Dec 2026 15:35:04 +0100
Message-ID: <4290c470-01b1-4b5c-8111-c4ba8e8a490d@gmx.de>
Date: Wed, 16 Dec 2026 15:35:01 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian
 architectures
To: Arnd Bergmann <arnd@arndb.de>, Helge Deller <deller@kernel.org>,
 linux-kernel@vger.kernel.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>,
 Andreas Schwab <schwab@linux-m68k.org>,
 Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org,
 sparclinux@vger.kernel.org, Chris Zankel <chris@zankel.net>,
 Max Filippov <jcmvbkbc@gmail.com>
References: <20261215230446.22864-1-deller@kernel.org>
 <20261215230446.22864-2-deller@kernel.org>
 <7650299c-9365-4e6b-b96f-8d865c9b9659@app.fastmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <7650299c-9365-4e6b-b96f-8d865c9b9659@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:3ZmQeUCcDEx+2DOIcthjVFmrFuKNwrgt1Bswj/JBYLMGdXWJnoP
 k6j1URYlGAQq8znKTRm/Xt2azeZ+vT9b1v6tkbpvvDWug5r44hlMCU+N/c8uAQaiXY9Kvkb
 4dasjNpqiiIAH2K+2FyDJhQcEogpzlSiweoLWrC1FHqjr8PCaxjGfzkCcFovE/r+DmDTNb/
 u3BEE1O4RaU/WPXvFs0Mw==
UI-OutboundReport: notjunk:1;M01:P0:9FwGgfAVE0U=;KjIkOL5bS+09sCN86AecE3RdWMV
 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
 4hDq0vFBD2ZQTuFaG0OUNWgAYPk44YLYI
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arnd,

On 12/16/26 08:31, Arnd Bergmann wrote:
> On Wed, Dec 16, 2026, at 00:04, Helge Deller wrote:
>> From: Helge Deller <deller@gmx.de>
>>
>> The comment for the msqid64_ds states that:
>> "On big-endian systems, the lower half [the 64-bit time entries] is
>> in the wrong place."
>>
>> This is wrong and does not reflect the reality.
>> Every big endian architecture in the tree has an own copy of this struc=
t and
>> stores the 64-bit value at the correct place, which is that the higher =
half is
>> stored first at the lower address.
>=20
> The statement is obviously meant only for big-endian architectures
> using the asm-generic/msgbuf.h header instead of their own, i.e.
> arc, arm, m68k, microblaze, openrisc, s390 and sh.
>=20
> Historically, we already had the low/high layout on big-endian
> arm, m68k, s390 and sh when they were initially merged. When we
> created the asm-generic header there was a discussion about whether
> to fix this for new architectures, but the version we ended up
> with was the one without the check because that is what most
> architectures were using already.

Thanks for summarizing the history!
 =20
>> +#elif defined(__BIG_ENDIAN) || \
>> +      defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
>> +      defined(__PPC__)      || defined(__powerpc__)	|| \
>> +      defined(__sparc__)    || defined(__hppa__)
>=20
> I don't mind adding the check for the extra architectures here
> if that helps eliminate their headers, but the check for __BIG_ENDIAN
> breaks all existing BE targets that use the low/high layout.

You are right.
With the aim to just drop the existing header files, we should
keep the defines in those only.
I will drop the "defined(__BIG_ENDIAN)" part in the v2 series.

> The powerpc one may need to be mentioned because that uses
> the high/low layout for both big-endian and little-endian
> userland (I don't know if any users of LE ppc32 compat mode
> remain, but it is technically supported on ppc64le kernels).
I'll add that info.

Helge

