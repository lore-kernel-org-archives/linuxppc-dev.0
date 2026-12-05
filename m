Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD36606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ltAxC5rf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhgL86jgrz2xSl;
	Sun, 06 Dec 2026 07:43:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796503392;
	cv=none; b=SFfDKXWcbPSDBBwaEA09eskBirWnhBzycC7mYdaR97aKASLD0xCVy5CBdTNCbO7lwIJQCpUpneE3i2DZDEhISq4VWubz+dJXFb4/ffY+YfgUho9GU1f3bNyHSeDSSUfmMzotQzO5JrR+fJzcdwz7hYbZTKrBLMsiH+2FzMvjLBjPYju22stIkcEtWoSiR7aC8h0fbPepzAW84xffux3FtkJSEK0BrErXbtbFBd+Cv7xm9CXIVA0mwzwhU0n4CcKLRLxBMCQgYB1M7uhc/I/MZM+p/m0t0Z8kyQkA1+J/gWtjg5/7aLJY/dRs5TjPCQofl6ZctKyXUHWiWwphkd5hpA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796503392; c=relaxed/relaxed;
	bh=yt3cPa/UGXe5LX9TJ6cQ+k1Nq6Al4syPMpUKsi7/eqg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=G6oYYWEXzWUYUzPpSQOqgzhyWpBQzPiMbZwxydF8eUtf4j8EQEXz3dNJMcFXTY/dMKvpizfhsgSoau3hNJHf4XFXFPXNwNHsHHk3CgdYMtbTccoimoRFzSxL3GaYPdF2DR3wQhqFID/HvaDVh2ZvCHMIGpYv1aCXZYvhESCJNnWxvp7Bl4L0JuecSJaH1+kiyPPXY3J22LqOeT0QsdF9VcIH1O9NLN20chs/dSwPIVWQg8iHLRSV+cLKTcfwWJa7NnEvFB+SHlHqEx6f0JvvblxaopE3zBszeoAo2+KMiuBZ7FqjEiSwT2yfvZdhubHKK0AJpJML3VQE4fSrEIJEXA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org; dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ltAxC5rf; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linuxfoundation.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ltAxC5rf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linuxfoundation.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=gregkh@linuxfoundation.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhgL76bYLz2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 07:43:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1ECD4361A;
	Sat,  5 Dec 2026 20:43:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395291F00936;
	Sat,  5 Dec 2026 20:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796503388;
	bh=yt3cPa/UGXe5LX9TJ6cQ+k1Nq6Al4syPMpUKsi7/eqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ltAxC5rfrmZTWF5K/7E1xRxbUBo0tn543fg+jUEvdS59FUIeIFxByzs/Ws9SUPiE2
	 +McViEhbSO78uUaQt7bKSYZjmJwLD1nvZa/Z5/oRxdx8uf3w81eqG5MLpwR2yavci5
	 OE8j/Z+VO8hRCc+inohdwSiQY+5hh8RupTVr5j04=
Date: Sat, 5 Dec 2026 21:21:55 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev
Subject: Re: [PATCH 0/4] tty: fix a stack overread and missing locking in
 serial drivers
Message-ID: <2026120538-morbidly-rocket-6fc9@gregkh>
References: <20261205063536.2519566-1-praneethb2002@gmail.com>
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
In-Reply-To: <20261205063536.2519566-1-praneethb2002@gmail.com>
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:35:32PM -0800, Praneeth Balasubramanian wrote:
> These 4 patches fix bugs that an LLM-based audit found. The audit checks
> code against the rules stated in kernel comments, such as "the caller
> must hold this lock" or "drop the reference when done". Each changelog
> explains the rule and the path that breaks it.

Your tool needs a lot of work, please be more careful.  I'm dropping all
of these...


