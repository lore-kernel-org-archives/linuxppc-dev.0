Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E3B606A329
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+IW4lle
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlY8X5qwlz2yhY;
	Fri, 11 Dec 2026 00:14:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796908492;
	cv=none; b=kqzxG7bho7RmX2ZlbFPLOeAu3aftYPfMVXNz3/Y1/MWiWV2iCoFwfv//Db+aKjkuC89XxNHPo1nPG8zwCeN6A3qF8rasYZgxQYKOwahYcXVRK96quDzg8CcKtBqDXqBY3fbK4xCyMG21jIwIgM8eY0D7RQ1K5K55uF8WRjCSW9KiMhDDwgedLdChQpOAgfOWb8BBBL1ZPnzRkpEptYNJGCiTDzYjqT/2ueRA81tAMHP1gG7cZs9TthfRNP8fnZUdB89NiUqcFNkxYT56dxetyuFzam1h7tJbLZcSqvhfCFEskZF/7LIpFPyjjixM2NQISojB2oVEOGLFJDf7u2Gd7g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796908492; c=relaxed/relaxed;
	bh=J4zMoEdqVUZsrQ4eL1cMRppWNhBh+oRaiMZmu/cDIGk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Efy79/rXj41kbmEIvqWx8d/L5A2iHokaF2XeYmy6kdlY4NnjsnVoCJjh7tCQAiIKLZmUQPzUhsrJ3Z1zQQYg+nBe9giQ4JD4YT4DItbq0XQgEImjuKWhILAiyFMkYC3tIXYUg1zQofQm83ExEEPbZhWmYzMK1AM0DDJz/0oXvFxeyG8yklz+hvy5GZr12exjAcss4nEHPF71xalFkthrAcCNCmvEDVL7JURzE3+R8u5WgWzSFX6UKHttfEt+AZsOcD+TbLClFHoTdUDwuDBW6eDq+mptmaeayGSQhtkfGiinIs0UNgRYiKZe8endQskpdzjCjFkDcuRsN93S9Nsf6w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+IW4lle; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=linusw@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+IW4lle;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=linusw@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlY8X0hYrz2yXj
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:14:51 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3453841494
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 13:14:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D651F00936
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 13:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908489;
	bh=J4zMoEdqVUZsrQ4eL1cMRppWNhBh+oRaiMZmu/cDIGk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=N+IW4lledLKCLIQyX0VfvzvyUM4abH5+3H0eJ9w1GPnkXgjrd9gIikWrZGeNldAu1
	 HgZutqIIVyvGlikQdkRktEI4r0KBUq8SVI8sVMWecnHZ3F3BRk/VVTSFvhWFhul/Vg
	 5rUE0VSCD+kiaWait8I4ckfYyaBassuuDqdXdbwjYhlGmDE6ifugi4sO8uDQ0Cnfof
	 EyClz2mNhiJzFrl1SulDz5o+XYX4PBAt80U4k6ES1c2ydbzYe8OqcTOJrrPv2xQO/d
	 isQ06DEWKiJkLkJLYMvHKdR+MKFQl1JUhfC3eqXG+uFJssjaK4tcXqn45vuLBQcXst
	 4xz5IYHXVJcuw==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so1482353e87.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 05:14:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYPuSuOP8DqAxjYbeXzpwu3J3+1hOVoFVpv+jeRO3148087JzsKDjsLeQQ6t1E1T+R+SuI+Tqi7KHeb74=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG04eyZrMAuqLiwIksaZKIFOLDekj8qj4OGhFGt+3c3RTrUpnB5
	2KqMyO9WNc6EOftPrFl82iuPZbPG+lYCVf0lSp/V49IrCmtTPNAD3RyTeVCSBPJaUgiFte5LGMS
	H+0ETXC0ozrdQAfD6ti1IJWUEl+3MY2M=
X-Received: by 2002:a05:6512:3d8e:b0:5c3:b41f:8d6b with SMTP id
 2adb3069b0e04-5c3b4946e29mr1453052e87.0.1796908487921; Thu, 10 Dec 2026
 05:14:47 -0800 (PST)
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
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
In-Reply-To: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:14:35 +0100
X-Gmail-Original-Message-ID: <CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com>
X-Gm-Features: Aa3M54oNkQ4iePmEaKd0YeRolBwaSm7ya2t01hK-mnuUT9sBCqEeQ5PPFYBPKTg
Message-ID: <CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com>
Subject: Re: [PATCH v8 0/6] lx2160a: change the pad muxes through the RCW override
To: vjardin@free.fr
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>, 
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shawn Guo <shawnguo@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	imx@lists.linux.dev, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	Ioana Ciornei <ioana.ciornei@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 12:00=E2=80=AFPM Vincent Jardin via B4 Relay
<devnull+vjardin.free.fr@kernel.org> wrote:

> Vincent Jardin (6):
>       dt-bindings: pinctrl: add the NXP LX2160A RCW pad mux
>       dt-bindings: soc: fsl: layerscape-dcfg: add the LX2160A pad-mux chi=
ld
>       soc: fsl: guts: add the RCW override of the pad muxes
>       pinctrl: freescale: add the Layerscape RCW pad-mux driver

These 4 patches applied to the pinctrl tree for v7.5.

Yours,
Linus Walleij

