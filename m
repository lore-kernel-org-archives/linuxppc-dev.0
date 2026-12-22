Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8A3606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 18:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnD6ii+c
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv3S64GPqz3bb6;
	Wed, 23 Dec 2026 05:24:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::936" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797963862;
	cv=pass; b=L6rFAL9ebpBPVKslsQlZCd2uR88MSYtHeCM7WeZD8RY01xlCRYn/wzowaz2X2fDvJniMXV0ogNRXUpxNYF4wPjwU2rVldFaz8QRblRVwqKizpflaAeMvylnrwu7DxWplAJa6e9hCBdw6NNxacMgtpKB/C28h9X5e31vHzZQRopvdVkcaI/LOMetv3abnF4Z2jgWrnzEgkLIyPxBl3W5Ts6qkbUmHDIgWgszEzX0hq10p4eVb1zkntCtKGg2cq2PxFIPR+bNAFL3sSHpgNK50TTswmLDCJnLMejs0ylFUQOlt/WFVB9qkGzLCZPkQ7k3jNwZNuKMUE5C7VegH60GIag==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797963862; c=relaxed/relaxed;
	bh=YfdxXZN0Hl+hpqh6HtXO/JYd9caUPVyrbGSTf50u2iw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=UyfbEme725kwZtOO3CZfPpF2cR4kytyI2tu19b6GWp6OZramfY3boxkAYGoi7IgCp/TsNrYYYceecq1A5tLP6jnzzrpCVL+elj8SFg93ky73eFQgUGRI4X55vdAaxCQv7afB4Reew/Hie3sSIduAYH3aPJKB9/UJ2/UqZH2hXvSuX19hlH1WWJCRGeMoenU5KEJIWC/BjNukccKHHIkkbeCAFGquiwSi38F5z/4WAHCCJR5cbOxt1cYEHd7b/Qhce10mhIUr7oS5YHRzJCu5bTnx0j3WuWWdRAShP8U0ExO0geeeYj8rxiEvq3ma9V5yQ20YhIG3zNR6BPG+SK2uOw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnD6ii+c; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::936; helo=mail-ua1-x936.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnD6ii+c;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::936; helo=mail-ua1-x936.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ua1-x936.google.com (mail-ua1-x936.google.com [IPv6:2607:f8b0:4864:20::936])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv3S447kBz2ygn
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 05:24:19 +1100 (AEDT)
Received: by mail-ua1-x936.google.com with SMTP id a1e0cc1a2514c-9a35fe7a00dso234656241.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 10:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797963856; cv=none;
        d=google.com; s=arc-20260327;
        b=Bj5Rx/2kAjBZSB33M/X7aVIu+gm3v1T4mOKDJkIyVr56MUTgzKSlPPcVa3xAbeb2Fy
         W17QkTN8HuipXEFGXzGHQhEwPooClIxNmXnd/Y1wQUBBwE4CmbuCGy8MEA08npEE7cQa
         jMWqEpqssk10zeEZ15CsmezKfS1OKvt1VSeAx0OEKF/kMkiH8pOwD0xbD1hr4dbQNrC0
         NDc/rzKL7jzEEiusDDT+IHYVwVD5V9EvGGEVkC4zG29RZWWjr2XV6tOvPdDgBXeVlc8Y
         WZE+TdD3K9HZkI5Vp3h3XiM94TxtSyfsqU9FOpbSrV2xUDXU2qlwzFpU0fG3X/Dk7+Sd
         o9mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YfdxXZN0Hl+hpqh6HtXO/JYd9caUPVyrbGSTf50u2iw=;
        fh=imIP8AlDtSW7O7F10vf+5vfjqNm0Gerw9kWQkthOQ2c=;
        b=MkuDi4t4H+GpsXu3GKgKb2vihBY3UFjoeHgD33XCfiztF/7dopHTmFXMAVe9rmobYn
         LIDklSfugAH7eJu9mLX02y9z+7M4H8ygapiHkKJVoNxSXO3puCqdR30hrXOjDPESFrKC
         300IDT9q4rkh2iGJXtfWww6IHPW2ifnk4PQ2p1aDfi48ZaxPViHOM5hwwTEFW7zTa0Zd
         eitPL6NByz8bqgVHmGj07jnzeL2WhqfWbV18HZAMpNmRbcxKrMMnj8UMCphFsVESmFRq
         ZCA0rRrL3tHpYCdyuyohSzxgSEltIEgITBMP1OL8HWF2kEz6J9T9oSX6l3k/SUBHo/LJ
         958Q==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963856; x=1798568656; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfdxXZN0Hl+hpqh6HtXO/JYd9caUPVyrbGSTf50u2iw=;
        b=NnD6ii+cxUckUzdyaOzKeMkAh1IMSLSbkD0lHjJyGhEh3QPIR7Wt9FZTCpssLwTljB
         /9+/S5WB4GBPu4Q/owLdBS73gfp8u1K/w2gwyyUqvbp4tITMxkVSW8ofWXgtorZXtckx
         i2CjNoE1UlToNV9SHlS1pcnzegFxR1bKK5ePgcEY2HcO3wH7ApVvvvS5jVCMwyKd8a8K
         J06ejQXkx4ADZx8fPgCp+tkGl26JtjQQLUHoVsrQbRCWwXy/gSkw4523jldazbjGxfIu
         ZVCF3LDCk0gzRUtIwtP6+SZr9DKOKNLjlruJ6uG15Yd57kWIiuT61SrI3ffpnGShQkp9
         Bzsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963856; x=1798568656;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfdxXZN0Hl+hpqh6HtXO/JYd9caUPVyrbGSTf50u2iw=;
        b=jl+148QQrwDSt4LvvnSCzRqzRHmKpJBdJA6QZmjiZEAuc8tocDAHiQgX1wZbWpHlyr
         d0aUYyw5gbhbErnLPGRIiHqxSkwC2EmAGXHM8Oz8pcHf47KSVq9y0WIme9E9oXaHMbJ+
         RbOfCGX77XW3qeTpKORUgPKTI5kwjetwlrMsKx4f1yN2nIG3SFG8QyZtC49I5EkdlfAa
         wBcjrDutAqEj4UTazX6ipZv5+iZp72KJoI6KuB5HZZbFf1kg7p+W9A0vgCZBLeEhPF4X
         R/VYyzzk9HaVZ2BBnSi158k1JdkYrJUks/8NFP4a9jrxW4t2orStQyhPI5DMru37n6uc
         lY9g==
