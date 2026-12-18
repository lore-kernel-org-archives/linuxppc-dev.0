Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF1B606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=V91FZOVV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrWvv371yz3bsR;
	Sat, 19 Dec 2026 02:36:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797608171;
	cv=none; b=MnPLZNeoHtnwJT2kd8IzKvwKfKh3krw1lw8sU6rGaho19o/jB7zj2kvIr/PG3O7spQiducdR8PokL86hf5yqPhLuFPYGBKMS98hvIYPLtEueN3cyHDWw5Yz3pqPWLMwoXMOv0iJRd4BsvsrMX1NDFzLqkQQstZV4IovNVZAt3MIyb++KjStBL00oSNfZrlpSpZE3WhZ914th7f6HZLG8DTg3cJ0s0Ikt6cW5gj9ut6YtAe7v1MYAxbF74HohdrW4ldcl+ddw5dVVyLMQ6167sWMXm1VygB4ZCOu2rZXtMw5hA70kNUe04zrRoBtbJcWm+vu/6bH7wAHhclNisFS0Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797608171; c=relaxed/relaxed;
	bh=4jHmXDG2Pn+Ie8Ac+UNSCRYS5GseBfZlwmLJ3mcnEww=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=CRMX5d4RIkqozNZmZoWJkiqxsELTgIZl9vC3hIME5HU4ht6xcEZAgcKDZM+ZMf7k8k3AaHyCsxCmx1qO9ILtysCDdctPSz5k25v+IGKC5ZHodtNtcAB9R+HSdV7ZKU/tFOvmBARKUgBDRpD1s05dW1UPv8TZqFUWqV29x6ofJV5aqY4bcPLQLbEHJzEEkjP18ysPptxITncZcreVY/y4Hr9g0HzaGz/0I/n2uzB9j+rsASOT0x/e2O+FFJkl6kaQN04N9Kc5cTGDw1u1YSnuTCO/uT7TKY/Q0SCcRfC2YqvNXsNers+swQxv/wgtaT8T2BVRBYtxuR8/uiHFdd83QQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de; dkim=pass (2048-bit key; secure) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=V91FZOVV; dkim-atps=neutral; spf=pass (client-ip=212.227.17.21; helo=mout.gmx.net; envelope-from=deller@gmx.de; receiver=lists.ozlabs.org) smtp.mailfrom=gmx.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=V91FZOVV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmx.de (client-ip=212.227.17.21; helo=mout.gmx.net; envelope-from=deller@gmx.de; receiver=lists.ozlabs.org)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrWvs5L7rz3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 02:36:08 +1100 (AEDT)
DKIM2-Signature:  i=1; m=1; t=1797608164;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:WFTWLER4P9xU5GKEQJdQB9dWiFL/
   yCX9xjbh47OwLmMtkqcViSWk1gluH1kjY0AVM2HVT7d2tQpZsv2An/z4AiSEZ+/nTbwNZOWJBoZ
   hz7o8a7XUwbGednWvSJiGDBGc7l7sFzkBThGPzQUqT/nyZzuF635M26u4U45BTKqjUvwd4aFBo+
   0nHp9ET96j9OuWkN1KkrU0f/QRtTeDHfqkdf2SRhVkimd4P9+84sxB4vONOZUx3CkCDhV+fMvAe
   uSyEVDE3otF8QD3K9xjs9Fx84dF748q5B18hd1qrGpq2MMSHkns7YU/JmVDZQYAucYxiYdl1/JE
   Rk23qupby4nPWw==;
Message-Instance:  m=1;
 h=sha256:
   1+j0kgH+Q2DLkzuUQ5a+TtZJl7TbwADprjUSBYxu+Eg=:
   7YfqZOLmvzrksln/dFwWAJmZDzrfbLG9rAaLPDjUq1o=,
  sha512:
   uTLPV7wwZ4sccTo3Ps3BEw5I6NoSergjEF3cmEF4vL5bZKMRrI2VdDSyJgxiK5np1zHzDudOGGUsDxh+UtPwHg==:
   7vCoj5CD7Ew49xDMCHV8iG7/fnste1DNGXsKFgajyAKVI2BFDJiVjRKqqOHuWPf7Khow0aS2FOOW+lm2GSTZ2Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797608150; x=1798212950; i=deller@gmx.de;
	bh=4jHmXDG2Pn+Ie8Ac+UNSCRYS5GseBfZlwmLJ3mcnEww=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=V91FZOVVPK6v9iKg1aLEQHYd8l29FcAFmPl8zlyk+yffBUfVs5WasHc+pFgPfVAV
	 chTXJOVX0SzZrk0a8dk9Hu40h8U49CiTRr2gYPC++ro3MZMM2L5MziDRZMWtgYLMd
	 wkBz1JDkSFSjbDJjDlp2PqS5jszUjrFsZsEge37I4RT8FdNeUiBkxD/JhufUAW0HX
	 flmtA51jT0dh5qYBM08mmNJrsNqrAuzVFMBmqj/AOj7yLHzk4QwU6WbsxldwEObsy
	 ybO4KOmWUreSf+3FhgP63+hfe63OYKObvQ7VeAuL94sCyIDG9Yofx1LWNzVqXAVjM
	 FhQ4UYdyu1QoIJALMA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mxm3K-1ybUGu0q0E-00vrvs; Fri, 18
 Dec 2026 16:35:50 +0100
