Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAD6606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=p14bbBqm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vc0lUcmn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrWCH5w2xz30V6;
	Sat, 19 Dec 2026 02:04:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797606267;
	cv=none; b=VfexM9oRwq5OlxqyQ146PeL5Z/OKHjC9DJotSLAxqhvaVkcfDm885bsAjLDGdztB8gc69p1URzyYXQ1FH6iRhckQN0ZUwVNh0rL0ry3xQwhonQuFTc8U6aBlCBFxDvTN6wPv6fWG1ul63K/UblP3OnsDEDAgXoxRuUsQWSy7buawdkCecGPmtRqsnK+pU3++5u0aHMdofKL0VKqgPGE5UKfVwj94xVO5liBZ7vAb2MVYw31qf5O8e4yngdwAvP7WEM8aDWQ9SiZHVyIoOkRtgE6L4E6USAO06O5wcSkiC8FvAVBGzLqfZmOQVeb5UB20beWReqhxqXkgSLdXPYtILg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797606267; c=relaxed/relaxed;
	bh=dgKfPjDqX8hmunquN7m1bVczz0MW4d8+fA6Lyr4uf7M=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=dsXZ73k9vaVYwM2RUeJwMhA41UDJ9/NDHyXhXUftZD7BDAuHySKw8mXfzmudb5xAmcnf+5j0+/u1EQ3R0kb7yNdEztcnce3TuPUILXQdxCTGM653GBwSTuvxA+srbIqReF/6FWRBUE0HKpMPJBSSmCTfNNFjwLohB+NjIYkFQ+djyAssQgNqPpmMyXO0IVDxGRerZqEx4qGh3CZ2e6dPGSCt7LL0bxW+j1uhOtI8Z7NMvtjaZfUlI9kVbzy30pDtlT8vfJvWkvN0rRpzY0ArwMxjEyzqL597dMLEChcIaE3Mwl87SMTDAX8FxPFQEAhfKsycrBjgdu6DDK9rh4/gJA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de; dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=p14bbBqm; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vc0lUcmn; dkim-atps=neutral; spf=pass (client-ip=103.168.172.146; helo=fout-a3-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org) smtp.mailfrom=arndb.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=p14bbBqm;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vc0lUcmn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arndb.de (client-ip=103.168.172.146; helo=fout-a3-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org)
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrWCF24Vwz30NF
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 02:04:23 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 54B69EC01E5
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 10:04:20 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:04:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797606255;
	 x=1797692655; bh=dgKfPjDqX8hmunquN7m1bVczz0MW4d8+fA6Lyr4uf7M=; b=
	p14bbBqmvcRwlbO1w+7ngdKh0r9s0QbmGGEnwxPjhTeXcNExM+pkTga7rmMxWwn6
	AImywfk2MWhG5AwUcqb7w//gaFTZLDxFTCiEVeZDR/gm6v08S4IaA4fZ7COabEPD
	DiVrfypS6hzgLd8oURh279Ys8jv1hiKlMtcFlLAa0myp730ZqpJ5wVdItPL4JmdB
	XxVDckcSfs2fipVegM0XEHK1Fx7WhsTK83SI0MNjQ7K4CFWIN7uiQlH2BgvBQO1q
	KX6jRg+7MUbgDsIB8hjnDaKajGubJTlY63wUZVNc/2y5deNTQpIPNdQ+5JB9tYC0
	W5PgGSvNX7ojEt/KNnfH+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797606255; x=
	1797692655; bh=dgKfPjDqX8hmunquN7m1bVczz0MW4d8+fA6Lyr4uf7M=; b=v
	c0lUcmnZc3frwAFfnLvVjnHy7tM/jShuQVl1O7NGL23nAogKbtNMoxV5R+bXZbQH
	/3Hqv9+Vb5Vxqm0FkcezIJKk5pHfdobohK5zXSSlywIbTmKikrkN7lsiSt1P2Ugp
	FyTEpoTcmqZkJMDvpXPKhSUXtX+meedjfJlKNUOgJNAvNo3lzsTJzr5a6MFgcVdg
	K3iEIH3AwuazUCTFANzVJhQ3Fdd5V0wJ+1B3xb+rFC7FvcNYIgHKOckN/9MPGp0E
	k+auddSfhNJHK4sQJvcxztMB2YfWPvk8QvOcj6Y7P/FC1s2wDCPQ0op7e4C0L7KI
	MEr0Pq4FSwEvr+jB204tg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606255; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:bp2D7RsrgH3ZTmntdOZ2OCZ2d2uTpdwcvw6yUMNqA3dETtr
	XGQj/kvgm7KWej0P9zjSxap5uyR2Ie8k3sY2nTG8Fn1vt4EDQ3RXR5xNDzw09uBh
	UHvWM13oJYtHrspiYL4tSohEAyrVs1MABB4owxsn4u3hZfAO7CEtcSEn3LiaQvvd
	XLIVnkDDiUTRhwrzGM0yGcLVI70M004LO3XpQu1QO30BhdLuIUnL8PZ2b+Y/ygTj
	MM5ryuZSNAim0yOp1C11RsEiHe6v62ONGjtExU4qyNZfuntlUGJ4lAzPv5FjFty8
	ZJyGm5BKpREUhZrD9NfZWis6Xeztz3Wv/JERZcw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PhjbxtgzDfscByoih8HJr5gxT44+pHNrQQ5LJnSB1uE=:HnAOA78WTR7KvbCMQSj6FTusEU6jSEJxNeKFMZ5Xw/4=;
