Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC71606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 10:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hdZ8Vti4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jks3c09SGz2yjs;
	Wed, 09 Dec 2026 21:08:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796810891;
	cv=none; b=EDWAAorFFjJXu6rRQl+Fx1xxqGgGVHtXEYOWl+xbiz3a0RZfR+N85q/bMYyQP3v04pduxDd1x0Sd4WROARZ9my+CZs+V7zUDpIXblvl7QeLu6qlahzzpA2VQFnF6R1diw/JbZeBeTo5IGhL9fIDHEStrkdvoEseFIfRHsmSIvrjyMmrz//dfaSt5026vd2vyiCkNGZ+xgO3+dzPdTkZxOyO1xHKjQU+EOauapvW+jsFHJ24jNxtSTU0hnYret1H8GfScpJ9Du6WbjbFcQeZBj51sxUqk9fqkGZJArnJgPLNc4sGG6c01lMoLg7t6cLNhBMfG/c5KIUJYN77KKV7xQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796810891; c=relaxed/relaxed;
	bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=FUd4PVznvqZsEiYmWHnpLJbVtBImHV39QTTq7U1GQYk9HmJ/bLluOJGrvNRkIcrsRFP1Mrv2czr54OOofw1gowDz+LGHma3JZk3BmEv1K3nVbRaINu3C8SG5WPLitIPIx/82jOc1OvHie3Ib9fKRTkCuhS+IPJ1FTlMU/Dky7OHl4SonSWxvkZ3YBiiyIWBNrw4PQjbodTKj9dhflLj+J+inXM7C36F5J2fRzSBKcckW9wSiGdDhNItxQAWxxC4waeF7K0pG7ZlF06CD0mkojz+sGddvSpQM47r8lQgQKsF9oanmnk0svuZz7PdgjOofG0ZC4aVq+HCyCrVAamQdYA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com; dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hdZ8Vti4; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org) smtp.mailfrom=baylibre.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hdZ8Vti4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=baylibre.com (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com [IPv6:2a00:1450:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jks3X2sfKz2y7W
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 21:08:06 +1100 (AEDT)
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1048842f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 02:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796810882; x=1797415682; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=hdZ8Vti4HZUb/ZwVRxq3yuWpz5OcoI5Ha5uE5796kSIhVx/kq2MRhR6zJr0bQpvuM8
         /gFyPKMX8CGGiw5yfqDKMx8GF/RJ6+fWNn8wTITOm1cHMNF8TGFe6b3aGsoleoTTYzTv
         X2V+yyqz3gqd5f3/gWszWKn86c2AZoyZGrWQDgFfagHIBag7lRdqI81+XCNCmlzVIzdS
         k5zloLR2vnQzoth/QQfWB2lt66Da3cPQ3Di/cPqPFSxpcSSr6B1muRQEpkzSGhvqE+kY
         u5gTfPxHAt1hVfSvJ0pyuR8j5atgIAeet3y1JFGXVbZ44EqUJwU6YilqZApbBUOHeZL4
         9aoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810882; x=1797415682;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=Xoz6eTmf9j5jJXm2Eyh4LCEdt2khNmOwUgeU8o3H4vKGUWgJzWr+aHW3SFs1M7cNC4
         qkytDPathKr45tSs917uDyyaiYJq6ZBffVFGaTnx7fqeFfN2lZyijFvYQ9K+vzvdI9YZ
         tEvkN5bgzRe16e/fiM43VZqhwAzQ2U2ieyQaUA3NIbsJnCmLhd54VzfWQQ1cHkzJG2Y6
         DVhfaT7bK7kDJpOpv/AWfwVXZsVZ/QrPF4v0NGuTN9pQ6L/14qg5gJ/yT+jm5NvXyGl2
         gUjLRsZLQcZyxeQiqhavYbRS8LZChQ8CmEt5X3LwEKb+35A0c8BCUxOnQopzdw2CAejO
         kJXQ==
X-Forwarded-Encrypted: i=1; AL+hErFZYM1bfQU+W9aozzrG6kYkUmze1qc6VdfCi5uEdZZCiE9zLG5lrzC+g88JTQFDMMK+cO2TNPsFGmZCUF4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHXXlINaKjvhbtDnFUMdqQs2ND9WqYn3na93gWTF1g/PXYN1Byd
	MFocCLjWTUd7JoRGWlYhua815yaxPpjwREyqwUrTzUVoupQbvzypyI99hc9AI8P0aSA=
X-Gm-Gg: AZFdTZc4KcOXCIkmNbiNoJnluqbAqWhjsQlK0cGzclD4n+ZLFlwxskAI+1BmiQJ2i4n
	prH8zAsslFftxQ4d00CigSM9pSzYc2KK+olCAZ765awYLl99tiOw0x31z0OIC4bCmH3LJnGM+Jk
	Y8v8/1XA/LKDI1WEUJp5smEv9bYJuxYMCMjzBPastw/RIko9f7Wd1CZ5NNLHriTFMdnbicr2zec
	7hM25c/Fnr/dLKJ0AFnXwzo07qGQKxWL5ibZP3Neq+W0IPkCkRz6tvxmV1IlH33DtbOpKnc+q2f
	Z8Dmb429LaA0WbfbK/KwkLT2E9jZSGJkavgtjpxI01j2qFhFpEMVsJw3A8RAU9vGqWE40LPNkWv
	p1t5CclDau2Rx6mKD++gkFqRS2W1PX79TpjojW1YrKZegmYUyyO3juSq0IaYfTEaOphv5gSElSb
	+MS4oVuC+T35zv4JhFhKT2ggqL4X0OtE1vCZjW2AC15EkatOhFf9xnARQw2oD+bM4cqvHUolT7u
	NgfB6Pn48xb7upRAV0CnZbi9LBlq9ZNANsvtPui1I13MV3YRqdS0JL5P0pK1V7QDeYKQTO20anG
	Kk1CiSvBQcAp1ybujCOHErO5mAStVIJQGnm6jbI9uiiYxRvApvgm4yBMeERmDIlQgeQX1ivm++T
	gZVD+dRmPkatzHxOm3eGXDF0FDPUuhgDspohw
X-Received: by 2002:a05:6000:4310:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4e04622ee80mr3892853f8f.7.1796810882456;
        Wed, 09 Dec 2026 02:08:02 -0800 (PST)
Received: from localhost (p200300f65f125a08a4473fdbf8a76269.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a447:3fdb:f8a7:6269])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5a54sm5423872f8f.11.2026.12.09.02.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:08:01 -0800 (PST)
Date: Wed, 9 Dec 2026 11:07:59 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Christian Marangi <ansuelsmth@gmail.com>, 
	Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Abdurrahman Hussain <abdurrahman@nexthop.ai>, 
	linux-i2c@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, imx@lists.linux.dev, openbmc@lists.ozlabs.org, 
	linux-omap@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Claudiu Beznea <claudiu.beznea@tuxon.dev>, Michal Simek <michal.simek@amd.com>, 
	Jochen Friedrich <jochen@scram.de>, Bartosz Golaszewski <brgl@kernel.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
	Bin Du <bin.du@amd.com>, Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
	Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, 
	Tony Lindgren <tony@atomide.com>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>, 
	Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Message-ID: <axkmC28zw2eCITcj@monoceros>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
 <179673403185.1250497.15124791351020476700.b4-review@b4>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sf6oh6uusqbf3gh7"
Content-Disposition: inline
In-Reply-To: <179673403185.1250497.15124791351020476700.b4-review@b4>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--sf6oh6uusqbf3gh7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
MIME-Version: 1.0

Hello Thomas,

On Tue, Dec 08, 2026 at 01:47:11PM +0100, Thomas Richard (congatec GmbH) wr=
ote:
> > [stripped 6 lines of commit log]
> >
> > [stripped 99 lines of patch content that is irrelevant to this mail]
> > diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgb=
c.c
> > index 164be9b99eb3..5f599637275d 100644
> > --- a/drivers/i2c/busses/i2c-cgbc.c
> > +++ b/drivers/i2c/busses/i2c-cgbc.c
> > [stripped 52 lines of changes to i2c-cgbc.c]
> > [stripped another 749 lines of irrelevant patch content
>=20
> Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com> =
# i2c-cgbc.c

It's not helpful to keep the complete patch (touching 24 files) just to
add a R-b line for a single file not even near the reviewed file. Please
strip your replies in the future, that saves precious internet bits and
(more importantly) allows all the readers of your reply to quick get
your intention without scrolling through over 800 lines to find your new
content.

If you want keep the diff for i2c-cgbc.c that's fine for me, but the parts
that you don't refer to should definitively get dropped on reply.

Thanks
Uwe

--sf6oh6uusqbf3gh7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZKHwACgkQj4D7WH0S
/k6wSwf/aTVdlNSpxIE4PvB7QCqYtabuM9CWen3AgJg/L6hlyRYzmx3k/sMvDMDW
OQkQu7kXOOuWlZ2JabZ6El0lS8kv39xoBEMWU8MedhHtxOjen2iNWvGwMwdRffOh
2BGyJXvAimDHxgya6RaKn0aY39ktpwJ3is5JnbnpD43BxKtaFkxu+Z5bpv/Z9XvH
bqbK2CnmtNOTXvTep8Poszrw61A4Zzp1kfGKaqimr9VYqd1qlRDqgb40yX6hhNwt
FR5TADfO3QbF3VFPPd/EveYQMyiYrTV4dPmrf1vyT29McKC4XocrGuQxOi+Ocj9t
v6G4tPE+RfHDhn5Peldm+Uys15SyNQ==
=uOCk
-----END PGP SIGNATURE-----

--sf6oh6uusqbf3gh7--

