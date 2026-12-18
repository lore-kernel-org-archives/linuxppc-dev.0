Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA77B606A333
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=W9C6KQY3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrTJg3HmFz3bpW;
	Sat, 19 Dec 2026 00:38:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797601139;
	cv=none; b=g845BXZcdnvypotd9xuoi00d6jWIyBAsCHbt9ET1OMbiE0inigeYef6Vxjcm04Rf8+TxkVkmx35HyoPFF5TOPZ806zvXJWYXG6ROEAGmlzniETenKbsr6U6X9a1lN2gxR1sjyOr+2bT/K19prUtrgdGm8O2Sm609tXwuZPnFW12QucUjKnMKHeonsiRN40l+ERjYqeQUTQ3x12qpAq9cUO0DiIWs8kj5wL5GRFUgtHNxZQpBeE+8ZPrxz+OOhUkpbqfMXWaaMgRr3F1r1NHtrYvIhQsChZOTD2zOHvkz7sCzXNvPQYGCt57IU4CcDJtE1vn4ViUCkar+eYtMc5mGHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797601139; c=relaxed/relaxed;
	bh=qmaXEEbHlZgt/YMxPfQ6qKufG6nt3ZxAxa/qpjI4GU4=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=c6OPKEKUynpoOrbCq/iESTFXwofnivmZQRY1SR+2LBq9Yc8nM5doM+8S2iAG3sYjaG/od0tCij2WQbbAhDYz/qO7QyaMfgwIioNiJn5UhnBvaCWkjECxWy9hoZEZvVQ/6qy0HVmBHLbjNmdPFrEwkWXlDfvODjqeQoDzK5uzxE1Z/ZPwTJt71NGyT0G1cWxXdPtfy0iuWI+sLAqjIfoSdJn/WtvT4mG8qvJt1DnT+IcLVnHK2a9asGk81ENjKiRxt+m+CUW/QDjqOQJE1gdk07obv1p8r8j27n5RnZcVyuOz23k6ekQMYxDZMMqaeaoO0fdhK83N/5uTMQVMnAQR1Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de; dkim=pass (2048-bit key; secure) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=W9C6KQY3; dkim-atps=neutral; spf=pass (client-ip=212.227.17.20; helo=mout.gmx.net; envelope-from=deller@gmx.de; receiver=lists.ozlabs.org) smtp.mailfrom=gmx.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=W9C6KQY3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmx.de (client-ip=212.227.17.20; helo=mout.gmx.net; envelope-from=deller@gmx.de; receiver=lists.ozlabs.org)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrTJd3RBbz3bpM
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 00:38:55 +1100 (AEDT)
DKIM2-Signature:  i=1; m=1; t=1797601130;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:HPcgPW+qMvPRSfMAknv4mRZYauS2
   ZBX+9vQXwevD0K0ZsMMtNA+207aWUoX9I+DYu/jrfLKZPZaBbamLnhfhF05ja3vOQqo+McNKTlS
   vAwV1Eo4qLlAYv0RkOy/R7qTTt1k/CPqqaltO8V4/BOe69rhaGyQbek7Qa8bGwXIk3B9CeYeuUZ
   KcB9DLkklvQS0cOG68uqZ4GwazL3x7hDFQSvVpZnRy7cFMakYYcYr9t+r55MRC9ZwPVSlvUfup/
   k/jxqVZ5QDFwqRknNcEjGMbG5LCeEYnGt4onhoWm6NV0XIDx5pMIIHPvQQDklBMTtDpQ2nvuraw
   qAGlpIBUrvdHNw==;
