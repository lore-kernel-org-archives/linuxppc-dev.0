Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3BF606A333
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 21:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=jq7iqJfm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K22cZbTJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv7dT6t87z2ySb;
	Wed, 23 Dec 2026 08:32:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797975165;
	cv=none; b=O+5eFaq6siupZ5lQa/QDew76pb7+npf5UAfHaIBUfYhDAbLG0+qZWwe4WLj++p+0zp4KWHarBhoEkOEdZ/kSLBGDMW2LU0n628Q2qNIseCfbapVM6ZkdQNQm1Qp8vb+1irHmwS9Ip7iNmFr1V3i+wZmyxKdU7shnrGJU0/hO+Ukkz7ONv7WrTOyBr/l7xTUN5u06K6c+KEErbvTQ90NZNzLnEnp0VdpFge8VYCFLHI4tsyC/ShfGVGFuzE13mEYPAkiNYprtXFxaUyW0UBe6agBXsefMqqZeZ9vNJgBSTpFjeaCudFUEWQQv2OMAOuzeEW0FU/GTkaaqnUP/H3R8Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797975165; c=relaxed/relaxed;
	bh=R2DBDvwmm8P8DL9hcVDw286Gwm0fWj9okRdAWstNbaQ=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=mj1KvkNrfUD0iQ7UuE1EuPX5hafH8cbFH+7YPGe3CgNNTKEMWfSXdOoEez2avZ3HBB1bcbQoVMd0ukqzrnUdQI/dyGsdgnDvO33eDca268kXXJf6U1lqpifoUzpKhSpMVvC3DoZooEtZTaZBm5OxBriU9YfccJy3PQ+SOmbltt1cPxIOJTPlUfZNm8+KV+JFJh8STgfyDzkKPbI0ylrrNJ5YODvCS6aWsRQa9UmY2t/GjzrgmAuM6pMqK2mQ5V8Ssp4jJALLdp7kHujvCsTkWWxpm3QgcKx7+OAuUVytpI/MoS5CAOtoOlAo75Jhw0+HYmb3jKjTjkoerTYTRxjUxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de; dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=jq7iqJfm; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K22cZbTJ; dkim-atps=neutral; spf=pass (client-ip=202.12.124.147; helo=fout-b4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org) smtp.mailfrom=arndb.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=jq7iqJfm;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K22cZbTJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arndb.de (client-ip=202.12.124.147; helo=fout-b4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org)
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv7dQ026wz2ySY
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 08:32:40 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 412971D000B2
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 16:32:37 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 16:32:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797975150;
	 x=1798061550; bh=R2DBDvwmm8P8DL9hcVDw286Gwm0fWj9okRdAWstNbaQ=; b=
	jq7iqJfmgg73PWEK51UaELuZSdxL9TRWDkWoEMhvBdd1UOqeyubqffms+Bg4U6mJ
	w+xkfmPMsjC5fUTaUOqQ1v87wWRJYZUTmsXPLU0c7yMVKuyncOrdOFDG7XTKOkSB
	PEHqvdjN3U9rVRJut4jvniD9ubCJBVgjRoTp7TTLHHCd0AJdwUoZGmxQsYBT0eoh
	uR66H3i9yZmCj8U3mMN4OH3VzLLTRGXt0mwd0lm4/hV1IGaRxp0t3VoMH9hfvWLn
	fPMUNu3pEe/szXGVAw9dX/S9+6FMJMXpzR8rPncVvF+/4uA9cWf2CC48y0jxYW0z
	ni6vHkZqkziQwKsPyNrxbg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797975150; x=
	1798061550; bh=R2DBDvwmm8P8DL9hcVDw286Gwm0fWj9okRdAWstNbaQ=; b=K
	22cZbTJPswJjPjqpUIS4U6pLhMpWPo6ic42BZwW3tuKbGx75NOjMvIz0Fne6dd6P
	q7bQPe72MwjCm/BNITmXE7lvkmaxUoBUe9cVl5hlYGZqAyHKLOUGUG5l/yjhIKpz
	wMtL3/Z+cq3CfD8IFn9jwgEB1Ad1eIvWqnfgYecJ0O1iHfm9iPa6IZt2aR4dgcCi
	5FsndLVHw3/4oBWovxwdR1rm9jeOKdC6I71DnZ9LQj/UCjYGkFBV3GIFy5v5xUlc
	5PrsJu2WhFfJ5y38KT8Pn7q8+B23IKFrll0Hu4XiCd6Kp0us4pG3NBdUWv/XVubZ
	D6U7/Fnc985nJBN4bZ0gw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797975150; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:Ta9htlk1Ek7jGpZ7lDxynnpfhzaYyktqscPTg0CsPhxclDX
	Xo3aSHvHI6ihgdgfxjVX+KIyPWFMUdbM2pmCmJyls8VmxIrBqvmWwasHWLH8SkBQ
	FcFFlwJTCCiLrqY6oNKBIiizq/oHivCRC0iDlzvUEFfvalKoL0F6mg551GSATCIL
	0CJlAPCi0q2ffpLD8ObNW5AMvjY82G+IPz2xtdOBDiLt+U8tut7yl43GdC5m7v1B
	rzve487a9nxThDiyKPhQv0ED5M8HnT1uH7iA6PH81XfnVkkd+RhqoHfZhUVyr/eh
	SRAsX2HYmrkznrdN+VOWxXj9wEtmdeXmpKZIBiw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:g6V7AhBWVGS0gYkWtEk9fmyCTi6jDU9vfsJvJ35rg/Y=:kP1Eewd/C4mV4jYy3+bImTfHhE9eJZed9pHFT8VOLME=;
