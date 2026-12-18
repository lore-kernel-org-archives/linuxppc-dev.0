Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02227606A32E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FJrB16+W
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrYBS35N3z3bZf;
	Sat, 19 Dec 2026 03:33:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797611632;
	cv=none; b=TqKS+od9BAafGUkWjqbC+bSZX+zWp4sscb+gRo/EfeBw33BENs7RAUX3GMtVSrLh6QfxZBirAQWxEfU3zOv0mOCUS30jPDXSGgv26fuOSwG+a7QU3samOYxTW+E7J32cnsUOrIeuaOh9Wd75LCaMw3K4O6IHBuvl+ReaL+7bSXViS5SKfkJDVKYUQeZ/F1oNvXih5ctRQReSFlntsLj7rmAL0BAjdEtuJtGygYIzCjoMUsiPldlhbIyQpqO4mDhVWvNaoqznvssSWhQxxo8lMBwh9jxwM1e9qwXYqqk/7qkJPCxQ0xXeoPA66Ai1Yem6MKmkc4xl5+A1E84qejPX6g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797611632; c=relaxed/relaxed;
	bh=QavlH91pA0TbMzlpZ5KggdPkLbdag72v3ZI0uUK7Kwo=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=VdtfnWycv7MM3icHuNU3j0/Z/OzisyHps4uVNp8iUpOYBCwToXB0A17hOZ/pP9or6MwgIOBrkDaXqkEJG3JmOaiEt+Ip6EQoruURROKuX5SZvqgxFTs4Gp6dK1H/kNFJ6p5QaKxNvyEl3bTnvBnIgcH6R4QCaXCuYS/vChLoGuKHWRkHqoL5YERYeJcJGCUDN8jlgCYgJlP1f5sH2Va5rEE4u5OHCkX5Z7esCCi6sIdr81ZGhRKS7pX98MEl7/Mxq4UcPYyFXgFSiuWT4FzH7FOv+PJ99FUcSnapV9deWSuWhr6SFZmFeFrE93KZnUc0ABYmM2HQeXh/4KhfBpheqA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de; dkim=pass (2048-bit key; secure) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FJrB16+W; dkim-atps=neutral; spf=pass (client-ip=212.227.17.21; helo=mout.gmx.net; envelope-from=deller@gmx.de; receiver=lists.ozlabs.org) smtp.mailfrom=gmx.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FJrB16+W;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmx.de (client-ip=212.227.17.21; helo=mout.gmx.net; envelope-from=deller@gmx.de; receiver=lists.ozlabs.org)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrYBQ4kSFz30V6
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 03:33:48 +1100 (AEDT)
DKIM2-Signature:  i=1; m=1; t=1797611624;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:t9CXJ3+V4Sze8hBA6VJ+IMllES2J
   Rhzktan5SQwqEoEkmgz2Qg1VvZwN4aEq8XcUD6CiN5vnOQNuhvduzLqPEBFbfQO6UFZipJjZGCT
   OqdnBT2a1VzXatuA0wmECdezJtrivibcSveoPDSgTjAzJD0lXIEH78LHNXKUAgNDnruRRCPfpXX
   /VpythvpZfXVpZSVK/QMOil+0xiJ6wmWNDngBcPZohOpdpdt6WfmCksxCsyviktTFcHAYC4mUV4
   oBXkOz8YxeyskZzJS0e4vEy2h3lQ5xkgW50rsZVjc8E1xxFHMknWnIEGtxGNlcPKwlE+iKXhfk7
   5Q/6mFX18d/+iw==;
