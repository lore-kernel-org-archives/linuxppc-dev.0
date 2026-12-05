Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418AF606A682
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 18:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BNryDbGm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhcq62KrVz2yDs;
	Sun, 06 Dec 2026 05:49:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796496578;
	cv=none; b=K+bCpvzWEtq+HS4wRJYxu/FBJ//f8hRx4tIzlh2BdMXRF28Qxa7isr4062YhvwaCq8nSS0OYy9alVtUtvhnp0MY5UYnFTw9B7N3eDWBK2lqBQYLdHjZSaATki/YlYOf+ao1Ab/uUR+Z5O8nivOTtIKPnNEnBLu6/s/QtSvRcMa46LZ3x3tRRWZWDbyBgr0kx+U/5DQRz9HBsIx2aAV4Pg8RLRCbjymg8a2uBuZu9fkdhe2oIR/kWdjaLH8FShXWGXZL2e1zXqVxTUefoSjO7/i3akboNdBh/wYTQT33HQ5KY5l/Dy8nIBn0z9v+vpIIf18s9qafieiNN/pMrtlMi5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796496578; c=relaxed/relaxed;
	bh=xS2WkNF2hv8vx4PFs6yyeS0duTzW+OAeesO88YIjNz4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Thrqzl0KtJRZBLPw8pZQXDfOHZUDN/w10rryIydgBfhjJPOe9qhGnpuQVzMxsEyxspHqR/uYTB1fFE08iPer8xauU6+T3jkRKLgA9i65KosTlDvI11658oDD7AtBEJfBoTm/mAEjpFweQiRE0WNz/XTYTEKVEtm2ytZWp8x2MTzb0og5Nqrym6o2qVtXvu5a1Td1Fxle9BrEr2L39BYG54tyCtU34oU0JJ64qb8k897JHQqWO4Jp6PCee8zIRliAV7fikoU3VdwSrApFqeNGFR4QND4+OEXcthYad1cnMh38N2T0F68+KeaHh4AUyp9WY7oACkqqEu8BafKBPf9CKw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net; dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BNryDbGm; dkim-atps=neutral; spf=softfail (client-ip=35.89.44.33; helo=omta34.uswest2.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org) smtp.mailfrom=roeck-us.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BNryDbGm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=softfail (domain owner discourages use of this host) smtp.mailfrom=roeck-us.net (client-ip=35.89.44.33; helo=omta34.uswest2.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org)
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhcq35vh2z2xSl
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 05:49:34 +1100 (AEDT)
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id Ze8DxOtlFAR1iZunixI318; Sat, 05 Dec 2026 18:48:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZunhxK1NXhDA5ZunhxIQb0; Sat, 05 Dec 2026 18:48:01 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b145c61
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=_jlGtV7tAAAA:8 a=m3osoO5VrD3k2lni5h4A:9 a=CjuIK1q_8ugA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=xS2WkNF2hv8vx4PFs6yyeS0duTzW+OAeesO88YIjNz4=; b=BNryDbGmDSuvlRq5tJau/722G+
	JbrOABcb0AwZ3UL5knyQVehAYkHLLg4LznghMYH7nQ2YMNlsOX1RLJz7s1Rq5V33d7aLzX9ZKbEqG
	FVs5o+uoD+pV+R1l16ZoU3o7IBmCvbBSQeS9Ycjk6nNqBDlQIOkECq9ddy7WKVOy6v6QzLw+MfCQz
	WVNtbjc6U4lj4Lbbj4DxtRZzcmAnSMt9NiN+JSNjA5beKH5xyblEdV34fZRe6FiblfGWCiAWqQ+8h
	qQDvcjon8/VVtVC0dAfCoJF6HTE/GlCG9ubyevwejkbVKR4MfN8gDT2hWbO3hGLjE1m8x0E+8yxp+
	TFWOtrfA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36842 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZunh-000000012if-09qG;
	Sun, 06 Dec 2026 00:18:01 +0530
Date: Sat, 5 Dec 2026 10:48:00 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] powerpc/booke: use IS_ENABLED(CONFIG_BOOKE_WDT) for
 WatchdogException
