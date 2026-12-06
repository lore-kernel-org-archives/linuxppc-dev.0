Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76A8606A321
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 17:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SxwTtVTS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjBtW33K8z2xGr;
	Mon, 07 Dec 2026 04:24:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::a30" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796577875;
	cv=pass; b=OJTtUS456Ofkit/v2yWAMxCxavhD2BRODOQtWDA35d5UDT54ocJyj98X2i2E3n5uo/f3BhyXgrTZ2tGu7h8IkeyxuCIJ5ig2OrWAenYtJAVzzmLRAXn/CYVbQIflX3Jwm7X2pKBKc2VuEi+3y3A2jY+w7buLQ3Y6qDXNdQ0TQR0VT0HLnTXPcvQ36WguEWnZL08J+rCr4LdgLDTezCUaO3JHiPyysnQqZJSSZ09BmzOBFR43V8UOMLvgRXA7RdNcqyaaxuFdMOoxxQUvENjsaEaaC2+APS1mtTs1Nrb5wtdklrllQH5I1L988NrZIahxdgICW5FymjCZOvWuzF7NXg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796577875; c=relaxed/relaxed;
	bh=FtRZJKaUsi+2ENzYQ+Mq8LrQuDJ+erCLKDxQzJjQLdY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=a35vXRaConHl42B77L3gNExhzivjvOtud+T2DfwuFkpTPyHCoarCOG3Nn1mGN9MdCNgRXAIDVuMz4A0DyEHWYxfgK/G4dBeB8dyTTkHXWTFtnNDpj0R3UM1fyHFVpxeNQ067BWFGaVI+b64I+uik2d6zVPHE9nNyAI73K9AChayG+aTeO1uqP2F9F1AwpwmlgMVnOHH6R/JhfPCEe+oVg/3PnS8+tfZGNpt8UDid2RkIpHXN2wSERoNtpsCQDazBh+OI3ajBftuWex9dLMryW8T2yUov/4ZPZWEyA2xW3aG4HN9hcpcwKtj5kIyIWfC55YewvxYJOIdk7Vdifbhhjg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SxwTtVTS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::a30; helo=mail-vk1-xa30.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SxwTtVTS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::a30; helo=mail-vk1-xa30.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-vk1-xa30.google.com (mail-vk1-xa30.google.com [IPv6:2607:f8b0:4864:20::a30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjBtV1qQKz2xGF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 04:24:33 +1100 (AEDT)
Received: by mail-vk1-xa30.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso1437596e0c.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 09:24:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577871; cv=none;
        d=google.com; s=arc-20260327;
        b=JVoIK9TKK9YqfvFeHK2iCsk7z5uRoxoEpLAz3VpTSp5HMjILHsiNqPb+AuoFmnIRei
         uOf6neIqvgYsyW32Rmx961LiGd+fadHFygK+CtNnJgkMNKUgJ9EpFOTxd2dMKFeflbdQ
         Evvkwf9ECTw82hK3r2QTXu94zUFwyzN3TZ7NLj5mETI9wsauYCVtWJH+YYslkWv2UjnV
         bhhKbK0HPSY/2Z4DH3ltWEpx7pg4q1xKgkHGHSLic5qS+LHYbEitZOZNvJ5bDYSpaqcB
         1qLdessqv55gsE3m7Pn1ucAfSZjjyX7mu86HOXhhDb/NEU709tPsxof9N2mnveUCEd0T
         IQPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FtRZJKaUsi+2ENzYQ+Mq8LrQuDJ+erCLKDxQzJjQLdY=;
        fh=eZb+5iQtQ4fzW0vY9HEPU9ElnSkjdJI67hWB+x6Ytno=;
        b=khTnILhn/x/3w79HzFGAkQj7W3qi5FcIlyTUH/mZ+kQiauwQ3Unwz+LvEtRPhSpvNV
         9Ewk5Del5dKVEnycOyCSU7lcvmnS0tQB71LbRAheg1l5QIEIwXaKDDjNG+eMQGa2M6CH
         2gMSJbUVhtc+5KiUG9FG1gwX6VB+IqjPWaGUf/SGtPiCBq0NhpBnMOJyTiLpU8klGehM
         GqmJ3enCDUgBj0F+RoJfp/Zkt4zh26J8K3mJolVDtpqdRkohOoF7fPGZ1fAQdDiGLYgH
         b7mfIelPEouq1yKURdqQPqS5xBs2JxbECZtGg3e+sKHs3vBpoFb/J4AMecO0TwG/aiUx
         W2hg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577871; x=1797182671; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtRZJKaUsi+2ENzYQ+Mq8LrQuDJ+erCLKDxQzJjQLdY=;
        b=SxwTtVTStC7W5ez/zeTeyyFRyVaf2qMHsZK3+Pq4i7uDkRliQA4kwbuFs5KKYdUbIg
         RqgEAa4u5LJ7f9UXwh+DvZDY4oyCPuP/29A90dUJ96YsrMlu3BCHPOaaDOPKIeIyvJkb
         ZJRo+kV5GJK0XqKNMhd1hPfAAGBanLSpe/yOIeFG6gg3Ovd88oaLaU566HCGlwusEsij
         mdm0Vdfm5T/YfOvuVpYLdeb0sIBIFSgpYGHGRN5vVnKc7/PMWk2XWy3LK1n0FUNEUJnc
         cB1KNnSEbBlXbr5Uz/t1vpcpzMyP2vJorv0w1R4jvcQk6IQjU7nSjkzJ3RSLtVz0FHJM
         0eIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577871; x=1797182671;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FtRZJKaUsi+2ENzYQ+Mq8LrQuDJ+erCLKDxQzJjQLdY=;
        b=Tr3nasur6o59xkWWuBAEFWHGmE13f1Eh7RoxTVvxHziqLJdLWrasV7Y9vs76nUBu00
         lR3MhtXVGhxSkdLd/odD3PjecIpiJEntzDyHKC/3N3O0jfLq/zMnPZPePSMjtq7XBCxl
         dOKG859t0/buIGL80KF415MdSDEkKZkZYiv9fYdscR8LqQzMsKhurmJf6nHA7lwat5kM
         85QI/FdS7AAtiwZbK0usq2hlf2bbVU7kijiit7qHVqKH46o37K8fpoZ+gBP+e5873kUY
         R8EWc+uSXix3byP6KLlCWWi5QYoLybN7HDXGelH3xr5vLoArmtrU8ZNylLV6udHVzCAj
         X5/Q==
X-Forwarded-Encrypted: i=1; AL+hErGft4Y1e/BaO3j7BrbU8j4n37IaSzP7hfZhPX0dI5HEAuNp9ouFIFVhuV+q2sPv0uck/OXzeG8sMCzKMZY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/q1I21LMFOe2ZRryEyeSVKpcf4ocgtvcaiPfUQVrzJSkI8zk7k
	aXYk2wgXjc4pTvdGJTdVNVTqAMx/G5Bc2a6F0gylLBY7uj5J1dboZ0pVGLNkWVhlpfb34kn9LTe
	YcO94/kOSLaEZAph49Zont27RSGDJeFo=
X-Gm-Gg: AZFdTZdNXwFzoYZm/CYU/Ge5HGa2Lk2G99I0GiaHdD6GljfAcfe93+xtlIQ2sMl+ld+
	DcgfnVU86kvtt7MRCDsayZGDY8tRQm0BuVc41j3qxN5jN/5nJtYf1hnH5vOy+Q1vaxALImjLr4Z
	NSz6xI8SjIGhDKYa/f2pKXGuxeQ7IgPJ+lJ4j9CVnyv/dXA76/fJbsM8v2PcikozopSrvuvtP90
	l+IU+kQgpaYoNqNCtOqAV+7YLw+QxRQDYqzBMF7mPpBJrZOYiXzqg52TZn+br8LsiX15KXF8HWy
	oqxJO7Sppxd+7daKujPD+94dPi0OgBnocW315ofmJRIKQAS58DjZNCV9zFi1gMIIxHryMCCWHxy
	DOhytj72GbP0uv4AyPw7D6qVnbYLpinyzcCiumYv0RH2RQkpJHRWFfpobClvnh9Lnu6zxdQ==
X-Received: by 2002:a05:6122:3d11:b0:5f0:145a:1b5d with SMTP id
 71dfb90a1353d-5f01ce9682fmr7104861e0c.8.1796577871198; Sun, 06 Dec 2026
 09:24:31 -0800 (PST)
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
References: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com>
 <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org> <axV66teSWm4kywf_@kernel.org>
In-Reply-To: <axV66teSWm4kywf_@kernel.org>
From: Jann Goldberg <janntasticmug@gmail.com>
Date: Sun, 6 Dec 2026 11:24:20 -0600
X-Gm-Features: Aa3M54r-EA637aIAE_fjQ3iHAshEc7vSfc_jEsJjwJQ8CiZEh7AF2Zt7xgXUwaw
Message-ID: <CAE4y3eKxhUQyT4bAiQgsQscUtLAwn8PuYhaNdGNgmFW6_fZfZg@mail.gmail.com>
Subject: Re: Power Macintosh 9500 Regression.
To: Thorsten Blum <blum@kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Thorsten Blum <thorsten.blum@linux.dev>, fthain@linux-m68k.org
Content-Type: multipart/alternative; boundary="000000000000d301a10661fa6125"
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000d301a10661fa6125
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This broke after kernel 6.6. My 9500 has a G3 upgrade, but the original 604
and 604e do the same thing. Even after disabling those, it still crashes
early. Just a black screen instead of preparing BAT. Drive activity
completely stalls. I use a modified pmac_32 config.

On Sun, Dec 6, 2026 at 9:10=E2=80=AFAM Thorsten Blum <blum@kernel.org> wrot=
e:

> On Sun, Dec 06, 2026 at 11:21:42AM +0100, Christophe Leroy (CS GROUP)
> wrote:
> > Hi Jann,
> >
> > +Thorsten, who is our powermac expert nowadays.
> >
> > Any idea about the problem Thorsten ?
>
> Disclaimer: My pmac experience is mostly with G4/G5 machines.
>
> > Le 06/12/2026 =C3=A0 01:38, Jann Goldberg a =C3=A9crit :
> > > Hi, I have tested kernels that range from 6.18-7.3 on my old Macs. My
> > > Beige G3 works fine with BootX and gets all the way to the shell. My
> > > 9500 gets a hard lock not responding to reset or NMI at Preparing BAT=
.
> > > Most likely down to MMU. I am having trouble figuring this issue out.
> >
> > And before 6.18 is worked ? Are you able to tell from which version the
> > problem started ?
> >
> > After printing "Preparing BAT", bootx init calls btext_prepare_BAT(). I
> > can't see any functionnal change in that function since 2005.
> > However maybe this is not the problem. Because that's the last thing
> bootx
> > init does, after it just calls __start().
> >
> > Do you use a given defconfig ? Otherwise can you provide your .config ?
>
> The machine specs would also be helpful in addition to the .config.
>
> > Do you have CONFIG_BOOTX_TEXT ?
>
> I took a quick look at the code and would try CONFIG_BOOTX_TEXT=3Dn next.
>
> Thanks,
> Thorsten
>

--000000000000d301a10661fa6125
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">This broke after kernel 6.6. My 9500 has a G3 upgrade, bu=
t the original 604 and 604e do the same thing. Even after disabling those, =
it still crashes early. Just a black screen instead of preparing BAT. Drive=
 activity completely stalls. I use a modified pmac_32 config.</div><div><br=
><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D=
"gmail_attr">On Sun, Dec 6, 2026 at 9:10=E2=80=AFAM Thorsten Blum &lt;<a hr=
ef=3D"mailto:blum@kernel.org">blum@kernel.org</a>&gt; wrote:<br></div><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:=
1px solid rgb(204,204,204);padding-left:1ex">On Sun, Dec 06, 2026 at 11:21:=
42AM +0100, Christophe Leroy (CS GROUP) wrote:<br>
&gt; Hi Jann,<br>
&gt; <br>
&gt; +Thorsten, who is our powermac expert nowadays.<br>
&gt; <br>
&gt; Any idea about the problem Thorsten ?<br>
<br>
Disclaimer: My pmac experience is mostly with G4/G5 machines.<br>
<br>
&gt; Le 06/12/2026 =C3=A0 01:38, Jann Goldberg a =C3=A9crit=C2=A0:<br>
&gt; &gt; Hi, I have tested kernels that range from 6.18-7.3 on my old Macs=
. My<br>
&gt; &gt; Beige G3 works fine with BootX and gets all the way to the shell.=
 My<br>
&gt; &gt; 9500 gets a hard lock not responding to reset or NMI at Preparing=
 BAT.<br>
&gt; &gt; Most likely down to MMU. I am having trouble figuring this issue =
out.<br>
&gt; <br>
&gt; And before 6.18 is worked ? Are you able to tell from which version th=
e<br>
&gt; problem started ?<br>
&gt; <br>
&gt; After printing &quot;Preparing BAT&quot;, bootx init calls btext_prepa=
re_BAT(). I<br>
&gt; can&#39;t see any functionnal change in that function since 2005.<br>
&gt; However maybe this is not the problem. Because that&#39;s the last thi=
ng bootx<br>
&gt; init does, after it just calls __start().<br>
&gt; <br>
&gt; Do you use a given defconfig ? Otherwise can you provide your .config =
?<br>
<br>
The machine specs would also be helpful in addition to the .config.<br>
<br>
&gt; Do you have CONFIG_BOOTX_TEXT ?<br>
<br>
I took a quick look at the code and would try CONFIG_BOOTX_TEXT=3Dn next.<b=
r>
<br>
Thanks,<br>
Thorsten<br>
</blockquote></div></div>

--000000000000d301a10661fa6125--

