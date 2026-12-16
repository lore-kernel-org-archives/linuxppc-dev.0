Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745BC606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 07:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=mWsEfCxE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq58m4qQpz3cLj;
	Wed, 16 Dec 2026 18:27:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797406040;
	cv=none; b=HUxiYvpRxsCV4+Qn9vfIr9//OFZxBiT6JSaFU20quKf/d/76+FaxGvqNvbEAXSMMlz11/rC/gz4KYXBSsT5xx218sfuQHLp8XtNPxyYupSmIvkDpr6pC4j6UWCy1JxX8zMjeahslr4RCDZe7uzGXQ/l8PJ9LEGCtxWHl6reXmk5bV8YV71UZ8Z2BEQdtvxrAF5p5b0kv8epCDc5jta5W9UpiIDnVI3BttWcBEXceDK3gDKRWhBtxaaT1dQidDtBi1900DMU2wg9Uvr8SpA8KXDFHYEeGPBqRKSsZfV/4SkZPm/dn/fwxuH4YVD0gD6GXM0Szlan2L7VYZTRUUPc3EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797406040; c=relaxed/relaxed;
	bh=9aNE+U+hGISiaRnYAIo2SwX8CUb2S3vtWgWhpaH+Ntw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=N9J5QkQu9RZwqe+Hly6Hoifehh32PRt2bxSrKXpljTaQuoGH54rExnWh26BgdJQnstV5lK9nAaELDm5DqQy2RkIR4Z+EwaGV2S2X4bpaECxzcZ/H+R82Lxt1JekNU3JCyliMIHAuqeVYTcqQwYfEQJQeGBXZKSf59f0KiEa7l9T4QuDEsdyHFN/SLUNRTeCJ5L27cFR6U3ogzR83ndUv2O+8htHrekfxX2HU7CJ7w+5ERbpxgV6tXSelV4qMMCc22/ByZr7r3SFtjcUAxHX4MCmx/uKRXJVUuBKYbpi/G5dSWrcU3YfhxjfWx9HI8VsBnBkU3rFVPrwonNP91N4Sng==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net; dkim=pass (1024-bit key; unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=mWsEfCxE; dkim-atps=neutral; spf=pass (client-ip=159.69.126.157; helo=todd.t-8ch.de; envelope-from=linux@weissschuh.net; receiver=lists.ozlabs.org) smtp.mailfrom=weissschuh.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=mWsEfCxE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=weissschuh.net (client-ip=159.69.126.157; helo=todd.t-8ch.de; envelope-from=linux@weissschuh.net; receiver=lists.ozlabs.org)
X-Greylist: delayed 505 seconds by postgrey-1.37 at boromir; Wed, 16 Dec 2026 18:27:19 AEDT
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq58l2JPNz3c2v
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 18:27:19 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797405527;
	bh=LZHK3RZQyYwpy4CHqJ4FYW4+Q3GGtZm29nfvDja4gcM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mWsEfCxEW5RSbUyxXqdAtT26cBe7u7ZwUtUQygsFVe040MtcvG1Zv3+Whncp5+Vte
	 /SROMbGX1dp4HGTLt+4+uA4Gr4Ha30U4tB9EFhccY39BjKYfFqoymPy26fW8OJfA+K
	 mfgm1yRDPF1cnpSsRurX4uq9EglIH1GuwzqKY7ns=
Date: Wed, 16 Dec 2026 08:18:46 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] powerpc/vdso: Add support for vDSO installation
Message-ID: <400691d2-a96a-4b40-92ce-c997bf825396@message-id.t-8ch.de>
References: <20260710-powerpc-vdso-install-v1-0-3015af1aa354@linutronix.de>
 <20260710-powerpc-vdso-install-v1-1-3015af1aa354@linutronix.de>
 <9bc010cf-5160-4c20-b34f-93ca40d044e2@kernel.org>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <9bc010cf-5160-4c20-b34f-93ca40d044e2@kernel.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 07:28:41+0100, Christophe Leroy (CS GROUP) wrote:
> Le 10/07/2026 à 08:14, Thomas Weißschuh a écrit :
> > From: Thomas Weißschuh <linux@weissschuh.net>
> > 
> > 'make vdso_install' can install the unstripped vDSO files,
> > so that they can be shipped to the target system for debugging purposes.
> > 
> > Add the necessary variables so this also works on PowerPC.
> > 
> > Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
> > ---
> >   arch/powerpc/Makefile | 3 +++
> >   1 file changed, 3 insertions(+)
> > 
> > diff --git a/arch/powerpc/Makefile b/arch/powerpc/Makefile
> > index a58b1029592c..78112e032c50 100644
> > --- a/arch/powerpc/Makefile
> > +++ b/arch/powerpc/Makefile
> > @@ -391,6 +391,9 @@ vdso_prepare: prepare0
> >   		$(build)=arch/powerpc/kernel/vdso include/generated/vdso64-offsets.h)
> >   endif
> > +vdso-install-$(CONFIG_VDSO32)	+= arch/powerpc/kernel/vdso/vdso32.so.dbg
> > +vdso-install-$(CONFIG_PPC64)	+= arch/powerpc/kernel/vdso/vdso64.so.dbg
> 
> In the previous version [1] you also had a line for CONFIG_COMPAT.
> Any reason for this difference ?

It matches the kconfig symbols used in arch/powerpc/kernel/Makefile.
CONFIG_COMPAT already selects CONFIG_VDSO32, so this is shorter.


Thomas

> [1] https://lore.kernel.org/all/20260320-powerpc-vdso-install-v1-1-b4b551689709@weissschuh.net/
> 
> > +
> >   archprepare: checkbin
> >   archheaders:

