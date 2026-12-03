Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A219D606A335
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 08:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=mX4ROOi/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg79Y6CYPz2xNT;
	Thu, 03 Dec 2026 19:30:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:e0c:1:1599::14"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796286625;
	cv=none; b=feS1jRw1F9jj8ki/2P3taWdiaqrILis7N+oUmH0XG2UaaIJFji1x6aVYKc9naeFig+IXsESckuYuyPXCEaKmxxckfaqlwIVzdpogS8jFHCkAR4zYwI4NaMEH3mu9k/rT6LUr57ni9RckbMXo54js16e1hJUbW17HxjApMDb1/MfUEMhq3QFQQOEFvdqmzQz+TxJRcjmBndMJslyAwFTAt+gsL0egwncbQW2GzqvDvc9hbpPqovcNZmqIGWAScCm5V73OO40+x+0JXIO7Qxt9IP9xague7Le0Q7/JHjxPGIIXugsaJNYOxhud9HoL2dlSWMqB0OoQBYC7hXYq5Abbsg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796286625; c=relaxed/relaxed;
	bh=jyihEOSZLGe5IYe44QVhEolsYLsqFldS7A3eX2FxQEI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=dzvyAk8bw4UMF6ZruykIERVgV6TA/DzD5739K+I6ZivyCYx2DlslRExrgH2mVp4Bu2G5KnNt1vMko+XhVGeF06EevQcyxrL4GISailjRvG3LkVKuiZWy3GRo+OjKJa5giZvqH/Xv3os3bv2/bFpnE7ly+2+80aBwLODz9unZ/sfGQolLR84mgJ2S/N6KVeOUDJ9w9AP6xwNU007+bf0LVWXDvzAvHsKhTkkmO80y6pXMYauiAT+2DIuvetEOpkjO0R+d5KvwAJLlwfKMvZ+LPa7oSwHiy9V9JvIWG9+F7H7v0R6hTd3ltsULY42CdhheAU8fvJk9DMPDoUd11XWwPA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr; dkim=pass (2048-bit key; unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=mX4ROOi/; dkim-atps=neutral; spf=pass (client-ip=2a01:e0c:1:1599::14; helo=smtp5-g21.free.fr; envelope-from=vjardin@free.fr; receiver=lists.ozlabs.org) smtp.mailfrom=free.fr
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=mX4ROOi/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=free.fr (client-ip=2a01:e0c:1:1599::14; helo=smtp5-g21.free.fr; envelope-from=vjardin@free.fr; receiver=lists.ozlabs.org)
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg79W3qc4z2xKv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 19:30:22 +1100 (AEDT)
Received: from L30177.local (unknown [78.242.1.252])
	(Authenticated sender: vjardin@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 8D53F6013A;
	Thu,  3 Dec 2026 09:29:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796286612;
	bh=PIJloDIlsFkmlGVGpCOMHr8FE5n/02aqpdz6Oxzr1cs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mX4ROOi/DCRTRzuZwqipAcjHsbeOhVuHHrB9bIjytCDNYaVxFzRnmsTXbcqiaLDsG
	 uWwFdB13AhMJ6nORBZ7vGQ15HMe8FTIfB6fuwXvFDD6U6Y6GyypWKseEMtZ888+bLb
	 lgO5i2r11ncbpfgr4KGdWqDglkHU6O0DcPHvI6LWGNzbiSOxMOHh3ApOuuhL8VebIs
	 jsT9t4n2zz+whmd7aQg7bqMIEIMv5vwhfrjB0oJgIX9Kz/3P0TOtIyifiPela0ZQQK
	 F+h3Xzd0StD5eQknqYgolBUaeltgdiLGsPY9/DxDZ+xA+Q8hU6g0oGuV1YwtFKy655
	 P/QkJzBzy/Zow==
Date: Thu, 3 Dec 2026 09:29:46 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Linus Walleij <linusw@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev, Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Subject: Re: [PATCH v8 0/6] lx2160a: change the pad muxes through the RCW
 override
Message-ID: <axEoev0-d17JT5VY@L30177.local>
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
 <CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com>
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
In-Reply-To: <CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com>
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

On Thu, Nov 26, 2026 at 01:53:00PM +0100, Linus Walleij wrote:
> Once the review is complete, can I merge all patches except the DTSI
> patch through the pin control tree, i.e. does it have the right ACKs?

1/6 now has Rob's Reviewed-by:
  https://lore.kernel.org/all/179615294580.2975946.1139966437623174144.robh@kernel.org/

so 1/6 to 4/6 have their review tags for the pin control tree, can you
merge them ?

5/6 and 6/6, the DTSI, for Frank.

Thank you,
  Vincent

