Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06593606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 20:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQTj0m3L
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjv683kVgz2xjv;
	Tue, 08 Dec 2026 07:37:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::a36" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796675824;
	cv=pass; b=mQsiUIJj4xQiqqgDhgYuGgtkfHWBw4RYmToz9IprqgHtweChVHiitPFQMtpzl8cROxWldoEibOtEWuNFP32ylvsCQxi5XZGgHioM4EC27gZRax0uHcPlNYL+jp1UC1oD0cXSEAbd7aZ8tENf0AA081o0MFNTZksSO+3yU1FcAetX0YJGFNYSHGI3PhIY62Dx7LL0SAGVCn4z2qnIaHUSeFm/WZRfkvfBGVuXPBD244BDiCnCDzny2GiOpO012t8U2h5kbTu6iayEohE02+HoVXyUc1ISm/m90fPDRZBB5bQcSeq1ChnqFVXiZ5IYJMrZRUimaSh82tcX0z3P5YDTfw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796675824; c=relaxed/relaxed;
	bh=dRRD9hEb0hojGx0D2JGv3EnHl/qyITh9XPqw2qdQ1mQ=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=OjqXmprLZh8bVI3cwIqkVawGDl7xnBZQqzg1ouy5xOA6X/giCIypsWL1sWYJtNTxo1Q3TFrTbd15CpZZ9C1m8ZTHUl8Nx0Wb/wikKz0NgMv/6vY8A1ticn/kdXIZojFhcDnQY9FiUynCHAXZxT4mHr70/SJ/IxyooI141b+7EzOjYz3TY0MpJGnPq4gB0IQ4gUmoBkXkZ//KggqyzRKMKoxJVFEb1iwS69fUfDALFVuOGzCZo1GbVbjfCW1jg0DAbLkHtUAYP0gdzPPE4Mt6ah1A9hmPoKySEhO6icxs93BXfs2mKEeMqlKyJKl9beXNFio92FORJDw+jsG1OzUzGA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQTj0m3L; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::a36; helo=mail-vk1-xa36.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQTj0m3L;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::a36; helo=mail-vk1-xa36.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-vk1-xa36.google.com (mail-vk1-xa36.google.com [IPv6:2607:f8b0:4864:20::a36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjv6744Czz2xjQ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 07:37:02 +1100 (AEDT)
Received: by mail-vk1-xa36.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so1072827e0c.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 12:37:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675820; cv=none;
        d=google.com; s=arc-20260327;
        b=YnZGTgPjnppxA+l5bTGLhmGmh+BI0n9I3upwlzC/zd+0VI2fu70UimDKMC1Na+8RST
         OfOMjD2Ya2jHj2WPG4uDUJtIQF8O2v4V/XuDwe0vgmzmMvUEnQGOq2FxulpOO6R6Sev5
         x1xOnldw6VwAIWSx2bBwmMno/F8H6byglZNiCst47A6TLo5alr0bzdPlBiDOLU67hnss
         OGmpvNU9EfomSew4lUNXUQwYgV46beFMYKfJtVrcAJYJT2Nyyq4VPbFoRhsTYHxeIUcS
         XLAX2Dv+WJSb6UGc8HZ6dYVbb/WjXxduDr+JNTA/ibcRnH+5lFMrr1lr9OAdHN08Egtr
         FnAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dRRD9hEb0hojGx0D2JGv3EnHl/qyITh9XPqw2qdQ1mQ=;
        fh=WNsdAkF37g3R92CT/j4FHaMnLPladtlzup+WMuZ0GsU=;
        b=s1rjZsJCjSaEwQiLEgyRmc0/5ja/lJSSdFXeeEQVx2nGrAnVNn53CPgoiRlsjrJ6Vv
         uE4uxRFTNidNfW9QJDG2twOnnKDGG87BQigpFpmphdePQ6/YCnZvphTjHA+wxF9QfKRz
         rCOI5/zgjAe3y6jV2gkWP4sN9eoeTtBCK5qh5d6RYVmiSUusRamSgHPT7IgZ/PQKkZo1
         ixat5Sly6DSssCkwYhaqoJJwA8bxuK3pV7fRacr+2Ep7YJqRJIc9K7pVpJCgaBwrAjxB
         Nw5dv394N5owplYvvQJ780vhM1N4F3o+zxPiRMozbzKtbebZk/sNhRv7CFpJFBnu4go2
         N60Q==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675820; x=1797280620; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRRD9hEb0hojGx0D2JGv3EnHl/qyITh9XPqw2qdQ1mQ=;
        b=tQTj0m3LxuALSms0bHKcH8olVQOuw3YJy55C2NyX17UTXPcBiLA8+cuBc/6Zj2nux5
         j9Pp/GZvcUcY3ib1E0Wo12ZDAHpXbgBLY+qSgvOq7jV/PITkI2sXTLYezHDzn5GlZn/s
         dMBZj2eR/+gEarGM6ciX/PJ5pRtN8bDI1zEC05QrAZV89XH5FwM+Dk5k+asLRLWqKfJz
         wwxdyeEU2FRJUJrnqKh77r15paspxPzq8ZNzL+vSwDA+PUezLyb5kZtkGvFOFBpeKtoG
         2To2Nn4nagMRJGHfYBf+midIZJLziiRz2kPZM2thrpmPncIJATi+GuMTEdMsMXEGErKk
         VS7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675820; x=1797280620;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dRRD9hEb0hojGx0D2JGv3EnHl/qyITh9XPqw2qdQ1mQ=;
        b=Zh+Ff/a+kkoE/Lee4DoufYwREpAoAuvvP7LhzyqY7TKOF7VcoD3ce2uEIgZbVwYS5e
         E6zgvzJUds2LOyaCpnZ1INDAG3P+ZdNGm/53tB5krUeiLP8bZQXbDKSo5oGEr93EqTNG
         3DYXr1hxDUZd5wqSJXKlVrL3zSGkG/wrxrOO6jmKyV5Cw5+enESjCi14RJVXllcW4JdT
         MaLFQtmy37TxEc7nhiKgf039kLQX/zobCYOx1FmobcZvmqmtpGPSYED2jco+iivglJMR
         /DTylznrpm+lYyCijeqVFApJksKAeqeLU+FUgAPMnPqDy8fNQk1NnMfhPY8ofPelMZEk
         G6vw==
