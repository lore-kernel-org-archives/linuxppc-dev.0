Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F6E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 23:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1qvtXIkM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfHdP4hMrz3fHc;
	Wed, 02 Dec 2026 10:48:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796168889;
	cv=none; b=LzqCsPgmqCp7Pk4BbnOVBrneJmUC1Juk2VvJn6Ukx3DpovPRy2xZjk+YY8EFqPtDCyQ+btRXLguvxga4lgb3QsKSZqefx/zT0NSmIxCO/0tQcCDWyiY8aetF/HwezwtacujTEUulyVMN/YkgktwEbvuRUIpzzDRK18RDGl/IxETEFUYj1MRnpdkMsht0ogBTvmnU1PgJl53tE3ZWTLklxMuQklXsbzSBogHytqha90zJzuvy5OGfchyipXcuksp5mTN664gbxidhJMHHLHNZw238zwTUohMhT3j88Pe+9GcwSLa2ZhCAdog6dSf+XxStijB6j+SNTAfYTftS+MCEkg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796168889; c=relaxed/relaxed;
	bh=5oT4I/IDVFHuGQoeCxGBeOBaCok9indgcQ46VGwa3JI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=D/ag9wDweF7Fs6FowtYCFObUrUXRadpqn7awq/2gB4N7aNFjQVQ+bXqlh//qqElpPv07ZbaKAswzNrhKPSusMwdf6GFGOATgCBVM0W24Vn3T9p1r8KnklHPBgCjU/rTRrfEJWj0APpIntNFXC9r68UVagbtaS7x5I4jJ0Sk2mwYMRnsFC79Mc5DvvNY+Oz74myq6anuqc/893RyS0B7JGJtvX3tB++Uvq5crHceB+iJNoKgPH3/tkOxEZXr1m0QDT3exrsoJZOoyN/XCoQIb/6BNr4VQ1RD4NKqS6JdhmSBZ8tkTsAbbCr9/YdP5fmW359mrjCHD5FpGmP/80Lo1/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net; dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1qvtXIkM; dkim-atps=neutral; spf=softfail (client-ip=35.89.44.35; helo=omta36.uswest2.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org) smtp.mailfrom=roeck-us.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1qvtXIkM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=softfail (domain owner discourages use of this host) smtp.mailfrom=roeck-us.net (client-ip=35.89.44.35; helo=omta36.uswest2.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org)
X-Greylist: delayed 338 seconds by postgrey-1.37 at boromir; Wed, 02 Dec 2026 10:48:08 AEDT
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfHdN6F3Vz3f8B
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 10:48:08 +1100 (AEDT)
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id YT5DxXvicRiNxYXSzxYDbe; Tue, 01 Dec 2026 23:40:58 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YXSyxnEEhuJrPYXSzxM65I; Tue, 01 Dec 2026 23:40:57 +0000
X-Authority-Analysis: v=2.4 cv=WLZ/XmsR c=1 sm=1 tr=0 ts=6b0f5b09
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=xpxefOxew168TlSVL5YA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=5oT4I/IDVFHuGQoeCxGBeOBaCok9indgcQ46VGwa3JI=; b=1qvtXIkMWIlo
	45uj68kyyHm3rPZ5M5nuINEKGN3RVjGx5HBauR6D2pjKa/5z1HEr7d5eKfE0JKZvLZA017HTNR42W
	RxZYYoUHTbpJ6oQxJeGdPGpqzgZHTfrZWNJjcIM9q4yKVoGn3TJxRwF0e6k1yQnoHD2QZtzscgrJT
	G4ivYE4BcZwbFD8+ZxFzrDbJHeSWV/ooXnHJ3/NndngetSMcSEJ7tyk/Q+Tap6wDtwBJ9qy0p0UC4
	PKeFCswKlYUUpE1kyMp/SZiXA2CyvunhH8LIlqxgzCfJS3S2HUEmG8OqrkvuJDUKA22wPlaoVPYoB
	pgD/1ikLFuoGV6/24HacOg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:43040 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYXSx-000000035Qx-05dd;
	Wed, 02 Dec 2026 05:10:55 +0530
Date: Tue, 1 Dec 2026 15:40:53 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/3] watchdog: max63xx_wdt: Add support for specifying
 WDI logic via GPIO
Message-ID: <4c3fd749-d013-4b7e-95ce-2ddf5b59447d@roeck-us.net>
References: <20261124050118.87944-1-pepe.schlehofer@gmail.com>
 <20261124050118.87944-3-pepe.schlehofer@gmail.com>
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
In-Reply-To: <20261124050118.87944-3-pepe.schlehofer@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.ozlabs.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYXSx-000000035Qx-05dd
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:43040
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 59
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMWmXpF+KNJoFZROb1q/1px+VI8GsI/aSxMfRDQqmTKfXG4wyE8vYTSp8c81l2bYNJ4oXHVmRowfciZbEh4NHdj45WzTWByzNFgi3NB6uo3cNrzwIRGO
 dJ6qu+x+5GuNsUsoErmuX3MdqdEE/4hJo5h0dAE5XuWZNMkf4HsS1HOQQKWz0QKGKq0yl2bqsh1+ht1+2FTVst+UPUYradBSguqG8mDCar7dLFW/7wItf55i
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 06:01:17AM +0100, Josef Schlehofer wrote:
> From: Pali Rohár <pali@kernel.org>
> 
> On some boards the WDI (watchdog input) pin of the chip is connected to
> a GPIO, and only the SET pins are mapped to the register.
> 
> Take the GPIO from the optional wdi-gpios property. When it is present,
> ping the watchdog through it instead of the register.
> 
> Signed-off-by: Pali Rohár <pali@kernel.org>
> [pepe.schlehofer@gmail.com: use wdi-gpios, request the GPIO as an output
>  with devm_gpiod_get_optional(), ping without the lock, include
>  linux/delay.h, update the header comment]
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>

Applied.

Thanks,
Guenter

