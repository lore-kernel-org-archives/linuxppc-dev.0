Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E43606A330
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 10:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9xVOxy0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgns64H5cz2yNj;
	Fri, 04 Dec 2026 21:33:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796380410;
	cv=none; b=D9EInF0XPmQmNULbn3R36z7aBdFUbo2SnGV683s2avdhco2DhI2mcJH+s7479oIHAgt8ZM81vlQ2DtEGZuH5okDS3UREH3vdErqZ5ohsQYa4b2hhFl36CwGNrGo/lVrJSdc57IsLhIzTYQpIwJAojpdE6bBsB5vAU7iW/NjGdFrFZtvx+1+vENKZEZDJMKISwXiPaqIDFUB7lHGx0TDphkCNEn2NDNzLV4TIoFngpL3GPXCK+Mdz72m/vbonzyDrtfjAtroXUKjCkuSvA1YLggEsP43StrYYiPxAd6uSRFRw6xZQj1W7knfhYcUET3Cy/9LRXUEAfRC9ccWVxnDCxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796380410; c=relaxed/relaxed;
	bh=4ITQHqdPRxjb9HJqRcF4INtoLVy9qxakFWUC0jqj7Vk=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=XZWa0G5M4tzqi7CYN/FO+9NLE0VO9RLyR26BCxaAdfO4FddJ1/cxFfH2HocGtHbQiKhYsIbm/gEGpBVbXwf/OXciGg2zntYZLKJCS0NJOLhh9K0/4I+/9LRwIrYnXGfqExBekuepAPE/eMLiqANF5rLlLuu3zXN4AMNRZbCmNpnnWDT1V9qN7KXFIrcU320Cnn6C5f93NxY3BvKkF+80/Wb6RoHEBxjhx5y2y9eH/0OEgg6zsCoUGMZJ6zhx2/O5B/f6lO/0pPipTVBuYznUEWVttdUK5ZW8S6hdhemXdQtOt7hiXVni8910qk4XifxtrJUE91z1aD+Vcg2YabtJKQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9xVOxy0; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9xVOxy0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgns56zCsz2yD3
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 21:33:29 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 948B062D11;
	Fri,  4 Dec 2026 10:33:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA8E1F000C2;
	Fri,  4 Dec 2026 10:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796380407;
	bh=4ITQHqdPRxjb9HJqRcF4INtoLVy9qxakFWUC0jqj7Vk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I9xVOxy0MOoa8jY8eyYN/A7P8zjyZT6RPkvrW19Fhq38odaLFmjDxObfzpvtZJyga
	 WFXAThKskJGfHRQPc7o+Rny2uC0TMYvAPMm2AtXsWtEwiArSsNM4dXP8UKLKuryENA
	 8j4Zip0Ce6vgkH5SeoeeYsa2Z/4p8VrBmKyS/P104DOanQyjXfVDrrGebLMIyNesJC
	 m6cWnj9x9vhQKwVxbRQsyE3EKvsfl+apMdjbeYPT68pVZd0ZB43q6PhwNtFLovOk3p
	 1uj7d6CTP4vnUHRqCIVpXuBZImlNGwRMnkRBMS1MCoKFKFz7CfVrnVLcW8K1R2LvAN
	 VwTt1ajJlq6gg==
Message-ID: <dd16168b-d95f-4cca-bd53-65267210db04@kernel.org>
Date: Fri, 4 Dec 2026 11:33:20 +0100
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
Subject: Re: [PATCH 0/3] clocksource: Drop the inclusion of asm/clocksource.h
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 sparclinux@vger.kernel.org
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 04/12/2026 à 08:26, Thomas Weißschuh a écrit :
> Only x86 requires asm/clocksource.h. As the generic vDSO infrastructure
> includes this header all other architectures are force to provide it.
> But on x86 all users of the header already include it explicitly,
> making the inclusion from linux/clocksource.h unnecessary.
> 
> Drop the inclusion of asm/clocksource.h from linux/clocksource.h.
> 
> Also remove all the now unused architecture-specific files.
> 
> Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>

Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>

> ---
> Thomas Weißschuh (3):
>        MIPS: vdso: Drop the include of asm/clocksource.h
>        x86/vdso: Drop the include of asm/vdso/clocksource.h
>        clocksource: Drop the inclusion of asm/clocksource.h
> 
>   arch/arm/include/asm/clocksource.h        |  7 -------
>   arch/arm64/include/asm/clocksource.h      |  7 -------
>   arch/csky/include/asm/clocksource.h       |  8 --------
>   arch/loongarch/include/asm/clocksource.h  | 12 ------------
>   arch/mips/include/asm/clocksource.h       | 11 -----------
>   arch/mips/include/asm/vdso/gettimeofday.h |  1 -
>   arch/powerpc/include/asm/clocksource.h    |  7 -------
>   arch/riscv/include/asm/clocksource.h      |  7 -------
>   arch/s390/include/asm/clocksource.h       |  7 -------
>   arch/sparc/include/asm/clocksource.h      |  8 --------
>   arch/x86/include/asm/clocksource.h        |  2 --
>   include/linux/clocksource.h               |  4 ----
>   12 files changed, 81 deletions(-)
> ---
> base-commit: 13ce64b722d15fc70ba54dd5d4bafc99f2a1bc11
> change-id: 20261203-vdso-asm-clocksource-066f9c12d20d
> 
> Best regards,
> --
> Thomas Weißschuh <thomas.weissschuh@linutronix.de>
> 
> 


