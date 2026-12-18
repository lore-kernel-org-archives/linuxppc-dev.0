Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D22606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=GZLUNVbz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TeNktOv+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrXn22PJYz2yqx;
	Sat, 19 Dec 2026 03:15:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797610518;
	cv=none; b=Z+eoJcjv2PwqT6lFG1QuYyxWBiQC7b1lmir4zIewzEErztqqXGp+Du7nYLa9qRokRbqTqWV7wQV7G1Gu25W5q0PHePWLU3HiaVM1VxIkdk2y69PTyJxeTJQWKhLjNFamaZPnLQ3qvDfCpAuxBbVTcL+T9vIgQfCGSeCRVu64g+upVVnejodJAJzV92z0ZrrGQSoKJ5ATukWL3a2DiHSxwkNzF92KMBIRzG6bPSwOvdY6VZaJBGH6qfxKPcg9NqIYyt1rDdY+DCnVt8J264uEcqxNZK8nQBgH8YAYWuqcIflrwd2+E/YDyBgo4qU1vZHCj6aq/EQGn4P/c/gMX6+V5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797610518; c=relaxed/relaxed;
	bh=yfINsC056WvJY2khpWNFX65voYLBpf7IcCCb3vIidKc=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=GivX1k2e0aSE7Jj8cVW0Kcz48rpIIThFPdvpNnMs6wWrKyf8PSooG94xBvw/wj7WGKyhm+uTJMFiEpZGAyTbI+DB0v0oiuM9Fusq9CRQWT7aYot52qyeeSHpjvDT1KcHcPzlXRErpklaDni533GvL22chLKHLgvPz6MUs9pVchECKgm7VY1dFy6tZqhLpL+sOIGKw4XA6gTwvGY+LMrOAFZ37bfYp8l73kx2jeIqQIubIaRGqgV4+gcR3bGa9TJWYROn5r0g/HPQXnAM05Jv1A/TG0pjpBWoqtN8OFAGsUfDaaO7JajAszNBCzpFgTV5+9lEtDesAkenzyyJIJAgHw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de; dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=GZLUNVbz; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TeNktOv+; dkim-atps=neutral; spf=pass (client-ip=103.168.172.144; helo=fout-a1-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org) smtp.mailfrom=arndb.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=GZLUNVbz;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TeNktOv+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arndb.de (client-ip=103.168.172.144; helo=fout-a1-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org)
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrXmz0bD4z2yb9
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 03:15:13 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 16614EC0258
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 11:15:10 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 11:15:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797610505;
	 x=1797696905; bh=yfINsC056WvJY2khpWNFX65voYLBpf7IcCCb3vIidKc=; b=
	GZLUNVbzn5U15Mgu/BGWIj313EOqmR86JCbEgzt4VgwnpR7h92EZx236Wddb3ofk
	gRxSZvJOcMi4UU23X8fSaMz84kwFL3XIAwl9TUtPsIha64EUfpM6TPJjQZZWvcp5
	uQEDSzhimVkuzVVv+v3XQrFzGVS0fXlPGLpVAg7DvgXlXeYKTcDS56+15Gkg6wlc
	vzfmACKOr2uiMetN8BTegYcHWeiStrTjVrRtuPUg0hWJKfsO37cO8snsYDW/sQ40
	tXnMgAcN8ZD/C2ZffSU2uO3Cq42Hr0b/S7l4jMQP8AkVc+HTP9hSE9mWBZ6Pq4cQ
	MyygWSqz9ABA37+HHft3mQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797610505; x=
	1797696905; bh=yfINsC056WvJY2khpWNFX65voYLBpf7IcCCb3vIidKc=; b=T
	eNktOv+P6fNEa29r8mRpgxYrDzkn+bmlwkNPzxMr8cl0kv8GfdsrrzDRmjjuYNRj
	y0UMzQrqM/zQQmPSOZZy8okakbyhgblUH2pqP5cxClW1FnKZmFYSII5kWRfdCT6h
	OYCpYxCTiVerWzynUd1dqfBMauMab/8gu6iiKqabJJJpDnB+JFStyTmzjdz3jFY8
	99eeHo2go+4VkRScq9MNmfNyIyiTLc7JvKUZ0HGFQxNURq7yCSZiej9gobs2AYyz
	yj1KKEzeFfOCSWMX9HtofhN0xVUryYNnpBLXfYYIdK/F34dPD+Jv8qZJ2UtLNYDS
	aj4QRwWwPo1K9vKDV8ryQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797610505; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:Zn+RbpnRenjh2GezTPWMt+DnP8JJHGx4QMNYeNjqdLgfw1Q
	AOzQ9YYDlR0HW0mt7ayX/dC8Bz3YWpv1Bmv/IEGDwGRmBjB+FrZ6cRjF4ka4StRm
	qfUbertyGrUNoewLhsGSUfNJcDT+luENN+qn3mg++RWFllclmssRM/dybHjqxIdo
	DJHXemL0xqmwBgY4620LfT2mA8Pai3jsfussnBEkEw+pBrMNUbBgHN7is1DzXuSi
	zwr6V1hVGEjM3zmkwPf0uSFOGKew7PRKYgvZh3tofAcukrzs44XEqRpZUx+Un/AT
	mkiOVCE9sR28J847B/nCwUo1jT3FcoS8UNH9V+w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kBc3QIM3ykmTkzKmOH9DzSMlIGbe7YKFv3cU+4I6+3I=:S59Q78XzF+JgD6op+xdjeNxCKFfkyF506gfWonNxq60=;
