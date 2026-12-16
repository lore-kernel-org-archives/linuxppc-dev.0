Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9809A606A321
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 07:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ftAVpa2J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1INTYxSH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq5Fw2Bdnz3cMc;
	Wed, 16 Dec 2026 18:31:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797406308;
	cv=none; b=JclOlLh5ymZ/SV0KpRUO/qbs9SnT9jHV8xQWZxreKAHnsdSzetrF75uFq3ITYScyPkjU8cSq1fgwO50JrEeH7YB8mCgV+nDFZfPhZ2gAYm0W+MGfP1LmP/X65toYxVT9K/ZzFpIXsUzLVUHwniPb9PXX6615DmUJLij2XawnSKjkLXHODLBcyrfQXvXDuUildDeFkxTI+hxr9Y2gjPr+eVcyuGDuMnR5R41ctxSbmJlkOFjAvsb+wiRG3/HXstd09y4XHvdBi4vDcJ/gelGXUqHxp913+zAikrtrG6o42PEQ2kKMaaWluiEnl3vB+JLivXGS8j60RlsbpguR3zZfFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797406308; c=relaxed/relaxed;
	bh=4cwvt5p74Y+mVEMAYhqdWjGhMBY3mQLEL4P36qFRY9c=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=KDHBxdoM9R2MLb/ZBg0klY+AP5MJ6fCCkWvt7nT+OO1NySChLZAxxHgulGt3EflhvYB6k/nktj/jeTPirxhoSfvKioUMukfuxK3BYC+Wf14ROWv3M7YJvI3lY1ahk4GXG8r92rSe+t2OkL+BS4F6hnjPYJfAaivEK7Cl182EEl6UcRp+S0aFRFA4AKbx4HlVFrUvCcKbr/4TVrif6woXh11PpidqCEx+nLUMXDbO3nc+MUI5oTsbZJ4PnntXG8Cqtdm9MJddcRO9U81yiHA6h18qD8hI27a0iN10+gC44OVuataUPxQiqiPK0unVcl/AmNx4iFgnfzb2hLuqblQ0Pw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de; dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ftAVpa2J; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1INTYxSH; dkim-atps=neutral; spf=pass (client-ip=202.12.124.157; helo=fhigh-b6-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org) smtp.mailfrom=arndb.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ftAVpa2J;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1INTYxSH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arndb.de (client-ip=202.12.124.157; helo=fhigh-b6-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org)
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq5Fr232bz3cM8
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 18:31:43 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5D73F7A0176
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 02:31:35 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 02:31:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797406290;
	 x=1797492690; bh=4cwvt5p74Y+mVEMAYhqdWjGhMBY3mQLEL4P36qFRY9c=; b=
	ftAVpa2J680swZ9zISBQPVvkwRV0tiZVh3HYF6Xyw09Vrk4jkx4ilAe0RGdXm+wc
	bbfMsZiTvhB5YmWiPOSwi40JjvU4uU+cenA930YjfI6PWrndBTfsJbeWN4SNWdKC
	w76g9aAWYU5OM7XQi1UBus14RHPf86rWMsdPG5zUkx5Y3o+rCTwm1da1O30Og4OV
	UcfdP9FK8YlbjEiSQcGG03dK1atnGRzMuB5+uoSgRPpTvIjP5OQPogd4FXNSJMAC
	8pfa8M2dcFwhNhEGiPCAiqV3CqM2syfNRczj4Oyq/gWZyc7SmCCyG2ALHJ/sktMI
	WKJVMT1Xl/btU83m8hHoRQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797406290; x=
	1797492690; bh=4cwvt5p74Y+mVEMAYhqdWjGhMBY3mQLEL4P36qFRY9c=; b=1
	INTYxSHaVCWBVtzTe3axEuYvyn7e/PtgfhCmPov+pGb1z2Yhws9JzN8C+52mfhV1
	5L7p8XmHxP7TlSySlyvfBxQMzQnt26NwfTeNuGhrCxTCkyNE5NfGWBic0y6+nynZ
	z3qnb9eCHFu50tmOQV1v2lvvFbYipJlevk1iFL8O6u5RYm00p/XNLWbJdR3TRHRj
	uC4jK5EHrgn5XEnMtJeCNqIsnAV5GAw3rRb2eqCJUeCUxKwMkGkpOaYWa/LnDMin
	Hgxaz/KcQExEodxexoNfCdv65w350XNosIWEpGr58bAmZAXVfXPnio+3hR4zXafS
	dMQ1JMdYoikh0EYe03NmA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797406290; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:VEW3XG15v2H/O0BLEkFnADoA8m77iWjAb/gBZHxGaoSPHCY
	M0bMJWylFOi0bzjenf9D8Va9q2o3Jbo16v8T1jfhQsSAJAW5DNHcQK2e8+epwCfv
	P9raxlxuwlR2ncv24SRxuzWBijlQcWIIoyF2QrakaN5LLpdSE9NcnXcQ9nOGRRhE
	ph1PqRxXnWTF66yEc60RVYxLmwRi6yPmB6uSY4ztY7sLb8inHVg7XLF8OrrOFAjy
	uPFescg+OWVRWexRlp8InII1S1A6iyUzx7BBxvBtRuQMni/y5XRDy3MmipXJoUia
	Ufr/Jez2Noq47J3ywJvwi4QP3KB5y+AqgL/o7lA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CrjOuXDkkOy47pJKM6ecYcRmX1xo4cT6UdeH7AyHHwI=:UaOJCLJ4H+JmEW9289QrVmNj+0RGAJj64JpJCVHhLy4=;
X-ME-Sender: <xms:Tj4ia9Yv-PdEY4XqrJzdExnQqfL6GU9neXrKa0VlE3P7R8PYdX-ozQ>
    <xme:Tj4ia_N1fRiyaRHfd2J7yL79n66KMN8VuT0i9OXgfNUGdgoN2-DODFeO2OdqnIkGG
    gLl448nuX-X5vy-rMuuFRKfEeTqHvuMazLln0D7b4PaXHjXca9BdpY>
X-ME-Proxy-Cause: dmFkZTENkWrnMd2O2DcH85mJVStZDe5O9gMGGDbCnI4fl1okGB3Pqu473ihI8rdiYmnOTn
    MmvgtuTHjOdym2LKDJsjv5OwUDXPWRbZ1hYHFBArVDJ9nGczZt2Om+QayeIsVYb6JJXl+I
    YSqQTaeG5j8jnfjdjT7KtynoyRGDF0ijQ2sjh/Dfwrc848fnGpxAMpCcCYea7MAq4obpXU
    WAFjtdkadsri3PSgRWKHk7kyc3LE6LqSvT/bGQmzDw50ajvndDsujpwRGm4eMBL+ZRBXAM
    tuDUxqIfbNuF3kmiGsa3drEIKJMpHkNCmvQWFV3Tma/ZYqpM6cQqqpECdb95N+3c73rnio
    8wOxzTDD/PIUKq4c4cc3Yxb4KfvG8zTRjJ0X+DEd5/5Nj6bN9u3KVVjQA6r1pEglCNrekm
    +PVu5uYPX9OnhDi8xAnwtVKDbgfmVhA8U1p/dxD9AeqAM4mhn/AgUPPIASH5UDxkMNogkz
    xKx5PiuhmSvTD0D4o8LrhhzhZm9SqepaYnQYWHBfoCHcn2Ngl2X6e/9BNcvASVj2KBGzsG
    o02S5lWaWP4iVKJTfBI2qp/77uD4AiifMONZ+FCpSxSUJHusEzgyFlYQPt0XPmLQi1koLQ
    OKsAssUSoeMjrHfL+puMxCKO/lpOdOFc5Vt2R34mPAMhXur8jgwQmoaMGkNQ
X-ME-Proxy: <xmx:UD4ia8NwawyVya_Yz8kXvJ_5b1xzNdFc9mhlKStZDPaY8DpntjxaGQ>
    <xmx:UD4ia_qAfOxw5Rt8PSlpNZeUil-49yYe7x5TT3I33VUrYXlAiuBFYA>
    <xmx:UD4ia3JpSbkGDAlM4aZ0pm4Vr1s9gGq3Lff8FAgxNB41TP7LEG8kZw>
    <xmx:UD4ia-1E3IeSxRiSkkmGCO4NJIr6pGsNnpwAP5JBWb6rgRZAPfEIGQ>
    <xmx:Uj4ia5apLP9YAaH5Mj8IlsdYa2JQOQh7Rr3nRzmqdlbFKu5ReBIhOQMe>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4471132A009C; Wed, 16 Dec 2026 02:31:26 -0500 (EST)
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
X-ThreadId: Ap6DvqNGUZWN
Date: Wed, 16 Dec 2026 08:31:05 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Helge Deller" <deller@kernel.org>, linux-kernel@vger.kernel.org
Cc: "Helge Deller" <deller@gmx.de>, "TAKANO Mitsuhiro" <takano32@gmail.com>,
 "Andreas Schwab" <schwab@linux-m68k.org>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org,
 sparclinux@vger.kernel.org, "Chris Zankel" <chris@zankel.net>,
 "Max Filippov" <jcmvbkbc@gmail.com>
Message-Id: <7650299c-9365-4e6b-b96f-8d865c9b9659@app.fastmail.com>
In-Reply-To: <20261215230446.22864-2-deller@kernel.org>
References: <20261215230446.22864-1-deller@kernel.org>
 <20261215230446.22864-2-deller@kernel.org>
Subject: Re: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026, at 00:04, Helge Deller wrote:
> From: Helge Deller <deller@gmx.de>
>
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
>
> This is wrong and does not reflect the reality.
> Every big endian architecture in the tree has an own copy of this struct and
> stores the 64-bit value at the correct place, which is that the higher half is
> stored first at the lower address.

The statement is obviously meant only for big-endian architectures
using the asm-generic/msgbuf.h header instead of their own, i.e.
arc, arm, m68k, microblaze, openrisc, s390 and sh.

Historically, we already had the low/high layout on big-endian
arm, m68k, s390 and sh when they were initially merged. When we
created the asm-generic header there was a discussion about whether
to fix this for new architectures, but the version we ended up
with was the one without the check because that is what most
architectures were using already.

> +#elif defined(__BIG_ENDIAN) || \
> +      defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
> +      defined(__PPC__)      || defined(__powerpc__)	|| \
> +      defined(__sparc__)    || defined(__hppa__)

I don't mind adding the check for the extra architectures here
if that helps eliminate their headers, but the check for __BIG_ENDIAN
breaks all existing BE targets that use the low/high layout.

The powerpc one may need to be mentioned because that uses
the high/low layout for both big-endian and little-endian
userland (I don't know if any users of LE ppc32 compat mode
remain, but it is technically supported on ppc64le kernels).

       Arnd