X-ME-Sender: <xms:Zuwqa6K1w1KRF9BIeWSune9sA4OE0hbhdjbGOwPTFOpVPbaLUFNzpw>
    <xme:Zuwqa8-1attSxA1DJGX9gvpqhVBPO62wzbSpISpB1E7jp1tHngjL7n6zC9oA196lp
    lZymu3h3LP-N6AipiGwYgY-XueJ9m-ng0S3bqv2JH7twAHvWjQ0bCw>
X-ME-Proxy-Cause: dmFkZTG2SYKkNUEmuXHJbWiFxpUsXDvTdrBU93741nN2YeoHZgqB9WQ3X9w1riYD+H1Ih5
    MRGQYy/k6wrtbY1+SO0xFNPFyB/jgMtlRB4kAwcPBZtXK9HLJHIWXHtfVDuCQXSUz7QpA4
    cBtLsJNxK9XkCh5QWD4/FXjRCdwfgdvItSaYeNitrnMmuKgAJ9qvMPQLaNpW+rD47w/USk
    881kA5ldND2JbV0kTMwm7zkdopLXXELXGsKHxUN6ldelUK5hUhffNSU28P5mPqbrRj3lzC
    mDGcQi3FRpsAqtbzSGaVh0wX/wQjsxEGp3WMIVA0mdrMgGURmM6+rflosVYZ7xyFmlxUg5
    8YgeHcP/XN69OzDQPwba52tjWAwTLmnYBBWeVPTZwny0CDhfTCDUy+hBrkx9U3Tqmvpv1H
    FGsKAs9q9U5UocuWvL90NnTY02bMesFkwgJTDJgnOTEXDMF9jWHqH/JJlvGd5Y++crvsqZ
    TZL4PbAo/VcyU6HoiPW3T8LJFCZF2rkZhnuNxVcqbpT5CBhNZFkP/L/QJxhhJO1VSS1g6q
    qNNS2lj7Ay/4X9QArQTrBpqAN1OPw2dUJHxXmek0lBXBDaP/JfElpULetsFvpFWwCSu8yg
    BouMBfhbpqC21KpDiT8kjRfqQCh9gW45shecCtfRV/MovK1Vp5j6YjRHjbCw
