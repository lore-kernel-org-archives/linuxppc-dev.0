Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A34E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 00:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=01dktdIG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvCFZ28gHz3cZb;
	Wed, 23 Dec 2026 11:15:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797984946;
	cv=none; b=Td3uF0Oou9jOMFwCHc+wrQV6vfvuPzs/PwvRzxIkmRbugcwMGyKKvByCkprHriOEfsHAOp9VTmQepITJWmPHbV8hdByO06J4JDg1yN6Iya1NVdbbLgqCC2QXeChcG7ym+JX9T3FZemJ0oKl3memHXR81OpdCnV6OCzlYCjr/0bspRPsHmEcGXyqiUXPG6hOm420FJWfmhpCQeqxSnqnXHj1QZRHMTW0H3NQJPQUezBYOJClBWQB6avein5GvJhnhMnoVYG2f06ytMd7Oa3gVlFVDjweO9uW7SqWVIUlM6zFfLrqKkojOm7zjgRgDb2qU4eDiM0g8D7+bsezDTmSfjA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797984946; c=relaxed/relaxed;
	bh=Tl0zMnlUKpYvy7EwXT56k8R/AoST1hAWSTPKpo5jpXw=;
	h=Date:From:To:cc:Subject:In-Reply-To:Message-ID:References:
	 MIME-Version:Content-Type; b=jucfAcjB9i5FoAyAc+0BQZM1HJDFt8EuHkKKT/eLN3yLHZZTEkn82C3GeDwlHPstIPD5aMiVvQyR9Nuet5szZjbqtjT4JuQq+L+jrr2AXzGA6CMX9aFitCIS7zu5ts1NFIVCkJjXGZ6k/csL/vl+sKoSQEU9eA1vrjjPFpME/3bGK86xQUXa++Kx2ql3sS+FzeeBa4tOvcNxfQp/La1ydsL19CudFfQm8nOzgeCHy365yqPilJJPIaEtA5s0di8iqSWhWbC5XsUDYloku/XWMqKbcs+csChGF63WKnyIGIkFBdVCowh7MCdOueBygH2XD4W5TQK1JnTVbEwScnlH2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=01dktdIG; dkim-atps=neutral; spf=pass (client-ip=202.12.124.152; helo=fhigh-b1-smtp.messagingengine.com; envelope-from=fthain@linux-m68k.org; receiver=lists.ozlabs.org) smtp.helo=fhigh-b1-smtp.messagingengine.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=01dktdIG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.helo=fhigh-b1-smtp.messagingengine.com (client-ip=202.12.124.152; helo=fhigh-b1-smtp.messagingengine.com; envelope-from=fthain@linux-m68k.org; receiver=lists.ozlabs.org)
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvCFY1Bsfz3cZY
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 11:15:43 +1100 (AEDT)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1238B7A0357;
	Tue, 22 Dec 2026 19:15:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 19:15:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797984939; x=1798071339; bh=Tl0zMnlUKpYvy7EwXT56k8R/AoST1hAWSTP
	Kpo5jpXw=; b=01dktdIGxXPYDICe3TxSXeWfuf/RcNqPNDIaZhYhXfpYhmuUVz7
	GuObFmvnByNZWf8+rMoKeqcLA0QGRwXQLNj7ewEzoBZu/xEhDiMrllItUjPw1WTD
	GmPzr+aY97h9C63CcPXacoF2WJ0fLPRnOoUcV5doHeCAtDBAfFjl10e+4YNDuy2p
	i8j90EmLFANw38otfRZLXUBz5mYvxecW1PiX9gLKQa3YIZwoAHj2HBwQdAQdQsYn
	H5XUMlCC5Z8BlXKp2yyUb/zy/2dUJxNd0ojaJPKXYuOa4hQrBhxh6TeZS64pSGga
	9WVZWsecthGBAr0/vuraHk9GwBFvtXDmQZw==
X-ME-Sender: <xms:qxIrawHgOb_L2FQ9PWMx6WOPVQ7W2ccWEtWKIMnR44djVp6O56OcSA>
    <xme:qxIrayq2vq0eQyXK671VQD65wtQs3JeQQmkllBnOsMdnRMVmxhIPP3EK4HOphEzTH
    8SeduNIYaJvn7OZdFEMvS4ju9VsOwPDd72cNHKAvOn-cAHQBiURn73c6g>