X-ME-Sender: <xms:aksla_ay0WNulQelTSHVKnqqwFK39HNwbZ4Ui7VQ5NMQRJt2eCZAfw>
    <xme:aksla5MKaREI0d2A4wXooON3QoOgWIoYQQoaBfztQsfB3Kt-wtNZWxUQAvBdfiMIu
    zluUJ8ajSXz7AfOhmyeRv01SShA9irdVCPjwJmHkAM6b0Er6UvUMQ>
X-ME-Proxy-Cause: dmFkZTFe6+6aMgqEOs1jv6Lhk8aH8HoAGNypgejONzS974I1keG82ZDeJNj1FaHZFkq6Ed
    Lsi7UM7lPiQaZYk/XlgwpQL+qUQnnYijJ1DvL8uAXxRN5TaUqTnvVLg1KNFP+E7BOzH/wz
    WAB+3xfnW3Jfic64a7DkvUxgLaockOpsvdJ8LGJaUleCHv9PSb+F2hWQvfyOTo8PprCqdh
    ymiN/CACc4OBflOQhiHsxJ1gSx4ntEw7VsLo2gvgH7DzeE4D1kNaLemXIlGTyiQ/p73DCs
    VEDefwL3RAQsBwtqLehcq58r8wOAj4XGvughlmPduBN/DxTuaFnIhYkDnlWYaedAd222OO
    X6CNmfbhxnqzfB0P9KNXPQ4Ar/6Y6ry+Onz8+dC3g1/dWJOx4SeeOyilXz1xuzgwpDHVgk
    qMvdkz1Zfz4v2d4dhkfwT6rNyw7f2zf5ZFF8u7ZU/U/LSDn3katZ+656tkf6uoawTUvLZ8
    jxtqHoPfONQfS81at2X2yBwiHjMgQserIiDxnUqN4YO+2q0Jyu6m0uGF3UOv4GucAnP7Pl
    B92iQL3nbPQ9InBoIUEXqfBwGwnBpxQ6R8R4PCoHsQZZDj5aSZRHHYHMFBOFJtIv8FmJaL
    YfR9gVt3T6qhxrXgNdLmF9Tn+xDsV2Z0qEkcAiM11uqpGVj/g3cJauxET+ew
X-ME-Proxy: <xmx:bUsla5Gs0iZm7fEMXPTboEJKrJA12tyTnTFb9zxhbn5FjTsgwvGMrg>
    <xmx:bUsla83974ElCID9UGhGs-ZDbOl_L1SN91G0m0_odRAu72_gPUjdlA>
    <xmx:bUslax9aLSY4uGxE4uHiVJS_edixsY3ri9LMMPIGBI4taVu9O70jCA>
    <xmx:bUsla_GEQci1Bxrmi7zGpNJL2Oe_JZ473EYL8PvR9OYNV0_Qxp5XIg>
    <xmx:b0slaxiMS7ixnr1zmKDRSF1C2FEAPQA9voxNrJgijtR1ieNInYLpvUwz>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8386B32A009C; Fri, 18 Dec 2026 10:04:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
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
X-ThreadId: AYZaIUTNiTkk
Date: Fri, 18 Dec 2026 16:03:50 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Helge Deller" <deller@gmx.de>,
 "David Laight" <david.laight.linux@gmail.com>,
 "Helge Deller" <deller@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, linux-mips@vger.kernel.org