X-ME-Proxy: <xmx:aOwqazNARBPXEBkJMGuU-hL0ZPCKH9OPPBAqwm_y7viEnrNyjFjtqA>
    <xmx:aewqaziHdKKlcMqTtwGDwJRC1H8Gp_pjRBjiT5OHPB8VodFu-i6eoA>
    <xmx:aewqa71qCylSoPLcAbAYY6qBpimJAp8idXIpbcwx8tDsldSUvnzZQw>
    <xmx:aewqa4l-hOerAvF0J6SXWeMAmPpS4yTHSG1PK0KrU7GFJL8lwDlW6A>
    <xmx:buwqa308V93Er08vM4FmI8Ce0JaTJm0ltsIZZN6S3--fb62owJA3AnIg>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 180DF32A009C; Tue, 22 Dec 2026 16:32:22 -0500 (EST)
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
X-ThreadId: AH7sH3nyAnZF
Date: Tue, 22 Dec 2026 22:32:01 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Christophe Leroy" <chleroy@kernel.org>,
 =?UTF-8?Q?Trung_L=C3=AA?= <8@tle.id.au>
Cc: "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Michael Ellerman" <mpe@ellerman.id.au>,
 "Nicholas Piggin" <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 "Shrikanth Hegde" <sshegde@linux.ibm.com>,
 "Segher Boessenkool" <segher@kernel.crashing.org>,
 "Julian Vetter" <julian@outer-limits.org>,
 "Madalin Bucur" <madalin.bucur@nxp.com>,
 "Sean Anderson" <sean.anderson@linux.dev>,
 "Andrew Donnellan" <andrew+kernel@donnellan.id.au>
Message-Id: <f32dbfd8-f1f2-4f79-96c8-c68cb56f3420@app.fastmail.com>
In-Reply-To: <47c28667-09f9-457e-83cc-9ab53d863e4f@kernel.org>
References: <aeec8edc-bff3-4d0c-8b9b-0e7b49852cf6@app.fastmail.com>
 <20261222142045.21101-1-8@tle.id.au>
 <47c28667-09f9-457e-83cc-9ab53d863e4f@kernel.org>
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block
 operations
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026, at 20:44, Christophe Leroy (CS GROUP) wrote:
> Le 22/12/2026 =C3=A0 15:20, Trung L=C3=AA a =C3=A9crit=C2=A0:
>> On Tue, Dec 22, 2026, Arnd Bergmann wrote:
>>
>>> Not sure about the reasoning here: EEH is only used on memcpy_fromio=
()
>>> but not the two write-only functions,
>>=20
>> You're right, that sentence is wrong as written. Only memcpy_fromio()
>> goes through eeh_memcpy_fromio(), which looks at the last four bytes
>> read for all-ones. That check could wrap a generic copy as well, so E=
EH
>> is not a reason. I'll fix the message.
>>=20
>>> and I'm don't see why powerpc would need an ieieo() here when the
>>> other architectures do not need any serialization.
>>=20
>> Patch 2 removes the eieio between the reads for that reason. What this
>> series keeps is the mb() at each end of the block, and I kept it
>> because I could not convince myself that it can go, not because I know
>> that it is needed.
>
> According to kernel documentation, memcpy_fromio() are guarantied to=20
> copy data in order, see=20
> https://www.kernel.org/doc/html/latest/driver-api/device-io.html
>
> So, unless we can make sure that this function is only used with guard=
ed=20
> memory, the eieio is needed to ensure ordering, no ?

The same document also mentions that with ioremap_wc() "The CPU may
eorder operations as long as the result is consistent from the program=E2=
=80=99s
point of view.", which I think is the intention here and it is how
things work on Arm today:

- using ioremap() and memcpy_{from,to}io(), you get guarded (powerpc)
  or device (arm) memory and the accesses are strictly ordered
  internally and no write-combining or prefetching.
- using ioremap_wc(), you get a non-guarded (powerpc) or normal
  uncached (arm) mapping, and you get the write-combining you
  asked for.

This may need some more clarification in that document though.

     Arnd

