Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAF5606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 00:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I+XRur4B
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvCqT1RqHz30RN;
	Wed, 23 Dec 2026 11:41:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797986501;
	cv=none; b=AeuOxVRigSYsv3/BsoakVsv37tRvM5ibtrU2J9KJ25NAjqiKjLU55ZLwJNqO21M/DBE4m/9PiH6mcWR0fr77nWjoIza8LuWNP36INmsTCPNuFKhvYNkhUOhmAKOOI9cBh7hzUNp1Ub8mdyAwgFxeM61EFXgPyFcWE/NRaUENg7exSayr8ILAoxm1wruBWEeratAMRz0sqywbD6Z/NHnEvTRvS6DeFFY87W21Xugqtr381s6ezSMJpQ/Que6Ci4XwxRVUVKt/ihG4LxSvsy8Y7jcuI9GaVFuQRfuC+WcuzZNo+g9oYXTavFPK3zN22HKayE0H1Rux9WjPlmsiPH2TMw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797986501; c=relaxed/relaxed;
	bh=+Xq2jH2i75ERGazpJ4rDEPFrhM6p3mHyheBLS6SFPnw=;
	h=Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type; b=MbxIQwZV2cDNkKFpCsUoefyIFC265V6jD5DKZRZKWIFOOKeFsN8jNjBqIuJEQ8gCOkhP8Bt9eimZpw22r52A9F3Tc5jbeeX3UOUkhslQVwfJmQuJsEyotEM4FDx70g++IY151kbQHzqciFqxyPYUPiK6GEr7Y86Tv+sYe60SChuGyD5oxo0uy7yqZhYq97bWMxL/QwdMX2VHyhMJM882lgtnB+V2riFCWfftFis/TofJClsya4LjiT67XCb21MP/mxE4BmWA05nt9+DMoXHoIkUwKesa6pdqVx7fTlBOvgv4e6JUOUn7BdVf2hjUJIS5zfgCRbjh3l0Y6hunH6CDrA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I+XRur4B; dkim-atps=neutral; spf=pass (client-ip=202.12.124.152; helo=fhigh-b1-smtp.messagingengine.com; envelope-from=fthain@linux-m68k.org; receiver=lists.ozlabs.org) smtp.helo=fhigh-b1-smtp.messagingengine.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=I+XRur4B;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.helo=fhigh-b1-smtp.messagingengine.com (client-ip=202.12.124.152; helo=fhigh-b1-smtp.messagingengine.com; envelope-from=fthain@linux-m68k.org; receiver=lists.ozlabs.org)
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvCqS2vr0z30P3
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 11:41:39 +1100 (AEDT)
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 52C5E7A0362;
	Tue, 22 Dec 2026 19:41:37 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 19:41:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797986497; x=1798072897; bh=+Xq2jH2i75ERGazpJ4rDEPFrhM6p3mHyheB
	LS6SFPnw=; b=I+XRur4B1j2fRGTk2i3Mnt0Y9iIWc1ti+zd52aoCy3dF7gKTT69
	EHA4m74NlHX6nGu7JcBm+HJvbrHuuii31shjQiqoQ59jSnsvVT5mgTTtxBu4Take
	Zjxb/Xs3Ns06oXILBQJft6++UG6YexxbwZg8lj1NgH/8HKZlgNnf3ZjRjbO9bbML
	JCilaFcCyPujCdqXBtjRt91Xo9uP1/JtXj+4wYdNdwb8ZhSeMHvZANpoQAI/K3/k
	XZJlghfwe4Yjn9zwsEGXwa0vzG8+9lZ25lyuAth/dQy6XgHTcXuV2yg6IjPGVCcK
	HPlwSqtcSlU00g1RiblnxEbtUkSFubBGVHA==
X-ME-Sender: <xms:wBgra6X3ZbVnmZKP8fmAmIwoTZrMkY7uQ6f1dSTbCctZZTlMOFkS_g>
    <xme:wBgra_4e8h56CLxxA5FGtvebb8k-UlTCE6egj7zplINEm9Kn61jYVUY1Ml6-6DKsn
    oWCXAAtPyjMd8u7B2vleVv1220Rw3YKIe6xia2WseXRb06UmsSBxJpi>
