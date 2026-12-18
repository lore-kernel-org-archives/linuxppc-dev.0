Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F48C606A68D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MXwy/I4l;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q8acHTHV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrXtm1TnYz30V6;
	Sat, 19 Dec 2026 03:20:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797610816;
	cv=none; b=aN9sgfoZ+a1rRWQaLZcei50Z0aLpXhCc58Vp70PKInSb4zjvtWfzBNEhspj4o4wNmizbzy2Rblx9wQUdkSQ7FW2WoFZ2i5Dkdef/EGs9S1BxvgKVMbZlS0aDAKdihp7CXubXoH6B+4l4KJu6IX+JzFv9CCADQ/pMYJwH5mQpwvawRPhb72hQKjUzYjCNzYnMWO5OIdRuATxWnVH5X91otJC6S4y7kSN4v+jQVxO5UTBEEpbT+gp1rWgQq9c4pWev9hVBwdshlKXYTMZrMIippq3y67mNb0V2GCMElJrhcFyiq4usA5XIg+jyk9gkuIOeADMD41MOQOwMHpRD/EEDRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797610816; c=relaxed/relaxed;
	bh=UiJOgHjdauJzOBEJHGY06yALINzFxSycmh6VEnOWL2U=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=VQFOOcC4DtSpaWBz3O2XEhjC5wRptwwmcuC1cs9EnIv4eDt5wXS/jCz7vm1KGE/uu8UD2pAnvT6MnAgh2BbCEMmULuDw1CszBB2aFhU0sLNMlnbdQmHJBUXctYskXKyNFLD5sM1zO7lhfwKdSmrU/ND/zZp12Ky9+LatIsNYjKA/BIOxY4R3SWX4MXVxG/6q2O3yNl/ppJ+Ngdc6+to8EcWs7N8uNgkko+8ifTMX4MU+1v8XqyDecBQ+bmJ/M0q8We45tJ0w2ypmQZrn3W9sSR2Hv3EZtKx7QnxvSz4dG8ZQzwC8O6rsE1O8lvqjQPkNRBlpfeAR2M29DPQd4MNEYQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de; dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MXwy/I4l; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q8acHTHV; dkim-atps=neutral; spf=pass (client-ip=103.168.172.155; helo=fhigh-a4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org) smtp.mailfrom=arndb.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MXwy/I4l;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q8acHTHV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arndb.de (client-ip=103.168.172.155; helo=fhigh-a4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org)
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrXtl4Y3Rz2yqx
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 03:20:15 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 09F4F1400140
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 11:20:11 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 11:20:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797610808;
	 x=1797697208; bh=UiJOgHjdauJzOBEJHGY06yALINzFxSycmh6VEnOWL2U=; b=
	MXwy/I4liECTX+WqySpJ+fgxUmu2c7TAWom2u+zvEjmzYZ1gAjvTDXOSbY4ShhCN
	2LoPD34F8NmXu7LOvhYGtc8f7Kx0Mz3XpSE5c5oDWy3hrZnxQKvC/4MAyTxXOa2u
	UwVaxcE5imGIcwKR8yv3I47qpgYrESbsYmfr0teINTC59qX0tyZlYgXFkNKeLG2U
	WZNmNWzbo94XMs0JxwT+AUPQFnUdbGIk4Xn4Kngyg+kAsITRDHriSlP3/houKQ/h
	tjiUg24QkYJ1ctxp/I4ThdMrBfyrjGQz4lTenCzpnd91Qo1iKxbR/R+eBzzclEdi
	GmeYFFam335hB/l9l15IsA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797610808; x=
	1797697208; bh=UiJOgHjdauJzOBEJHGY06yALINzFxSycmh6VEnOWL2U=; b=Q
	8acHTHVYf92UwL2u4soFzuQNUauAFfK9NqodLwgJLgNxvTkiKg5cYz41s1Nl10nE
	GVCqNtWALlBGMQUF3MHY8oXcZnEAfcWk1/4OCwbi4544K/NEEQLLjo8gQgPDYcTw
	LGUzS+IhnH6zFYQT2jwfk+KefSfjijrPtnQXsju+9SntnJvakj0YXkS/SrfKPNuW
	1L+8/gCZePIyT3snx8zUw5bMi5MbY7EG3YPPXAgs0n3KICPiTgif2hMPIM65nZvT
	NomKagfgJ+jt7xHHSuzbRpb8hhmp7y2BLkHTVY8gqe3/h2WLy5A+hVE0tK9q/DT9
	01qfyRh52mpL8A1mjfXjg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797610808; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:rxJSRLpe4/UtKIC7hljP9QyerPdgfVSuXs+SD1ukWh5DqMU
	/TLVyANcdBjIINJiKf2xrvF8m2ezzxST81l8Wj2AE+Tmm5VzDlnAngYfk1mlyzeG
	Yznlikbe473u5Nh7Irss0YFAOyvSxmDqpX+OxLe/e7oMb6w+DjWLk3mHHNhDuq9l
	mdNVnZL2wbivGX+lk5N1kmn//w5X07fJv9F2goiqgIYK+UFqsZia7O3X6hzYp9+M
	mBseTNitF+2cPT6wzcRbqPm2MpncWTWx19lr26ZT0xQ0ieLWpVa2sBA6yG+URkhT
	7qqDiB7Jhtb8+vC4Dq4sjYE6efJf71vBpLjwG7Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m/omZeILVCijLjZvxo6AME1SeNBl8mVp5hH3k3ALDNQ=:zaJeNMy464flbOjF7GGZ9ze/vIjGO4qPOFXpm7ojDCk=;