X-ME-Received: <xmr:qxIraxYbCxO_uWhXdG-pEln3lrza_Dp31O4BNDahD3uwwLad59iBzDH3DUz0tMFCFbfSvwyvp1iuCx1G2Dw-qy2sTJuYY-V75Do>
X-ME-Proxy-Cause: dmFkZTGSjaDSmWUuIi4zfL+5EreFckCxLQTdV2cYJ+QlVvdIhar0jOTI8PfVH6tMQ56HIT
    +9XLZH9XC4OHZcli6rpe8t/VoeDGtlFKi4L/TEaS2Z+nhym2QL7Q1P1RdkKT2Ik7lbJSlD
    Jy/Lropra893w6G2JcJlssH598ED3LbeY7x8jrCQa726R+N78GuDtEH9P0ETtJFwECLW7U
    lZLBjDAU1lrUxlHE5KAlLrJgStoolBjFNP+fyw+1kEvx2seTHzHfxC0p29bSaVle98oIQf
    XSwdqLrGz9X3PcUVI4ZZm8W/s3mJTaqGdHZXSuYMepXdPSfeTXc6BzSc6f1x6Zu1aYsSlm
    ViRY519q7PctQ3ZX0NjFDMwBfk8x44yO6cAnJ3Lxp0XxCq5Gu3akpxMsJOtVBIYvU/nmhM
    tJXpT2KdiyQ8nMA06EYBX2aurIDyWWmyWDiozUkmy/RqZ8Ay4kzGnqfFDoR5Fyckp/qVwq
    MtEGZKPgWN270CrFe3nk5LloKYTW11bYSIvsgPpuyEqM8LK1HNUOS/S+lYOJkzSSkSTFqi
    VHOroBQtJ26BkRJ0PfZBnv0DYMiG7RsbB139PONJsxF6RvGbXERSoynd9Q1aZyBLDaGCwt
    x9Cbv6SzgVbeqOpPGHyBnCmG068N5jBEulg+K9TC7L7Eege8j5bPRntzmscg
X-ME-Proxy: <xmx:qxIrazVriLFruSHBChlgw12pm1yxCoZodRd6wp4fEtgDPV9ZDNbryg>
    <xmx:qxIray-6SwARI79it2v7bsNcYpFyiqMqmGZEZC9N5D_aU1-B6Bcdwg>
    <xmx:qxIra0-Epo3-cBysYgaJ9nV1z9S7a122GgWTEH79G-LfUZb1I-pO0Q>
    <xmx:qxIra6Qr3VBgp_xemVw8Y12WYsxThy6YZybVFbdnndCjHS8XJKYqYA>
    <xmx:qxIrawvKQoAE1En9Sm0lqPnqa6GtK6WnWPkzdu2CjGy1XwlJ8tKbqQs5>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 19:15:37 -0500 (EST)
Date: Wed, 23 Dec 2026 11:15:39 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Jann Goldberg <janntasticmug@gmail.com>
cc: Michael Ellerman <mpe@ellerman.id.au>, Thorsten Blum <blum@kernel.org>, 
    "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
    linuxppc-dev@lists.ozlabs.org, Thorsten Blum <thorsten.blum@linux.dev>
Subject: Re: Power Macintosh 9500 Regression.
In-Reply-To: <CAE4y3eJ7YtiHZngzR1RrWmr0MOYquZ_e84SyFawcLDhEw1NDXg@mail.gmail.com>
Message-ID: <28145473-d0e1-a27d-d7ac-748e480c5fff@linux-m68k.org>
References: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com> <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org> <axV66teSWm4kywf_@kernel.org> <6c5c03ea-d151-8d1c-166b-42210a61edef@linux-m68k.org> <b69e0f8d-4dbb-98b5-37ee-4b90016f6590@linux-m68k.org>
 <CAE4y3eKn+tvQQzB4dSaoJuX81AsC==TmHZC4JjW7smrUg0cUog@mail.gmail.com> <CAE4y3eJ7YtiHZngzR1RrWmr0MOYquZ_e84SyFawcLDhEw1NDXg@mail.gmail.com>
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
Content-Type: text/plain; charset=us-ascii
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 22 Dec 2026, Jann Goldberg wrote:

> I have finally found the bad
> commit. 5580e96dad5a439d561d9648ffcbccb739c2a120
> Removing this from prom.c on 6.19 got it to boot.
>

Well done. 'git bisect' is a lot of work and not always fruitful.

What kind of processor board is fitted to this machine? Apple put a 
661-NNNN part number on theirs. It would be good to know which one you 
have there.