Message-ID: <4ebd2788-9f28-464e-a94e-269f1d126a7a@gmx.de>
Date: Fri, 18 Dec 2026 16:35:46 +0100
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
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian
 architectures
To: David Laight <david.laight.linux@gmail.com>
Cc: Helge Deller <deller@kernel.org>, Max Filippov <jcmvbkbc@gmail.com>,
 linux-kernel@vger.kernel.org, sparclinux@vger.kernel.org,
 Chris Zankel <chris@zankel.net>, Arnd Bergmann <arnd@arndb.de>,
 Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org,
 TAKANO Mitsuhiro <takano32@gmail.com>,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 Andreas Schwab <schwab@linux-m68k.org>
References: <20261217203946.4540-1-deller@kernel.org>
 <20261217203946.4540-2-deller@kernel.org> <20261218132811.70a09a6a@pumpkin>
 <94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
 <20261218143305.7b8d3d8e@pumpkin>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261218143305.7b8d3d8e@pumpkin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:rP63bP1w3z9LolCYitUfYHHobAZ5XGCgdmG0UMx6ifBRrBuG7ja
 DdsBs47eV2TZ5kvRjKkkpXQVWS3POO2lNqjl8579UdIgWG2cKlvFcoKd+8HhFm+KEMB9YBj
 LakJy74WCrhAalNnC6UL7b1OAQHdhLhf3aL83KgIAcnReLSn2TfM0vFQ//2eu1ld/vbGubO
 1J+kePlDOqCs4SfNDW3qg==
UI-OutboundReport: notjunk:1;M01:P0:3wK+AXBxzZM=;XpIqVk7pw4dwkeFFmG06/p3Ukeu
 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
 78wexiTI9SFGhw/DHsFFUpCn
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 15:33, David Laight wrote:
> On Fri, 18 Dec 2026 14:38:24 +0100
> Helge Deller <deller@gmx.de> wrote:
>=20
>> On 12/18/26 14:28, David Laight wrote:
>>> On Thu, 17 Dec 2026 21:39:40 +0100
>>> Helge Deller <deller@kernel.org> wrote:
>>>   =20
>>>> From: Helge Deller <deller@gmx.de>
>>>>
>>>> The comment for the msqid64_ds states that:
>>>> "On big-endian systems, the lower half [of the 64-bit time entries] i=
s
>>>> in the wrong place."
>>>>
>>>> This is wrong for some big-endian architectures which have an own cop=
y of this
>>>> struct and store the 64-bit value at the correct place in high/low la=
yout.
>>>>
>>>> Drop this statement and add an implementation for 32-bit big-endian t=
argets,
>>>> so that upcoming patches can drop the architecture-specific headers a=
nd switch
>>>> to this generic header instead.
>>>
>>> Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
>>> for the msg_time fields.
>>
>> It might be "clearer", but that would be very wrong.
>> __kernel_ulong_t resolves sometimes to "long long" (u64) even on a 32-b=
it
>> platform. x32 and MIPS n32 seem to be such platforms.
>=20
> Right, but you have a test that checks for that condition.
> So after:
>>>> +#if (__BITS_PER_LONG =3D=3D 64) || defined(__mips64) || defined(__x8=
6_64__)
>=20
> The following are always 64bit
>=20
>>>> +	__kernel_long_t msg_stime;	/* last msgsnd time */
>>>> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
>>>> +	__kernel_long_t msg_ctime;	/* last change time */
>>>> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
>>>> +      defined(__PPC__)      || defined(__powerpc__)	|| \
>>>> +      defined(__sparc__)    || defined(__hppa__)
>=20
> These are always 32bit
>=20
>>>> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
>>>> +	__kernel_ulong_t msg_stime;
>>>> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
>>>> +	__kernel_ulong_t msg_rtime;
>>>> +	__kernel_ulong_t msg_ctime_high; /* last change time */
>>>> +	__kernel_ulong_t msg_ctime;
>>>>    #else
>=20
> As are these
>=20
>>>> -	unsigned long	msg_stime;	/* last msgsnd time */
>>>> -	unsigned long	msg_stime_high;
>>>> -	unsigned long	msg_rtime;	/* last msgrcv time */
>>>> -	unsigned long	msg_rtime_high;
>>>> -	unsigned long	msg_ctime;	/* last change time */
>>>> -	unsigned long	msg_ctime_high;
>>>> +	__kernel_ulong_t msg_stime;	/* last msgsnd time */
>>>> +	__kernel_ulong_t msg_stime_high;
>>>> +	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
>>>> +	__kernel_ulong_t msg_rtime_high;
>>>> +	__kernel_ulong_t msg_ctime;	/* last change time */
>>>> +	__kernel_ulong_t msg_ctime_high;
>>>>    #endif
>=20
> The fields lower down to have to be __kernel_long.
>=20
>>> And/or test sizeof(__kernel_ulong_t) =3D=3D 8 instead of __BITS_PER_LO=
NG =3D=3D 64.
>>
>> Not 100% sure. I kept the __BITS_PER_LONG because it was there before.
>=20
> If you check sizeof(__kernel_ulong_t) you don't need the architecture ch=
ecks.
> It is also what you actually want to know.
> (Since no 64bit arch seems to have a word-swapped time!)

Please see the v5 patch... That one should have everything correct.

Helge