Message-Instance:  m=1;
 h=sha256:
   rdz/zW7olXjJfDZj5J4gIyWCoZvmLI1Ey1wLNONLvd4=:
   bv8H6LJhy4AAYnsBzA6n5PG+W+RPhPtnXfDDvGbxTLg=,
  sha512:
   2LyxD5d8B/dKx0TGJSBbBKOlBJb3u38F80O5cG8X3TikfGtXYxW/OV8SepyyoTcECJSjG5+jodAyKe+XuY9pfA==:
   y9aBaBg/ck/C7m+JD8JwnegjbsWuXk+Gqkf3OLUInqkqbG+j0sFecs4fhUDYL69W96/qwwxtN7+uuTW7ckN6VA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797601107; x=1798205907; i=deller@gmx.de;
	bh=qmaXEEbHlZgt/YMxPfQ6qKufG6nt3ZxAxa/qpjI4GU4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=W9C6KQY3xobTu6oXNgp4MDCw/zbi4bkn0PK8rWAXFIKWznRZ/Cfam62MhV47PnNR
	 d0dnaaWRVZQyidolGC3sX34voj7LqwDqZmcFzrDkjW68OiEOL/bskiVElNHkzWROH
	 lhT04slRl13r2yEWLCikApBbTHTsqsL6v1q3PhxrHFWmsUkNgGYGA48cmf1Sfv16B
	 rqvyMC5MkeltK3MqvRI/8MTp4dIJnpLjB8B1KQDP38CmCok9x9JmZhIF+DNOPrZjL
	 MAeZPc20FKBrD4fCLC12/0r1wN2ggBrj4I5FYLbTfjJMP/3yHwfIEwRbw+xT2pWYO
	 71eTqkeVPz9CgkI+BQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M7sDq-1xjTqC3nE2-00Ec1y; Fri, 18
 Dec 2026 14:38:27 +0100
Message-ID: <94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
Date: Fri, 18 Dec 2026 14:38:24 +0100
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
To: David Laight <david.laight.linux@gmail.com>,
 Helge Deller <deller@kernel.org>
Cc: Max Filippov <jcmvbkbc@gmail.com>, linux-kernel@vger.kernel.org,
 sparclinux@vger.kernel.org, Chris Zankel <chris@zankel.net>,
 Arnd Bergmann <arnd@arndb.de>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-mips@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-parisc@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 Andreas Schwab <schwab@linux-m68k.org>
References: <20261217203946.4540-1-deller@kernel.org>
 <20261217203946.4540-2-deller@kernel.org> <20261218132811.70a09a6a@pumpkin>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261218132811.70a09a6a@pumpkin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:AJvP7x6WKsb3doZIbbY05ZtzC1uwhbVM7QLqysBBgxOmXMiWC5S
 xMw8XecRiqOfgSAEvzjotAjwx+qSsfvVLEIDv86c2KUjq79lPWu4xClmpz9f+354rplecLv
 /GlmGAo0E8tBpx6QMfCNCaHwqwW3ro/IO0XaLXsGoYaPTg3Nve3uRK73/NpCsVqRteFYmPW
 YIYZnjj/X8xm+viyqEDDw==
UI-OutboundReport: notjunk:1;M01:P0:YxVbKR3VJj0=;TpbzPY+ycf5AAOt7SO/yZolmjwj
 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
 HIkvGkdr8RjXxEokSCKBcO4YMiEI9GanuOv3w==
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 14:28, David Laight wrote:
> On Thu, 17 Dec 2026 21:39:40 +0100
> Helge Deller <deller@kernel.org> wrote:
>=20
>> From: Helge Deller <deller@gmx.de>
>>
>> The comment for the msqid64_ds states that:
>> "On big-endian systems, the lower half [of the 64-bit time entries] is
>> in the wrong place."
>>
>> This is wrong for some big-endian architectures which have an own copy =
of this
>> struct and store the 64-bit value at the correct place in high/low layo=
ut.
>>
>> Drop this statement and add an implementation for 32-bit big-endian tar=
gets,
>> so that upcoming patches can drop the architecture-specific headers and=
 switch
>> to this generic header instead.
>=20
> Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
> for the msg_time fields.

It might be "clearer", but that would be very wrong.
__kernel_ulong_t resolves sometimes to "long long" (u64) even on a 32-bit
platform. x32 and MIPS n32 seem to be such platforms.

> And/or test sizeof(__kernel_ulong_t) =3D=3D 8 instead of __BITS_PER_LONG=
 =3D=3D 64.

Not 100% sure. I kept the __BITS_PER_LONG because it was there before.
 =20