Message-Instance:  m=1;
 h=sha256:
   wHVippdcVdfIPijrj376DYpcH8YbJ8fn3+Y2Hk2/J7Q=:
   xZdfUQy3IZD3XnAyBf3P6vUqHJQykC36Az9utf6vTnk=,
  sha512:
   8F6PDrD5+2LnHBJy+hDQbzMS/GSe6fmPB7WnmvvOWB9MVSQQwi7JL1dpAsqinmiaOZ7Qcovy+X5wQc3ay/zj/g==:
   YraXGfGRhzHkSW0jP5xfj86hIeMb2paWVfvUtgh+c60/veVR1oiEBuIPagU6zwEz4bJQJFNB+478du2JBlj7sA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797611623; x=1798216423; i=deller@gmx.de;
	bh=QavlH91pA0TbMzlpZ5KggdPkLbdag72v3ZI0uUK7Kwo=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=FJrB16+WTFyd6PQ53//fUD8cDMHjuEg9bZeTjCtgTiAoH+ZR4ZbUcT1nhgZYUyPM
	 bf5ySQNVwfIUQukWDkQ4Hw2XewfiT5n1KbLV8NrlnKKS+qOHxe7ycG4MY2UgiJI7R
	 gR7Dv/sm2NyviJsSHDDjZoedn5b+AATsS9Qh8xfxLXe5WUfmqnT6e+89/JfFVDco4
	 2trQcw0FxMaqGB9NP/WZGAocJFLo1MdQpV+ZV7MtvjzWKsS4BNDkdCyZIqEgDuMdv
	 E2SStR/spo24E7cKNhh+xkTFq03QLelIn9xKS0CeOqUJctqUkzE4oQ/fcm80g7202
	 es7eyyIX4Z9yW+4EKw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MVN6t-1xmTMf3vdf-00Tdin; Fri, 18
 Dec 2026 17:33:43 +0100
Message-ID: <b99a975e-deeb-412e-a01b-5c116b9500c0@gmx.de>
Date: Fri, 18 Dec 2026 17:33:40 +0100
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
Subject: Re: [PATCH v5 6/7] mips: Use generic uapi/asm/msgbuf.h header file
To: Arnd Bergmann <arnd@arndb.de>, Helge Deller <deller@kernel.org>,
 Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 Andreas Schwab <schwab@linux-m68k.org>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?=
 <linux@weissschuh.net>, TAKANO Mitsuhiro <takano32@gmail.com>,
 Chris Zankel <chris@zankel.net>, sparclinux@vger.kernel.org,
 linux-parisc@vger.kernel.org, Max Filippov <jcmvbkbc@gmail.com>
References: <20261218130054.3105-1-deller@kernel.org>
 <20261218130054.3105-7-deller@kernel.org>
 <57ce6e05-b169-40b3-825f-8e469429da0d@app.fastmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <57ce6e05-b169-40b3-825f-8e469429da0d@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:UDus82H58OO89/CDzEF60EdkoVo5soOYzrSD8bylFddwBK0eRjW
 dsuXwJNxI0j8kBmAzLCv3+hrskbrSTcK2ezywJAGhZ04l/Cn4J+//tO/OKa4wuvElsHValE
 YpRg4B8lFlLcDovsuUaRyPzZQMbnVG5Gl/pPc2/N40J2E9n6e3gmuJ2VLpwKBqxkB56wIBA
 cAsnwHQmJcl2sKSxGyrMA==
UI-OutboundReport: notjunk:1;M01:P0:bAJf47r0QDA=;0PkSK5bQKK18STIc7BwMiNXeQB/
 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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 17:19, Arnd Bergmann wrote:
> On Fri, Dec 18, 2026, at 14:00, Helge Deller wrote:
>> From: Helge Deller <deller@gmx.de>
>>
>> The generic header now handles the big-endian case correctly.
>>
>> Signed-off-by: Helge Deller <deller@gmx.de>
>> Cc: linux-mips@vger.kernel.org
>> ---
>>   arch/mips/include/uapi/asm/msgbuf.h | 68 ----------------------------=
-
>=20
> I think we should fix the n32 case first and make sure it sees the
> 32-bit definitions that are actually used.

Sure. If I understood you correctly, n32 is currently wrong in the tree?
sashiko-bot complained, which is why I removed it, but do we need
the "|| defined(__mips64)" again as in v5 patch?
I'm getting confused....

Helge

