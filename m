Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E76606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 00:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNS7a6/W
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvCMD4KFhz2xLs;
	Wed, 23 Dec 2026 11:20:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::a2a" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797985240;
	cv=pass; b=BFIZzI8rAz2f/HZOCJdIldf04bS7hi0STMhuCqizBDJzRcS8Oe0RWSvu/Qnu3ibZLoOvX0mR+luWxM8okAPhLNNgz6/slvMB/3hLyGjmk8Dmw4egcYckOhVFVDhHZIovhe14Yy7V4cqT9jXO2lArYIUsxSfSfs9Pox1x6U09GilybiZfYMfdUVDwupJpQTXnYiwtV6OptM9cgo1YrRf96FbWI8HajapbKke5E9AQVThuIfc/dbu91l2/Bqkycl1obKyoorhed+vI0LxA6AAM+O34jOcMIgL2Rvrsn/HYiNtHkgxEyOqfXy1nfEhJCfu+YJswj+KO/DvHhWqr2OY77Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797985240; c=relaxed/relaxed;
	bh=wKjVfSX+4U+NRr6yHsMagYMyetiXmrScbv0gvrwZqPU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=QkDWSxJCKudODPv7uLK+d79gOkCClFHTtfyF425FzQiqU/i1VXkwTtfbUCX89uYBMifQ6nRdB9//qHEOrP76l1FYbHv0Klpc5tSdpst6+ImpvfzM41FhSvZrf8CDp7x0FGTEN+V2PNNrMj/aT0r+BLVbZzjAnb7bybRqKKv3WigrWjoUnjxegU6sRKuaooBn03PsAxG3+X/9aPCrqambAje+ROsQju9U/JkWgifkcXHUphCvDPOKtS7MbRlVUlQOVRnn2o01qSXj96gTevIrplwKZ4dVKybPvCyvbPQ9qB5aLh9fPbULzZe9WUbWOu0FLojsN+fZRsHlrekaSz0NAw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNS7a6/W; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::a2a; helo=mail-vk1-xa2a.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNS7a6/W;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::a2a; helo=mail-vk1-xa2a.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-vk1-xa2a.google.com (mail-vk1-xa2a.google.com [IPv6:2607:f8b0:4864:20::a2a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvCMB4xTBz2xKQ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 11:20:38 +1100 (AEDT)