X-Forwarded-Encrypted: i=1; AL+hErG2MXRYB8JzV6TyZ9uzG721uRajjThjx5055LIvgiBCMm5QovG0PPS6Dl2irSG16M3biisR7wn3LsR0hoE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFQHGBrUYtDo5rb5BQN6oh8FxEb/U1/T8onjAxUnqA6f+7UVam6
	SSWMuXCJTbMuM2vRxNMxk0T3v1zW0V68xTT/YlcC7PxyuceQG7b7TKjpoUXjh9LelcnzqcodtVO
	pKZTjHE0y0ipRkIoRMafNOTh7bgwUzTE=
X-Gm-Gg: AZFdTZeNgu9NeQ6VhKWEz416vC2TZn9wggqVDCmBLoBRXvMju2ttKPZ/K7fZYqnGPAJ
	xVJRgMG0LxOnV1E7kpFKMv125J6pOGFtHZGuLxAsaxD0w5sexqFQvJ/muxzRcOT+RnWXDckRtCA
	G+qB/dQY37M2AJIJsPMwYIBqtvWjXPy4ADITwqzEmgee4KF6D9ziQkbbM5V7LX1WPeeoBjV42q3
	e7VgLk0pgVMgdHDZB7yNg95gvmlYQT7bNK8shR/H79FkkgytTHZPq5mLRoMp8TGN3FRsGZ3VBb8
	gV7IELEQiYtK1Gwrx1vGtinmP5LG1z0V/AkbmMM1AKplP5eftF8WHQYPF5Vu7WoTuZIynOE7M24
	4RgBye/sgdW6GqVHd84hPBoow724S2SzXsOb1FKkbo11JA4mMEm/51382ktTxKV90JtdIZxM=
X-Received: by 2002:a05:6102:80a9:b0:7da:d322:117b with SMTP id
 ada2fe7eead31-7ddc00c55f5mr863087137.24.1797963856297; Tue, 22 Dec 2026
 10:24:16 -0800 (PST)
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
 <6c5c03ea-d151-8d1c-166b-42210a61edef@linux-m68k.org> <b69e0f8d-4dbb-98b5-37ee-4b90016f6590@linux-m68k.org>
 <CAE4y3eKn+tvQQzB4dSaoJuX81AsC==TmHZC4JjW7smrUg0cUog@mail.gmail.com>
In-Reply-To: <CAE4y3eKn+tvQQzB4dSaoJuX81AsC==TmHZC4JjW7smrUg0cUog@mail.gmail.com>
From: Jann Goldberg <janntasticmug@gmail.com>
Date: Tue, 22 Dec 2026 12:24:04 -0600
X-Gm-Features: Aa3M54orG3RP-hj9HWu6-e3gqCHWzzolPTsIslZLKNJULGHaLvZOQ5u0WaHKIik
Message-ID: <CAE4y3eJ7YtiHZngzR1RrWmr0MOYquZ_e84SyFawcLDhEw1NDXg@mail.gmail.com>
Subject: Re: Power Macintosh 9500 Regression.
To: Finn Thain <fthain@linux-m68k.org>
Cc: Thorsten Blum <blum@kernel.org>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Thorsten Blum <thorsten.blum@linux.dev>, mpe@ellerman.id.au
Content-Type: multipart/alternative; boundary="000000000000f9459706633d14b2"
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000f9459706633d14b2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I have finally found the bad
commit. 5580e96dad5a439d561d9648ffcbccb739c2a120
Removing this from prom.c on 6.19 got it to boot.