Cc: "Max Filippov" <jcmvbkbc@gmail.com>, linux-kernel@vger.kernel.org,
 sparclinux@vger.kernel.org, "Chris Zankel" <chris@zankel.net>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org,
 "TAKANO Mitsuhiro" <takano32@gmail.com>,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 "Andreas Schwab" <schwab@linux-m68k.org>
Message-Id: <9c2487be-dc87-400b-b629-e680a608c221@app.fastmail.com>
In-Reply-To: <94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
References: <20261217203946.4540-1-deller@kernel.org>
 <20261217203946.4540-2-deller@kernel.org> <20261218132811.70a09a6a@pumpkin>
 <94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026, at 14:38, Helge Deller wrote:
> On 12/18/26 14:28, David Laight wrote:
>> On Thu, 17 Dec 2026 21:39:40 +0100
>> Would it be clearer to use _u32 and _u64 rather than __kernel_ulong_t
>> for the msg_time fields.
>
> It might be "clearer", but that would be very wrong.
> __kernel_ulong_t resolves sometimes to "long long" (u64) even on a 32-bit
> platform. x32 and MIPS n32 seem to be such platforms.

It's only x32, and that is probably going away in the next merge window.
MIPS n32 has the normal 32-bit __kernel_{u,}long_t.

Please just leave x32 out of the change, to make it easier to remove
that later along with the other __kernel_ulong_t references, and
that means you don't have to pretend that these fields can ever
be accessed together on 32-bit architectures.

Note that things are more complicated for shmbuf.h which only has 48-bit
timestamps on mips32 and sembuf.h, which has 64-bit timestamps but
has the upper bits out of sequence there.

>> And/or test sizeof(__kernel_ulong_t) == 8 instead of __BITS_PER_LONG == 64.
>
> Not 100% sure. I kept the __BITS_PER_LONG because it was there before.

You cannot use sizeof() checks in preprocessor conditionals, so __BITS_PER_LONG
is the correct thing to check for. On new compilers, we could use the
builtin __SIZEOF_LONG__ constant, but that is not portable to all supported
userspace toolchains.

>>> + * Note that
>>> + * - powerpc uses the high/low layout for both big-endian and little-endian
>>> + *   userland
>>> + * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
>>> + *   __BITS_PER_LONG == 32

It looks like this was the case until 2019, but I broke the uapi header
with commit caf5e32d4ea7 ("y2038: ipc: remove __kernel_time_t reference
from headers"), failing to realize that __mips64 was defined on n32.

I checked glibc and musl, both of which have their own definition for
msqid64_ds that matches the compat_msqid64_ds layout that is actually
being used for n32, so neither kernel nor userspace actually used the
broken definition.

>>> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
>>> + *   sh-be, and arc-be use the low/high layout
>>> + * - x32 uses the same binary layout as 64-bit x86_64
>>>    *
>>>    * Pad space is left for:
>>>    * - 2 miscellaneous 32-bit values
>> 
>> That pad is 64-bit values for 64-bit kernels
>> (and you might be changing it for n32 (which matters) and x32 (which
>> probably doesn't)
>
> Right. I should change this in a v6...

In practice we can only use two 32-bit values for any portable
extensions. In theory we could use a 'long' or a pointer.

>>> @@ -25,25 +29,34 @@
>>>   
>>>   struct msqid64_ds {
>>>   	struct ipc64_perm msg_perm;
>>> -#if __BITS_PER_LONG == 64
>>> -	long		 msg_stime;	/* last msgsnd time */
>>> -	long		 msg_rtime;	/* last msgrcv time */
>>> -	long		 msg_ctime;	/* last change time */
>>> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
>>> +	__kernel_long_t msg_stime;	/* last msgsnd time */
>>> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
>>> +	__kernel_long_t msg_ctime;	/* last change time */
>> 
>> Any idea why those are signed?
>
> No idea. Seems historic.

The reason is that time_t is signed.

    Arnd