Message-ID: <3ba22852-d883-4110-b33d-9a09a36b6656@roeck-us.net>
References: <179635170533.74470.14039483594135636314@163.com>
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
Content-Disposition: inline
In-Reply-To: <179635170533.74470.14039483594135636314@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.ozlabs.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZunh-000000012if-09qG
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:36842
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 43
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIgxpH9Bg2klcERmJzBEozfpo2/Onc/bdwF5nGJ1ihvIS7fWpexGZvuoDafGJbsDG0XUIQRRwq0Ryspa2/AaLJXMmX+4HIJnbSR7tReOrKRcjvp5N4eV
 0kur+UQcOVLFd+TzG0m9y5r2pz+pihPF8NSqe6++6XsbRto++v/J6sEsENCLKxjVYphtiqP6e2n9nVXzxqsTapk8H+7U+gGkwtz9TnLmJwXcVaweB4XNF88N
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:35:05AM +0800, Pengpeng Hou wrote:
> A modular Book E watchdog driver can enable watchdog interrupts, but the
> exception vectors and kernel handler currently depend on the built-in
> spelling of the driver option.
> 
> Include the matching exception handling for module configurations too.
> Keep the vector, C handler and KVM dispatch guards consistent.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 609af38f8fc0 ("powerpc/booke64: Critical and machine check exception support")
> Fixes: 6328e593c3df ("booke/bookehv: Add host crit-watchdog exception support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

I previously had applied this patch to the watchdog tree,
for some reason not realizing that it idesn't even touch watchdog code.
So I dropped it; it will have to be applied through a Powerpc tree.
Sorry for the confusion.

For the record:

Acked-by: Guenter Roeck <linux@roeck-us.net>

Thanks,
Guenter

> ---
> The patch was prepared with Gemini and revised with Codex assistance
> (Assisted-by: gpt 5).
> 
> Built the PowerPC watchdog exception paths with Clang 18.1.3 and
> BOOKE_WDT=m. On 44x, traps.o and head_44x.o gained WatchdogException; on
> 85xx the change was visible in traps.o, kvm/booke.o and the preprocessed
> head_85xx.s; on 64e it was visible in traps.o and exceptions-64e.o. It
> was absent in those checks before the patch. No watchdog interrupt was
> triggered.
> 
>  arch/powerpc/kernel/exceptions-64e.S | 2 +-
>  arch/powerpc/kernel/head_44x.S       | 2 +-
>  arch/powerpc/kernel/head_85xx.S      | 2 +-
>  arch/powerpc/kernel/traps.c          | 2 +-
>  arch/powerpc/kvm/booke.c             | 2 +-
>  5 files changed, 5 insertions(+), 5 deletions(-)
> 
> 
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> 
> diff --git a/arch/powerpc/kernel/exceptions-64e.S b/arch/powerpc/kernel/exceptions-64e.S
> index 63f6b9f513a43c6c07078918af141bd9b55f19b8..4a47ad68e825a35a4f2cd1d1e5eecfcd6cb5358f 100644
> --- a/arch/powerpc/kernel/exceptions-64e.S
> +++ b/arch/powerpc/kernel/exceptions-64e.S
> @@ -648,7 +648,7 @@ END_FTR_SECTION_IFSET(CPU_FTR_ALTIVEC)
>  	bl	special_reg_save
>  	CHECK_NAPPING();
>  	addi	r3,r1,STACK_INT_FRAME_REGS
> -#ifdef CONFIG_BOOKE_WDT
> +#if IS_ENABLED(CONFIG_BOOKE_WDT)
>  	bl	WatchdogException
>  #else
>  	bl	unknown_nmi_exception
> diff --git a/arch/powerpc/kernel/head_44x.S b/arch/powerpc/kernel/head_44x.S
> index 25642e802ed3da4397ce18537e828d0149bc0d69..3b3c4837bb74140fc010dbd5882a462252adab33 100644
> --- a/arch/powerpc/kernel/head_44x.S
> +++ b/arch/powerpc/kernel/head_44x.S
> @@ -294,7 +294,7 @@ interrupt_base:
>  
>  	/* Watchdog Timer Interrupt */
>  	/* TODO: Add watchdog support */
> -#ifdef CONFIG_BOOKE_WDT
> +#if IS_ENABLED(CONFIG_BOOKE_WDT)
>  	CRITICAL_EXCEPTION(0x1020, WATCHDOG, WatchdogTimer, WatchdogException)
>  #else
>  	CRITICAL_EXCEPTION(0x1020, WATCHDOG, WatchdogTimer, unknown_exception)
> diff --git a/arch/powerpc/kernel/head_85xx.S b/arch/powerpc/kernel/head_85xx.S
> index 8867596d35adc8197f07bb04971c16aa8f6485a2..8e17c8642b2f549e58a0c0121b855e49b6ce44f7 100644
> --- a/arch/powerpc/kernel/head_85xx.S
> +++ b/arch/powerpc/kernel/head_85xx.S
> @@ -404,7 +404,7 @@ interrupt_base:
>  	EXCEPTION(0x3100, FIT, FixedIntervalTimer, unknown_exception)
>  
>  	/* Watchdog Timer Interrupt */
> -#ifdef CONFIG_BOOKE_WDT
> +#if IS_ENABLED(CONFIG_BOOKE_WDT)
>  	CRITICAL_EXCEPTION(0x3200, WATCHDOG, WatchdogTimer, WatchdogException)
>  #else
>  	CRITICAL_EXCEPTION(0x3200, WATCHDOG, WatchdogTimer, unknown_exception)
> diff --git a/arch/powerpc/kernel/traps.c b/arch/powerpc/kernel/traps.c
> index 3a8f5416e3f6e1edbb654a763dc82060682549ae..bc780c7c198d8541a9fffc4158b142082dc3a71e 100644
> --- a/arch/powerpc/kernel/traps.c
> +++ b/arch/powerpc/kernel/traps.c
> @@ -2240,7 +2240,7 @@ void __noreturn unrecoverable_exception(struct pt_regs *regs)
>  		;
>  }
>  
> -#ifdef CONFIG_BOOKE_WDT
> +#if IS_ENABLED(CONFIG_BOOKE_WDT)
>  DEFINE_INTERRUPT_HANDLER_NMI(WatchdogException)
>  {
>  	printk (KERN_EMERG "PowerPC Book-E Watchdog Exception\n");
> diff --git a/arch/powerpc/kvm/booke.c b/arch/powerpc/kvm/booke.c
> index bda86a076f7217e785c566d3f625fa41f86c650c..46cedbfe5268e5e62f91c1c6e2d923e29510061b 100644
> --- a/arch/powerpc/kvm/booke.c
> +++ b/arch/powerpc/kvm/booke.c
> @@ -960,7 +960,7 @@ static void kvmppc_restart_interrupt(struct kvm_vcpu *vcpu,
>  		break;
>  	case BOOKE_INTERRUPT_WATCHDOG:
>  		kvmppc_fill_pt_regs(&regs);
> -#ifdef CONFIG_BOOKE_WDT
> +#if IS_ENABLED(CONFIG_BOOKE_WDT)
>  		WatchdogException(&regs);
>  #else
>  		unknown_exception(&regs);