Received: by mail-vk1-xa2a.google.com with SMTP id 71dfb90a1353d-5f04b691931so418417e0c.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 16:20:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797985236; cv=none;
        d=google.com; s=arc-20260327;
        b=Bm9TdEXykcjWyAMBMvkUfjMlJ1fkxkOee1nVPeLZjuOJFZZ2gs4TlZlrUx2Fe7xAhR
         3kEC2pBfvnJYauBv8yFvw4+DzH1Nc+CSHFJZZZNVeBMRn8Z3CuyDHkS42zwmGCh0lqmZ
         nF6FzuUd/tYk69p50ivFHo3T7xpdPniIa/LlsniLYKpIcqj24ZyB6yg4m2hC440k9WoH
         khmW7Hb7weswLTluqpOloZCA1o6laMA2qelOjdBPBYO8URwCMo26WhwnQhQ2f7TMT+0C
         fQCUUC4t4/xfnw5QAVnKlfS1ysf6AaAMiT0jgmbpOoQ6PDpdWed2c457Bdd30Mgps+BE
         21WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wKjVfSX+4U+NRr6yHsMagYMyetiXmrScbv0gvrwZqPU=;
        fh=wzn1kjig2uEXdmdgrpOMpbttFPaiDZ9fwPy2nkKS4+Q=;
        b=ilXUCo222hidl8/XpxGQO8FkXBBqHCs1ahOxxvBRobRyVY0l3ftbaL2zHmUPWO+ccO
         VTZmLDjzsXoJE7DeKMmUp1BFTg/kg53o6RYEJ+xesXGlf4FYD7qLmOmYY8pCdZFC8IkY
         d7ZsnRFdjIseM16maTVgGbfMW9oKZzfFsLqw4fE4sk0JtaqfoUP6dcWlR3v+FNzpdg0/
         4bvmn4fqGlP5PlPO/FP4rRm4u1u6fo7Md3NQ9p6nTsl3iHpOOIEFjPWP35RURQTN57M+
         lWP3VJkIJvs1N8BTRPNagbUNKx+V4Gc/S/woPsYXF2sdrb7u5OjSkJDgqOD2NuugxbcV
         rjJA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985236; x=1798590036; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wKjVfSX+4U+NRr6yHsMagYMyetiXmrScbv0gvrwZqPU=;
        b=yNS7a6/Wim000dsWTHJ9ll0SWLl6l3gXNM+Ma6n2VF9xxJGiASj/PkvJeTVnIid0Qq
         GNxIpaBUlgGVLqnzqLJoZCydnHgKFa0CG1JH1/Y6ZCrLGn7ETd1CnYkrE/oEhmdyEzGr
         hfWNlG+RJsIADCbxdRz3QCB6dCoyQY0fw9+rpD8P2tHUZGgmmXeBzudRI+9CdnPo0wgr
         67xxgdhCDWF8YhIk/pIPTQ46NMsVC4Wpdu9geE3jUWcUva38DRE640azZ53HhqC6TeWt
         JXbL2kLAz/zdnf4hwLtS+jOzvWY0LIn+C1/HMrP/SPowslpJ5FnyvEN9ON8672GLz2xt
         rrYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985236; x=1798590036;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wKjVfSX+4U+NRr6yHsMagYMyetiXmrScbv0gvrwZqPU=;
        b=VZUwuX/soiIHfX1Jx050enNxczEdoPBZSQoXg7cr/CYc4e7RB8jOomyiOHHYwd8L4B
         h7DV8tmu/LtSYo72ooFEvJfjx4/Vlc0ZGAczviG+ZU58MrDb9Nh1ypqKiD8dBiyGYCSy
         vHQ/6qR40Zy+88GRwgwFahxRtE3eD3YEt+PPYZ/tWbO6ENHYNRg6trjzyf7mKO3qtl3b
         /hahzWAYc7ruhPmNedJzsY2bSOAqYnpWMtDml2ckTDMQqJHGLqjjRuaRiJnaWYK5ianO
         o+p89+xBwWkpCgLNliy6B+/NcN981fRbVW0GK1Eyengr2XGIzbLmo+Bao2EgUndK5Pol
         F+XQ==
X-Forwarded-Encrypted: i=1; AL+hErECwG9lonxCaQjb0lSq2A5r/BwRz0RKGaAAyr6VZcacZ+ZO5zZNKaly/Sz5CBPoTOT9PiXtFijK1Jpnqxg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGim7JrlN8hl8f68TgAb8nVEJbN8pUbVP7iAcSlMeQmr8v1MJ4+
	ZuPpYTK9fYLWMt0gl8sTqMbL9ZZD/wU+5VqWh+upohwAcV2UqwQ3qwwzMCwKxebwN0dkaYx+Zno
	RJyBgp3Ad5HwTNP8YCQuTy+Za3K8yVj0=
X-Gm-Gg: AZFdTZfLrRhWgOooqmLHNbPXYXEeU0U1Jhp+v1uO2/XlSpM31+e7B2Op3lEgqGvL5L6
	oc8vXSjSKiSIWTZjFOCa7COzgk+/MJWCYk9GzHMXIokTksaoh5otXAAQ624ounxeslNQHzovqFa
	nROMZw+lcCrKyV9mUY6LiRjGXZ+7G3giIsVVHXtBJm1k+3ZoEWX1MUO3WchWX1JZ65Dg+V24UKi
	osb2IWxUMYigv/P49q2XNU9GoNZBBPuXYzCb3X4s9+psVQCeTcuVqCyjEEQQJOPAnSGYP1YqHNE
	BJyip/CUB3GB5X1Ef0si3u4McSoWFhmoxDe7niSbHB5o8Qz5GHcSsdDvHhvsmsIksvaLFF4+jsR
	73l+u/v2CQBHfVEQ29tOlHdKgIuUTzeruXBqMErDjWJ2JfJTok9FWACXKo95X5zo80Xqo9nWRBJ
	GhidsYIga3wYFSMQ==
