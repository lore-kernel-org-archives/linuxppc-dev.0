Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DDE606A333
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 12:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=z4v7Rbc2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkJPk1Nfdz2xqL;
	Tue, 08 Dec 2026 23:36:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796733418;
	cv=none; b=mCz5D0eYbpnbjdwSH0AxASgfr15+kwRS17dJuNsMRkyJjiCNzuJ2YRxuW3wO8avQDFylNpqYw5XAFk5l2udNvpWQSNJwzyEHyvgkFrKoLnl57LsXn9PE1UxsoKgUKVn+DpJV3Io7DF4XN+mF9FNHgG52bVNZMEkml3h89I8KpFaLRL6OqooTS9hJffIkvJT1/FNAcpcKGVcPS0wNPooInVKwweZvdh/fDg0up2StCyaMJzudQfU9rdMC2x7Mt/HDjuTZjEd1A+zVhKr2Ge+TzmlKmIgNuDnG0FrMmuIhafU8SxqGDyktadwuHl7TYCvKl8fKCSIU2jDRPcn407KACQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796733418; c=relaxed/relaxed;
	bh=TRSjlG5wKIeoQQqkCigwaFEPApszjByfCFNBshv0H/0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=eS2UJe8T6Z1lVBiJN0+UDZkkkrKcuLA/zUey4vWnNnQvacQqQDKVHqaQ1ke3ikfUyiTLQlLlkjwa/wJxyaErJ7/3X7UJdrEBN7OLNSvAYV6R0ra/NIpqwwewD52cg5RpuA+i+Uqb9jzbVuiHOYuRRD/zI6X3mr5KVMlwwmQqPByzbB/A4SW4czSULho/Z1BTQu/Qynh/KY7wtnV7p62UjQiSxHOumgTPx2YTBpP64Eo1BiZ/a5+2f3L4jnW9gc0qCdwgM/N9tD0PQ/R8rcO3iaJBTfkxbZzGL5iOP8S4uvP68V0Is+S+n6Au/gxmRnOK3qVCxtD9bUp5PKkPQjffLw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de; dkim=pass (2048-bit key; secure) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=z4v7Rbc2; dkim-atps=neutral; spf=pass (client-ip=185.11.138.130; helo=gloria.sntech.de; envelope-from=heiko@sntech.de; receiver=lists.ozlabs.org) smtp.mailfrom=sntech.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=z4v7Rbc2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=sntech.de (client-ip=185.11.138.130; helo=gloria.sntech.de; envelope-from=heiko@sntech.de; receiver=lists.ozlabs.org)
X-Greylist: delayed 2407 seconds by postgrey-1.37 at boromir; Tue, 08 Dec 2026 23:36:55 AEDT
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkJPg5ggVz2xfK;
	Tue, 08 Dec 2026 23:36:52 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=TRSjlG5wKIeoQQqkCigwaFEPApszjByfCFNBshv0H/0=; b=z4v7Rbc2MgJwbnSo2P1uIF2lal
	pMyAlGAKdnmE6+eX9kFBYkvoOmrqUIfi1scIIAUBHmnmWHaxNIJmMJLXM3hFfxvsFxs1VEbswFf0k
	cXE/BQZI0laem9aXPAck/6dKg1FGBWox7Lbu6RJ34a+FvV4Eu5v0ahB1M1phcbdCpyFOgAdntgn/u
	iqueGvQFSFhXn5Zcb1bdY7oFeWwhLDVWkXBAjlxia6KfFPxEkOau9IS4HqwrdiBHH8ffwMEGc0bPT
	pmkvG3br1diUv8r4+U1iIyDh+ZR20d6kCRW48TAHFuzCnTIw7VLJJOCwIF+jwC/o2S5Cw9AYAtLAx
	N3/SXgCw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Ajay Neeli <ajay.neeli@amd.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZyAoVGhlIENhcGFibGUgSHViKQ==?=
 <u.kleine-koenig@baylibre.com>, Christian Marangi <ansuelsmth@gmail.com>,
 Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>,
 Andi Shyti <andi.shyti@kernel.org>,
 Abdurrahman Hussain <abdurrahman@nexthop.ai>, linux-i2c@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, imx@lists.linux.dev,
 openbmc@lists.ozlabs.org, linux-omap@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Michal Simek <michal.simek@amd.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Jochen Friedrich <jochen@scram.de>, Bartosz Golaszewski <brgl@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Nirujogi Pratap <pratap.nirujogi@amd.com>, Bin Du <bin.du@amd.com>,
 Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>,
 Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Alain Volmat <alain.volmat@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Ard Biesheuvel <ardb@kernel.org>
Subject:
 Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in the
 drivers
Date: Tue, 08 Dec 2026 12:56:25 +0100
Message-ID: <QRLNOIAkTvWMsW6lBlVBew@sntech.de>
In-Reply-To: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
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
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Montag, 7. Dezember 2026, 18:46:35 Mitteleurop=C3=A4ische Normalzeit sch=
rieb Andy Shevchenko:
> The drivers may use predefined constants where it is appropriate.
> Some of them are already using these under slightly different names.
> We will convert them later to use newly introduced defines.
>=20
> While at it, replace the kernel.h with units.h.
>=20
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> ---
>  drivers/i2c/busses/i2c-rk3x.c              | 18 ++++++++---------

Reviewed-by: Heiko Stuebner <heiko@sntech.de> #busses/i2c-rk3x.c=20