X-ME-Sender: <xms:A1wla42uAli3vuPRT3PgppBYtY0_lWf_XMo5m1gLqDmS-2s-0vepiw>
    <xme:A1wla97Tge28B7hxTojQsjrBP9dSQsn98qPCC8os20mOyUZE7gGvWdUfZ_HN40I-W
    AlJIMhTgKA7urIoDq-eY0q2AB8GyLWFzQ_Tn0Pa3UJ4WGFz1SZhplC0>
X-ME-Proxy-Cause: dmFkZTEiCeilTM0J26Zoo3z53Zsq7nDGUGI8org2FHFRUGxfrRi7YjjFpb1Rq40LT8WerC
    wSj/YJ45Ddz315pTgoQqbBlvXKbmi+1ZAbWOIdnxOjEdqPdFmkyAjOK9JyYsuVgajqXTen
    PlkZBKZPsDISBjeeappLwNh8xZH9hUleYHtuvf0P/MhsxgQfksmRHxsvjIYsqdm0SZ8o15
    Uv6lHyy97yooKD5vT7KbG89UT6MDSLFuEV+6FMBONJTGOVbq1T4LZMIiY0MaYxGmgG156m
    +vBkpFj25W6WrQUIkGtyaOm6bJoTMuJGAi325XhT7ATdY8jIZki3ul4/fXFoRmtFXe4SMG
    KB7v0OvGXCWZekxmpgBIUGFn74+mlYwJ+aRkD3XE8FqYwCMgUsVP9QZJrE8kKpd0zTOQyn
    vUYBmiRu5oZtfIcVnJwhp4FRVOQyOUrkO+WGNYKSnFf3pOCxNpnB0VFdg7TS4o4DP7X2EF
    gD9lba9unJLkGURhzuXaloBlR7s/cQIYfSsQmm3K7ZBZAHugtoi0Jq/XrY/EfGNYwEkv6A
    ivj95BdreKbJU0ZZDkM0lbtm59rbWRmzbTAGPpwHbgtwuIRptbQuLT0R5XMFNzaUN0qvQk
    jp+fw9512L9FBakIr7hvEwAa4pzlGziGP5zCgxtOUzRa8vD+/mvZwiKHMW5Q
X-ME-Proxy: <xmx:Blwla_hZR-FKMc5iBS61FkzKzr1F2iGfCbhoyK-7aeIhaWwa8i9O0A>
    <xmx:Blwla2460nzlHxPDQFp4meb0EcblJ7ARK5nf8H3w08mJoVgNuPtbvg>
    <xmx:Blwla5QA0Bj4mg2SeCL_OrGtm97rq_6AOwrC_L5ocCR3CB42p_n4ng>
    <xmx:Blwla990hCHAgMk07jFal0IobmOQw1Lc0XQ7GIbcvB6lA_a2OkDJ1A>
    <xmx:CVwla6OXvsehH87NjPr43usySZAt66HL8c8oPKBZD9pEx2UFhWJ2o-Zv>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 634BF32A00A0; Fri, 18 Dec 2026 11:14:59 -0500 (EST)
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
Date: Fri, 18 Dec 2026 17:14:39 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "David Laight" <david.laight.linux@gmail.com>
Cc: "Helge Deller" <deller@gmx.de>, "Helge Deller" <deller@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, "Max Filippov" <jcmvbkbc@gmail.com>,
 linux-kernel@vger.kernel.org, sparclinux@vger.kernel.org,
 "Chris Zankel" <chris@zankel.net>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linuxppc-dev@lists.ozlabs.org,
 linux-parisc@vger.kernel.org, "TAKANO Mitsuhiro" <takano32@gmail.com>,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 "Andreas Schwab" <schwab@linux-m68k.org>