X-Received: by 2002:a05:6122:3291:b0:5f1:cb48:3f54 with SMTP id
 71dfb90a1353d-5f1f4be1722mr1576486e0c.16.1797985235592; Tue, 22 Dec 2026
 16:20:35 -0800 (PST)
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
 <CAE4y3eJ7YtiHZngzR1RrWmr0MOYquZ_e84SyFawcLDhEw1NDXg@mail.gmail.com> <28145473-d0e1-a27d-d7ac-748e480c5fff@linux-m68k.org>
In-Reply-To: <28145473-d0e1-a27d-d7ac-748e480c5fff@linux-m68k.org>
From: Jann Goldberg <janntasticmug@gmail.com>
Date: Tue, 22 Dec 2026 18:20:24 -0600
X-Gm-Features: Aa3M54qYuiXd-tfyyX3-vGHsmgEKaq3a4A1a1Y3Zvgspxn1MaC7VaHvBpJ2Uzso
Message-ID: <CAE4y3eLohVYKSd+v5b66XbDANaQt16ZovLwmVgz4UQmjnicvkg@mail.gmail.com>
Subject: Re: Power Macintosh 9500 Regression.
To: Finn Thain <fthain@linux-m68k.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Thorsten Blum <blum@kernel.org>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Thorsten Blum <thorsten.blum@linux.dev>
Content-Type: multipart/alternative; boundary="000000000000476ba20663420fc4"
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000476ba20663420fc4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I tried a few. This machine started out as a 9500/132 with card 820-0742A
132 MHz 604. That card worked. The one I mainly use is a 200 MHz 604e. This
card is 820-0928-01. I also used an XLR8 Zif Card because I can swap
between G3 and G4 without needing separate cards. But the one in there now
is the 200 MHz 604e. It boots the newest mainline as well.

On Tue, Dec 22, 2026 at 6:15=E2=80=AFPM Finn Thain <fthain@linux-m68k.org> =
wrote:

>
> On Tue, 22 Dec 2026, Jann Goldberg wrote:
>
> > I have finally found the bad
> > commit. 5580e96dad5a439d561d9648ffcbccb739c2a120
> > Removing this from prom.c on 6.19 got it to boot.
> >
>
> Well done. 'git bisect' is a lot of work and not always fruitful.
>
> What kind of processor board is fitted to this machine? Apple put a
> 661-NNNN part number on theirs. It would be good to know which one you
> have there.
>

--000000000000476ba20663420fc4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I tried a few. This machine started out as a 9500/132 wit=
h card 820-0742A 132 MHz 604. That card worked. The one I mainly use is a 2=
00 MHz 604e. This card is 820-0928-01. I also used an XLR8 Zif Card because=
 I can swap between G3 and G4 without needing separate cards. But the one i=
n there now is the 200 MHz 604e. It boots the newest mainline as well.</div=
><div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr"=
 class=3D"gmail_attr">On Tue, Dec 22, 2026 at 6:15=E2=80=AFPM Finn Thain &l=
t;<a href=3D"mailto:fthain@linux-m68k.org">fthain@linux-m68k.org</a>&gt; wr=
ote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><br>
On Tue, 22 Dec 2026, Jann Goldberg wrote:<br>
<br>
&gt; I have finally found the bad<br>
&gt; commit. 5580e96dad5a439d561d9648ffcbccb739c2a120<br>
&gt; Removing this from prom.c on 6.19 got it to boot.<br>
&gt;<br>
<br>
Well done. &#39;git bisect&#39; is a lot of work and not always fruitful.<b=
r>
<br>
What kind of processor board is fitted to this machine? Apple put a <br>
661-NNNN part number on theirs. It would be good to know which one you <br>
have there.<br>
</blockquote></div></div>

--000000000000476ba20663420fc4--

