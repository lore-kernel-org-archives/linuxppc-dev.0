Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3C7606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 06:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hDeiVxv1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdsDk0rGGz3bnm;
	Tue, 01 Dec 2026 17:58:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796108326;
	cv=none; b=QSVsePUdISEj32rBb+MxhPjfQF3rrlxai6zOWo48TNtvIXTIYjUJs8heiyYTjcrMJOpOrBewgpFHo0NuJ2uuNBUwyWujZ8E5rfo/6/LonOwOA406LsjASbJ2mctwTkPudN1FIXbs0JFVemQAAxOvSjGw9XB75avNfWHZPRDG4y081G4pt4KKdGgYL1eWul1GM4tC9XmyRHTjJH6XUQTiQq/aiJ606z+SxuheCtvMnTkODj7f8E+j629b1rEWB4FzlL/YcpxxtMEREqAZja7y9sMkLBRTBK8wHG7w0VuC158IAgKkFJA4D8sievZqt8wtRzisnHEDsMes6XMocSgJJg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796108326; c=relaxed/relaxed;
	bh=dkT5NtPmtNVE+5WZgo86ioIuL8/8hO/cJDx8L+2ZAu0=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Y3ekAF8Wf5bN8Fr/eAwACiaVmBRS32tRUKrgeBQuQSDQv7DVsgq3WlEw32FHcZ4kC7OW2sbrSbUrHj/mjh9WRbZxsviKN9j3cqPcJCIURofScccNDMLhpbAbErFFG2zctb0goEJp5XFUyWtG2QuE1Co0wxgCB68jvA1hyHDUx71/UQfH3QDDeX4J1+Gx8WAFpjhg9GWtYtSaTi/wig17SuhotZEQGoEH2dFz4EdZDbKN/7ndO3sOgD+G4HU6zAsCuoNPmcZ7QQl3WReJaezXBRuivF5BTIXp3QGflnFmIc4yFa76y+wTrEX+mqrgPJ7/mICdNXW6LRDYusJ0kECdyg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr; dkim=pass (2048-bit key; unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hDeiVxv1; dkim-atps=neutral; spf=pass (client-ip=212.27.42.5; helo=smtp5-g21.free.fr; envelope-from=vjardin@free.fr; receiver=lists.ozlabs.org) smtp.mailfrom=free.fr
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hDeiVxv1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=free.fr (client-ip=212.27.42.5; helo=smtp5-g21.free.fr; envelope-from=vjardin@free.fr; receiver=lists.ozlabs.org)
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdsDh1Lw1z3bmM
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 17:58:43 +1100 (AEDT)
Received: from L30177.local (unknown [IPv6:2a01:e0a:ac2:22b0:cc6:2dfb:42cd:8026])
	(Authenticated sender: vjardin@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 74EBA5FFBA;
	Tue,  1 Dec 2026 07:58:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796108318;
	bh=5GwoTCJnxV/KF/JmzXaP0F7aFwvCJMcJDp24ZD5pURU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hDeiVxv13HMpUG/7WNlkGuDNQ8TpFmeqNkdoQdHweyqOnY5X0erVkwT5e5Vf0SGq1
	 rugKm2ElQL+ZOt/oVzof67xQbiH8h0mqKrsJ3lQXvm8Url8UtIP7mIAagOxOSPRG+3
	 HYYlM2kCv0W2w9N5wCwWmUykLescLqbBAOWSv7T61a6MzgeutX00hFheftoqokzSih
	 pdoUiOs9YIHoK+fiCg0zZrLivHTU9S3SE00D+6y/OWIZ03mXHW39UQIdzjUAH90SOC
	 D+myxyCTrZsPLI8JaP9E+AzER3BeqjY2pVNoCtREHURBm8UfkulDTwleAWvOgrl/ez
	 erdcIw1PYDQKA==
Date: Tue, 1 Dec 2026 07:58:16 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Linus Walleij <linusw@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev, Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Subject: Re: [PATCH v8 1/6] dt-bindings: pinctrl: add the NXP LX2160A RCW pad
 mux
Message-ID: <aw5wCHLjc9fFKQjq@L30177.local>
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
 <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>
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
In-Reply-To: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob, Krzysztof, Conor,

> Once the review is complete, can I merge all patches except the DTSI
> patch through the pin control tree, i.e. does it have the right ACKs?

A gentle ping on this binding: I understand that Linus Walleij is
ready to take 1/6 to 4/6 into the pinctrl tree once
1/6 has a DT review/ack from one of you, please ?

  https://lore.kernel.org/all/CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com/

Thank you,
  Vincent

