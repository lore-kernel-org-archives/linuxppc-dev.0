Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D449F606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 05:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvH29o3x
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjVPS6dL7z2xlh;
	Mon, 07 Dec 2026 16:03:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:39::6"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796619836;
	cv=none; b=AJ+GN0ZGfGb5LL6/7NklM+7SEFI4a42o3QMAuwQup3SGRdUDw5rK46XalQWMH48F3mPIa9PqOGLKUvSfz9IjcJRGFd6SDmRdORODEPMBwWQM/J2tXrWxF2Me8l5waqkV/A7UQZpg9uyjwIiqFMYdemkh9kRZ3u0v4Lo7hOxD75CNeD7oGxFVYwJ+E0C3ISZAg2UPdk1oEDsugYetgVtrl2hamK5es/8Bjbv8kqds9Jb4RrY73HyfzxHlds15iaG23UlK/MwHWziZ39Cjf0z8fDWO2bgtasGhMLo3hWhXgTIw7lc7Im6oCjkVB5KOZDUpRoAEUKsO5EZp8b66tguHlA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796619836; c=relaxed/relaxed;
	bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=J2zMrWvbrLboKLHg6WmMQEZ5AkasJ+baNZwpegfbbitOkUnQMzKOzEKhPeAEeo/s9kV0x4BdeUT+yDQZ9QuQhBeK2MpHjdHfxZ0ESPOgvDnXLRyaQuI8W/yCB5XyO1LCg+iNZdQxZ6z/Qvk38T6pHBOYym9DQg0lk694R3+MIYilnC0EZAVV6knnn3vfPEWqew5NbgHfyAwVbN2OkBEe6xeFSR5j4M8/tJCd8NfsTDsfAVLQ1wuEYDLoU+4IMu+xafak9b5xr49weVF0yl6SEaRffbXxdvA8ZfWNmQRwdp+FunrWbHC14RWaIGSTvXMDi74FxQiSytIuJUOtXpDB3A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvH29o3x; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:39::6; helo=mail-pj2-x06.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvH29o3x;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:39::6; helo=mail-pj2-x06.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj2-x06.google.com (mail-pj2-x06.google.com [IPv6:2607:f8b0:4864:39::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjVPR2gVqz2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 16:03:54 +1100 (AEDT)
Received: by mail-pj2-x06.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso1356583a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 21:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796619832; x=1797224632; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
        b=NvH29o3xdvXVRvcZ0d/OAQJUe/PmEbL7V4G0sLmNZ/EmS23HxNufwrYbeRZC16K6eG
         Xb4f/EYPvYDw0Z5UnJ9Dg2r+5yiVmfvTP8T65HJ1lboe6aesk9vHyLpwO/lrkllMfvmd
         GcT5J3N6PECG794NH+rRV9FsTejmYdCNtFlTBaC92u0t/fhLSekum/OJpTZGUKMTove+
         FyKJS23ZO38JhKmoXDFs9qbo6ideqMOCIQVzYLkVs+10wgTT8qIokcZC84queIi2IJSt
         pdspm4MtxzNgrTNQJ79mFP2GBMroBi8Mb4FqHZLB38doT5dbU+2t5ggKEF1Xz8Abfhzl
         n4eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619832; x=1797224632;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyI0XcPOHch/T8X6t1NBrckqZOapY5zcC3JDEzL1Cy8=;
        b=TvyJWGVC0hhnRR4ciaAvQQJYzI2CqmdXLlX19CI5y74Fi+viBNNS+0gWPs9Hcvzi+l
         +ed7ldf0f39yqUZ6ybNi5Icf1ORDW6GsneWorNdE9NBDOWlzB+TNvGQRyfSBXmae7fNT
         hAgd/ynDeRwOhsI0RRFP0EjbT13odnnPeSUA1TzczvY+AIdlCvWfwi7igPhwRSdWhiX9
         816LsgJBYiKwMmNYHeihnBA7dDeeuLzLaNBHrF/YrK28D8V7AR/bWhT5R/bv+y10ccvw
         JaR54teDqPUoUQTzzWaf15NmsxwG+lnvFaARIibVuUZFYzaEjx1ODESlBgW5eff0KF8b
         vxyg==
X-Forwarded-Encrypted: i=1; AL+hErEFa0cV/IooIugFD1cg4YPuEnh4V7sphPmIud03eI9a/vXA9XTDrF0xn3KWpy78TnThVLhMlaXMWX8y14o=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGJGGXEQmQQB7y88X5zLdjvaRMKonVqLjB+aDT8IHB8S2EbEsO1
	sdevFhJezxHDXVTesF6Q+n+1jwpAtwSDTO21xdqbY93fH/kjTrRpC/Qj
X-Gm-Gg: AZFdTZe4dpmbSBqc4BMMx4xDmW6Qor3/khRqE2fPtfCVrvFNwekljmShsb6vL8yHA/M
	dVGX85Zui5MJ8lqJkDQk3yUOk4WqmDfWTL2MevWYf6Jhjch7DIz4iMH9rhpjPyfc87Wq7tMkfux
	e58NiofbsOKnAC0YPs+AfVhvNjMN+cDk/rTl7HHmRKJgDEDWpjWZj2zPHB7O/x5CaI6+4PAWUOB
	WLFmbYA3vWFkwIGzsXYmsuAFY6xAV0UhON3AvpiVHBtI7YDCzRr4Mf9QTxIn+UdiwPFF7MufE4r
	w/ioAjBshGtZ5YxhKKLo4vSSTgXJG42HH51VSzoKU3SJdbndTXBB+6gDyCGpTSh7RGVYEu/w4Qa
	u31gWB9H+c6n86JZDJfBAweWPq8HclPBYFqsyTH/GuENnVf0bQEYMzWxhstmgBbY1YmDrBbWlfy
	ocKmvA+nkFEzotCgtKv/ZGfS6LEm1g5OUiGikyD5OPHepBcHGXlmF+fiq+AsW6ycFYdd2gLyUxn
	P+0E5T4Gozjm0GcL0OTeC6NJr5LsaYpn/hQleSf6Zb3QGilggAkUpeE3mu5DGxsgVUycQLYkAUY
	KSyzsTfynOtwvKCF7mSOOROlU1idrq5PHt2Fp2WTU2q/z/zC+cBSlq13AFLsdZh54RCtnZdGEEC
	zb/WNyv4x+IHbyq4DazM3v6+yfUd1mRTg/xg4UaY0GmcUGi2dFv7NfFYBWHTzACThv/J645zsgs
	aBHPRrgvnO6vzEIRLdksNOWaTYvuNyj18=
X-Received: by 2002:a17:90b:580b:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b5e069afa9mr8908694a91.60.1796619832180;
        Sun, 06 Dec 2026 21:03:52 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm20456871a91.10.2026.12.06.21.03.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:03:51 -0800 (PST)
Message-ID: <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Date: Sun, 6 Dec 2026 21:03:46 -0800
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
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next] ppp: remove BSD-Compress support
To: Qingfang Deng <qingfang.deng@linux.dev>,
 Russell King <linux@armlinux.org.uk>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 "David S. Miller" <davem@davemloft.net>,
 Andreas Larsson <andreas@gaisler.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Alexander Sverdlin <alexander.sverdlin@siemens.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Ryota Sakamoto <sakamo.ryota@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Paolo Pisati <p.pisati@gmail.com>, Kir Chou <note351@hotmail.com>,
 Jan Kara <jack@suse.cz>, "Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
 Catalin Iacob <iacobcatalin@gmail.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jes Sorensen <jes@trained-monkey.org>,
 Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Carlos Bilbao <carlos.bilbao@kernel.org>,
 David Christensen <drc@linux.ibm.com>, Ard Biesheuvel <ardb@kernel.org>,
 Niklas Schnelle <schnelle@linux.ibm.com>, Mete Durlu <meted@linux.ibm.com>,
 Halil Pasic <pasic@linux.ibm.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Julian Braha <julianbraha@gmail.com>, Breno Leitao <leitao@debian.org>,
 Taegu Ha <hataegu0826@gmail.com>, Norbert Szetei <norbert@doyensec.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-omap@vger.kernel.org, loongarch@lists.linux.dev,
 linux-m68k@lists.linux-m68k.org, linux-mips@vger.kernel.org,
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-s390@vger.kernel.org, linux-sh@vger.kernel.org,
 sparclinux@vger.kernel.org, netdev@vger.kernel.org,
 linux-ppp@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Paul Mackerras <paulus@ozlabs.org>,
 Julius Bairaktaris <julius@bairaktaris.de>, Roman Smirnov
 <r.smirnov@omp.ru>, Sergey Shtylyov <s.shtylyov@omp.ru>,
 Linux Verification Center <lvc-project@linuxtesting.org>
References: <20261028063452.25812-1-qingfang.deng@linux.dev>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <20261028063452.25812-1-qingfang.deng@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/27/26 23:33, Qingfang Deng wrote:
> The BSD-Compress decoder assumes that accm is 32 bits, but declares it
> as unsigned long. On 64-bit systems, consumed code bits survive the
> left shift and corrupt the next code. An x86-64 PPP-over-PTY loopback
> test reproduces a fatal bad-code error on the first compressed packet.
> 
> pppd normally requests Deflate in preference to BSD-Compress when both
> methods can be negotiated. If BSD-Compress is selected and encounters
> this fatal error, pppd disables compression and logs:
> 
>    Lost compression sync: disabling compression
> 
> The link remains up and traffic can continue uncompressed.
> 
> The core compression routine has remained unchanged since Linux 2.1.67
> (1997), and the decompression routine since its introduction in Linux
> 1.3.33 (1995). Later changes have updated module integration and
> lifetime handling, kernel APIs, allocation hardening, metadata and code
> organization, without correcting the decoder's accumulator width.
> 
> A related problem was reported in 2024, when review suggested using
> unsigned int. The decoder still uses unsigned long. The PPP protocol
> drivers and compressors are orphaned.
> 
> Retire the optional and unmaintained BSD-Compress codec and remove its
> Kconfig and Kbuild entries and defconfig/selftest selections. Remove the
> unused internal DO_BSD_COMPRESS definition. Preserve the UAPI protocol
> definitions and generic compressor interface. Deflate and MPPE support
> are unchanged.
> 
> With the optional BSD codec absent, PPPIOCSCOMPRESS returns -EINVAL.
> pppd already probes kernel support and disables BSD-Compress negotiation
> when the probe fails.
> 
> OpenAI Codex assisted with the commit message, cleanup, and PTY testing.
> 
> Link: https://lore.kernel.org/netdev/20240812084312.14127-1-r.smirnov@omp.ru/
> Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>
Hi, Qingfang,

Thanks for this cleanup. I wonder if this is a record for the longest 
broken feature that went unnoticed by users...

There is a remaining reference to BSD-Compress in documentation:
Documentation/networking/ppp_generic.rst:(Deflate or BSD-Compress 
compression), as appropriate.  After this

If you fix that (just replace it with "Deflate compression or MPPE 
encryption"):
Reviewed-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Ethan