X-ME-Sender: <xms:M10la7CUOXK7mDJzMZuid7Is5UT_sFhYYKa1kyLjPhHzJA4d5gXX0Q>
    <xme:M10la8VC6euucd2hDkM0W1VSTawwREM2HsRCWYRMW5agQw8z_q2hPbZmpy0mvb7cY
    _KIA7zCDJGyoUxRQ2lSRr48Jd-pzTeaMVpHTDHVf68AE6wsQZYHvjI>
X-ME-Proxy-Cause: dmFkZTENF0/8aJ/l2yXWD2pie7Bbix+dnCIWefdfbefCuYUIrYKfBQ637BLb+yUeJ8cEnB
    5CVhMwGdchCiQArjf6ak0UnAHE5nhag73y3hpd+I0JLG1YxdldrNoZLtxeJBLzlq/hz47F
    Spr6RupKaybUM0664HfEhG3D84nFfmct2qBy+EG2p2Tji5UeVc+7eu4yqe+1wxjnCFf1xS
    s/uz1MHNMj0PX4AXgNfvjuF+HfAEorup0meTYRTkS3urpbrAz8ViIG7mxOC5YpO4hVktYh
    EJYHEwNM6ipEYApOU2BE5mGt9r3PqYkCd6t9sPXEfBU3mNuULPAcnVZ6bjX+YMf3F6hwdu
    PfPv1kuKi2Bksyy5QrbIf4NABBKGuLXKly8qiHZl+O598o3FIR6eWFodCRP24GvDaG4RgA
    yiW5ZfZG1WzPuDdQFb72yI8RPmGgwcHhnmY3Q1PMSlSfssLsDpLbZXSwonfn7HhYkANnhK
    ERufm+Ht6aCzHy2R9E9tjN+Ro6d6MyKufelfhFaMO2qcN2jw8b2BDqQQVrcVZ8FqszRM4F
    uXDPLeP3Mf6YyurUyoVRERTK07WMu38I8NxQeGmW3FMNlByppsA2lb3NicFZ570tvgBuk4
    P4UWhdU2BkS1gQ/SepTQeR+IS6ULrIyaf5+nuncQEUXoD/wmv4W67rSjqwuw
X-ME-Proxy: <xmx:NV0layYztSBrEAqRS7Nu8EvFUyunj_6Nqg9SXiWvheV_Lfh86muyZw>
    <xmx:NV0la08qQXLcJHT_mF1Fg2m72mHNUMh9awkfwK--2wcFufhWKPhBRQ>
    <xmx:NV0laxSREZcwqP0P1ucNT9-ecb09a3JiX64YRXI-V9GlXM-wisavZQ>
    <xmx:NV0la3I9I3Jjz960EyHzlEnPi3eaMhfURG2bgMtNrRKfdNUHwHN_vA>
    <xmx:OF0lay6XHQOMAgLGnOgkY-H8jj-FG5Z8zXFp6gr9V2FaF2eSdjUGvo30>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 86DE532A009C; Fri, 18 Dec 2026 11:20:03 -0500 (EST)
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
X-ThreadId: AoBfxN1wvn3V
Date: Fri, 18 Dec 2026 17:19:42 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Helge Deller" <deller@kernel.org>,
 "Geert Uytterhoeven" <geert@linux-m68k.org>, linux-mips@vger.kernel.org,
 "Andreas Schwab" <schwab@linux-m68k.org>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 "TAKANO Mitsuhiro" <takano32@gmail.com>, "Chris Zankel" <chris@zankel.net>,
 sparclinux@vger.kernel.org, linux-parisc@vger.kernel.org,
 "Max Filippov" <jcmvbkbc@gmail.com>
Cc: "Helge Deller" <deller@gmx.de>
Message-Id: <57ce6e05-b169-40b3-825f-8e469429da0d@app.fastmail.com>
In-Reply-To: <20261218130054.3105-7-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
 <20261218130054.3105-7-deller@kernel.org>
Subject: Re: [PATCH v5 6/7] mips: Use generic uapi/asm/msgbuf.h header file
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026, at 14:00, Helge Deller wrote:
> From: Helge Deller <deller@gmx.de>
>
> The generic header now handles the big-endian case correctly.
>
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: linux-mips@vger.kernel.org
> ---
>  arch/mips/include/uapi/asm/msgbuf.h | 68 -----------------------------

I think we should fix the n32 case first and make sure it sees the
32-bit definitions that are actually used.

    ARnd

