Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359AA606A33B
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 13:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HTi9oZ1H;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hVCYbynl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgt5F3Ws7z2y2f;
	Sat, 05 Dec 2026 00:44:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796391857;
	cv=none; b=aUn7jfmKhTm6B8eVoLkvvQmEYZN+Y9qJeA8BTJCrw/sNhksi43suILi/Sa5nP0YmapePW3Eg+b7XINrRalTDDCOVH8neC5jP3dgcucW7DCpZa0Nxpy+H11p/KTypYGs0K+8uS6PyFXblZlaDs9tFEpkomhSxrr+qHToxRSCsrDmQs0iS3B8F581dd1YicQ4+uoCNpeYxwCzkmh4c//6+EeDEg0k9k6tWo0VAGtaoVQ5jU06W13LYE6x1yzruLWUAbV2qGva3HgA5KfIp1pIscjWZkcsWYMsr2dHCKsEJHbeO1vPwkBzCQspy/+OA8i1f1/Z7r4Djzm1Ni3UZOqdOHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796391857; c=relaxed/relaxed;
	bh=PtsLvGsdkzOOAcIn0f67e++ma6rw8YK2zMlZTVZdYlg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Br76K/kiemICehDXlV6SnQmlfEgJ9YZfclvR1yNP/Ip5bFJexp5bwfHLwagg0pI+MvBhStNAGtbZ+rzonS3g5IP4ID+aBiht3kyOnvEmaj60OPiJgLEp1VrnLKvEv86Xd74siFenPwM+UO3OjrIVV1W9qHZjIO7eNVKRBxfe9MZEWLH1J6b6qSdhzu4p4+l34TiSkth7LtdaRURSlbM7hlPl8BpDxfF3qOxtpbFJGRFiBGv/g41iEoTvQFaEk/p0eC7Z9SxiRs6x1tOm2+muQxVSAFhUt5yBJ//DXCxXryC0lLN0kziDvke4I24YwkA6iFl9rQ3P7dFgbUu27rqJmQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de; dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HTi9oZ1H; dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hVCYbynl; dkim-atps=neutral; spf=pass (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org) smtp.mailfrom=linutronix.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HTi9oZ1H;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hVCYbynl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linutronix.de (client-ip=193.142.43.55; helo=galois.linutronix.de; envelope-from=t-8ch@linutronix.de; receiver=lists.ozlabs.org)
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgt5D3Ycxz2y2J
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 00:44:16 +1100 (AEDT)
Date: Fri, 4 Dec 2026 14:44:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796391848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PtsLvGsdkzOOAcIn0f67e++ma6rw8YK2zMlZTVZdYlg=;
	b=HTi9oZ1HsGvWtMd+8OgezOGOaUdGfaCTQBb2oYIwQx4TR2jkxKdO7f7GUrTTxtwKdbmCz4
	fn1CeovbT6v1nm5mjPXcUmOh6A9qRTw597QJsPMeMpVfZEOs3AjMVRw2LPwdSCOpmICYNX
	g/1KDG57mgkZydb7qGLWyVEW+Dv73e0/056YQ2RYERWwe3kONeWSGkRlvHc4dXMnDnnWLD
	qhsX9n22885eynD4a8KApkgzHdZ14HqM9/izXJ2GaMyZa/xEaGRw2o2Gj1hsuDZTWQW/aR
	QRE+XZCOJ7B6nwS/faLPTd3aCf3MqDMTcfIqyaoByPScyfZ+LslcWJeT+6puAw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796391848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PtsLvGsdkzOOAcIn0f67e++ma6rw8YK2zMlZTVZdYlg=;
	b=hVCYbynlY0kPX/oaWYt8RKgfXuLShOe6S4LylUHt9aMdTEJ5ln/4tbhtmnSqz68US2lBfb
	wXTTr5XNU5ZEa9CQ==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-mips@vger.kernel.org, linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH 5/9] powerpc/vdso: Directly include the generic vDSO
 implementations
Message-ID: <20261204143910-6ee50294-fa7c-48aa-9255-efd93d548322@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
 <20261204-vdso-generic-include-v1-5-8f4ed31bfbbd@linutronix.de>
 <c8d58f15-a47d-4774-a519-b4399d806f0e@kernel.org>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c8d58f15-a47d-4774-a519-b4399d806f0e@kernel.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 11:28:19AM +0100, Christophe Leroy (CS GROUP) wrote:
> Le 04/12/2026 ‡ 08:30, Thomas Weiﬂschuh a Ècrit†:
> > The inclusion of the generic vDSO implementation through compiler
> > arguments is complicated and non-obvious.
> > 
> > Directly include the .c files instead.
> > 
> > Signed-off-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>
> > ---
> >   arch/powerpc/kernel/vdso/Makefile        | 10 +---------
> >   arch/powerpc/kernel/vdso/vgetrandom.c    |  2 ++
> >   arch/powerpc/kernel/vdso/vgettimeofday.c |  2 ++
> >   3 files changed, 5 insertions(+), 9 deletions(-)
> > 
> > diff --git a/arch/powerpc/kernel/vdso/Makefile b/arch/powerpc/kernel/vdso/Makefile
> > index 0d1a49529885..386eb3778934 100644
> > --- a/arch/powerpc/kernel/vdso/Makefile
> > +++ b/arch/powerpc/kernel/vdso/Makefile
> > @@ -11,19 +11,11 @@ obj-vdso64 = sigtramp64-64.o gettimeofday-64.o datapage-64.o cacheflush-64.o not
> >   obj-vdso32 += getrandom-32.o vgetrandom-chacha-32.o
> >   obj-vdso64 += getrandom-64.o vgetrandom-chacha-64.o
> > -ifneq ($(c-gettimeofday-y),)
> > -  CFLAGS_vgettimeofday-32.o += -include $(c-gettimeofday-y)
> >   # Go prior to 1.16.x assumes r30 is not clobbered by any VDSO code. That used to be true
> >   # by accident when the VDSO was hand-written asm code, but may not be now that the VDSO is
> >   # compiler generated. To avoid breaking Go tell GCC not to use r30. Impact on code
> >   # generation is minimal, it will just use r29 instead.
> > -  CFLAGS_vgettimeofday-64.o += -include $(c-gettimeofday-y) $(call cc-option, -ffixed-r30)
> > -endif
> > -
> > -ifneq ($(c-getrandom-y),)
> > -  CFLAGS_vgetrandom-32.o += -include $(c-getrandom-y)
> > -  CFLAGS_vgetrandom-64.o += -include $(c-getrandom-y)
> > -endif
> > +CFLAGS_vgettimeofday-64.o += $(call cc-option, -ffixed-r30)
> 
> Maybe it is time to get rid of this fixed r30 workaround ?

Sounds like something for you PowerPC folks to decide.
To me it looks reasonable.
LLVM does not support -ffixed-r30 anyways.

(...)