On Mon, Dec 7, 2026 at 2:36=E2=80=AFPM Jann Goldberg <janntasticmug@gmail.c=
om>
wrote:

> It won't compile after the cherry pick
>
> On Mon, Dec 7, 2026 at 12:23=E2=80=AFAM Finn Thain <fthain@linux-m68k.org=
> wrote:
>
>>
>> On Mon, 7 Dec 2026, Finn Thain wrote:
>>
>> >
>> > On Sun, 6 Dec 2026, Thorsten Blum wrote:
>> >
>> > > On Sun, Dec 06, 2026 at 11:21:42AM +0100, Christophe Leroy (CS GROUP=
)
>> wrote:
>> > >
>> > > > Do you have CONFIG_BOOTX_TEXT ?
>> > >
>> > > I took a quick look at the code and would try CONFIG_BOOTX_TEXT=3Dn
>> next.
>> > >
>> >
>> > CONFIG_BOOTX_TEXT=3Dn will get around a regression that appeared in v6=
.7.
>> > But that got fixed in v6.19 with commit b94b73567561. Given that v6.18
>> > thru v7.3 are also failing (as per Jann's bug report), there has to be
>> a
>> > second regression. So I would try this:
>> >
>> > $ git checkout v6.7
>> > $ git cherry-pick b94b73567561
>> > $ make ...
>> >
>> > If that works, Jann could bisect from v6.7 (good) to v6.18 (bad),
>> > cherry-picking at each step, in order to find the second regression.
>> >
>>
>> I must correct my advice: the "bad" end-point should be v6.19 (where the
>> cherry-pick is redundant). At this stage we don't know whether v6.18 is
>> good or bad, because the cherry-pick wasn't tested at that time.
>>
>

--000000000000f9459706633d14b2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"auto">I have finally found the bad commit.=C2=
=A05580e96dad5a439d561d9648ffcbccb739c2a120</div><div>Removing this from pr=
om.c on 6.19 got it to boot.</div></div><div><br><div class=3D"gmail_quote"=
><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 7, 2026 at 2:36=E2=80=AF=
PM Jann Goldberg &lt;<a href=3D"mailto:janntasticmug@gmail.com" target=3D"_=
blank">janntasticmug@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex"><div dir=3D"auto">It won&#39;t compile after =
the cherry pick</div><div><br><div class=3D"gmail_quote"><div dir=3D"ltr" c=
lass=3D"gmail_attr">On Mon, Dec 7, 2026 at 12:23=E2=80=AFAM Finn Thain &lt;=
<a href=3D"mailto:fthain@linux-m68k.org" target=3D"_blank">fthain@linux-m68=
k.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex"><br>
On Mon, 7 Dec 2026, Finn Thain wrote:<br>
<br>
&gt; <br>
&gt; On Sun, 6 Dec 2026, Thorsten Blum wrote:<br>
&gt; <br>
&gt; &gt; On Sun, Dec 06, 2026 at 11:21:42AM +0100, Christophe Leroy (CS GR=
OUP) wrote:<br>
&gt; &gt; <br>
&gt; &gt; &gt; Do you have CONFIG_BOOTX_TEXT ?<br>
&gt; &gt; <br>
&gt; &gt; I took a quick look at the code and would try CONFIG_BOOTX_TEXT=
=3Dn next.<br>
&gt; &gt; <br>
&gt; <br>
&gt; CONFIG_BOOTX_TEXT=3Dn will get around a regression that appeared in v6=
.7. <br>
&gt; But that got fixed in v6.19 with commit b94b73567561. Given that v6.18=
 <br>
&gt; thru v7.3 are also failing (as per Jann&#39;s bug report), there has t=
o be a <br>
&gt; second regression. So I would try this:<br>
&gt; <br>
&gt; $ git checkout v6.7<br>
&gt; $ git cherry-pick b94b73567561<br>
&gt; $ make ...<br>
&gt; <br>
&gt; If that works, Jann could bisect from v6.7 (good) to v6.18 (bad), <br>
&gt; cherry-picking at each step, in order to find the second regression.<b=
r>
&gt; <br>
<br>
I must correct my advice: the &quot;bad&quot; end-point should be v6.19 (wh=
ere the <br>
cherry-pick is redundant). At this stage we don&#39;t know whether v6.18 is=
 <br>
good or bad, because the cherry-pick wasn&#39;t tested at that time.<br>
</blockquote></div></div>
</blockquote></div></div>

--000000000000f9459706633d14b2--