X-Forwarded-Encrypted: i=1; AL+hErHks7o03nLUX14ZmjesMVi6pTkHn0frxpQN7UtHpKJIUjsJBTflU4h69PU+kshodcWTow8M4MbCM8kbN24=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG5ihsjnrAGhdWiId0gvGeh2NptiDlR5dJN02S2Cjt1BuGcDCsT
	IuDqNoOaXzEbUbVyE3EdoV8ymGJl1/zQGVJu7O0Vz/TeLVwrWY6NGYoaOIsb5GcGdFJOlgja1By
	l0EUw4vJRxyz6ifKScwGIk9fA5GKD8o0=
X-Gm-Gg: AZFdTZc3PWOexa6jwPu9C0CsqBK/n/km5hxJPuln//URb7XZN9TPIy22zY+oHcd7vkw
	RWBZ+xt04cfpIXj5LvxwsVrks/1mwxsl2PVM4xTD4gJoyoUzbxxEmRrV00grsXrxZT6t99XdLoK
	H4Rjd1JE0PFqRg7nUr6dRDmelaCKOQuy7VN32KkZLinIJ9kkN6jcbx1Zmxu+vbpfoBsrh/sE1yI
	E52Zgdn8/vcCFdAUBAbip7qDK1QYdcn8fIMK34sG1uo4KZjEz0CNg48K1Qk9WANlWgWYPX51xUJ
	iIai/UiDPCvcIYV6QlS49Xzp/hb+4Ktofaq0QJYHxWIiQT+sIR4kop1ztt+IgESgZPnXsPjizNV
	FnOlTKrHSD8TrtrJ5CrMlDHHHIyOOiPxrbSPsLe0JEZVgpFgwFTKk3yd71idINTjCN1W2+Q==
X-Received: by 2002:a05:6122:62c6:b0:5ec:d5e1:ee27 with SMTP id
 71dfb90a1353d-5f01d0ee1a1mr9521969e0c.20.1796675819705; Mon, 07 Dec 2026
 12:36:59 -0800 (PST)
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
In-Reply-To: <b69e0f8d-4dbb-98b5-37ee-4b90016f6590@linux-m68k.org>
From: Jann Goldberg <janntasticmug@gmail.com>
Date: Mon, 7 Dec 2026 14:36:48 -0600
X-Gm-Features: Aa3M54q36KgRn9KsFeejTDxF0O7PunNJjCbrfI9mGVm5nPLB1wCBMEp3eyekZu8
Message-ID: <CAE4y3eKn+tvQQzB4dSaoJuX81AsC==TmHZC4JjW7smrUg0cUog@mail.gmail.com>
Subject: Re: Power Macintosh 9500 Regression.
To: Finn Thain <fthain@linux-m68k.org>
Cc: Thorsten Blum <blum@kernel.org>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Thorsten Blum <thorsten.blum@linux.dev>
Content-Type: multipart/alternative; boundary="00000000000002976506621130e7"
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000002976506621130e7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

It won't compile after the cherry pick

On Mon, Dec 7, 2026 at 12:23=E2=80=AFAM Finn Thain <fthain@linux-m68k.org> =
wrote:

>
> On Mon, 7 Dec 2026, Finn Thain wrote:
>
> >
> > On Sun, 6 Dec 2026, Thorsten Blum wrote:
> >
> > > On Sun, Dec 06, 2026 at 11:21:42AM +0100, Christophe Leroy (CS GROUP)
> wrote:
> > >
> > > > Do you have CONFIG_BOOTX_TEXT ?
> > >
> > > I took a quick look at the code and would try CONFIG_BOOTX_TEXT=3Dn n=
ext.
> > >
> >
> > CONFIG_BOOTX_TEXT=3Dn will get around a regression that appeared in v6.=
7.
> > But that got fixed in v6.19 with commit b94b73567561. Given that v6.18
> > thru v7.3 are also failing (as per Jann's bug report), there has to be =
a
> > second regression. So I would try this:
> >
> > $ git checkout v6.7
> > $ git cherry-pick b94b73567561
> > $ make ...
> >
> > If that works, Jann could bisect from v6.7 (good) to v6.18 (bad),
> > cherry-picking at each step, in order to find the second regression.
> >
>
> I must correct my advice: the "bad" end-point should be v6.19 (where the
> cherry-pick is redundant). At this stage we don't know whether v6.18 is
> good or bad, because the cherry-pick wasn't tested at that time.
>

--00000000000002976506621130e7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">It won&#39;t compile after the cherry pick</div><div><br>=
<div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"=
gmail_attr">On Mon, Dec 7, 2026 at 12:23=E2=80=AFAM Finn Thain &lt;<a href=
=3D"mailto:fthain@linux-m68k.org">fthain@linux-m68k.org</a>&gt; wrote:<br><=
/div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bo=
rder-left:1px solid rgb(204,204,204);padding-left:1ex"><br>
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

--00000000000002976506621130e7--