>> Note that this patch does not affect 64-bit architectures since they co=
ntinue
>> to use the 64-bit "long" entries.
>>
>> Signed-off-by: Helge Deller <deller@gmx.de>
>> Cc: Arnd Bergmann <arnd@arndb.de>
>> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
>> Cc: Andreas Schwab <schwab@linux-m68k.org>
>> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
>> Cc: linux-mips@vger.kernel.org
>> Cc: linuxppc-dev@lists.ozlabs.org
>> Cc: linux-parisc@vger.kernel.org
>> Cc: sparclinux@vger.kernel.org
>> Cc: Chris Zankel <chris@zankel.net>
>> Cc: Max Filippov <jcmvbkbc@gmail.com>
>> ---
>>   include/uapi/asm-generic/msgbuf.h | 57 +++++++++++++++++++-----------=
-
>>   1 file changed, 35 insertions(+), 22 deletions(-)
>>
>> diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-gener=
ic/msgbuf.h
>> index 6504d7b741ce..fedbce3e6737 100644
>> --- a/include/uapi/asm-generic/msgbuf.h
>> +++ b/include/uapi/asm-generic/msgbuf.h
>> @@ -11,13 +11,17 @@
>>    * Note extra padding because this structure is passed back and forth
>>    * between kernel and user space.
>>    *
>> - * msqid64_ds was originally meant to be architecture specific, but
>> - * everyone just ended up making identical copies without specific
>> - * optimizations, so we may just as well all use the same one.
>> - *
>>    * 64 bit architectures use a 64-bit long time field here, while
>>    * 32 bit architectures have a pair of unsigned long values.
>> - * On big-endian systems, the lower half is in the wrong place.
>> + *
>> + * Note that
>> + * - powerpc uses the high/low layout for both big-endian and little-e=
ndian
>> + *   userland
>> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even th=
ough
>> + *   __BITS_PER_LONG =3D=3D 32
>> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-b=
e,
>> + *   sh-be, and arc-be use the low/high layout
>> + * - x32 uses the same binary layout as 64-bit x86_64
>>    *
>>    * Pad space is left for:
>>    * - 2 miscellaneous 32-bit values
>=20
> That pad is 64-bit values for 64-bit kernels
> (and you might be changing it for n32 (which matters) and x32 (which
> probably doesn't)

Right. I should change this in a v6...
 =20
>> @@ -25,25 +29,34 @@
>>  =20
>>   struct msqid64_ds {
>>   	struct ipc64_perm msg_perm;
>> -#if __BITS_PER_LONG =3D=3D 64
>> -	long		 msg_stime;	/* last msgsnd time */
>> -	long		 msg_rtime;	/* last msgrcv time */
>> -	long		 msg_ctime;	/* last change time */
>> +#if (__BITS_PER_LONG =3D=3D 64) || defined(__mips64) || defined(__x86_=
64__)
>> +	__kernel_long_t msg_stime;	/* last msgsnd time */
>> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
>> +	__kernel_long_t msg_ctime;	/* last change time */
>=20
> Any idea why those are signed?

No idea. Seems historic.

Helge




>> +#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
>> +      defined(__PPC__)      || defined(__powerpc__)	|| \
>> +      defined(__sparc__)    || defined(__hppa__)
>> +	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
>> +	__kernel_ulong_t msg_stime;
>> +	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
>> +	__kernel_ulong_t msg_rtime;
>> +	__kernel_ulong_t msg_ctime_high; /* last change time */
>> +	__kernel_ulong_t msg_ctime;
>>   #else
>> -	unsigned long	msg_stime;	/* last msgsnd time */
>> -	unsigned long	msg_stime_high;
>> -	unsigned long	msg_rtime;	/* last msgrcv time */
>> -	unsigned long	msg_rtime_high;
>> -	unsigned long	msg_ctime;	/* last change time */
>> -	unsigned long	msg_ctime_high;
>> +	__kernel_ulong_t msg_stime;	/* last msgsnd time */
>> +	__kernel_ulong_t msg_stime_high;
>> +	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
>> +	__kernel_ulong_t msg_rtime_high;
>> +	__kernel_ulong_t msg_ctime;	/* last change time */
>> +	__kernel_ulong_t msg_ctime_high;
>>   #endif
>> -	unsigned long	msg_cbytes;	/* current number of bytes on queue */
>> -	unsigned long	msg_qnum;	/* number of messages in queue */
>> -	unsigned long	 msg_qbytes;	/* max number of bytes on queue */
>> -	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
>> -	__kernel_pid_t msg_lrpid;	/* last receive pid */
>> -	unsigned long	 __unused4;
>> -	unsigned long	 __unused5;
>> +	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
>> +	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
>> +	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
>> +	__kernel_pid_t	 msg_lspid;	/* pid of last msgsnd */
>> +	__kernel_pid_t	 msg_lrpid;	/* last receive pid */
>> +	__kernel_ulong_t __unused4;
>> +	__kernel_ulong_t __unused5;
>>   };
>>  =20
>>   #endif /* __ASM_GENERIC_MSGBUF_H */
>=20