X-ME-Received: <xmr:wBgra1o1jfF-eiaVayAP4qrkNyP873ONYbfbzIjHH0am2Eco_tJqYqa0gp8Zsy62ara29uGKNNoFW2blLv3HKis3wkTD8XKYdas>
X-ME-Proxy-Cause: dmFkZTFPymaN8M6lBq8H6F0b9iLbljqqJSQiILc6XsLOo5l8pr8tbQeDprNW+KLGk9w5AQ
    FKIjVMNmbbvM6V+DJlHgES8HlER2zl+8+gIfpdQAKN42we0IvUi0OAuevbiOMOxgcYKN7V
    YHdYfxNK/+4UBwYrzf4qLLuPNgFk51Jx1qNoxInBQhtHFFExG6DAy3w8xmSoo0wzpVhntY
    UQCiO78Xw5eYyc7g2B5HNM4wJ4cb0Dy2Tnk7MjQ2/IVhK9RtSNkJQ1HSxVhEtaW6CowNxf
    xfl1u0c058uMbTzD+MBU9O3t1l2dmBJTQb1iSLaDuM4xTC3jmhoAMJh6FFfL6+uER2mQX9
    Ja+0Zb4BiUW9V1HOv2auZJ65CTyzF5Pe3gL5miC5HxzT/5yF9fpc9qekcHhMEl4c4Rngx0
    P7aH32tdarCQw5TgDoZ402ukBPlQH9HjmfmRq8Tu+xPZcm09M2yoA2Qqm7yKQizeQ1BjRZ
    ldcLgihyTBwwIj6s004qr12G8ypSA/1KKIYmHyGQ/58fB8cfyQQjJgIVB0iH8gfurdaUVF
    9iwbf/gZt1bnQbqTR25hX4vsGiq3slH7E/QrcbwAuuWB62Cxv8p87Bu6jVi8u2kwCbSItF
    ErbGzxOQTek5Zkj2wzO/9oF57eZsCI7ucYjsNY0t8cNzcSuqHDWMbEIiF02g
X-ME-Proxy: <xmx:wBgraymyNoFCy2RoLrJelNUsDpVyDdhq0iq0mXm8OvX8nMxrgb0a3A>
    <xmx:wBgraxMoLwKYL5L4XcZDzGfCatxI8bUmLij_4f02mIpAPjz-ukB9OQ>
    <xmx:wBgra2MmZ7ZfItpHRwnHuBCo7_G8wdK0zRwuXL9Mc2rwXYxdnoO6bA>
    <xmx:wBgraygm8H50IIuRw_bpSspMmhog8EX-gLiz8fiSIemFJW0cmmxFqg>
    <xmx:wRgra7_cIKy5oP5d6w7BdxCauwkNNOBLuxRtRR1LuzT7RlZ5HJBS3tp4>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 19:41:35 -0500 (EST)
Date: Wed, 23 Dec 2026 11:41:38 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Jann Goldberg <janntasticmug@gmail.com>
cc: Michael Ellerman <mpe@ellerman.id.au>, Thorsten Blum <blum@kernel.org>, 
    "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
    linuxppc-dev@lists.ozlabs.org, Thorsten Blum <thorsten.blum@linux.dev>
Subject: Re: Power Macintosh 9500 Regression.
In-Reply-To: <CAE4y3eLohVYKSd+v5b66XbDANaQt16ZovLwmVgz4UQmjnicvkg@mail.gmail.com>
Message-ID: <9eaa7573-c49d-aa75-c983-d9faaa4a29d9@linux-m68k.org>
References: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com> <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org> <axV66teSWm4kywf_@kernel.org> <6c5c03ea-d151-8d1c-166b-42210a61edef@linux-m68k.org> <b69e0f8d-4dbb-98b5-37ee-4b90016f6590@linux-m68k.org>
 <CAE4y3eKn+tvQQzB4dSaoJuX81AsC==TmHZC4JjW7smrUg0cUog@mail.gmail.com> <CAE4y3eJ7YtiHZngzR1RrWmr0MOYquZ_e84SyFawcLDhEw1NDXg@mail.gmail.com> <28145473-d0e1-a27d-d7ac-748e480c5fff@linux-m68k.org>
 <CAE4y3eLohVYKSd+v5b66XbDANaQt16ZovLwmVgz4UQmjnicvkg@mail.gmail.com>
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
Content-Type: multipart/mixed; boundary=8323328763353475179798649838
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328763353475179798649838
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE


On Tue, 22 Dec 2026, Jann Goldberg wrote:

> On Tue, Dec 22, 2026 at 6:15=E2=80=AFPM Finn Thain <fthain@linux-m68k.org=
> wrote:
>=20
> > On Tue, 22 Dec 2026, Jann Goldberg wrote:
> >
> > > I have finally found the bad
> > > commit. 5580e96dad5a439d561d9648ffcbccb739c2a120
> > > Removing this from prom.c on 6.19 got it to boot.
> > >
> >
> > Well done. 'git bisect' is a lot of work and not always fruitful.
> >
> > What kind of processor board is fitted to this machine? Apple put a
> > 661-NNNN part number on theirs. It would be good to know which one you
> > have there.
> >
>=20
> I tried a few. This machine started out as a 9500/132 with card 820-0742A
> 132 MHz 604. That card worked. The one I mainly use is a 200 MHz 604e. Th=
is
> card is 820-0928-01. I also used an XLR8 Zif Card because I can swap
> between G3 and G4 without needing separate cards. But the one in there no=
w
> is the 200 MHz 604e. It boots the newest mainline as well.
>=20

I think 820-NNNN refers to a printed circuit board. Whereas, the 661-NNNN=
=20
number is the service part number for the assembly. The latter number gets=
=20
used in the Service Source literature (particularly the Processor Card=20
Matrix).
--8323328763353475179798649838--