Message-Id: <615d8080-4dd9-4daa-83ef-2a50ccb87506@app.fastmail.com>
In-Reply-To: <20261218153656.382f5af9@pumpkin>
References: <20261217203946.4540-1-deller@kernel.org>
 <20261217203946.4540-2-deller@kernel.org> <20261218132811.70a09a6a@pumpkin>
 <94c1a905-17ee-4ec6-be5e-5934d2cdf530@gmx.de>
 <9c2487be-dc87-400b-b629-e680a608c221@app.fastmail.com>
 <20261218153656.382f5af9@pumpkin>
Subject: Re: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026, at 16:36, David Laight wrote:
> On Fri, 18 Dec 2026 16:03:50 +0100 "Arnd Bergmann" <arnd@arndb.de> wrote:
>> On Fri, Dec 18, 2026, at 14:38, Helge Deller wrote:
>> Please just leave x32 out of the change, to make it easier to remove
>> that later along with the other __kernel_ulong_t references, and
>> that means you don't have to pretend that these fields can ever
>> be accessed together on 32-bit architectures.
>
> Doesn't that also mean that the __kernel_long are always just long?
> (which does let you use %lu)

Correct.

>> On new compilers, we could use the
>> builtin __SIZEOF_LONG__ constant, but that is not portable to all supported
>> userspace toolchains.
>
> Would that be wrong for x32?
> Isn't long still 32bits.

Once x32 is gone from the uapi headers, it won't matter any more.

>> >>> + * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
>> >>> + *   sh-be, and arc-be use the low/high layout
>> >>> + * - x32 uses the same binary layout as 64-bit x86_64
>> >>>    *
>> >>>    * Pad space is left for:
>> >>>    * - 2 miscellaneous 32-bit values  
>> >> 
>> >> That pad is 64-bit values for 64-bit kernels
>> >> (and you might be changing it for n32 (which matters) and x32 (which
>> >> probably doesn't)  
>> >
>> > Right. I should change this in a v6...  
>> 
>> In practice we can only use two 32-bit values for any portable
>> extensions. In theory we could use a 'long' or a pointer.
>
> What to glibc and musl have for the pad?

unsigned long int __unused1; __unused2;

> The kernel shouldn't do a RMW that goes beyond the end of the user
> structure - if you are really unlucky it might break something. 

That is obviously true for all userspace access from the kernel.

In this case, musl does put 64-bit copies of the time_t members
at the end:

struct msqid_ds {
        struct ipc_perm msg_perm;
#if _MIPSEL || __MIPSEL || __MIPSEL__
        unsigned long __msg_stime_lo;
        unsigned long __msg_stime_hi;
        unsigned long __msg_rtime_lo;
        unsigned long __msg_rtime_hi;
        unsigned long __msg_ctime_lo;
        unsigned long __msg_ctime_hi;
#else
        unsigned long __msg_stime_hi;
        unsigned long __msg_stime_lo;
        unsigned long __msg_rtime_hi;
        unsigned long __msg_rtime_lo;
        unsigned long __msg_ctime_hi;
        unsigned long __msg_ctime_lo;
#endif
        unsigned long msg_cbytes;
        msgqnum_t msg_qnum;
        msglen_t msg_qbytes;
        pid_t msg_lspid;
        pid_t msg_lrpid;
        unsigned long __unused[2];
        time_t msg_stime;
        time_t msg_rtime;
        time_t msg_ctime;
};

>> >>> @@ -25,25 +29,34 @@
>> >>>   
>> >>>   struct msqid64_ds {
>> >>>   	struct ipc64_perm msg_perm;
>> >>> -#if __BITS_PER_LONG == 64
>> >>> -	long		 msg_stime;	/* last msgsnd time */
>> >>> -	long		 msg_rtime;	/* last msgrcv time */
>> >>> -	long		 msg_ctime;	/* last change time */
>> >>> +#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
>> >>> +	__kernel_long_t msg_stime;	/* last msgsnd time */
>> >>> +	__kernel_long_t msg_rtime;	/* last msgrcv time */
>> >>> +	__kernel_long_t msg_ctime;	/* last change time */  
>> >> 
>> >> Any idea why those are signed?  
>> >
>> > No idea. Seems historic.  
>> 
>> The reason is that time_t is signed.
>
> I guess it doesn't matter unless you set the system clock to 1960.
> Splitting signed values in two is a recipe for bugs.
> Especially since the static checkers (and clang?) don't like you
> using shifts (in either direction) on signed values.

This is mostly about code that relies on the type being compatible
in some way, e.g. you may get a warning for incorrect signedness if
you take a pointer of the member and build userspace with -Wextra.

      Arnd

