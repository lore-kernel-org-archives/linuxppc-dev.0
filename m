Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0E8607EB1C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 18:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M+MWwiFX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtRTh5mD0z3c2Z;
	Tue, 22 Dec 2026 05:23:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::335"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797877416;
	cv=none; b=Bu65X9vaJbb8GuuQmx+VQXa+Dy6m1953y+tHV9A4qVbxpmUrJvPUwbX5XP8yzroRu+Ej3lwdsgxp8f44uRctUpKgxdzsISJ7tCjVPhgPTEawHxhlooccVKO0GkrDe4Tg8jvWV2zFqTtM8ELWWDNxgyZZR4PIjrWjXQGV0mMZgHrR6j+G8t0c9MgKV57xbk3wx8F1Q8gi7vA4/h2IpAjQGqDIbMygW+357k5zgw82m3W0EgO8DDdS4RXbvtLu7+UOm/Wb0xxjgg30UdE6iLnDsw3ZUMDOwvjALUa0GxIaLUT4gv6QF16CmZCMmKG6NEk1/IujK175RDQE33YIn/FI1w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797877416; c=relaxed/relaxed;
	bh=4oPlteM6qKDfaxHDFVFQxbnpOwWhq0OcduT3P8CPPRw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=RfkJCt09CLz18fXq6Z+Va3Rxgx2Jm8Bh8h2qQ/QDgQ+d+x28/DVo2YeoCgTWWAyIqNX4xvzXuzhTCqc/NfXC1fF+E/rcqu33W+cmTKMVYaxttVrV0rPJm9S73X1a7wsE8KJygTjIwKdqRCJOXI39dNPHJ37OILM60up6pyi8B3+6miGq/hDB/o9MtdbWK8fOJ2M6xt/n240EFswieQsKjiS+D+him6dng/CSq8Z9u9TJgr3swI728mXPgDm3t+AmNahnU4mTZkIq/3IFFKkMrUCwzVyPdd80jFMpex4EeXfD8bGh0KsAaZLvUHENahzem4wANw5HRw3IHDnSyl7dDw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com; dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M+MWwiFX; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org) smtp.mailfrom=baylibre.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M+MWwiFX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=baylibre.com (client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com [IPv6:2a00:1450:4864:20::335])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtRTf0Q0qz3c2W
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 05:23:33 +1100 (AEDT)
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so491105e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 10:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797877410; x=1798482210; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4oPlteM6qKDfaxHDFVFQxbnpOwWhq0OcduT3P8CPPRw=;
        b=M+MWwiFX44CBCWVfxaKOtCVLQtGtahYHFMqZ91su+Skiq5cdqyURcwcd6QKS4jQ/AR
         LF5/3ZEvolMAugGyN37KZQrmzdTkGS4xAZJ/OUvOnNL+vgcP4JSEh+0Wt/4J1IyzXpMR
         8m8Bcoo2+nwNbKpNQxqAVvGcje70LH6665wovxrciAAxanw0SgUf6UVy6poyEoBAL11t
         vKVGL98sUO0sNpctIODS9rn0Xto8a18BKLIGh+1FpVaQYWMHeSUQWZULp3RM8h6ETGs2
         DWbbXzJ+Wp6yLscPVsxuKsk6IU+rv7Boqxrmb8WlSMSW6hvnT2l6rf62XFPyOuRymY/w
         d9gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877411; x=1798482211;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oPlteM6qKDfaxHDFVFQxbnpOwWhq0OcduT3P8CPPRw=;
        b=uE/xN0PZWhayPJqEtTjDHjTtedxqCe98PVpScbiWb0OyejJZxF2dTWUmErqFBEUm+c
         2EFphZL9jrhVDP6+OApz1UAi7cJjVg2M6HhNe6J61Ow/DJ+tRuRNypLuUC5HUI8y6z+T
         MEwA/d20Jf5exPuVPNiaZpa4p/W2TU8MEMKh07eL2I7PnAjbrj3PuNLf3IC7uwtz7GhB
         S1K3Nz9VXM1ZFjHR0oUg8wO07I6jDRdpIk2Vhcbtt8khP89WhgwS16RnWYMSfbOWSGYc
         jalTV9Ah+NBUSOiR5Dc039AkJubUHf7HDFzJGgW06Mz6L+KtdEbLQar4wuP8WgwUP1Xf
         fj4A==
X-Forwarded-Encrypted: i=1; AL+hErGfCkpeEQ2gIgRQG/o2pNNq/VZ7hYMAL6jBF4qRU8oRWtOkr1txpg5jYV2q0j/a5sayMtQG6QsEH4icoIQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFVdzzXtoJhbDOKb4ohPZ3e7ork5z5tAW6rbpbCz8cPLTM1Vwmm
	ox8MIYJ/A6LtpFp4Xau3qZpAww94PYGIgFiv3vmgxDIU2muDpPUQvukGNLVgFa4MkRc=
X-Gm-Gg: AZFdTZc+HHZu/a5DkYV7uKtSPgRU98sMclh8ooD9RSXMRLbEUYqqcl43Xzm1xaQxpzY
	6IICX71GO8HZQ75UWi6L9hzMuWaqxuLnYsRZaQhxW19PEOF/jXyw1kUWgSwYUrMFM/OholaY60z
	Tp5eDkESRFm0Q0S0wAIosnLalUc6/JcxqxNFRLf7Rn15z8Q1Isu3HzLK70fygjqr5sbsW3n+Kmd
	uN14iHqyWkI7ytnwmcHe+Z7WkIxaO8lUciK5Fa0gqn8Yq2XDLSrMAICyiyezj89psImXQ8zTJps
	WzIiB3H04csDG+ZxLcd2CnPU/hCYeWIo0KSj+Lip39PmN0VAGr7icM/Zyapo9uyPrXzyS0LTFI5
	fb7+f+WSknFbzt/q/d4zIDb4DnYljrQ/znN6IoSaVuvkaiCagAHNcvlMoFPWIqAsMHINq+fqm6X
	Rl9wxC9xayEHk2s70sh2BfOleLQ3b+rHQA4p7sqUOnV/aHbXr46pBZ84e85KakNT6gPuBN/RxFk
	3BgYSQblx5nh4idsVrVw7jvgIXyyXBCxTGENA7m47xGtNBlc/Y/+sPah5/CQELm+5+AyY21sSr6
	n9JZXC7Meued2QttiulTSAUlpAMpIr7Jogi8xmg0dJ7W9IwPX9bAuqSgZ9bXr/RRwGIZbT/Agut
	yHmh1wcghVDwDla8QRZwpS/L4RByilrWZ6LwUvbiIg0ATuluQQiuetmfNr7A=
X-Received: by 2002:a05:600c:4ece:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdb25331a4mr145224935e9.6.1797877409030;
        Mon, 21 Dec 2026 10:23:29 -0800 (PST)
Received: from localhost (p200300f65f125a08a1e0613b61f67ce7.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a1e0:613b:61f6:7ce7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm298397885e9.8.2026.12.21.10.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:23:28 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rpi-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	patches@opensource.cirrus.com,
	linux-mips@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	imx@lists.linux.dev,
	linux-amlogic@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	sound-open-firmware@alsa-project.org,
	sophgo@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-sunxi@lists.linux.dev,
	linux-tegra@vger.kernel.org,
	linux-omap@vger.kernel.org
Subject: [PATCH 6/6] ASoC: Unify style of various *_device_id arrays
Date: Mon, 21 Dec 2026 19:22:59 +0100
Message-ID:  <cd9b21db91a493dc414777522719f7acd528c5bf.1797875522.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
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
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=289244; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=LXbN/3Iq7LTlz1OTpBqUmxlswjtMIdJoDvZKeB5mW94=; b=owGbwMvMwMXY3/A7olbonx/jabUkhmzNvB6xizxechM33tLNlFHkmvytaKHRXG6uio19u/3zZ Tls2uM6GY1ZGBi5GGTFFFnsG9dkWlXJRXau/XcZZhArE8gUBi5OAZhIbwX7/0Cz65zZadu8S3cW CuVt26CwmXF9L++Zn+dmcPzIPV54TSQk0ZmxUPpk34pjge+Fczyftz6OTLkWGPtykfd3b8vqY+J ZE81DLlRlL/m4YqXw/yXSfFN/1V47f9XRY/cKkyN5pfq6zMwspsKHUmbJ/jS4MW/3rq0FlrMWvL DPy7t7JH3pju4zN26v9Fe9pzu7tebQDomA9199Nmb9M+HXP3bbSGLCNe2P6z3+i0yLFJl04lzrX BWjUL6qB+anPv7R+HiwxzWfuUk74VOPSZK2mJuvUqzvZd7C473dxZWzDRy161ae/2ZvdjP8CJu7 SfCmA8UufIYCyYtL5HN/Pv8tIX7LLMU1TVQ8YFHp9aOzAA==
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Align all the arrays of *_device_id to the most common style used in the
whole tree. That is:

 - Use a space after the opening { and before the closing } in a
   single-line struct initializer. A single space for an otherwise empty
   initializer;
 - Use a comma after a member initializer unless the closing } is on
   the same line;
 - No comma after the list terminator;
 - Put initializers in multi-line constructs on lines of their own and
   indent using proper tabbing;
 - Put the MODULE_DEVICE_TABLE() macro directly after the arrays.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 sound/soc/adi/axi-i2s.c                       |  4 +-
 sound/soc/adi/axi-spdif.c                     |  4 +-
 sound/soc/amd/acp-da7219-max98357a.c          |  2 +-
 sound/soc/amd/acp-es8336.c                    |  2 +-
 sound/soc/amd/acp-rt5645.c                    |  2 +-
 sound/soc/amd/acp3x-rt5682-max9836.c          |  2 +-
 sound/soc/apple/mca.c                         |  6 +-
 sound/soc/atmel/atmel-classd.c                |  7 +--
 sound/soc/atmel/atmel-i2s.c                   |  1 -
 sound/soc/atmel/atmel-pdmic.c                 |  7 +--
 sound/soc/atmel/atmel_wm8904.c                |  2 +-
 sound/soc/atmel/mchp-pdmc.c                   |  7 +--
 sound/soc/atmel/mikroe-proto.c                |  4 +-
 sound/soc/atmel/sam9g20_wm8731.c              |  2 +-
 sound/soc/atmel/sam9x5_wm8731.c               |  4 +-
 sound/soc/atmel/tse850-pcm5142.c              |  2 +-
 sound/soc/au1x/db1200.c                       | 24 ++++----
 sound/soc/bcm/bcm2835-i2s.c                   |  5 +-
 sound/soc/bcm/bcm63xx-i2s-whistler.c          |  2 +-
 sound/soc/bcm/cygnus-ssp.c                    |  2 +-
 sound/soc/cirrus/ep93xx-i2s.c                 |  2 +-
 sound/soc/codecs/ac97.c                       |  2 +-
 sound/soc/codecs/ad1836.c                     |  2 +-
 sound/soc/codecs/adau1373.c                   |  2 +-
 sound/soc/codecs/adau1701.c                   |  2 +-
 sound/soc/codecs/adau1761-i2c.c               | 10 ++--
 sound/soc/codecs/adau1761-spi.c               | 10 ++--
 sound/soc/codecs/adau1781-i2c.c               |  6 +-
 sound/soc/codecs/adau1781-spi.c               |  6 +-
 sound/soc/codecs/adau1977-i2c.c               |  2 +-
 sound/soc/codecs/adau1977-spi.c               |  2 +-
 sound/soc/codecs/adau7002.c                   |  4 +-
 sound/soc/codecs/adau7118-hw.c                |  2 +-
 sound/soc/codecs/adau7118-i2c.c               |  2 +-
 sound/soc/codecs/ads117x.c                    |  2 +-
 sound/soc/codecs/ak4104.c                     |  2 +-
 sound/soc/codecs/ak4118.c                     |  4 +-
 sound/soc/codecs/ak4375.c                     |  2 +-
 sound/soc/codecs/ak4458.c                     |  6 +-
 sound/soc/codecs/ak4554.c                     |  2 +-
 sound/soc/codecs/ak4613.c                     |  4 +-
 sound/soc/codecs/ak4619.c                     |  4 +-
 sound/soc/codecs/ak4642.c                     |  8 +--
 sound/soc/codecs/ak5386.c                     |  2 +-
 sound/soc/codecs/alc5623.c                    |  2 +-
 sound/soc/codecs/alc5632.c                    |  2 +-
 sound/soc/codecs/aw87390.c                    |  2 +-
 sound/soc/codecs/aw88399.c                    |  2 +-
 sound/soc/codecs/bd28623.c                    |  4 +-
 sound/soc/codecs/bt-sco.c                     |  6 +-
 sound/soc/codecs/chv3-codec.c                 |  2 +-
 sound/soc/codecs/cros_ec_codec.c              |  2 +-
 sound/soc/codecs/cs35l32.c                    |  5 +-
 sound/soc/codecs/cs35l33.c                    |  5 +-
 sound/soc/codecs/cs35l34.c                    |  4 +-
 sound/soc/codecs/cs35l35.c                    |  5 +-
 sound/soc/codecs/cs35l36.c                    |  5 +-
 sound/soc/codecs/cs35l41-i2c.c                |  5 +-
 sound/soc/codecs/cs35l41-spi.c                |  7 +--
 sound/soc/codecs/cs35l45-i2c.c                |  2 +-
 sound/soc/codecs/cs35l45-spi.c                |  4 +-
 sound/soc/codecs/cs35l56-i2c.c                |  2 +-
 sound/soc/codecs/cs35l56-spi.c                |  4 +-
 sound/soc/codecs/cs4234.c                     |  2 +-
 sound/soc/codecs/cs4265.c                     |  2 +-
 sound/soc/codecs/cs4270.c                     |  2 +-
 sound/soc/codecs/cs4271.c                     |  2 +-
 sound/soc/codecs/cs42l42-i2c.c                |  7 +--
 sound/soc/codecs/cs42l51-i2c.c                |  2 +-
 sound/soc/codecs/cs42l52.c                    |  4 +-
 sound/soc/codecs/cs42l56.c                    |  2 +-
 sound/soc/codecs/cs42l73.c                    |  5 +-
 sound/soc/codecs/cs42l83-i2c.c                |  4 +-
 sound/soc/codecs/cs42l84.c                    |  4 +-
 sound/soc/codecs/cs42xx8-i2c.c                |  4 +-
 sound/soc/codecs/cs42xx8-spi.c                |  4 +-
 sound/soc/codecs/cs43130.c                    | 13 ++---
 sound/soc/codecs/cs4341.c                     |  2 +-
 sound/soc/codecs/cs4349.c                     |  5 +-
 sound/soc/codecs/cs48l32.c                    |  6 +-
 sound/soc/codecs/cs530x-i2c.c                 |  2 +-
 sound/soc/codecs/cs530x-spi.c                 |  2 +-
 sound/soc/codecs/cs53l30.c                    |  5 +-
 sound/soc/codecs/cx2072x.c                    |  2 +-
 sound/soc/codecs/da7213.c                     |  2 +-
 sound/soc/codecs/da7219.c                     |  4 +-
 sound/soc/codecs/da9055.c                     |  2 +-
 sound/soc/codecs/dmic.c                       |  4 +-
 sound/soc/codecs/es8311.c                     |  2 +-
 sound/soc/codecs/es8316.c                     |  6 +-
 sound/soc/codecs/es8326.c                     |  6 +-
 sound/soc/codecs/es8375.c                     |  7 +--
 sound/soc/codecs/es8389.c                     |  2 +-
 sound/soc/codecs/fs210x.c                     |  4 +-
 sound/soc/codecs/gtm601.c                     |  2 +-
 sound/soc/codecs/hdac_hdmi.c                  |  3 +-
 sound/soc/codecs/ics43432.c                   |  4 +-
 sound/soc/codecs/idt821034.c                  |  2 +-
 sound/soc/codecs/inno_rk3036.c                |  4 +-
 sound/soc/codecs/jz4725b.c                    |  2 +-
 sound/soc/codecs/jz4740.c                     |  2 +-
 sound/soc/codecs/jz4760.c                     |  2 +-
 sound/soc/codecs/jz4770.c                     |  2 +-
 sound/soc/codecs/lochnagar-sc.c               |  2 +-
 sound/soc/codecs/lpass-rx-macro.c             |  1 -
 sound/soc/codecs/lpass-va-macro.c             |  2 +-
 sound/soc/codecs/lpass-wsa-macro.c            |  2 +-
 sound/soc/codecs/ma5311.c                     |  1 -
 sound/soc/codecs/max9759.c                    |  2 +-
 sound/soc/codecs/max98088.c                   |  6 +-
 sound/soc/codecs/max98090.c                   |  4 +-
 sound/soc/codecs/max98095.c                   |  2 +-
 sound/soc/codecs/max98357a.c                  |  4 +-
 sound/soc/codecs/max98371.c                   |  3 +-
 sound/soc/codecs/max98373-i2c.c               |  5 +-
 sound/soc/codecs/max98373-sdw.c               |  6 +-
 sound/soc/codecs/max98388.c                   |  5 +-
 sound/soc/codecs/max98390.c                   |  7 +--
 sound/soc/codecs/max98396.c                   |  7 +--
 sound/soc/codecs/max98504.c                   |  2 +-
 sound/soc/codecs/max98520.c                   |  3 +-
 sound/soc/codecs/max9860.c                    |  2 +-
 sound/soc/codecs/max9867.c                    |  2 +-
 sound/soc/codecs/max98925.c                   |  2 +-
 sound/soc/codecs/max98926.c                   |  2 +-
 sound/soc/codecs/max98927.c                   |  5 +-
 sound/soc/codecs/msm8916-wcd-analog.c         |  1 -
 sound/soc/codecs/msm8916-wcd-digital.c        |  1 -
 sound/soc/codecs/mt6351.c                     |  4 +-
 sound/soc/codecs/mt6358.c                     |  6 +-
 sound/soc/codecs/mt6660.c                     |  4 +-
 sound/soc/codecs/nau8310.c                    |  6 +-
 sound/soc/codecs/nau8315.c                    |  4 +-
 sound/soc/codecs/nau8325.c                    |  4 +-
 sound/soc/codecs/nau8360.c                    |  6 +-
 sound/soc/codecs/nau8540.c                    |  4 +-
 sound/soc/codecs/nau8810.c                    |  6 +-
 sound/soc/codecs/nau8821.c                    |  6 +-
 sound/soc/codecs/nau8822.c                    |  2 +-
 sound/soc/codecs/nau8824.c                    |  6 +-
 sound/soc/codecs/nau8825.c                    |  6 +-
 sound/soc/codecs/ntp8835.c                    |  4 +-
 sound/soc/codecs/ntp8918.c                    |  4 +-
 sound/soc/codecs/pcm1681.c                    |  2 +-
 sound/soc/codecs/pcm1789-i2c.c                |  2 +-
 sound/soc/codecs/pcm179x-i2c.c                |  6 +-
 sound/soc/codecs/pcm179x-spi.c                |  8 +--
 sound/soc/codecs/pcm3060-i2c.c                |  4 +-
 sound/soc/codecs/pcm3060-spi.c                |  4 +-
 sound/soc/codecs/pcm3168a-i2c.c               |  4 +-
 sound/soc/codecs/pcm3168a-spi.c               |  4 +-
 sound/soc/codecs/pcm5102a.c                   |  2 +-
 sound/soc/codecs/pcm512x-i2c.c                | 16 +++---
 sound/soc/codecs/pcm512x-spi.c                | 12 ++--
 sound/soc/codecs/pcm6240.c                    | 38 ++++++-------
 sound/soc/codecs/peb2466.c                    |  2 +-
 sound/soc/codecs/rk3308_codec.c               |  4 +-
 sound/soc/codecs/rk3328_codec.c               |  4 +-
 sound/soc/codecs/rt1011.c                     |  2 +-
 sound/soc/codecs/rt1015.c                     |  2 +-
 sound/soc/codecs/rt1015p.c                    |  4 +-
 sound/soc/codecs/rt1016.c                     |  2 +-
 sound/soc/codecs/rt1019.c                     |  2 +-
 sound/soc/codecs/rt1305.c                     |  4 +-
 sound/soc/codecs/rt1308.c                     |  2 +-
 sound/soc/codecs/rt1318.c                     |  2 +-
 sound/soc/codecs/rt274.c                      |  2 +-
 sound/soc/codecs/rt5514-spi.c                 |  4 +-
 sound/soc/codecs/rt5514.c                     |  2 +-
 sound/soc/codecs/rt5616.c                     |  4 +-
 sound/soc/codecs/rt5631.c                     |  4 +-
 sound/soc/codecs/rt5640.c                     |  4 +-
 sound/soc/codecs/rt5645.c                     |  4 +-
 sound/soc/codecs/rt5651.c                     |  2 +-
 sound/soc/codecs/rt5659.c                     |  4 +-
 sound/soc/codecs/rt5660.c                     |  2 +-
 sound/soc/codecs/rt5663.c                     |  2 +-
 sound/soc/codecs/rt5665.c                     |  4 +-
 sound/soc/codecs/rt5668.c                     |  2 +-
 sound/soc/codecs/rt5677-spi.c                 |  2 +-
 sound/soc/codecs/rt5682-i2c.c                 |  2 +-
 sound/soc/codecs/rt5682s.c                    |  6 +-
 sound/soc/codecs/rt9120.c                     |  2 +-
 sound/soc/codecs/rt9123.c                     |  4 +-
 sound/soc/codecs/rt9123p.c                    |  4 +-
 sound/soc/codecs/rtq9124.c                    |  2 +-
 sound/soc/codecs/rtq9128.c                    |  2 +-
 sound/soc/codecs/sgtl5000.c                   |  3 +-
 sound/soc/codecs/simple-amplifier.c           |  8 +--
 sound/soc/codecs/simple-mux.c                 |  2 +-
 sound/soc/codecs/sma1303.c                    |  2 +-
 sound/soc/codecs/sma1307.c                    |  1 -
 sound/soc/codecs/spdif_receiver.c             |  2 +-
 sound/soc/codecs/spdif_transmitter.c          |  2 +-
 sound/soc/codecs/src4xxx-i2c.c                |  2 +-
 sound/soc/codecs/ssm2305.c                    |  2 +-
 sound/soc/codecs/ssm2518.c                    |  2 +-
 sound/soc/codecs/ssm2602-i2c.c                |  6 +-
 sound/soc/codecs/ssm2602-spi.c                |  2 +-
 sound/soc/codecs/ssm3515.c                    |  2 +-
 sound/soc/codecs/ssm4567.c                    |  4 +-
 sound/soc/codecs/sta32x.c                     |  2 +-
 sound/soc/codecs/sta350.c                     |  2 +-
 sound/soc/codecs/sta529.c                     |  2 +-
 sound/soc/codecs/sti-sas.c                    |  2 +-
 sound/soc/codecs/tas2552.c                    |  4 +-
 sound/soc/codecs/tas2562.c                    |  8 +--
 sound/soc/codecs/tas2764.c                    |  2 +-
 sound/soc/codecs/tas2770.c                    |  2 +-
 sound/soc/codecs/tas2780.c                    |  2 +-
 sound/soc/codecs/tas2781-i2c.c                |  5 +-
 sound/soc/codecs/tas5086.c                    |  2 +-
 sound/soc/codecs/tas571x.c                    | 14 ++---
 sound/soc/codecs/tas5720.c                    |  8 +--
 sound/soc/codecs/tas5805m.c                   |  2 +-
 sound/soc/codecs/tas6424.c                    |  4 +-
 sound/soc/codecs/tda7419.c                    |  2 +-
 sound/soc/codecs/tfa9879.c                    |  2 +-
 sound/soc/codecs/tlv320adc3xxx.c              |  6 +-
 sound/soc/codecs/tlv320adcx140.c              |  2 +-
 sound/soc/codecs/tlv320aic23-i2c.c            |  3 +-
 sound/soc/codecs/tlv320aic31xx.c              |  2 +-
 sound/soc/codecs/tlv320aic3x-i2c.c            |  4 +-
 sound/soc/codecs/tlv320aic3x-spi.c            |  4 +-
 sound/soc/codecs/tlv320dac33.c                |  2 +-
 sound/soc/codecs/tpa6130a2.c                  |  4 +-
 sound/soc/codecs/ts3a227e.c                   |  4 +-
 sound/soc/codecs/tscs42xx.c                   |  4 +-
 sound/soc/codecs/tscs454.c                    |  2 +-
 sound/soc/codecs/uda1380.c                    |  2 +-
 sound/soc/codecs/wcd938x.c                    |  2 +-
 sound/soc/codecs/wcd939x.c                    |  2 +-
 sound/soc/codecs/wm8510.c                     |  2 +-
 sound/soc/codecs/wm8523.c                     |  2 +-
 sound/soc/codecs/wm8711.c                     |  2 +-
 sound/soc/codecs/wm8728.c                     |  2 +-
 sound/soc/codecs/wm8731-i2c.c                 |  2 +-
 sound/soc/codecs/wm8731-spi.c                 |  2 +-
 sound/soc/codecs/wm8737.c                     |  3 +-
 sound/soc/codecs/wm8741.c                     |  2 +-
 sound/soc/codecs/wm8750.c                     |  6 +-
 sound/soc/codecs/wm8753.c                     |  2 +-
 sound/soc/codecs/wm8770.c                     |  2 +-
 sound/soc/codecs/wm8776.c                     |  2 +-
 sound/soc/codecs/wm8782.c                     |  2 +-
 sound/soc/codecs/wm8804-i2c.c                 |  4 +-
 sound/soc/codecs/wm8804-spi.c                 |  2 +-
 sound/soc/codecs/wm8903.c                     |  4 +-
 sound/soc/codecs/wm8904.c                     |  5 +-
 sound/soc/codecs/wm8940.c                     |  2 +-
 sound/soc/codecs/wm8960.c                     |  6 +-
 sound/soc/codecs/wm8961.c                     |  2 +-
 sound/soc/codecs/wm8962.c                     |  2 +-
 sound/soc/codecs/wm8974.c                     |  4 +-
 sound/soc/codecs/wm8978.c                     |  2 +-
 sound/soc/codecs/wm8995.c                     |  1 -
 sound/soc/codecs/wsa883x.c                    |  1 -
 sound/soc/codecs/wsa885x.c                    |  4 +-
 sound/soc/codecs/zl38060.c                    |  2 +-
 sound/soc/dwc/dwc-i2s.c                       | 11 ++--
 sound/soc/fsl/eukrea-tlv320.c                 |  2 +-
 sound/soc/fsl/fsl-asoc-card.c                 | 34 +++++------
 sound/soc/fsl/fsl_asrc.c                      |  2 +-
 sound/soc/fsl/fsl_aud2htx.c                   |  4 +-
 sound/soc/fsl/fsl_dma.c                       |  4 +-
 sound/soc/fsl/fsl_easrc.c                     |  4 +-
 sound/soc/fsl/fsl_esai.c                      |  2 +-
 sound/soc/fsl/fsl_micfil.c                    |  2 +-
 sound/soc/fsl/fsl_mqs.c                       |  2 +-
 sound/soc/fsl/fsl_rpmsg.c                     | 14 ++---
 sound/soc/fsl/fsl_spdif.c                     | 14 ++---
 sound/soc/fsl/fsl_ssi.c                       |  2 +-
 sound/soc/fsl/fsl_xcvr.c                      |  4 +-
 sound/soc/fsl/imx-audmux.c                    |  4 +-
 sound/soc/fsl/imx-card.c                      |  4 +-
 sound/soc/fsl/imx-es8328.c                    |  2 +-
 sound/soc/fsl/imx-hdmi.c                      |  4 +-
 sound/soc/fsl/imx-sgtl5000.c                  |  2 +-
 sound/soc/fsl/lpc3xxx-i2s.c                   |  2 +-
 sound/soc/fsl/mpc5200_psc_ac97.c              |  6 +-
 sound/soc/fsl/mpc5200_psc_i2s.c               |  6 +-
 sound/soc/fsl/pcm030-audio-fabric.c           |  4 +-
 sound/soc/generic/audio-graph-card.c          | 10 ++--
 .../generic/audio-graph-card2-custom-sample.c |  4 +-
 sound/soc/generic/audio-graph-card2.c         |  4 +-
 sound/soc/generic/simple-card.c               | 10 ++--
 sound/soc/generic/test-component.c            | 18 +++---
 sound/soc/google/chv3-i2s.c                   |  2 +-
 sound/soc/hisilicon/hi6210-i2s.c              |  1 -
 sound/soc/img/img-i2s-in.c                    |  2 +-
 sound/soc/img/img-i2s-out.c                   |  2 +-
 sound/soc/img/img-parallel-out.c              |  2 +-
 sound/soc/img/img-spdif-in.c                  |  2 +-
 sound/soc/img/img-spdif-out.c                 |  2 +-
 sound/soc/img/pistachio-internal-dac.c        |  2 +-
 sound/soc/intel/atom/sst/sst_acpi.c           |  3 +-
 sound/soc/intel/keembay/kmb_platform.c        |  8 +--
 sound/soc/kirkwood/armada-370-db.c            |  2 +-
 sound/soc/loongson/loongson_card.c            |  8 +--
 sound/soc/loongson/loongson_i2s_plat.c        |  2 +-
 sound/soc/mediatek/common/mtk-btcvsd.c        |  4 +-
 sound/soc/mediatek/mt2701/mt2701-afe-pcm.c    |  2 +-
 sound/soc/mediatek/mt2701/mt2701-cs42448.c    |  4 +-
 sound/soc/mediatek/mt2701/mt2701-hdmi.c       |  2 +-
 sound/soc/mediatek/mt2701/mt2701-wm8960.c     |  4 +-
 sound/soc/mediatek/mt6797/mt6797-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt6797/mt6797-mt6351.c     |  4 +-
 sound/soc/mediatek/mt7986/mt7986-wm8960.c     |  2 +-
 sound/soc/mediatek/mt8173/mt8173-afe-pcm.c    |  2 +-
 sound/soc/mediatek/mt8173/mt8173-max98090.c   |  2 +-
 .../mediatek/mt8173/mt8173-rt5650-rt5514.c    |  2 +-
 .../mediatek/mt8173/mt8173-rt5650-rt5676.c    |  2 +-
 sound/soc/mediatek/mt8173/mt8173-rt5650.c     |  2 +-
 sound/soc/mediatek/mt8183/mt8183-afe-pcm.c    |  4 +-
 .../mediatek/mt8183/mt8183-da7219-max98357.c  |  2 +-
 .../mt8183/mt8183-mt6358-ts3a227-max98357.c   |  2 +-
 sound/soc/mediatek/mt8186/mt8186-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt8188/mt8188-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt8188/mt8188-mt6359.c     | 10 ++--
 sound/soc/mediatek/mt8189/mt8189-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt8189/mt8189-nau8825.c    | 12 ++--
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c    |  4 +-
 .../mt8192/mt8192-mt6359-rt1015-rt5682.c      |  2 +-
 sound/soc/mediatek/mt8195/mt8195-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt8195/mt8195-mt6359.c     |  2 +-
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c    |  4 +-
 sound/soc/mediatek/mt8196/mt8196-nau8825.c    |  8 +--
 sound/soc/mediatek/mt8365/mt8365-afe-pcm.c    |  2 +-
 .../mediatek/mt8901/mt8901-sdw-legacy-mach.c  |  2 +-
 sound/soc/meson/aiu.c                         |  2 +-
 sound/soc/meson/axg-card.c                    |  3 +-
 sound/soc/meson/axg-frddr.c                   |  3 +-
 sound/soc/meson/axg-pdm.c                     |  3 +-
 sound/soc/meson/axg-spdifin.c                 |  3 +-
 sound/soc/meson/axg-spdifout.c                |  4 +-
 sound/soc/meson/axg-tdm-interface.c           |  4 +-
 sound/soc/meson/axg-tdmin.c                   |  3 +-
 sound/soc/meson/axg-tdmout.c                  |  3 +-
 sound/soc/meson/axg-toddr.c                   |  3 +-
 sound/soc/meson/g12a-toacodec.c               |  2 +-
 sound/soc/meson/g12a-tohdmitx.c               |  4 +-
 sound/soc/meson/gx-card.c                     |  3 +-
 sound/soc/meson/t9015.c                       |  2 +-
 sound/soc/mxs/mxs-saif.c                      |  2 +-
 sound/soc/mxs/mxs-sgtl5000.c                  |  2 +-
 sound/soc/pxa/mmp-sspa.c                      |  3 +-
 sound/soc/pxa/pxa-ssp.c                       |  2 +-
 sound/soc/pxa/pxa2xx-ac97.c                   |  6 +-
 sound/soc/qcom/apq8016_sbc.c                  |  2 +-
 sound/soc/qcom/apq8096.c                      |  5 +-
 sound/soc/qcom/lpass-apq8016.c                |  2 +-
 sound/soc/qcom/lpass-ipq806x.c                |  2 +-
 sound/soc/qcom/lpass-sc7180.c                 |  4 +-
 sound/soc/qcom/lpass-sc7280.c                 |  4 +-
 sound/soc/qcom/lpass-sm8650.c                 |  4 +-
 sound/soc/qcom/qaif-shikra.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6adm.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6afe-clocks.c           |  2 +-
 sound/soc/qcom/qdsp6/q6afe-dai.c              |  2 +-
 sound/soc/qcom/qdsp6/q6afe.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6apm-dai.c              |  2 +-
 sound/soc/qcom/qdsp6/q6apm-lpass-dais.c       |  2 +-
 sound/soc/qcom/qdsp6/q6apm.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6asm-dai.c              |  2 +-
 sound/soc/qcom/qdsp6/q6asm.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6core.c                 |  2 +-
 sound/soc/qcom/qdsp6/q6prm-clocks.c           |  2 +-
 sound/soc/qcom/qdsp6/q6prm.c                  |  2 +-
 sound/soc/qcom/qdsp6/q6routing.c              |  2 +-
 sound/soc/qcom/qdsp6/q6usb.c                  |  2 +-
 sound/soc/qcom/sc7180.c                       |  8 +--
 sound/soc/qcom/sc7280.c                       |  2 +-
 sound/soc/qcom/sc8280xp.c                     |  3 +-
 sound/soc/qcom/sdm845.c                       |  2 +-
 sound/soc/qcom/sm8250.c                       |  3 +-
 sound/soc/qcom/storm.c                        |  2 +-
 sound/soc/qcom/x1e80100.c                     |  2 +-
 sound/soc/renesas/fsi.c                       |  6 +-
 sound/soc/renesas/rcar/core.c                 |  2 +-
 sound/soc/renesas/rcar/msiof.c                |  4 +-
 sound/soc/renesas/rz-ssi.c                    |  2 +-
 sound/soc/rockchip/rk3288_hdmi_analog.c       |  5 +-
 sound/soc/rockchip/rk3399_gru_sound.c         |  4 +-
 sound/soc/rockchip/rockchip_i2s.c             | 30 +++++-----
 sound/soc/rockchip/rockchip_i2s_tdm.c         |  2 +-
 sound/soc/rockchip/rockchip_max98090.c        |  5 +-
 sound/soc/rockchip/rockchip_pdm.c             | 38 ++++++++-----
 sound/soc/rockchip/rockchip_rt5645.c          |  5 +-
 sound/soc/rockchip/rockchip_sai.c             |  4 +-
 sound/soc/rockchip/rockchip_spdif.c           | 56 ++++++++++++-------
 sound/soc/samsung/aries_wm8994.c              |  2 +-
 sound/soc/samsung/arndale.c                   |  6 +-
 sound/soc/samsung/i2s.c                       |  2 +-
 sound/soc/samsung/midas_wm1811.c              |  2 +-
 sound/soc/samsung/odroid.c                    | 10 ++--
 sound/soc/samsung/smdk_wm8994.c               |  2 +-
 sound/soc/samsung/snow.c                      |  8 +--
 sound/soc/samsung/tm2_wm5110.c                |  2 +-
 sound/soc/sdca/sdca_class_function.c          |  2 +-
 sound/soc/sof/imx/imx9.c                      |  3 +-
 sound/soc/sof/mediatek/mt8186/mt8186.c        |  4 +-
 sound/soc/sof/mediatek/mt8195/mt8195.c        |  2 +-
 sound/soc/sof/sof-client-ipc-flood-test.c     |  2 +-
 .../soc/sof/sof-client-ipc-kernel-injector.c  |  2 +-
 sound/soc/sof/sof-client-ipc-msg-injector.c   |  2 +-
 sound/soc/sof/sof-client-probes.c             |  6 +-
 sound/soc/sophgo/cv1800b-sound-adc.c          |  1 -
 sound/soc/sophgo/cv1800b-tdm.c                |  1 -
 sound/soc/spacemit/k1_i2s.c                   |  4 +-
 sound/soc/sprd/sprd-mcdt.c                    |  2 +-
 sound/soc/sprd/sprd-pcm-dma.c                 |  4 +-
 sound/soc/starfive/jh7110_tdm.c               |  5 +-
 sound/soc/sti/sti_uniperif.c                  | 32 ++++++-----
 sound/soc/stm/stm32_adfsdm.c                  |  4 +-
 sound/soc/stm/stm32_i2s.c                     |  3 +-
 sound/soc/stm/stm32_sai.c                     |  3 +-
 sound/soc/stm/stm32_sai_sub.c                 | 13 +++--
 sound/soc/stm/stm32_spdifrx.c                 |  7 +--
 sound/soc/sunxi/sun4i-codec.c                 |  2 +-
 sound/soc/sunxi/sun4i-i2s.c                   |  2 +-
 sound/soc/sunxi/sun50i-codec-analog.c         |  2 +-
 sound/soc/sunxi/sun8i-codec-analog.c          |  2 +-
 sound/soc/sunxi/sun8i-codec.c                 |  2 +-
 sound/soc/tegra/tegra186_asrc.c               |  2 +-
 sound/soc/tegra/tegra186_dspk.c               |  2 +-
 sound/soc/tegra/tegra20_ac97.c                |  4 +-
 sound/soc/tegra/tegra20_das.c                 |  4 +-
 sound/soc/tegra/tegra20_i2s.c                 |  4 +-
 sound/soc/tegra/tegra20_spdif.c               |  4 +-
 sound/soc/tegra/tegra210_admaif.c             |  2 +-
 sound/soc/tegra/tegra210_adx.c                |  2 +-
 sound/soc/tegra/tegra210_ahub.c               |  2 +-
 sound/soc/tegra/tegra210_amx.c                |  2 +-
 sound/soc/tegra/tegra210_dmic.c               |  2 +-
 sound/soc/tegra/tegra210_i2s.c                |  2 +-
 sound/soc/tegra/tegra210_mixer.c              |  2 +-
 sound/soc/tegra/tegra210_mvc.c                |  2 +-
 sound/soc/tegra/tegra210_ope.c                |  2 +-
 sound/soc/tegra/tegra210_sfc.c                |  2 +-
 sound/soc/tegra/tegra30_ahub.c                |  2 +-
 sound/soc/tegra/tegra30_i2s.c                 |  2 +-
 sound/soc/tegra/tegra_asoc_machine.c          |  2 +-
 sound/soc/tegra/tegra_audio_graph_card.c      | 26 ++++++---
 sound/soc/ti/davinci-i2s.c                    |  2 +-
 sound/soc/ti/j721e-evm.c                      |  2 +-
 sound/soc/ti/omap-abe-twl6040.c               |  4 +-
 sound/soc/ti/omap-dmic.c                      |  2 +-
 sound/soc/ti/omap-mcbsp.c                     |  2 +-
 sound/soc/ti/omap-mcpdm.c                     |  2 +-
 sound/soc/ti/omap-twl4030.c                   |  4 +-
 sound/soc/ti/rx51.c                           |  4 +-
 sound/soc/uniphier/aio-ld11.c                 |  2 +-
 sound/soc/uniphier/aio-pxs2.c                 |  2 +-
 sound/soc/uniphier/evea.c                     |  4 +-
 sound/soc/ux500/ux500_msp_dai.c               |  4 +-
 sound/soc/xilinx/xlnx_formatter_pcm.c         |  4 +-
 sound/soc/xilinx/xlnx_i2s.c                   |  6 +-
 sound/soc/xilinx/xlnx_spdif.c                 |  4 +-
 sound/soc/xtensa/xtfpga-i2s.c                 |  4 +-
 459 files changed, 925 insertions(+), 926 deletions(-)

diff --git a/sound/soc/adi/axi-i2s.c b/sound/soc/adi/axi-i2s.c
index 1eeb96b7fd60..1402450e9841 100644
--- a/sound/soc/adi/axi-i2s.c
+++ b/sound/soc/adi/axi-i2s.c
@@ -267,8 +267,8 @@ static int axi_i2s_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id axi_i2s_of_match[] = {
-	{ .compatible = "adi,axi-i2s-1.00.a", },
-	{},
+	{ .compatible = "adi,axi-i2s-1.00.a" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axi_i2s_of_match);
 
diff --git a/sound/soc/adi/axi-spdif.c b/sound/soc/adi/axi-spdif.c
index 07363ddebb77..feba0aca990b 100644
--- a/sound/soc/adi/axi-spdif.c
+++ b/sound/soc/adi/axi-spdif.c
@@ -232,8 +232,8 @@ static int axi_spdif_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id axi_spdif_of_match[] = {
-	{ .compatible = "adi,axi-spdif-tx-1.00.a", },
-	{},
+	{ .compatible = "adi,axi-spdif-tx-1.00.a" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axi_spdif_of_match);
 
diff --git a/sound/soc/amd/acp-da7219-max98357a.c b/sound/soc/amd/acp-da7219-max98357a.c
index 20dfde07cbf5..a3727d4e350b 100644
--- a/sound/soc/amd/acp-da7219-max98357a.c
+++ b/sound/soc/amd/acp-da7219-max98357a.c
@@ -808,7 +808,7 @@ static int cz_probe(struct platform_device *pdev)
 static const struct acpi_device_id cz_audio_acpi_match[] = {
 	{ .id = "AMD7219", .driver_data = (unsigned long)&cz_card },
 	{ .id = "AMDI5682", .driver_data = (unsigned long)&cz_rt5682_card },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, cz_audio_acpi_match);
 #endif
diff --git a/sound/soc/amd/acp-es8336.c b/sound/soc/amd/acp-es8336.c
index 32b2ebf2737d..dd2cf53265de 100644
--- a/sound/soc/amd/acp-es8336.c
+++ b/sound/soc/amd/acp-es8336.c
@@ -297,7 +297,7 @@ static int st_es8336_probe(struct platform_device *pdev)
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id st_audio_acpi_match[] = {
 	{ .id = "AMDI8336" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, st_audio_acpi_match);
 #endif
diff --git a/sound/soc/amd/acp-rt5645.c b/sound/soc/amd/acp-rt5645.c
index fe0f4e0ef09d..998d740ffd75 100644
--- a/sound/soc/amd/acp-rt5645.c
+++ b/sound/soc/amd/acp-rt5645.c
@@ -177,7 +177,7 @@ static int cz_probe(struct platform_device *pdev)
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id cz_audio_acpi_match[] = {
 	{ .id = "AMDI1002" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, cz_audio_acpi_match);
 #endif
diff --git a/sound/soc/amd/acp3x-rt5682-max9836.c b/sound/soc/amd/acp3x-rt5682-max9836.c
index 89386747caa0..e2b01ebd6c12 100644
--- a/sound/soc/amd/acp3x-rt5682-max9836.c
+++ b/sound/soc/amd/acp3x-rt5682-max9836.c
@@ -538,7 +538,7 @@ static const struct acpi_device_id acp3x_audio_acpi_match[] = {
 	{ .id = "AMDI5682", .driver_data = (unsigned long)&acp3x_5682 },
 	{ .id = "AMDI1015", .driver_data = (unsigned long)&acp3x_1015 },
 	{ .id = "10021015", .driver_data = (unsigned long)&acp3x_1015p },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, acp3x_audio_acpi_match);
 
diff --git a/sound/soc/apple/mca.c b/sound/soc/apple/mca.c
index 38bd799c4e08..9833c9b6583a 100644
--- a/sound/soc/apple/mca.c
+++ b/sound/soc/apple/mca.c
@@ -1329,9 +1329,9 @@ static void apple_mca_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id apple_mca_of_match[] = {
-	{ .compatible = "apple,t8103-mca", },
-	{ .compatible = "apple,mca", },
-	{}
+	{ .compatible = "apple,t8103-mca" },
+	{ .compatible = "apple,mca" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, apple_mca_of_match);
 
diff --git a/sound/soc/atmel/atmel-classd.c b/sound/soc/atmel/atmel-classd.c
index 4216a28d3371..deb5a3640203 100644
--- a/sound/soc/atmel/atmel-classd.c
+++ b/sound/soc/atmel/atmel-classd.c
@@ -38,11 +38,8 @@ struct atmel_classd {
 
 #ifdef CONFIG_OF
 static const struct of_device_id atmel_classd_of_match[] = {
-	{
-		.compatible = "atmel,sama5d2-classd",
-	}, {
-		/* sentinel */
-	}
+	{ .compatible = "atmel,sama5d2-classd" },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, atmel_classd_of_match);
 
diff --git a/sound/soc/atmel/atmel-i2s.c b/sound/soc/atmel/atmel-i2s.c
index 4c7d26b68924..3e1b5f708970 100644
--- a/sound/soc/atmel/atmel-i2s.c
+++ b/sound/soc/atmel/atmel-i2s.c
@@ -614,7 +614,6 @@ static const struct of_device_id atmel_i2s_dt_ids[] = {
 
 	{ /* sentinel */ }
 };
-
 MODULE_DEVICE_TABLE(of, atmel_i2s_dt_ids);
 
 static int atmel_i2s_probe(struct platform_device *pdev)
diff --git a/sound/soc/atmel/atmel-pdmic.c b/sound/soc/atmel/atmel-pdmic.c
index 892bd7e3bcab..97d86072b364 100644
--- a/sound/soc/atmel/atmel-pdmic.c
+++ b/sound/soc/atmel/atmel-pdmic.c
@@ -36,11 +36,8 @@ struct atmel_pdmic {
 };
 
 static const struct of_device_id atmel_pdmic_of_match[] = {
-	{
-		.compatible = "atmel,sama5d2-pdmic",
-	}, {
-		/* sentinel */
-	}
+	{ .compatible = "atmel,sama5d2-pdmic" },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, atmel_pdmic_of_match);
 
diff --git a/sound/soc/atmel/atmel_wm8904.c b/sound/soc/atmel/atmel_wm8904.c
index df3e5ef8fa61..8ae24ea4f3f3 100644
--- a/sound/soc/atmel/atmel_wm8904.c
+++ b/sound/soc/atmel/atmel_wm8904.c
@@ -175,7 +175,7 @@ static void atmel_asoc_wm8904_remove(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id atmel_asoc_wm8904_dt_ids[] = {
-	{ .compatible = "atmel,asoc-wm8904", },
+	{ .compatible = "atmel,asoc-wm8904" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, atmel_asoc_wm8904_dt_ids);
diff --git a/sound/soc/atmel/mchp-pdmc.c b/sound/soc/atmel/mchp-pdmc.c
index 4b380dc8b6cf..cd9b2c6f5895 100644
--- a/sound/soc/atmel/mchp-pdmc.c
+++ b/sound/soc/atmel/mchp-pdmc.c
@@ -1139,11 +1139,8 @@ static void mchp_pdmc_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mchp_pdmc_of_match[] = {
-	{
-		.compatible = "microchip,sama7g5-pdmc",
-	}, {
-		/* sentinel */
-	}
+	{ .compatible = "microchip,sama7g5-pdmc" },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, mchp_pdmc_of_match);
 
diff --git a/sound/soc/atmel/mikroe-proto.c b/sound/soc/atmel/mikroe-proto.c
index 93c6a93b22be..06e374c53760 100644
--- a/sound/soc/atmel/mikroe-proto.c
+++ b/sound/soc/atmel/mikroe-proto.c
@@ -156,8 +156,8 @@ static int snd_proto_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id snd_proto_of_match[] = {
-	{ .compatible = "mikroe,mikroe-proto", },
-	{},
+	{ .compatible = "mikroe,mikroe-proto" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, snd_proto_of_match);
 
diff --git a/sound/soc/atmel/sam9g20_wm8731.c b/sound/soc/atmel/sam9g20_wm8731.c
index be54a63f43d5..b5660587b04f 100644
--- a/sound/soc/atmel/sam9g20_wm8731.c
+++ b/sound/soc/atmel/sam9g20_wm8731.c
@@ -195,7 +195,7 @@ static void at91sam9g20ek_audio_remove(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id at91sam9g20ek_wm8731_dt_ids[] = {
-	{ .compatible = "atmel,at91sam9g20ek-wm8731-audio", },
+	{ .compatible = "atmel,at91sam9g20ek-wm8731-audio" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, at91sam9g20ek_wm8731_dt_ids);
diff --git a/sound/soc/atmel/sam9x5_wm8731.c b/sound/soc/atmel/sam9x5_wm8731.c
index 1ba7ea712b48..0bdff6715f79 100644
--- a/sound/soc/atmel/sam9x5_wm8731.c
+++ b/sound/soc/atmel/sam9x5_wm8731.c
@@ -184,8 +184,8 @@ static void sam9x5_wm8731_driver_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id sam9x5_wm8731_of_match[] = {
-	{ .compatible = "atmel,sam9x5-wm8731-audio", },
-	{},
+	{ .compatible = "atmel,sam9x5-wm8731-audio" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sam9x5_wm8731_of_match);
 
diff --git a/sound/soc/atmel/tse850-pcm5142.c b/sound/soc/atmel/tse850-pcm5142.c
index 169dd33ffc25..aba08dc2486d 100644
--- a/sound/soc/atmel/tse850-pcm5142.c
+++ b/sound/soc/atmel/tse850-pcm5142.c
@@ -413,7 +413,7 @@ static void tse850_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id tse850_dt_ids[] = {
-	{ .compatible = "axentia,tse850-pcm5142", },
+	{ .compatible = "axentia,tse850-pcm5142" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, tse850_dt_ids);
diff --git a/sound/soc/au1x/db1200.c b/sound/soc/au1x/db1200.c
index 78346cd7959c..8c7b403e0f4d 100644
--- a/sound/soc/au1x/db1200.c
+++ b/sound/soc/au1x/db1200.c
@@ -24,23 +24,23 @@
 
 static const struct platform_device_id db1200_pids[] = {
 	{
-		.name		= "db1200-ac97",
-		.driver_data	= 0,
+		.name = "db1200-ac97",
+		.driver_data = 0,
 	}, {
-		.name		= "db1200-i2s",
-		.driver_data	= 1,
+		.name = "db1200-i2s",
+		.driver_data = 1,
 	}, {
-		.name		= "db1300-ac97",
-		.driver_data	= 2,
+		.name = "db1300-ac97",
+		.driver_data = 2,
 	}, {
-		.name		= "db1300-i2s",
-		.driver_data	= 3,
+		.name = "db1300-i2s",
+		.driver_data = 3,
 	}, {
-		.name		= "db1550-ac97",
-		.driver_data	= 4,
+		.name = "db1550-ac97",
+		.driver_data = 4,
 	}, {
-		.name		= "db1550-i2s",
-		.driver_data	= 5,
+		.name = "db1550-i2s",
+		.driver_data = 5,
 	},
 	{ }
 };
diff --git a/sound/soc/bcm/bcm2835-i2s.c b/sound/soc/bcm/bcm2835-i2s.c
index 385e2ba803b8..2b2712c9bbca 100644
--- a/sound/soc/bcm/bcm2835-i2s.c
+++ b/sound/soc/bcm/bcm2835-i2s.c
@@ -929,10 +929,9 @@ static int bcm2835_i2s_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcm2835_i2s_of_match[] = {
-	{ .compatible = "brcm,bcm2835-i2s", },
-	{},
+	{ .compatible = "brcm,bcm2835-i2s" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, bcm2835_i2s_of_match);
 
 static struct platform_driver bcm2835_i2s_driver = {
diff --git a/sound/soc/bcm/bcm63xx-i2s-whistler.c b/sound/soc/bcm/bcm63xx-i2s-whistler.c
index 247b5408c7ab..dcde88aa798e 100644
--- a/sound/soc/bcm/bcm63xx-i2s-whistler.c
+++ b/sound/soc/bcm/bcm63xx-i2s-whistler.c
@@ -282,7 +282,7 @@ static void bcm63xx_i2s_dev_remove(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id snd_soc_bcm_audio_match[] = {
-	{.compatible = "brcm,bcm63xx-i2s"},
+	{ .compatible = "brcm,bcm63xx-i2s" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, snd_soc_bcm_audio_match);
diff --git a/sound/soc/bcm/cygnus-ssp.c b/sound/soc/bcm/cygnus-ssp.c
index 3ef34daccd80..ce192bf98a58 100644
--- a/sound/soc/bcm/cygnus-ssp.c
+++ b/sound/soc/bcm/cygnus-ssp.c
@@ -1389,7 +1389,7 @@ static void cygnus_ssp_remove(struct platform_device *pdev)
 
 static const struct of_device_id cygnus_ssp_of_match[] = {
 	{ .compatible = "brcm,cygnus-audio" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cygnus_ssp_of_match);
 
diff --git a/sound/soc/cirrus/ep93xx-i2s.c b/sound/soc/cirrus/ep93xx-i2s.c
index f2d55763a02d..2bb563ead4f8 100644
--- a/sound/soc/cirrus/ep93xx-i2s.c
+++ b/sound/soc/cirrus/ep93xx-i2s.c
@@ -499,7 +499,7 @@ static int ep93xx_i2s_probe(struct platform_device *pdev)
 
 static const struct of_device_id ep93xx_i2s_of_ids[] = {
 	{ .compatible = "cirrus,ep9301-i2s" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ep93xx_i2s_of_ids);
 
diff --git a/sound/soc/codecs/ac97.c b/sound/soc/codecs/ac97.c
index d8444a083af2..dda2ecfea55f 100644
--- a/sound/soc/codecs/ac97.c
+++ b/sound/soc/codecs/ac97.c
@@ -130,7 +130,7 @@ static int ac97_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id ac97_codec_of_match[] = {
-	{ .compatible = "realtek,alc203", },
+	{ .compatible = "realtek,alc203" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ac97_codec_of_match);
diff --git a/sound/soc/codecs/ad1836.c b/sound/soc/codecs/ad1836.c
index f2658cc2c56c..cbc933e70642 100644
--- a/sound/soc/codecs/ad1836.c
+++ b/sound/soc/codecs/ad1836.c
@@ -395,7 +395,7 @@ static const struct spi_device_id ad1836_ids[] = {
 	{ .name = "ad1837", .driver_data = AD1835 },
 	{ .name = "ad1838", .driver_data = AD1838 },
 	{ .name = "ad1839", .driver_data = AD1838 },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad1836_ids);
 
diff --git a/sound/soc/codecs/adau1373.c b/sound/soc/codecs/adau1373.c
index 47998a7e7730..79d8dabc41ef 100644
--- a/sound/soc/codecs/adau1373.c
+++ b/sound/soc/codecs/adau1373.c
@@ -1617,7 +1617,7 @@ static const struct i2c_device_id adau1373_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, adau1373_i2c_id);
 
 static const struct of_device_id adau1373_of_match[] = {
-	{ .compatible = "adi,adau1373", },
+	{ .compatible = "adi,adau1373" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, adau1373_of_match);
diff --git a/sound/soc/codecs/adau1701.c b/sound/soc/codecs/adau1701.c
index 6cc89aa802d5..57f8509024dd 100644
--- a/sound/soc/codecs/adau1701.c
+++ b/sound/soc/codecs/adau1701.c
@@ -668,7 +668,7 @@ static struct snd_soc_dai_driver adau1701_dai = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id adau1701_dt_ids[] = {
-	{ .compatible = "adi,adau1701", },
+	{ .compatible = "adi,adau1701" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, adau1701_dt_ids);
diff --git a/sound/soc/codecs/adau1761-i2c.c b/sound/soc/codecs/adau1761-i2c.c
index ae73136d0a6e..74bf2fc740e1 100644
--- a/sound/soc/codecs/adau1761-i2c.c
+++ b/sound/soc/codecs/adau1761-i2c.c
@@ -42,11 +42,11 @@ MODULE_DEVICE_TABLE(i2c, adau1761_i2c_ids);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id adau1761_i2c_dt_ids[] = {
-	{ .compatible = "adi,adau1361", },
-	{ .compatible = "adi,adau1461", },
-	{ .compatible = "adi,adau1761", },
-	{ .compatible = "adi,adau1961", },
-	{ },
+	{ .compatible = "adi,adau1361" },
+	{ .compatible = "adi,adau1461" },
+	{ .compatible = "adi,adau1761" },
+	{ .compatible = "adi,adau1961" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adau1761_i2c_dt_ids);
 #endif
diff --git a/sound/soc/codecs/adau1761-spi.c b/sound/soc/codecs/adau1761-spi.c
index 41c26f6f6a76..3bba9cf38634 100644
--- a/sound/soc/codecs/adau1761-spi.c
+++ b/sound/soc/codecs/adau1761-spi.c
@@ -60,11 +60,11 @@ MODULE_DEVICE_TABLE(spi, adau1761_spi_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id adau1761_spi_dt_ids[] = {
-	{ .compatible = "adi,adau1361", },
-	{ .compatible = "adi,adau1461", },
-	{ .compatible = "adi,adau1761", },
-	{ .compatible = "adi,adau1961", },
-	{ },
+	{ .compatible = "adi,adau1361" },
+	{ .compatible = "adi,adau1461" },
+	{ .compatible = "adi,adau1761" },
+	{ .compatible = "adi,adau1961" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adau1761_spi_dt_ids);
 #endif
diff --git a/sound/soc/codecs/adau1781-i2c.c b/sound/soc/codecs/adau1781-i2c.c
index 3ab624417f12..05b5068c72bb 100644
--- a/sound/soc/codecs/adau1781-i2c.c
+++ b/sound/soc/codecs/adau1781-i2c.c
@@ -40,9 +40,9 @@ MODULE_DEVICE_TABLE(i2c, adau1781_i2c_ids);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id adau1781_i2c_dt_ids[] = {
-	{ .compatible = "adi,adau1381", },
-	{ .compatible = "adi,adau1781", },
-	{ },
+	{ .compatible = "adi,adau1381" },
+	{ .compatible = "adi,adau1781" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adau1781_i2c_dt_ids);
 #endif
diff --git a/sound/soc/codecs/adau1781-spi.c b/sound/soc/codecs/adau1781-spi.c
index eded6c985bac..a173e1a2dca5 100644
--- a/sound/soc/codecs/adau1781-spi.c
+++ b/sound/soc/codecs/adau1781-spi.c
@@ -58,9 +58,9 @@ MODULE_DEVICE_TABLE(spi, adau1781_spi_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id adau1781_spi_dt_ids[] = {
-	{ .compatible = "adi,adau1381", },
-	{ .compatible = "adi,adau1781", },
-	{ },
+	{ .compatible = "adi,adau1381" },
+	{ .compatible = "adi,adau1781" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adau1781_spi_dt_ids);
 #endif
diff --git a/sound/soc/codecs/adau1977-i2c.c b/sound/soc/codecs/adau1977-i2c.c
index 5a11cafdff36..c7718c7fca78 100644
--- a/sound/soc/codecs/adau1977-i2c.c
+++ b/sound/soc/codecs/adau1977-i2c.c
@@ -38,7 +38,7 @@ static const struct of_device_id adau1977_i2c_of_match[] = {
 	{ .compatible = "adi,adau1977" },
 	{ .compatible = "adi,adau1978" },
 	{ .compatible = "adi,adau1979" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adau1977_i2c_of_match);
 
diff --git a/sound/soc/codecs/adau1977-spi.c b/sound/soc/codecs/adau1977-spi.c
index fb010462cdc0..96e232a04ee6 100644
--- a/sound/soc/codecs/adau1977-spi.c
+++ b/sound/soc/codecs/adau1977-spi.c
@@ -57,7 +57,7 @@ static const struct of_device_id adau1977_spi_of_match[] = {
 	{ .compatible = "adi,adau1977" },
 	{ .compatible = "adi,adau1978" },
 	{ .compatible = "adi,adau1979" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adau1977_spi_of_match);
 
diff --git a/sound/soc/codecs/adau7002.c b/sound/soc/codecs/adau7002.c
index 98daa4306032..70bc668264be 100644
--- a/sound/soc/codecs/adau7002.c
+++ b/sound/soc/codecs/adau7002.c
@@ -95,7 +95,7 @@ static int adau7002_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id adau7002_dt_ids[] = {
-	{ .compatible = "adi,adau7002", },
+	{ .compatible = "adi,adau7002" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, adau7002_dt_ids);
@@ -104,7 +104,7 @@ MODULE_DEVICE_TABLE(of, adau7002_dt_ids);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id adau7002_acpi_match[] = {
 	{ .id = "ADAU7002" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, adau7002_acpi_match);
 #endif
diff --git a/sound/soc/codecs/adau7118-hw.c b/sound/soc/codecs/adau7118-hw.c
index 4342eb7dd9e5..6507e9ce0894 100644
--- a/sound/soc/codecs/adau7118-hw.c
+++ b/sound/soc/codecs/adau7118-hw.c
@@ -17,7 +17,7 @@ static int adau7118_probe_hw(struct platform_device *pdev)
 
 static const struct of_device_id adau7118_of_match[] = {
 	{ .compatible = "adi,adau7118" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adau7118_of_match);
 
diff --git a/sound/soc/codecs/adau7118-i2c.c b/sound/soc/codecs/adau7118-i2c.c
index 7cccb4c6cff7..6c158709e60e 100644
--- a/sound/soc/codecs/adau7118-i2c.c
+++ b/sound/soc/codecs/adau7118-i2c.c
@@ -63,7 +63,7 @@ static int adau7118_probe_i2c(struct i2c_client *i2c)
 
 static const struct of_device_id adau7118_of_match[] = {
 	{ .compatible = "adi,adau7118" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adau7118_of_match);
 
diff --git a/sound/soc/codecs/ads117x.c b/sound/soc/codecs/ads117x.c
index 44aa06e03486..c5ddd1c0c79e 100644
--- a/sound/soc/codecs/ads117x.c
+++ b/sound/soc/codecs/ads117x.c
@@ -74,7 +74,7 @@ static int ads117x_probe(struct platform_device *pdev)
 static const struct of_device_id ads117x_dt_ids[] = {
 	{ .compatible = "ti,ads1174" },
 	{ .compatible = "ti,ads1178" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ads117x_dt_ids);
 #endif
diff --git a/sound/soc/codecs/ak4104.c b/sound/soc/codecs/ak4104.c
index 3154787df990..c6c1e2439620 100644
--- a/sound/soc/codecs/ak4104.c
+++ b/sound/soc/codecs/ak4104.c
@@ -319,7 +319,7 @@ static int ak4104_spi_probe(struct spi_device *spi)
 }
 
 static const struct of_device_id ak4104_of_match[] = {
-	{ .compatible = "asahi-kasei,ak4104", },
+	{ .compatible = "asahi-kasei,ak4104" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ak4104_of_match);
diff --git a/sound/soc/codecs/ak4118.c b/sound/soc/codecs/ak4118.c
index 3f960256876b..b422738a95ec 100644
--- a/sound/soc/codecs/ak4118.c
+++ b/sound/soc/codecs/ak4118.c
@@ -394,8 +394,8 @@ static int ak4118_i2c_probe(struct i2c_client *i2c)
 
 #ifdef CONFIG_OF
 static const struct of_device_id ak4118_of_match[] = {
-	{ .compatible = "asahi-kasei,ak4118", },
-	{}
+	{ .compatible = "asahi-kasei,ak4118" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ak4118_of_match);
 #endif
diff --git a/sound/soc/codecs/ak4375.c b/sound/soc/codecs/ak4375.c
index 2395d95d9ee2..784660d2c1cb 100644
--- a/sound/soc/codecs/ak4375.c
+++ b/sound/soc/codecs/ak4375.c
@@ -600,7 +600,7 @@ static void ak4375_i2c_remove(struct i2c_client *i2c)
 
 static const struct of_device_id ak4375_of_match[] = {
 	{ .compatible = "asahi-kasei,ak4375", .data = &ak4375_drvdata },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ak4375_of_match);
 
diff --git a/sound/soc/codecs/ak4458.c b/sound/soc/codecs/ak4458.c
index 9bc6136e8ce9..0a08da120c05 100644
--- a/sound/soc/codecs/ak4458.c
+++ b/sound/soc/codecs/ak4458.c
@@ -803,9 +803,9 @@ static int ak4458_i2c_probe(struct i2c_client *i2c)
 }
 
 static const struct of_device_id ak4458_of_match[] = {
-	{ .compatible = "asahi-kasei,ak4458", .data = &ak4458_drvdata},
-	{ .compatible = "asahi-kasei,ak4497", .data = &ak4497_drvdata},
-	{ },
+	{ .compatible = "asahi-kasei,ak4458", .data = &ak4458_drvdata },
+	{ .compatible = "asahi-kasei,ak4497", .data = &ak4497_drvdata },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ak4458_of_match);
 
diff --git a/sound/soc/codecs/ak4554.c b/sound/soc/codecs/ak4554.c
index b9607de5a191..1280e669d26a 100644
--- a/sound/soc/codecs/ak4554.c
+++ b/sound/soc/codecs/ak4554.c
@@ -78,7 +78,7 @@ static int ak4554_soc_probe(struct platform_device *pdev)
 
 static const struct of_device_id ak4554_of_match[] = {
 	{ .compatible = "asahi-kasei,ak4554" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ak4554_of_match);
 
diff --git a/sound/soc/codecs/ak4613.c b/sound/soc/codecs/ak4613.c
index ea0d8880e01a..c948ecc3c21c 100644
--- a/sound/soc/codecs/ak4613.c
+++ b/sound/soc/codecs/ak4613.c
@@ -298,8 +298,8 @@ static const struct regmap_config ak4613_regmap_cfg = {
 };
 
 static const struct of_device_id ak4613_of_match[] = {
-	{ .compatible = "asahi-kasei,ak4613",	.data = &ak4613_regmap_cfg },
-	{},
+	{ .compatible = "asahi-kasei,ak4613", .data = &ak4613_regmap_cfg },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ak4613_of_match);
 
diff --git a/sound/soc/codecs/ak4619.c b/sound/soc/codecs/ak4619.c
index ab2e68acdc68..9bf93d44512a 100644
--- a/sound/soc/codecs/ak4619.c
+++ b/sound/soc/codecs/ak4619.c
@@ -840,8 +840,8 @@ static const struct regmap_config ak4619_regmap_cfg = {
 };
 
 static const struct of_device_id ak4619_of_match[] = {
-	{ .compatible = "asahi-kasei,ak4619",	.data = &ak4619_regmap_cfg },
-	{},
+	{ .compatible = "asahi-kasei,ak4619", .data = &ak4619_regmap_cfg },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ak4619_of_match);
 
diff --git a/sound/soc/codecs/ak4642.c b/sound/soc/codecs/ak4642.c
index 4d228e97e2e2..e957d0dfee45 100644
--- a/sound/soc/codecs/ak4642.c
+++ b/sound/soc/codecs/ak4642.c
@@ -671,10 +671,10 @@ static int ak4642_i2c_probe(struct i2c_client *i2c)
 }
 
 static const struct of_device_id ak4642_of_match[] = {
-	{ .compatible = "asahi-kasei,ak4642",	.data = &ak4642_drvdata},
-	{ .compatible = "asahi-kasei,ak4643",	.data = &ak4643_drvdata},
-	{ .compatible = "asahi-kasei,ak4648",	.data = &ak4648_drvdata},
-	{}
+	{ .compatible = "asahi-kasei,ak4642", .data = &ak4642_drvdata },
+	{ .compatible = "asahi-kasei,ak4643", .data = &ak4643_drvdata },
+	{ .compatible = "asahi-kasei,ak4648", .data = &ak4648_drvdata },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ak4642_of_match);
 
diff --git a/sound/soc/codecs/ak5386.c b/sound/soc/codecs/ak5386.c
index e025b8e06961..9c32d7d0629a 100644
--- a/sound/soc/codecs/ak5386.c
+++ b/sound/soc/codecs/ak5386.c
@@ -157,7 +157,7 @@ static struct snd_soc_dai_driver ak5386_dai = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id ak5386_dt_ids[] = {
-	{ .compatible = "asahi-kasei,ak5386", },
+	{ .compatible = "asahi-kasei,ak5386" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ak5386_dt_ids);
diff --git a/sound/soc/codecs/alc5623.c b/sound/soc/codecs/alc5623.c
index 87eccca3aee7..349487ba60f5 100644
--- a/sound/soc/codecs/alc5623.c
+++ b/sound/soc/codecs/alc5623.c
@@ -1076,7 +1076,7 @@ static int alc5623_i2c_probe(struct i2c_client *client)
 
 #ifdef CONFIG_OF
 static const struct of_device_id alc5623_of_match[] = {
-	{ .compatible = "realtek,alc5623", },
+	{ .compatible = "realtek,alc5623" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, alc5623_of_match);
diff --git a/sound/soc/codecs/alc5632.c b/sound/soc/codecs/alc5632.c
index d179be43c33b..ac62c16ba80b 100644
--- a/sound/soc/codecs/alc5632.c
+++ b/sound/soc/codecs/alc5632.c
@@ -1182,7 +1182,7 @@ static int alc5632_i2c_probe(struct i2c_client *client)
 
 #ifdef CONFIG_OF
 static const struct of_device_id alc5632_of_match[] = {
-	{ .compatible = "realtek,alc5632", },
+	{ .compatible = "realtek,alc5632" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, alc5632_of_match);
diff --git a/sound/soc/codecs/aw87390.c b/sound/soc/codecs/aw87390.c
index d7691b9514d5..6140e5f2a3ce 100644
--- a/sound/soc/codecs/aw87390.c
+++ b/sound/soc/codecs/aw87390.c
@@ -599,7 +599,7 @@ static int aw87390_i2c_probe(struct i2c_client *i2c)
 static const struct of_device_id aw87390_of_match[] = {
 	{ .compatible = "awinic,aw87390" },
 	{ .compatible = "anbernic,rgds-amp", .data = &soc_codec_dev_anbernic_rgds },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, aw87390_of_match);
 
diff --git a/sound/soc/codecs/aw88399.c b/sound/soc/codecs/aw88399.c
index 5ae4967aa0af..327103af499a 100644
--- a/sound/soc/codecs/aw88399.c
+++ b/sound/soc/codecs/aw88399.c
@@ -807,7 +807,7 @@ MODULE_DEVICE_TABLE(i2c, aw88399_i2c_id);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id aw88399_acpi_match[] = {
 	{ .id = "AWDZ8399" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, aw88399_acpi_match);
 #endif
diff --git a/sound/soc/codecs/bd28623.c b/sound/soc/codecs/bd28623.c
index ab26bdd98e2a..09149fe725f1 100644
--- a/sound/soc/codecs/bd28623.c
+++ b/sound/soc/codecs/bd28623.c
@@ -220,8 +220,8 @@ static int bd28623_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bd28623_of_match[] = {
-	{ .compatible = "rohm,bd28623", },
-	{}
+	{ .compatible = "rohm,bd28623" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, bd28623_of_match);
 
diff --git a/sound/soc/codecs/bt-sco.c b/sound/soc/codecs/bt-sco.c
index b085885e3f18..852d37a2afbc 100644
--- a/sound/soc/codecs/bt-sco.c
+++ b/sound/soc/codecs/bt-sco.c
@@ -93,9 +93,9 @@ MODULE_DEVICE_TABLE(platform, bt_sco_driver_ids);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id bt_sco_codec_of_match[] = {
-	{ .compatible = "delta,dfbmcs320", },
-	{ .compatible = "linux,bt-sco", },
-	{},
+	{ .compatible = "delta,dfbmcs320" },
+	{ .compatible = "linux,bt-sco" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, bt_sco_codec_of_match);
 #endif
diff --git a/sound/soc/codecs/chv3-codec.c b/sound/soc/codecs/chv3-codec.c
index 40020500b1fe..83347e80234c 100644
--- a/sound/soc/codecs/chv3-codec.c
+++ b/sound/soc/codecs/chv3-codec.c
@@ -23,7 +23,7 @@ static int chv3_codec_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id chv3_codec_of_match[] = {
-	{ .compatible = "google,chv3-codec", },
+	{ .compatible = "google,chv3-codec" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, chv3_codec_of_match);
diff --git a/sound/soc/codecs/cros_ec_codec.c b/sound/soc/codecs/cros_ec_codec.c
index f67da65c62f4..a143ee953bdb 100644
--- a/sound/soc/codecs/cros_ec_codec.c
+++ b/sound/soc/codecs/cros_ec_codec.c
@@ -1055,7 +1055,7 @@ static int cros_ec_codec_platform_probe(struct platform_device *pdev)
 #ifdef CONFIG_OF
 static const struct of_device_id cros_ec_codec_of_match[] = {
 	{ .compatible = "google,cros-ec-codec" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cros_ec_codec_of_match);
 #endif
diff --git a/sound/soc/codecs/cs35l32.c b/sound/soc/codecs/cs35l32.c
index bb2d1046cd7f..38078b8dbf19 100644
--- a/sound/soc/codecs/cs35l32.c
+++ b/sound/soc/codecs/cs35l32.c
@@ -555,8 +555,8 @@ static const struct dev_pm_ops cs35l32_runtime_pm = {
 };
 
 static const struct of_device_id cs35l32_of_match[] = {
-	{ .compatible = "cirrus,cs35l32", },
-	{},
+	{ .compatible = "cirrus,cs35l32" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs35l32_of_match);
 
@@ -565,7 +565,6 @@ static const struct i2c_device_id cs35l32_id[] = {
 	{ .name = "cs35l32" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, cs35l32_id);
 
 static struct i2c_driver cs35l32_i2c_driver = {
diff --git a/sound/soc/codecs/cs35l33.c b/sound/soc/codecs/cs35l33.c
index f3d0843fb5fd..4524ae867cbb 100644
--- a/sound/soc/codecs/cs35l33.c
+++ b/sound/soc/codecs/cs35l33.c
@@ -1272,8 +1272,8 @@ static void cs35l33_i2c_remove(struct i2c_client *client)
 }
 
 static const struct of_device_id cs35l33_of_match[] = {
-	{ .compatible = "cirrus,cs35l33", },
-	{},
+	{ .compatible = "cirrus,cs35l33" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs35l33_of_match);
 
@@ -1281,7 +1281,6 @@ static const struct i2c_device_id cs35l33_id[] = {
 	{ .name = "cs35l33" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, cs35l33_id);
 
 static struct i2c_driver cs35l33_i2c_driver = {
diff --git a/sound/soc/codecs/cs35l34.c b/sound/soc/codecs/cs35l34.c
index 3ba52b23f772..301bcf9b02ac 100644
--- a/sound/soc/codecs/cs35l34.c
+++ b/sound/soc/codecs/cs35l34.c
@@ -1179,8 +1179,8 @@ static const struct dev_pm_ops cs35l34_pm_ops = {
 };
 
 static const struct of_device_id cs35l34_of_match[] = {
-	{.compatible = "cirrus,cs35l34"},
-	{},
+	{ .compatible = "cirrus,cs35l34" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs35l34_of_match);
 
diff --git a/sound/soc/codecs/cs35l35.c b/sound/soc/codecs/cs35l35.c
index 33b6bca40723..81ff6b1be5cf 100644
--- a/sound/soc/codecs/cs35l35.c
+++ b/sound/soc/codecs/cs35l35.c
@@ -1639,8 +1639,8 @@ static void cs35l35_i2c_remove(struct i2c_client *i2c_client)
 }
 
 static const struct of_device_id cs35l35_of_match[] = {
-	{.compatible = "cirrus,cs35l35"},
-	{},
+	{ .compatible = "cirrus,cs35l35" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs35l35_of_match);
 
@@ -1648,7 +1648,6 @@ static const struct i2c_device_id cs35l35_id[] = {
 	{ .name = "cs35l35" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, cs35l35_id);
 
 static struct i2c_driver cs35l35_i2c_driver = {
diff --git a/sound/soc/codecs/cs35l36.c b/sound/soc/codecs/cs35l36.c
index 207fdb60a4ce..bcf1441b5853 100644
--- a/sound/soc/codecs/cs35l36.c
+++ b/sound/soc/codecs/cs35l36.c
@@ -1970,8 +1970,8 @@ static void cs35l36_i2c_remove(struct i2c_client *client)
 	regulator_bulk_disable(cs35l36->num_supplies, cs35l36->supplies);
 }
 static const struct of_device_id cs35l36_of_match[] = {
-	{.compatible = "cirrus,cs35l36"},
-	{},
+	{ .compatible = "cirrus,cs35l36" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs35l36_of_match);
 
@@ -1979,7 +1979,6 @@ static const struct i2c_device_id cs35l36_id[] = {
 	{ .name = "cs35l36" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, cs35l36_id);
 
 static struct i2c_driver cs35l36_i2c_driver = {
diff --git a/sound/soc/codecs/cs35l41-i2c.c b/sound/soc/codecs/cs35l41-i2c.c
index 1402128aeb0e..9afbf84c9749 100644
--- a/sound/soc/codecs/cs35l41-i2c.c
+++ b/sound/soc/codecs/cs35l41-i2c.c
@@ -26,7 +26,6 @@ static const struct i2c_device_id cs35l41_id_i2c[] = {
 	{ .name = "cs35l53" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, cs35l41_id_i2c);
 
 static int cs35l41_i2c_probe(struct i2c_client *client)
@@ -64,7 +63,7 @@ static void cs35l41_i2c_remove(struct i2c_client *client)
 static const struct of_device_id cs35l41_of_match[] = {
 	{ .compatible = "cirrus,cs35l40" },
 	{ .compatible = "cirrus,cs35l41" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs35l41_of_match);
 #endif
@@ -72,7 +71,7 @@ MODULE_DEVICE_TABLE(of, cs35l41_of_match);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id cs35l41_acpi_match[] = {
 	{ .id = "CSC3541" }, /* Cirrus Logic PnP ID + part ID */
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, cs35l41_acpi_match);
 #endif
diff --git a/sound/soc/codecs/cs35l41-spi.c b/sound/soc/codecs/cs35l41-spi.c
index d1b82fea7f5d..00de728befa0 100644
--- a/sound/soc/codecs/cs35l41-spi.c
+++ b/sound/soc/codecs/cs35l41-spi.c
@@ -22,9 +22,8 @@ static const struct spi_device_id cs35l41_id_spi[] = {
 	{ .name = "cs35l41" },
 	{ .name = "cs35l51" },
 	{ .name = "cs35l53" },
-	{}
+	{ }
 };
-
 MODULE_DEVICE_TABLE(spi, cs35l41_id_spi);
 
 static int cs35l41_spi_probe(struct spi_device *spi)
@@ -66,7 +65,7 @@ static void cs35l41_spi_remove(struct spi_device *spi)
 static const struct of_device_id cs35l41_of_match[] = {
 	{ .compatible = "cirrus,cs35l40" },
 	{ .compatible = "cirrus,cs35l41" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs35l41_of_match);
 #endif
@@ -75,7 +74,7 @@ MODULE_DEVICE_TABLE(of, cs35l41_of_match);
 static const struct acpi_device_id cs35l41_acpi_match[] = {
 	{ .id = "CSC3541" }, /* Cirrus Logic PnP ID + part ID */
 	{ .id = "CLSA3541" }, /* Cirrus Logic PnP ID + part ID */
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, cs35l41_acpi_match);
 #endif
diff --git a/sound/soc/codecs/cs35l45-i2c.c b/sound/soc/codecs/cs35l45-i2c.c
index 24d9697f7788..2a2bc8fc2a64 100644
--- a/sound/soc/codecs/cs35l45-i2c.c
+++ b/sound/soc/codecs/cs35l45-i2c.c
@@ -48,7 +48,7 @@ static void cs35l45_i2c_remove(struct i2c_client *client)
 
 static const struct of_device_id cs35l45_of_match[] = {
 	{ .compatible = "cirrus,cs35l45" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs35l45_of_match);
 
diff --git a/sound/soc/codecs/cs35l45-spi.c b/sound/soc/codecs/cs35l45-spi.c
index 3bbb890e2bb3..b54d6fe4cac3 100644
--- a/sound/soc/codecs/cs35l45-spi.c
+++ b/sound/soc/codecs/cs35l45-spi.c
@@ -50,13 +50,13 @@ static void cs35l45_spi_remove(struct spi_device *spi)
 
 static const struct of_device_id cs35l45_of_match[] = {
 	{ .compatible = "cirrus,cs35l45" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs35l45_of_match);
 
 static const struct spi_device_id cs35l45_id_spi[] = {
 	{ .name = "cs35l45" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, cs35l45_id_spi);
 
diff --git a/sound/soc/codecs/cs35l56-i2c.c b/sound/soc/codecs/cs35l56-i2c.c
index 73e864a96a79..09e97d0d7aab 100644
--- a/sound/soc/codecs/cs35l56-i2c.c
+++ b/sound/soc/codecs/cs35l56-i2c.c
@@ -72,7 +72,7 @@ MODULE_DEVICE_TABLE(i2c, cs35l56_id_i2c);
 static const struct acpi_device_id cs35l56_asoc_acpi_match[] = {
 	{ .id = "CSC355C", .driver_data = 0x3556 },
 	{ .id = "CSC356C", .driver_data = 0x3563 },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, cs35l56_asoc_acpi_match);
 #endif
diff --git a/sound/soc/codecs/cs35l56-spi.c b/sound/soc/codecs/cs35l56-spi.c
index 1a6a3b2d0207..6667618ae3f6 100644
--- a/sound/soc/codecs/cs35l56-spi.c
+++ b/sound/soc/codecs/cs35l56-spi.c
@@ -52,14 +52,14 @@ static void cs35l56_spi_remove(struct spi_device *spi)
 
 static const struct spi_device_id cs35l56_id_spi[] = {
 	{ .name = "cs35l56" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, cs35l56_id_spi);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id cs35l56_asoc_acpi_match[] = {
 	{ .id = "CSC355C" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, cs35l56_asoc_acpi_match);
 #endif
diff --git a/sound/soc/codecs/cs4234.c b/sound/soc/codecs/cs4234.c
index 64a19ae220ab..66788dff2645 100644
--- a/sound/soc/codecs/cs4234.c
+++ b/sound/soc/codecs/cs4234.c
@@ -904,7 +904,7 @@ static const struct dev_pm_ops cs4234_pm = {
 };
 
 static const struct of_device_id cs4234_of_match[] = {
-	{ .compatible = "cirrus,cs4234", },
+	{ .compatible = "cirrus,cs4234" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cs4234_of_match);
diff --git a/sound/soc/codecs/cs4265.c b/sound/soc/codecs/cs4265.c
index 50a31770f893..9ade38a54d9b 100644
--- a/sound/soc/codecs/cs4265.c
+++ b/sound/soc/codecs/cs4265.c
@@ -643,7 +643,7 @@ static void cs4265_i2c_remove(struct i2c_client *i2c)
 }
 
 static const struct of_device_id cs4265_of_match[] = {
-	{ .compatible = "cirrus,cs4265", },
+	{ .compatible = "cirrus,cs4265" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cs4265_of_match);
diff --git a/sound/soc/codecs/cs4270.c b/sound/soc/codecs/cs4270.c
index d1fe69670a7e..03a11fa2e551 100644
--- a/sound/soc/codecs/cs4270.c
+++ b/sound/soc/codecs/cs4270.c
@@ -628,7 +628,7 @@ static const struct snd_soc_component_driver soc_component_device_cs4270 = {
  * cs4270_of_match - the device tree bindings
  */
 static const struct of_device_id cs4270_of_match[] = {
-	{ .compatible = "cirrus,cs4270", },
+	{ .compatible = "cirrus,cs4270" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cs4270_of_match);
diff --git a/sound/soc/codecs/cs4271.c b/sound/soc/codecs/cs4271.c
index 06f1dd251aa1..339c1b752282 100644
--- a/sound/soc/codecs/cs4271.c
+++ b/sound/soc/codecs/cs4271.c
@@ -566,7 +566,7 @@ static int cs4271_soc_resume(struct snd_soc_component *component)
 
 #ifdef CONFIG_OF
 const struct of_device_id cs4271_dt_ids[] = {
-	{ .compatible = "cirrus,cs4271", },
+	{ .compatible = "cirrus,cs4271" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cs4271_dt_ids);
diff --git a/sound/soc/codecs/cs42l42-i2c.c b/sound/soc/codecs/cs42l42-i2c.c
index 23900fe2135d..6fd1ae9b9553 100644
--- a/sound/soc/codecs/cs42l42-i2c.c
+++ b/sound/soc/codecs/cs42l42-i2c.c
@@ -66,14 +66,14 @@ static const struct dev_pm_ops cs42l42_i2c_pm_ops = {
 };
 
 static const struct of_device_id cs42l42_of_match[] = {
-	{ .compatible = "cirrus,cs42l42", },
-	{}
+	{ .compatible = "cirrus,cs42l42" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs42l42_of_match);
 
 static const struct acpi_device_id cs42l42_acpi_match[] = {
 	{ .id = "10134242" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, cs42l42_acpi_match);
 
@@ -81,7 +81,6 @@ static const struct i2c_device_id cs42l42_id[] = {
 	{ .name = "cs42l42" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, cs42l42_id);
 
 static struct i2c_driver cs42l42_i2c_driver = {
diff --git a/sound/soc/codecs/cs42l51-i2c.c b/sound/soc/codecs/cs42l51-i2c.c
index a20a1030c498..bfddf4be4a75 100644
--- a/sound/soc/codecs/cs42l51-i2c.c
+++ b/sound/soc/codecs/cs42l51-i2c.c
@@ -20,7 +20,7 @@ static const struct i2c_device_id cs42l51_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, cs42l51_i2c_id);
 
 static const struct of_device_id cs42l51_of_match[] = {
-	{ .compatible = "cirrus,cs42l51", },
+	{ .compatible = "cirrus,cs42l51" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cs42l51_of_match);
diff --git a/sound/soc/codecs/cs42l52.c b/sound/soc/codecs/cs42l52.c
index 1a9e512f4da7..4cda0b44666b 100644
--- a/sound/soc/codecs/cs42l52.c
+++ b/sound/soc/codecs/cs42l52.c
@@ -1237,8 +1237,8 @@ static int cs42l52_i2c_probe(struct i2c_client *i2c_client)
 }
 
 static const struct of_device_id cs42l52_of_match[] = {
-	{ .compatible = "cirrus,cs42l52", },
-	{},
+	{ .compatible = "cirrus,cs42l52" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs42l52_of_match);
 
diff --git a/sound/soc/codecs/cs42l56.c b/sound/soc/codecs/cs42l56.c
index b4a85e7fdd70..7c7fe39a6a10 100644
--- a/sound/soc/codecs/cs42l56.c
+++ b/sound/soc/codecs/cs42l56.c
@@ -1358,7 +1358,7 @@ static void cs42l56_i2c_remove(struct i2c_client *client)
 }
 
 static const struct of_device_id cs42l56_of_match[] = {
-	{ .compatible = "cirrus,cs42l56", },
+	{ .compatible = "cirrus,cs42l56" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cs42l56_of_match);
diff --git a/sound/soc/codecs/cs42l73.c b/sound/soc/codecs/cs42l73.c
index a54d55a221af..c3c104dba7c4 100644
--- a/sound/soc/codecs/cs42l73.c
+++ b/sound/soc/codecs/cs42l73.c
@@ -1370,8 +1370,8 @@ static int cs42l73_i2c_probe(struct i2c_client *i2c_client)
 }
 
 static const struct of_device_id cs42l73_of_match[] = {
-	{ .compatible = "cirrus,cs42l73", },
-	{},
+	{ .compatible = "cirrus,cs42l73" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs42l73_of_match);
 
@@ -1379,7 +1379,6 @@ static const struct i2c_device_id cs42l73_id[] = {
 	{ .name = "cs42l73" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, cs42l73_id);
 
 static struct i2c_driver cs42l73_i2c_driver = {
diff --git a/sound/soc/codecs/cs42l83-i2c.c b/sound/soc/codecs/cs42l83-i2c.c
index e632e97a0fa2..a6dbd1c01f9b 100644
--- a/sound/soc/codecs/cs42l83-i2c.c
+++ b/sound/soc/codecs/cs42l83-i2c.c
@@ -217,8 +217,8 @@ static const struct dev_pm_ops cs42l83_i2c_pm_ops = {
 };
 
 static const struct of_device_id cs42l83_of_match[] = {
-	{ .compatible = "cirrus,cs42l83", },
-	{}
+	{ .compatible = "cirrus,cs42l83" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs42l83_of_match);
 
diff --git a/sound/soc/codecs/cs42l84.c b/sound/soc/codecs/cs42l84.c
index 45f6390dbd05..4b52c4254b0b 100644
--- a/sound/soc/codecs/cs42l84.c
+++ b/sound/soc/codecs/cs42l84.c
@@ -1095,8 +1095,8 @@ static void cs42l84_i2c_remove(struct i2c_client *i2c_client)
 }
 
 static const struct of_device_id cs42l84_of_match[] = {
-	{ .compatible = "cirrus,cs42l84", },
-	{}
+	{ .compatible = "cirrus,cs42l84" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs42l84_of_match);
 
diff --git a/sound/soc/codecs/cs42xx8-i2c.c b/sound/soc/codecs/cs42xx8-i2c.c
index 4427d3214dee..34dae2d18f01 100644
--- a/sound/soc/codecs/cs42xx8-i2c.c
+++ b/sound/soc/codecs/cs42xx8-i2c.c
@@ -41,8 +41,8 @@ static void cs42xx8_i2c_remove(struct i2c_client *i2c)
 }
 
 static const struct of_device_id cs42xx8_of_match[] = {
-	{ .compatible = "cirrus,cs42448", .data = &cs42448_data, },
-	{ .compatible = "cirrus,cs42888", .data = &cs42888_data, },
+	{ .compatible = "cirrus,cs42448", .data = &cs42448_data },
+	{ .compatible = "cirrus,cs42888", .data = &cs42888_data },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, cs42xx8_of_match);
diff --git a/sound/soc/codecs/cs42xx8-spi.c b/sound/soc/codecs/cs42xx8-spi.c
index 2e4b8e6c4081..addc873f390b 100644
--- a/sound/soc/codecs/cs42xx8-spi.c
+++ b/sound/soc/codecs/cs42xx8-spi.c
@@ -72,8 +72,8 @@ static void cs42xx8_spi_remove(struct spi_device *spi)
 }
 
 static const struct of_device_id cs42xx8_of_match[] = {
-	{ .compatible = "cirrus,cs42448", .data = &cs42448_data, },
-	{ .compatible = "cirrus,cs42888", .data = &cs42888_data, },
+	{ .compatible = "cirrus,cs42448", .data = &cs42448_data },
+	{ .compatible = "cirrus,cs42888", .data = &cs42888_data },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, cs42xx8_of_match);
diff --git a/sound/soc/codecs/cs43130.c b/sound/soc/codecs/cs43130.c
index 7c1c08b3249f..ef19511cd0df 100644
--- a/sound/soc/codecs/cs43130.c
+++ b/sound/soc/codecs/cs43130.c
@@ -2809,20 +2809,19 @@ static const struct dev_pm_ops cs43130_runtime_pm = {
 
 #if IS_ENABLED(CONFIG_OF)
 static const struct of_device_id cs43130_of_match[] = {
-	{.compatible = "cirrus,cs43130",},
-	{.compatible = "cirrus,cs4399",},
-	{.compatible = "cirrus,cs43131",},
-	{.compatible = "cirrus,cs43198",},
-	{},
+	{ .compatible = "cirrus,cs43130" },
+	{ .compatible = "cirrus,cs4399" },
+	{ .compatible = "cirrus,cs43131" },
+	{ .compatible = "cirrus,cs43198" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, cs43130_of_match);
 #endif
 
 #if IS_ENABLED(CONFIG_ACPI)
 static const struct acpi_device_id cs43130_acpi_match[] = {
 	{ .id = "CSC4399" },
-	{}
+	{ }
 };
 
 MODULE_DEVICE_TABLE(acpi, cs43130_acpi_match);
diff --git a/sound/soc/codecs/cs4341.c b/sound/soc/codecs/cs4341.c
index cc84176319c9..ffa5e3a95f0b 100644
--- a/sound/soc/codecs/cs4341.c
+++ b/sound/soc/codecs/cs4341.c
@@ -223,7 +223,7 @@ static const struct snd_soc_component_driver soc_component_cs4341 = {
 };
 
 static const struct of_device_id cs4341_dt_ids[] = {
-	{ .compatible = "cirrus,cs4341a", },
+	{ .compatible = "cirrus,cs4341a" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cs4341_dt_ids);
diff --git a/sound/soc/codecs/cs4349.c b/sound/soc/codecs/cs4349.c
index b56fb4a57c12..39f987cbaf17 100644
--- a/sound/soc/codecs/cs4349.c
+++ b/sound/soc/codecs/cs4349.c
@@ -368,10 +368,9 @@ static const struct dev_pm_ops cs4349_runtime_pm = {
 };
 
 static const struct of_device_id cs4349_of_match[] = {
-	{ .compatible = "cirrus,cs4349", },
-	{},
+	{ .compatible = "cirrus,cs4349" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, cs4349_of_match);
 
 static const struct i2c_device_id cs4349_i2c_id[] = {
diff --git a/sound/soc/codecs/cs48l32.c b/sound/soc/codecs/cs48l32.c
index 01af13f74db8..63cb1a1ccf7e 100644
--- a/sound/soc/codecs/cs48l32.c
+++ b/sound/soc/codecs/cs48l32.c
@@ -4064,13 +4064,13 @@ static void cs48l32_spi_remove(struct spi_device *spi)
 }
 
 static const struct of_device_id cs48l32_of_match[] = {
-	{ .compatible = "cirrus,cs48l32", },
-	{},
+	{ .compatible = "cirrus,cs48l32" },
+	{ }
 };
 
 static const struct spi_device_id cs48l32_spi_ids[] = {
 	{ .name = "cs48l32" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, cs48l32_spi_ids);
 
diff --git a/sound/soc/codecs/cs530x-i2c.c b/sound/soc/codecs/cs530x-i2c.c
index ee5786704909..b32525f31360 100644
--- a/sound/soc/codecs/cs530x-i2c.c
+++ b/sound/soc/codecs/cs530x-i2c.c
@@ -35,7 +35,7 @@ static const struct of_device_id cs530x_of_match[] = {
 		.compatible = "cirrus,cs5308",
 		.data = (void *)CS5308,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs530x_of_match);
 
diff --git a/sound/soc/codecs/cs530x-spi.c b/sound/soc/codecs/cs530x-spi.c
index 6d30c0b735a9..2520adffeae7 100644
--- a/sound/soc/codecs/cs530x-spi.c
+++ b/sound/soc/codecs/cs530x-spi.c
@@ -34,7 +34,7 @@ static const struct of_device_id cs530x_of_match[] = {
 		.compatible = "cirrus,cs5304",
 		.data = (void *)CS5308,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cs530x_of_match);
 
diff --git a/sound/soc/codecs/cs53l30.c b/sound/soc/codecs/cs53l30.c
index 895282c575fd..a62d9e93fd65 100644
--- a/sound/soc/codecs/cs53l30.c
+++ b/sound/soc/codecs/cs53l30.c
@@ -1084,10 +1084,9 @@ static const struct dev_pm_ops cs53l30_runtime_pm = {
 };
 
 static const struct of_device_id cs53l30_of_match[] = {
-	{ .compatible = "cirrus,cs53l30", },
-	{},
+	{ .compatible = "cirrus,cs53l30" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, cs53l30_of_match);
 
 static const struct i2c_device_id cs53l30_id[] = {
diff --git a/sound/soc/codecs/cx2072x.c b/sound/soc/codecs/cx2072x.c
index 51ea819da286..f826f100e107 100644
--- a/sound/soc/codecs/cx2072x.c
+++ b/sound/soc/codecs/cx2072x.c
@@ -1693,7 +1693,7 @@ MODULE_DEVICE_TABLE(i2c, cx2072x_i2c_id);
 #ifdef CONFIG_ACPI
 static struct acpi_device_id cx2072x_acpi_match[] = {
 	{ .id = "14F10720" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, cx2072x_acpi_match);
 #endif
diff --git a/sound/soc/codecs/da7213.c b/sound/soc/codecs/da7213.c
index 08cd53e14572..6911c0b3ded8 100644
--- a/sound/soc/codecs/da7213.c
+++ b/sound/soc/codecs/da7213.c
@@ -1859,7 +1859,7 @@ MODULE_DEVICE_TABLE(of, da7213_of_match);
 static const struct acpi_device_id da7213_acpi_match[] = {
 	{ .id = "DLGS7212", .driver_data = DA7212_FIN_MIN_RATE },
 	{ .id = "DLGS7213", .driver_data = DA7213_FIN_MIN_RATE },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, da7213_acpi_match);
 #endif
diff --git a/sound/soc/codecs/da7219.c b/sound/soc/codecs/da7219.c
index e79bafd4ee24..57a1c9b4e455 100644
--- a/sound/soc/codecs/da7219.c
+++ b/sound/soc/codecs/da7219.c
@@ -1701,7 +1701,7 @@ static struct snd_soc_dai_driver da7219_dai = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id da7219_of_match[] = {
-	{ .compatible = "dlg,da7219", },
+	{ .compatible = "dlg,da7219" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, da7219_of_match);
@@ -1709,7 +1709,7 @@ MODULE_DEVICE_TABLE(of, da7219_of_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id da7219_acpi_match[] = {
-	{ .id = "DLGS7219", },
+	{ .id = "DLGS7219" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, da7219_acpi_match);
diff --git a/sound/soc/codecs/da9055.c b/sound/soc/codecs/da9055.c
index ff9c50b66b23..3ab6b6de7bca 100644
--- a/sound/soc/codecs/da9055.c
+++ b/sound/soc/codecs/da9055.c
@@ -1527,7 +1527,7 @@ MODULE_DEVICE_TABLE(i2c, da9055_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id da9055_of_match[] = {
-	{ .compatible = "dlg,da9055-codec", },
+	{ .compatible = "dlg,da9055-codec" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, da9055_of_match);
diff --git a/sound/soc/codecs/dmic.c b/sound/soc/codecs/dmic.c
index 449e48b52ba3..23de9de95ef8 100644
--- a/sound/soc/codecs/dmic.c
+++ b/sound/soc/codecs/dmic.c
@@ -195,8 +195,8 @@ static int dmic_dev_probe(struct platform_device *pdev)
 MODULE_ALIAS("platform:dmic-codec");
 
 static const struct of_device_id dmic_dev_match[] = {
-	{.compatible = "dmic-codec"},
-	{}
+	{ .compatible = "dmic-codec" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, dmic_dev_match);
 
diff --git a/sound/soc/codecs/es8311.c b/sound/soc/codecs/es8311.c
index 0d7cf5fce59c..ed7009bca576 100644
--- a/sound/soc/codecs/es8311.c
+++ b/sound/soc/codecs/es8311.c
@@ -979,7 +979,7 @@ static const struct of_device_id es8311_of_match[] = {
 	{
 		.compatible = "everest,es8311",
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, es8311_of_match);
 
diff --git a/sound/soc/codecs/es8316.c b/sound/soc/codecs/es8316.c
index 8c70b53f8c0c..4e56cf714f14 100644
--- a/sound/soc/codecs/es8316.c
+++ b/sound/soc/codecs/es8316.c
@@ -914,8 +914,8 @@ MODULE_DEVICE_TABLE(i2c, es8316_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id es8316_of_match[] = {
-	{ .compatible = "everest,es8316", },
-	{},
+	{ .compatible = "everest,es8316" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, es8316_of_match);
 #endif
@@ -924,7 +924,7 @@ MODULE_DEVICE_TABLE(of, es8316_of_match);
 static const struct acpi_device_id es8316_acpi_match[] = {
 	{ .id = "ESSX8316" },
 	{ .id = "ESSX8336" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, es8316_acpi_match);
 #endif
diff --git a/sound/soc/codecs/es8326.c b/sound/soc/codecs/es8326.c
index 78b201bba4a0..3ba22c582d92 100644
--- a/sound/soc/codecs/es8326.c
+++ b/sound/soc/codecs/es8326.c
@@ -1514,8 +1514,8 @@ MODULE_DEVICE_TABLE(i2c, es8326_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id es8326_of_match[] = {
-	{ .compatible = "everest,es8326", },
-	{}
+	{ .compatible = "everest,es8326" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, es8326_of_match);
 #endif
@@ -1523,7 +1523,7 @@ MODULE_DEVICE_TABLE(of, es8326_of_match);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id es8326_acpi_match[] = {
 	{ .id = "ESSX8326" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, es8326_acpi_match);
 #endif
diff --git a/sound/soc/codecs/es8375.c b/sound/soc/codecs/es8375.c
index fb748b261f5d..68c388a9672e 100644
--- a/sound/soc/codecs/es8375.c
+++ b/sound/soc/codecs/es8375.c
@@ -778,16 +778,15 @@ MODULE_DEVICE_TABLE(i2c, es8375_id);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id es8375_acpi_match[] = {
 	{ .id = "ESSX8375" },
-	{},
+	{ }
 };
-
 MODULE_DEVICE_TABLE(acpi, es8375_acpi_match);
 #endif
 
 #ifdef CONFIG_OF
 static const struct of_device_id es8375_of_match[] = {
-	{.compatible = "everest,es8375",},
-	{}
+	{ .compatible = "everest,es8375" },
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, es8375_of_match);
diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 40de047d1872..7f11ae3b39b9 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1193,7 +1193,7 @@ static int es8389_i2c_probe(struct i2c_client *i2c_client)
 
 #ifdef CONFIG_OF
 static const struct of_device_id es8389_if_dt_ids[] = {
-	{ .compatible = "everest,es8389", },
+	{ .compatible = "everest,es8389" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, es8389_if_dt_ids);
diff --git a/sound/soc/codecs/fs210x.c b/sound/soc/codecs/fs210x.c
index 534b5e36bc1e..16de1a5a786b 100644
--- a/sound/soc/codecs/fs210x.c
+++ b/sound/soc/codecs/fs210x.c
@@ -1539,8 +1539,8 @@ static const struct i2c_device_id fs210x_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, fs210x_i2c_id);
 
 static const struct of_device_id fs210x_of_match[] = {
-	{ .compatible = "foursemi,fs2105s", },
-	{},
+	{ .compatible = "foursemi,fs2105s" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fs210x_of_match);
 
diff --git a/sound/soc/codecs/gtm601.c b/sound/soc/codecs/gtm601.c
index 19272fccf1e8..ea1a9815f709 100644
--- a/sound/soc/codecs/gtm601.c
+++ b/sound/soc/codecs/gtm601.c
@@ -89,7 +89,7 @@ static int gtm601_platform_probe(struct platform_device *pdev)
 static const struct of_device_id gtm601_codec_of_match[] = {
 	{ .compatible = "option,gtm601", .data = (void *)&gtm601_dai },
 	{ .compatible = "broadmobi,bm818", .data = (void *)&bm818_dai },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, gtm601_codec_of_match);
 
diff --git a/sound/soc/codecs/hdac_hdmi.c b/sound/soc/codecs/hdac_hdmi.c
index f7922ffaad97..8197ba35813d 100644
--- a/sound/soc/codecs/hdac_hdmi.c
+++ b/sound/soc/codecs/hdac_hdmi.c
@@ -2019,9 +2019,8 @@ static const struct hda_device_id hdmi_list[] = {
 						   &intel_glk_drv_data),
 	HDA_CODEC_EXT_ENTRY(0x8086280d, 0x100000, "Geminilake HDMI",
 						   &intel_glk_drv_data),
-	{}
+	{ }
 };
-
 MODULE_DEVICE_TABLE(hdaudio, hdmi_list);
 
 static struct hdac_driver hdmi_driver = {
diff --git a/sound/soc/codecs/ics43432.c b/sound/soc/codecs/ics43432.c
index 58a382254718..8b3aaaa982f3 100644
--- a/sound/soc/codecs/ics43432.c
+++ b/sound/soc/codecs/ics43432.c
@@ -52,8 +52,8 @@ static int ics43432_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id ics43432_ids[] = {
-	{ .compatible = "invensense,ics43432", },
-	{ .compatible = "cui,cmm-4030d-261", },
+	{ .compatible = "invensense,ics43432" },
+	{ .compatible = "cui,cmm-4030d-261" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ics43432_ids);
diff --git a/sound/soc/codecs/idt821034.c b/sound/soc/codecs/idt821034.c
index 3a76abffcc1d..ab397f532b15 100644
--- a/sound/soc/codecs/idt821034.c
+++ b/sound/soc/codecs/idt821034.c
@@ -1125,7 +1125,7 @@ static int idt821034_spi_probe(struct spi_device *spi)
 }
 
 static const struct of_device_id idt821034_of_match[] = {
-	{ .compatible = "renesas,idt821034", },
+	{ .compatible = "renesas,idt821034" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, idt821034_of_match);
diff --git a/sound/soc/codecs/inno_rk3036.c b/sound/soc/codecs/inno_rk3036.c
index c237b899175a..a1985e995b37 100644
--- a/sound/soc/codecs/inno_rk3036.c
+++ b/sound/soc/codecs/inno_rk3036.c
@@ -445,8 +445,8 @@ static int rk3036_codec_platform_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id rk3036_codec_of_match[] = {
-	{ .compatible = "rockchip,rk3036-codec", },
-	{}
+	{ .compatible = "rockchip,rk3036-codec" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rk3036_codec_of_match);
 
diff --git a/sound/soc/codecs/jz4725b.c b/sound/soc/codecs/jz4725b.c
index 33a120298f94..bd154981fbaf 100644
--- a/sound/soc/codecs/jz4725b.c
+++ b/sound/soc/codecs/jz4725b.c
@@ -638,7 +638,7 @@ static int jz4725b_codec_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id jz4725b_codec_of_matches[] = {
-	{ .compatible = "ingenic,jz4725b-codec", },
+	{ .compatible = "ingenic,jz4725b-codec" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, jz4725b_codec_of_matches);
diff --git a/sound/soc/codecs/jz4740.c b/sound/soc/codecs/jz4740.c
index 90d63408652f..c45ddb9bef54 100644
--- a/sound/soc/codecs/jz4740.c
+++ b/sound/soc/codecs/jz4740.c
@@ -335,7 +335,7 @@ static int jz4740_codec_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id jz4740_codec_of_matches[] = {
-	{ .compatible = "ingenic,jz4740-codec", },
+	{ .compatible = "ingenic,jz4740-codec" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, jz4740_codec_of_matches);
diff --git a/sound/soc/codecs/jz4760.c b/sound/soc/codecs/jz4760.c
index 3c34ff635d3c..85b763aab9c5 100644
--- a/sound/soc/codecs/jz4760.c
+++ b/sound/soc/codecs/jz4760.c
@@ -840,7 +840,7 @@ static int jz4760_codec_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id jz4760_codec_of_matches[] = {
-	{ .compatible = "ingenic,jz4760-codec", },
+	{ .compatible = "ingenic,jz4760-codec" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, jz4760_codec_of_matches);
diff --git a/sound/soc/codecs/jz4770.c b/sound/soc/codecs/jz4770.c
index 19a8a8d4106b..25523e0a4107 100644
--- a/sound/soc/codecs/jz4770.c
+++ b/sound/soc/codecs/jz4770.c
@@ -887,7 +887,7 @@ static int jz4770_codec_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id jz4770_codec_of_matches[] = {
-	{ .compatible = "ingenic,jz4770-codec", },
+	{ .compatible = "ingenic,jz4770-codec" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, jz4770_codec_of_matches);
diff --git a/sound/soc/codecs/lochnagar-sc.c b/sound/soc/codecs/lochnagar-sc.c
index 3ba9a2c0ac11..8d5646e88ba1 100644
--- a/sound/soc/codecs/lochnagar-sc.c
+++ b/sound/soc/codecs/lochnagar-sc.c
@@ -254,7 +254,7 @@ static int lochnagar_sc_probe(struct platform_device *pdev)
 
 static const struct of_device_id lochnagar_of_match[] = {
 	{ .compatible = "cirrus,lochnagar2-soundcard" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lochnagar_of_match);
 
diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
index ded0cb1c2dfb..b6a42c15925a 100644
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -4000,7 +4000,6 @@ static const struct of_device_id rx_macro_dt_match[] = {
 	{
 		.compatible = "qcom,sc7280-lpass-rx-macro",
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
-
 	}, {
 		.compatible = "qcom,sm6115-lpass-rx-macro",
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-va-macro.c
index ee279a21afe1..7cf60cc7d633 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -2250,7 +2250,7 @@ static const struct of_device_id va_macro_dt_match[] = {
 	{ .compatible = "qcom,hawi-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, va_macro_dt_match);
 
diff --git a/sound/soc/codecs/lpass-wsa-macro.c b/sound/soc/codecs/lpass-wsa-macro.c
index 3a4decb478b8..de6cd6efa187 100644
--- a/sound/soc/codecs/lpass-wsa-macro.c
+++ b/sound/soc/codecs/lpass-wsa-macro.c
@@ -2941,7 +2941,7 @@ static const struct of_device_id wsa_macro_dt_match[] = {
 		.compatible = "qcom,sc8280xp-lpass-wsa-macro",
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, wsa_macro_dt_match);
 
diff --git a/sound/soc/codecs/ma5311.c b/sound/soc/codecs/ma5311.c
index f3f89770ad67..9e13813da5e1 100644
--- a/sound/soc/codecs/ma5311.c
+++ b/sound/soc/codecs/ma5311.c
@@ -2272,7 +2272,6 @@ static const struct i2c_device_id ma5311_i2c_id[] = {
 	{ .name = "ma5311" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, ma5311_i2c_id);
 
 static const struct of_device_id ma5311_of_match[] = {
diff --git a/sound/soc/codecs/max9759.c b/sound/soc/codecs/max9759.c
index 1934bfe03b3a..b1fac489fdfc 100644
--- a/sound/soc/codecs/max9759.c
+++ b/sound/soc/codecs/max9759.c
@@ -177,7 +177,7 @@ static int max9759_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id max9759_ids[] = {
-	{ .compatible = "maxim,max9759", },
+	{ .compatible = "maxim,max9759" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max9759_ids);
diff --git a/sound/soc/codecs/max98088.c b/sound/soc/codecs/max98088.c
index fa6f1055822c..7af4a6bac3a5 100644
--- a/sound/soc/codecs/max98088.c
+++ b/sound/soc/codecs/max98088.c
@@ -1734,9 +1734,9 @@ static const struct snd_soc_component_driver soc_component_dev_max98088 = {
 };
 
 static const struct i2c_device_id max98088_i2c_id[] = {
-       { .name = "max98088", .driver_data = MAX98088 },
-       { .name = "max98089", .driver_data = MAX98089 },
-       { }
+	{ .name = "max98088", .driver_data = MAX98088 },
+	{ .name = "max98089", .driver_data = MAX98089 },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max98088_i2c_id);
 
diff --git a/sound/soc/codecs/max98090.c b/sound/soc/codecs/max98090.c
index bf2153cb2946..57d8c283ff26 100644
--- a/sound/soc/codecs/max98090.c
+++ b/sound/soc/codecs/max98090.c
@@ -2722,8 +2722,8 @@ static const struct dev_pm_ops max98090_pm = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id max98090_of_match[] = {
-	{ .compatible = "maxim,max98090", },
-	{ .compatible = "maxim,max98091", },
+	{ .compatible = "maxim,max98090" },
+	{ .compatible = "maxim,max98091" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98090_of_match);
diff --git a/sound/soc/codecs/max98095.c b/sound/soc/codecs/max98095.c
index 0d0e0d434ecf..2ea7697e8527 100644
--- a/sound/soc/codecs/max98095.c
+++ b/sound/soc/codecs/max98095.c
@@ -2164,7 +2164,7 @@ static int max98095_i2c_probe(struct i2c_client *i2c)
 
 #ifdef CONFIG_OF
 static const struct of_device_id max98095_of_match[] = {
-	{ .compatible = "maxim,max98095", },
+	{ .compatible = "maxim,max98095" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98095_of_match);
diff --git a/sound/soc/codecs/max98357a.c b/sound/soc/codecs/max98357a.c
index 392cd186c2d3..f073586e47fb 100644
--- a/sound/soc/codecs/max98357a.c
+++ b/sound/soc/codecs/max98357a.c
@@ -153,7 +153,7 @@ static int max98357a_platform_probe(struct platform_device *pdev)
 static const struct of_device_id max98357a_device_id[] = {
 	{ .compatible = "maxim,max98357a" },
 	{ .compatible = "maxim,max98360a" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, max98357a_device_id);
 #endif
@@ -162,7 +162,7 @@ MODULE_DEVICE_TABLE(of, max98357a_device_id);
 static const struct acpi_device_id max98357a_acpi_match[] = {
 	{ .id = "MX98357A" },
 	{ .id = "MX98360A" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, max98357a_acpi_match);
 #endif
diff --git a/sound/soc/codecs/max98371.c b/sound/soc/codecs/max98371.c
index 2711e833fa33..9645a6023357 100644
--- a/sound/soc/codecs/max98371.c
+++ b/sound/soc/codecs/max98371.c
@@ -409,12 +409,11 @@ static const struct i2c_device_id max98371_i2c_id[] = {
 	{ .name = "max98371" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max98371_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id max98371_of_match[] = {
-	{ .compatible = "maxim,max98371", },
+	{ .compatible = "maxim,max98371" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98371_of_match);
diff --git a/sound/soc/codecs/max98373-i2c.c b/sound/soc/codecs/max98373-i2c.c
index 61ec28c32e31..3882996e6032 100644
--- a/sound/soc/codecs/max98373-i2c.c
+++ b/sound/soc/codecs/max98373-i2c.c
@@ -594,12 +594,11 @@ static const struct i2c_device_id max98373_i2c_id[] = {
 	{ .name = "max98373" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max98373_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id max98373_of_match[] = {
-	{ .compatible = "maxim,max98373", },
+	{ .compatible = "maxim,max98373" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98373_of_match);
@@ -608,7 +607,7 @@ MODULE_DEVICE_TABLE(of, max98373_of_match);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98373_acpi_match[] = {
 	{ .id = "MX98373" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, max98373_acpi_match);
 #endif
diff --git a/sound/soc/codecs/max98373-sdw.c b/sound/soc/codecs/max98373-sdw.c
index bee8ef56c0e7..685ed6e30d7c 100644
--- a/sound/soc/codecs/max98373-sdw.c
+++ b/sound/soc/codecs/max98373-sdw.c
@@ -832,8 +832,8 @@ static int max98373_sdw_probe(struct sdw_slave *slave,
 
 #if defined(CONFIG_OF)
 static const struct of_device_id max98373_of_match[] = {
-	{ .compatible = "maxim,max98373", },
-	{},
+	{ .compatible = "maxim,max98373" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, max98373_of_match);
 #endif
@@ -841,7 +841,7 @@ MODULE_DEVICE_TABLE(of, max98373_of_match);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98373_acpi_match[] = {
 	{ .id = "MX98373" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, max98373_acpi_match);
 #endif
diff --git a/sound/soc/codecs/max98388.c b/sound/soc/codecs/max98388.c
index eb26d53328cc..692bd2e2ab9e 100644
--- a/sound/soc/codecs/max98388.c
+++ b/sound/soc/codecs/max98388.c
@@ -995,18 +995,17 @@ static const struct i2c_device_id max98388_i2c_id[] = {
 	{ .name = "max98388" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max98388_i2c_id);
 
 static const struct of_device_id max98388_of_match[] = {
-	{ .compatible = "adi,max98388", },
+	{ .compatible = "adi,max98388" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98388_of_match);
 
 static const struct acpi_device_id max98388_acpi_match[] = {
 	{ .id = "ADS8388" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, max98388_acpi_match);
 
diff --git a/sound/soc/codecs/max98390.c b/sound/soc/codecs/max98390.c
index 8c1ece22f93b..d1c9f68b8c21 100644
--- a/sound/soc/codecs/max98390.c
+++ b/sound/soc/codecs/max98390.c
@@ -1111,13 +1111,12 @@ static const struct i2c_device_id max98390_i2c_id[] = {
 	{ .name = "max98390" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max98390_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id max98390_of_match[] = {
-	{ .compatible = "maxim,max98390", },
-	{}
+	{ .compatible = "maxim,max98390" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, max98390_of_match);
 #endif
@@ -1125,7 +1124,7 @@ MODULE_DEVICE_TABLE(of, max98390_of_match);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98390_acpi_match[] = {
 	{ .id = "MX98390" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, max98390_acpi_match);
 #endif
diff --git a/sound/soc/codecs/max98396.c b/sound/soc/codecs/max98396.c
index fb46c777e8a5..ddd83f2dc873 100644
--- a/sound/soc/codecs/max98396.c
+++ b/sound/soc/codecs/max98396.c
@@ -1905,13 +1905,12 @@ static const struct i2c_device_id max98396_i2c_id[] = {
 	{ .name = "max98397", .driver_data = CODEC_TYPE_MAX98397 },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max98396_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id max98396_of_match[] = {
-	{ .compatible = "adi,max98396", },
-	{ .compatible = "adi,max98397", },
+	{ .compatible = "adi,max98396" },
+	{ .compatible = "adi,max98397" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98396_of_match);
@@ -1921,7 +1920,7 @@ MODULE_DEVICE_TABLE(of, max98396_of_match);
 static const struct acpi_device_id max98396_acpi_match[] = {
 	{ .id = "ADS8396" },
 	{ .id = "ADS8397" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, max98396_acpi_match);
 #endif
diff --git a/sound/soc/codecs/max98504.c b/sound/soc/codecs/max98504.c
index 0cd1d26b1e9b..aa36b0896f97 100644
--- a/sound/soc/codecs/max98504.c
+++ b/sound/soc/codecs/max98504.c
@@ -357,7 +357,7 @@ static int max98504_i2c_probe(struct i2c_client *client)
 #ifdef CONFIG_OF
 static const struct of_device_id max98504_of_match[] = {
 	{ .compatible = "maxim,max98504" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, max98504_of_match);
 #endif
diff --git a/sound/soc/codecs/max98520.c b/sound/soc/codecs/max98520.c
index a1996568dda4..52432d7a5d3b 100644
--- a/sound/soc/codecs/max98520.c
+++ b/sound/soc/codecs/max98520.c
@@ -752,12 +752,11 @@ static const struct i2c_device_id max98520_i2c_id[] = {
 	{ .name = "max98520" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max98520_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id max98520_of_match[] = {
-	{ .compatible = "maxim,max98520", },
+	{ .compatible = "maxim,max98520" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98520_of_match);
diff --git a/sound/soc/codecs/max9860.c b/sound/soc/codecs/max9860.c
index 80167c17841f..9b73be9df4f5 100644
--- a/sound/soc/codecs/max9860.c
+++ b/sound/soc/codecs/max9860.c
@@ -743,7 +743,7 @@ static const struct i2c_device_id max9860_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, max9860_i2c_id);
 
 static const struct of_device_id max9860_of_match[] = {
-	{ .compatible = "maxim,max9860", },
+	{ .compatible = "maxim,max9860" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max9860_of_match);
diff --git a/sound/soc/codecs/max9867.c b/sound/soc/codecs/max9867.c
index 224c195d95f3..b0f753709104 100644
--- a/sound/soc/codecs/max9867.c
+++ b/sound/soc/codecs/max9867.c
@@ -707,7 +707,7 @@ MODULE_DEVICE_TABLE(i2c, max9867_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id max9867_of_match[] = {
-	{ .compatible = "maxim,max9867", },
+	{ .compatible = "maxim,max9867" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max9867_of_match);
diff --git a/sound/soc/codecs/max98925.c b/sound/soc/codecs/max98925.c
index fa22b2e4ed82..3b7f740598bd 100644
--- a/sound/soc/codecs/max98925.c
+++ b/sound/soc/codecs/max98925.c
@@ -631,7 +631,7 @@ MODULE_DEVICE_TABLE(i2c, max98925_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id max98925_of_match[] = {
-	{ .compatible = "maxim,max98925", },
+	{ .compatible = "maxim,max98925" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98925_of_match);
diff --git a/sound/soc/codecs/max98926.c b/sound/soc/codecs/max98926.c
index 14613e85e147..97ca62c14264 100644
--- a/sound/soc/codecs/max98926.c
+++ b/sound/soc/codecs/max98926.c
@@ -579,7 +579,7 @@ MODULE_DEVICE_TABLE(i2c, max98926_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id max98926_of_match[] = {
-	{ .compatible = "maxim,max98926", },
+	{ .compatible = "maxim,max98926" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98926_of_match);
diff --git a/sound/soc/codecs/max98927.c b/sound/soc/codecs/max98927.c
index aabc547bd26b..68ab46225099 100644
--- a/sound/soc/codecs/max98927.c
+++ b/sound/soc/codecs/max98927.c
@@ -892,12 +892,11 @@ static const struct i2c_device_id max98927_i2c_id[] = {
 	{ .name = "max98927" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max98927_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id max98927_of_match[] = {
-	{ .compatible = "maxim,max98927", },
+	{ .compatible = "maxim,max98927" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max98927_of_match);
@@ -906,7 +905,7 @@ MODULE_DEVICE_TABLE(of, max98927_of_match);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id max98927_acpi_match[] = {
 	{ .id = "MX98927" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, max98927_acpi_match);
 #endif
diff --git a/sound/soc/codecs/msm8916-wcd-analog.c b/sound/soc/codecs/msm8916-wcd-analog.c
index b7ce8e9447de..fd5a74b9e037 100644
--- a/sound/soc/codecs/msm8916-wcd-analog.c
+++ b/sound/soc/codecs/msm8916-wcd-analog.c
@@ -1394,7 +1394,6 @@ static const struct of_device_id pm8916_wcd_analog_spmi_match_table[] = {
 	{ .compatible = "qcom,pm8953-wcd-analog-codec", .data = &pm8953_data },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(of, pm8916_wcd_analog_spmi_match_table);
 
 static struct platform_driver pm8916_wcd_analog_spmi_driver = {
diff --git a/sound/soc/codecs/msm8916-wcd-digital.c b/sound/soc/codecs/msm8916-wcd-digital.c
index eba5b672770d..6f37a5e82faa 100644
--- a/sound/soc/codecs/msm8916-wcd-digital.c
+++ b/sound/soc/codecs/msm8916-wcd-digital.c
@@ -1185,7 +1185,6 @@ static const struct of_device_id msm8916_wcd_digital_match_table[] = {
 	{ .compatible = "qcom,msm8916-wcd-digital-codec" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(of, msm8916_wcd_digital_match_table);
 
 static struct platform_driver msm8916_wcd_digital_driver = {
diff --git a/sound/soc/codecs/mt6351.c b/sound/soc/codecs/mt6351.c
index 7628c0420609..af57656d5086 100644
--- a/sound/soc/codecs/mt6351.c
+++ b/sound/soc/codecs/mt6351.c
@@ -1473,8 +1473,8 @@ static int mt6351_codec_driver_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt6351_of_match[] = {
-	{.compatible = "mediatek,mt6351-sound",},
-	{}
+	{ .compatible = "mediatek,mt6351-sound" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt6351_of_match);
 
diff --git a/sound/soc/codecs/mt6358.c b/sound/soc/codecs/mt6358.c
index 69f6040473c4..1f41cede8ab4 100644
--- a/sound/soc/codecs/mt6358.c
+++ b/sound/soc/codecs/mt6358.c
@@ -2412,9 +2412,9 @@ static int mt6358_platform_driver_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt6358_of_match[] = {
-	{.compatible = "mediatek,mt6358-sound",},
-	{.compatible = "mediatek,mt6366-sound",},
-	{}
+	{ .compatible = "mediatek,mt6358-sound" },
+	{ .compatible = "mediatek,mt6366-sound" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt6358_of_match);
 
diff --git a/sound/soc/codecs/mt6660.c b/sound/soc/codecs/mt6660.c
index 83ec83e9c015..ffc785fe8520 100644
--- a/sound/soc/codecs/mt6660.c
+++ b/sound/soc/codecs/mt6660.c
@@ -551,8 +551,8 @@ static const struct dev_pm_ops mt6660_dev_pm_ops = {
 };
 
 static const struct of_device_id mt6660_of_id[] = {
-	{ .compatible = "mediatek,mt6660",},
-	{},
+	{ .compatible = "mediatek,mt6660" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt6660_of_id);
 
diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
index e65e888184f2..91e05240a9a8 100644
--- a/sound/soc/codecs/nau8310.c
+++ b/sound/soc/codecs/nau8310.c
@@ -2071,21 +2071,21 @@ static int nau8310_i2c_probe(struct i2c_client *i2c)
 static const struct i2c_device_id nau8310_i2c_ids[] = {
 	{ .name = "nau8310", .driver_data = (kernel_ulong_t)NAU8310_REG_SI_REV_G10 },
 	{ .name = "nau8320", .driver_data = (kernel_ulong_t)NAU8310_REG_SI_REV_G20 },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, nau8310_i2c_ids);
 
 static const struct of_device_id nau8310_of_ids[] = {
 	{ .compatible = "nuvoton,nau8310", .data = (void *)NAU8310_REG_SI_REV_G10 },
 	{ .compatible = "nuvoton,nau8320", .data = (void *)NAU8310_REG_SI_REV_G20 },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nau8310_of_ids);
 
 static const struct acpi_device_id nau8310_acpi_match[] = {
 	{ .id = "NVTN2000", .driver_data = (kernel_ulong_t)NAU8310_REG_SI_REV_G10 },
 	{ .id = "NVTN2001", .driver_data = (kernel_ulong_t)NAU8310_REG_SI_REV_G20 },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, nau8310_acpi_match);
 
diff --git a/sound/soc/codecs/nau8315.c b/sound/soc/codecs/nau8315.c
index 465c85e59e4b..826659996ccf 100644
--- a/sound/soc/codecs/nau8315.c
+++ b/sound/soc/codecs/nau8315.c
@@ -137,7 +137,7 @@ static int nau8315_platform_probe(struct platform_device *pdev)
 static const struct of_device_id nau8315_device_id[] = {
 	{ .compatible = "nuvoton,nau8315" },
 	{ .compatible = "nuvoton,nau8318" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nau8315_device_id);
 #endif
@@ -146,7 +146,7 @@ MODULE_DEVICE_TABLE(of, nau8315_device_id);
 static const struct acpi_device_id nau8315_acpi_match[] = {
 	{ .id = "NVTN2010" },
 	{ .id = "NVTN2012" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, nau8315_acpi_match);
 #endif
diff --git a/sound/soc/codecs/nau8325.c b/sound/soc/codecs/nau8325.c
index 016336b34596..e091bf4db53c 100644
--- a/sound/soc/codecs/nau8325.c
+++ b/sound/soc/codecs/nau8325.c
@@ -905,8 +905,8 @@ MODULE_DEVICE_TABLE(i2c, nau8325_i2c_ids);
 
 #ifdef CONFIG_OF
 static const struct of_device_id nau8325_of_ids[] = {
-	{ .compatible = "nuvoton,nau8325", },
-	{}
+	{ .compatible = "nuvoton,nau8325" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nau8325_of_ids);
 #endif
diff --git a/sound/soc/codecs/nau8360.c b/sound/soc/codecs/nau8360.c
index cbd4db1e22d3..7439a2387f85 100644
--- a/sound/soc/codecs/nau8360.c
+++ b/sound/soc/codecs/nau8360.c
@@ -2274,19 +2274,19 @@ static void nau8360_i2c_remove(struct i2c_client *client)
 
 static const struct i2c_device_id nau8360_i2c_ids[] = {
 	{ .name = "nau8360" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, nau8360_i2c_ids);
 
 static const struct of_device_id nau8360_of_ids[] = {
 	{ .compatible = "nuvoton,nau8360" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nau8360_of_ids);
 
 static const struct acpi_device_id nau8360_acpi_match[] = {
 	{ .id = "NVTN2002" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, nau8360_acpi_match);
 
diff --git a/sound/soc/codecs/nau8540.c b/sound/soc/codecs/nau8540.c
index dc6338085cf5..6564c209a6d6 100644
--- a/sound/soc/codecs/nau8540.c
+++ b/sound/soc/codecs/nau8540.c
@@ -991,8 +991,8 @@ MODULE_DEVICE_TABLE(i2c, nau8540_i2c_ids);
 
 #ifdef CONFIG_OF
 static const struct of_device_id nau8540_of_ids[] = {
-	{ .compatible = "nuvoton,nau8540", },
-	{}
+	{ .compatible = "nuvoton,nau8540" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nau8540_of_ids);
 #endif
diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 311dfa8eea74..e016ffd86727 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -974,9 +974,9 @@ MODULE_DEVICE_TABLE(i2c, nau8810_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id nau8810_of_match[] = {
-	{ .compatible = "nuvoton,nau8810", },
-	{ .compatible = "nuvoton,nau8812", },
-	{ .compatible = "nuvoton,nau8814", },
+	{ .compatible = "nuvoton,nau8810" },
+	{ .compatible = "nuvoton,nau8812" },
+	{ .compatible = "nuvoton,nau8814" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, nau8810_of_match);
diff --git a/sound/soc/codecs/nau8821.c b/sound/soc/codecs/nau8821.c
index 6325a1a26173..76235bae5cac 100644
--- a/sound/soc/codecs/nau8821.c
+++ b/sound/soc/codecs/nau8821.c
@@ -2006,8 +2006,8 @@ MODULE_DEVICE_TABLE(i2c, nau8821_i2c_ids);
 
 #ifdef CONFIG_OF
 static const struct of_device_id nau8821_of_ids[] = {
-	{ .compatible = "nuvoton,nau8821", },
-	{}
+	{ .compatible = "nuvoton,nau8821" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nau8821_of_ids);
 #endif
@@ -2015,7 +2015,7 @@ MODULE_DEVICE_TABLE(of, nau8821_of_ids);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id nau8821_acpi_match[] = {
 	{ .id = "NVTN2020" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, nau8821_acpi_match);
 #endif
diff --git a/sound/soc/codecs/nau8822.c b/sound/soc/codecs/nau8822.c
index 9814d3b88724..655d66206409 100644
--- a/sound/soc/codecs/nau8822.c
+++ b/sound/soc/codecs/nau8822.c
@@ -1262,7 +1262,7 @@ MODULE_DEVICE_TABLE(i2c, nau8822_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id nau8822_of_match[] = {
-	{ .compatible = "nuvoton,nau8822", },
+	{ .compatible = "nuvoton,nau8822" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, nau8822_of_match);
diff --git a/sound/soc/codecs/nau8824.c b/sound/soc/codecs/nau8824.c
index 08b3123b8a37..d5ccaa72e9ab 100644
--- a/sound/soc/codecs/nau8824.c
+++ b/sound/soc/codecs/nau8824.c
@@ -2059,8 +2059,8 @@ MODULE_DEVICE_TABLE(i2c, nau8824_i2c_ids);
 
 #ifdef CONFIG_OF
 static const struct of_device_id nau8824_of_ids[] = {
-	{ .compatible = "nuvoton,nau8824", },
-	{}
+	{ .compatible = "nuvoton,nau8824" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nau8824_of_ids);
 #endif
@@ -2068,7 +2068,7 @@ MODULE_DEVICE_TABLE(of, nau8824_of_ids);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id nau8824_acpi_match[] = {
 	{ .id = "10508824" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, nau8824_acpi_match);
 #endif
diff --git a/sound/soc/codecs/nau8825.c b/sound/soc/codecs/nau8825.c
index 0640c9c9bdf7..ff71b18a894e 100644
--- a/sound/soc/codecs/nau8825.c
+++ b/sound/soc/codecs/nau8825.c
@@ -2970,8 +2970,8 @@ MODULE_DEVICE_TABLE(i2c, nau8825_i2c_ids);
 
 #ifdef CONFIG_OF
 static const struct of_device_id nau8825_of_ids[] = {
-	{ .compatible = "nuvoton,nau8825", },
-	{}
+	{ .compatible = "nuvoton,nau8825" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nau8825_of_ids);
 #endif
@@ -2979,7 +2979,7 @@ MODULE_DEVICE_TABLE(of, nau8825_of_ids);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id nau8825_acpi_match[] = {
 	{ .id = "10508825" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, nau8825_acpi_match);
 #endif
diff --git a/sound/soc/codecs/ntp8835.c b/sound/soc/codecs/ntp8835.c
index fc2130fe7677..f8fcc4dafca1 100644
--- a/sound/soc/codecs/ntp8835.c
+++ b/sound/soc/codecs/ntp8835.c
@@ -478,8 +478,8 @@ static const struct i2c_device_id ntp8835_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, ntp8835_i2c_id);
 
 static const struct of_device_id ntp8835_of_match[] = {
-	{.compatible = "neofidelity,ntp8835",},
-	{}
+	{ .compatible = "neofidelity,ntp8835" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ntp8835_of_match);
 
diff --git a/sound/soc/codecs/ntp8918.c b/sound/soc/codecs/ntp8918.c
index 0845c8edf87e..5318538d5163 100644
--- a/sound/soc/codecs/ntp8918.c
+++ b/sound/soc/codecs/ntp8918.c
@@ -394,8 +394,8 @@ static const struct i2c_device_id ntp8918_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, ntp8918_i2c_id);
 
 static const struct of_device_id ntp8918_of_match[] = {
-	{.compatible = "neofidelity,ntp8918"},
-	{}
+	{ .compatible = "neofidelity,ntp8918" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ntp8918_of_match);
 
diff --git a/sound/soc/codecs/pcm1681.c b/sound/soc/codecs/pcm1681.c
index 2aae372389ad..434eb36246a6 100644
--- a/sound/soc/codecs/pcm1681.c
+++ b/sound/soc/codecs/pcm1681.c
@@ -303,7 +303,7 @@ static struct snd_soc_dai_driver pcm1681_dai = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id pcm1681_dt_ids[] = {
-	{ .compatible = "ti,pcm1681", },
+	{ .compatible = "ti,pcm1681" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm1681_dt_ids);
diff --git a/sound/soc/codecs/pcm1789-i2c.c b/sound/soc/codecs/pcm1789-i2c.c
index 4f1bb13fd4c3..59f2f19c2db0 100644
--- a/sound/soc/codecs/pcm1789-i2c.c
+++ b/sound/soc/codecs/pcm1789-i2c.c
@@ -34,7 +34,7 @@ static void pcm1789_i2c_remove(struct i2c_client *client)
 
 #ifdef CONFIG_OF
 static const struct of_device_id pcm1789_of_match[] = {
-	{ .compatible = "ti,pcm1789", },
+	{ .compatible = "ti,pcm1789" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm1789_of_match);
diff --git a/sound/soc/codecs/pcm179x-i2c.c b/sound/soc/codecs/pcm179x-i2c.c
index 751f4b74647a..c816198d4320 100644
--- a/sound/soc/codecs/pcm179x-i2c.c
+++ b/sound/soc/codecs/pcm179x-i2c.c
@@ -31,9 +31,9 @@ static int pcm179x_i2c_probe(struct i2c_client *client)
 
 #ifdef CONFIG_OF
 static const struct of_device_id pcm179x_of_match[] = {
-	{ .compatible = "ti,pcm1792a", },
-	{ .compatible = "ti,pcm1795", .data = (void *)PCM1795, },
-	{ .compatible = "ti,pcm1796", .data = (void *)PCM1796, },
+	{ .compatible = "ti,pcm1792a" },
+	{ .compatible = "ti,pcm1795", .data = (void *)PCM1795 },
+	{ .compatible = "ti,pcm1796", .data = (void *)PCM1796 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
diff --git a/sound/soc/codecs/pcm179x-spi.c b/sound/soc/codecs/pcm179x-spi.c
index 709cbc1160ec..20c9d95600ae 100644
--- a/sound/soc/codecs/pcm179x-spi.c
+++ b/sound/soc/codecs/pcm179x-spi.c
@@ -30,9 +30,9 @@ static int pcm179x_spi_probe(struct spi_device *spi)
 }
 
 static const struct of_device_id pcm179x_of_match[] = {
-	{ .compatible = "ti,pcm1792a", },
-	{ .compatible = "ti,pcm1795", .data = (void *)PCM1795, },
-	{ .compatible = "ti,pcm1796", .data = (void *)PCM1796, },
+	{ .compatible = "ti,pcm1792a" },
+	{ .compatible = "ti,pcm1795", .data = (void *)PCM1795 },
+	{ .compatible = "ti,pcm1796", .data = (void *)PCM1796 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm179x_of_match);
@@ -42,7 +42,7 @@ static const struct spi_device_id pcm179x_spi_ids[] = {
 	{ .name = "pcm1795", .driver_data = PCM1795 },
 	{ .name = "pcm1796", .driver_data = PCM1796 },
 	{ .name = "pcm179x", .driver_data = PCM1792A },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, pcm179x_spi_ids);
 
diff --git a/sound/soc/codecs/pcm3060-i2c.c b/sound/soc/codecs/pcm3060-i2c.c
index 0d7ce3c35624..fec13fb13048 100644
--- a/sound/soc/codecs/pcm3060-i2c.c
+++ b/sound/soc/codecs/pcm3060-i2c.c
@@ -29,14 +29,14 @@ static int pcm3060_i2c_probe(struct i2c_client *i2c)
 
 static const struct i2c_device_id pcm3060_i2c_id[] = {
 	{ .name = "pcm3060" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, pcm3060_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id pcm3060_of_match[] = {
 	{ .compatible = "ti,pcm3060" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm3060_of_match);
 #endif /* CONFIG_OF */
diff --git a/sound/soc/codecs/pcm3060-spi.c b/sound/soc/codecs/pcm3060-spi.c
index e9d04892bbd8..ef724ec01bb3 100644
--- a/sound/soc/codecs/pcm3060-spi.c
+++ b/sound/soc/codecs/pcm3060-spi.c
@@ -29,14 +29,14 @@ static int pcm3060_spi_probe(struct spi_device *spi)
 
 static const struct spi_device_id pcm3060_spi_id[] = {
 	{ .name = "pcm3060" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, pcm3060_spi_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id pcm3060_of_match[] = {
 	{ .compatible = "ti,pcm3060" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm3060_of_match);
 #endif /* CONFIG_OF */
diff --git a/sound/soc/codecs/pcm3168a-i2c.c b/sound/soc/codecs/pcm3168a-i2c.c
index 5095830cae66..6e9701fd8829 100644
--- a/sound/soc/codecs/pcm3168a-i2c.c
+++ b/sound/soc/codecs/pcm3168a-i2c.c
@@ -40,12 +40,12 @@ MODULE_DEVICE_TABLE(i2c, pcm3168a_i2c_id);
 static const struct acpi_device_id pcm3168a_acpi_match[] = {
 	{ .id = "PCM3168A" },
 	{ .id = "104C3168" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, pcm3168a_acpi_match);
 
 static const struct of_device_id pcm3168a_of_match[] = {
-	{ .compatible = "ti,pcm3168a", },
+	{ .compatible = "ti,pcm3168a" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm3168a_of_match);
diff --git a/sound/soc/codecs/pcm3168a-spi.c b/sound/soc/codecs/pcm3168a-spi.c
index 94eb57ff5caa..cdbc2c7ad761 100644
--- a/sound/soc/codecs/pcm3168a-spi.c
+++ b/sound/soc/codecs/pcm3168a-spi.c
@@ -33,12 +33,12 @@ static void pcm3168a_spi_remove(struct spi_device *spi)
 
 static const struct spi_device_id pcm3168a_spi_id[] = {
 	{ .name = "pcm3168a" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, pcm3168a_spi_id);
 
 static const struct of_device_id pcm3168a_of_match[] = {
-	{ .compatible = "ti,pcm3168a", },
+	{ .compatible = "ti,pcm3168a" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm3168a_of_match);
diff --git a/sound/soc/codecs/pcm5102a.c b/sound/soc/codecs/pcm5102a.c
index 9db9a0d40a0b..65611b6d294c 100644
--- a/sound/soc/codecs/pcm5102a.c
+++ b/sound/soc/codecs/pcm5102a.c
@@ -64,7 +64,7 @@ static void pcm5102a_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id pcm5102a_of_match[] = {
-	{ .compatible = "ti,pcm5102a", },
+	{ .compatible = "ti,pcm5102a" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm5102a_of_match);
diff --git a/sound/soc/codecs/pcm512x-i2c.c b/sound/soc/codecs/pcm512x-i2c.c
index af6e26e37f88..5ef20174a81d 100644
--- a/sound/soc/codecs/pcm512x-i2c.c
+++ b/sound/soc/codecs/pcm512x-i2c.c
@@ -48,13 +48,13 @@ MODULE_DEVICE_TABLE(i2c, pcm512x_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id pcm512x_of_match[] = {
-	{ .compatible = "ti,pcm5121", },
-	{ .compatible = "ti,pcm5122", },
-	{ .compatible = "ti,pcm5141", },
-	{ .compatible = "ti,pcm5142", },
-	{ .compatible = "ti,pcm5242", },
-	{ .compatible = "ti,tas5754", },
-	{ .compatible = "ti,tas5756", },
+	{ .compatible = "ti,pcm5121" },
+	{ .compatible = "ti,pcm5122" },
+	{ .compatible = "ti,pcm5141" },
+	{ .compatible = "ti,pcm5142" },
+	{ .compatible = "ti,pcm5242" },
+	{ .compatible = "ti,tas5754" },
+	{ .compatible = "ti,tas5756" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm512x_of_match);
@@ -66,7 +66,7 @@ static const struct acpi_device_id pcm512x_acpi_match[] = {
 	{ .id = "104C5122" },
 	{ .id = "104C5141" },
 	{ .id = "104C5142" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, pcm512x_acpi_match);
 #endif
diff --git a/sound/soc/codecs/pcm512x-spi.c b/sound/soc/codecs/pcm512x-spi.c
index 41407067dc0e..e02c32ef1fc7 100644
--- a/sound/soc/codecs/pcm512x-spi.c
+++ b/sound/soc/codecs/pcm512x-spi.c
@@ -37,16 +37,16 @@ static const struct spi_device_id pcm512x_spi_id[] = {
 	{ .name = "pcm5141" },
 	{ .name = "pcm5142" },
 	{ .name = "pcm5242" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, pcm512x_spi_id);
 
 static const struct of_device_id pcm512x_of_match[] = {
-	{ .compatible = "ti,pcm5121", },
-	{ .compatible = "ti,pcm5122", },
-	{ .compatible = "ti,pcm5141", },
-	{ .compatible = "ti,pcm5142", },
-	{ .compatible = "ti,pcm5242", },
+	{ .compatible = "ti,pcm5121" },
+	{ .compatible = "ti,pcm5122" },
+	{ .compatible = "ti,pcm5141" },
+	{ .compatible = "ti,pcm5142" },
+	{ .compatible = "ti,pcm5242" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm512x_of_match);
diff --git a/sound/soc/codecs/pcm6240.c b/sound/soc/codecs/pcm6240.c
index 5c129b5c7814..5c8dd004515e 100644
--- a/sound/soc/codecs/pcm6240.c
+++ b/sound/soc/codecs/pcm6240.c
@@ -1969,28 +1969,28 @@ static struct snd_soc_dai_driver pcmdevice_dai_driver[] = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id pcmdevice_of_match[] = {
-	{ .compatible = "ti,adc3120"  },
-	{ .compatible = "ti,adc5120"  },
-	{ .compatible = "ti,adc6120"  },
-	{ .compatible = "ti,dix4192"  },
-	{ .compatible = "ti,pcm1690"  },
-	{ .compatible = "ti,pcm3120"  },
-	{ .compatible = "ti,pcm3140"  },
-	{ .compatible = "ti,pcm5120"  },
-	{ .compatible = "ti,pcm5140"  },
-	{ .compatible = "ti,pcm6120"  },
-	{ .compatible = "ti,pcm6140"  },
-	{ .compatible = "ti,pcm6240"  },
-	{ .compatible = "ti,pcm6260"  },
-	{ .compatible = "ti,pcm9211"  },
+	{ .compatible = "ti,adc3120" },
+	{ .compatible = "ti,adc5120" },
+	{ .compatible = "ti,adc6120" },
+	{ .compatible = "ti,dix4192" },
+	{ .compatible = "ti,pcm1690" },
+	{ .compatible = "ti,pcm3120" },
+	{ .compatible = "ti,pcm3140" },
+	{ .compatible = "ti,pcm5120" },
+	{ .compatible = "ti,pcm5140" },
+	{ .compatible = "ti,pcm6120" },
+	{ .compatible = "ti,pcm6140" },
+	{ .compatible = "ti,pcm6240" },
+	{ .compatible = "ti,pcm6260" },
+	{ .compatible = "ti,pcm9211" },
 	{ .compatible = "ti,pcmd3140" },
 	{ .compatible = "ti,pcmd3180" },
 	{ .compatible = "ti,pcmd512x" },
-	{ .compatible = "ti,taa5212"  },
-	{ .compatible = "ti,taa5412"  },
-	{ .compatible = "ti,tad5212"  },
-	{ .compatible = "ti,tad5412"  },
-	{},
+	{ .compatible = "ti,taa5212" },
+	{ .compatible = "ti,taa5412" },
+	{ .compatible = "ti,tad5212" },
+	{ .compatible = "ti,tad5412" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, pcmdevice_of_match);
 #endif
diff --git a/sound/soc/codecs/peb2466.c b/sound/soc/codecs/peb2466.c
index 5e39e32e020c..df9faa85fa05 100644
--- a/sound/soc/codecs/peb2466.c
+++ b/sound/soc/codecs/peb2466.c
@@ -2032,7 +2032,7 @@ static int peb2466_spi_probe(struct spi_device *spi)
 }
 
 static const struct of_device_id peb2466_of_match[] = {
-	{ .compatible = "infineon,peb2466", },
+	{ .compatible = "infineon,peb2466" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, peb2466_of_match);
diff --git a/sound/soc/codecs/rk3308_codec.c b/sound/soc/codecs/rk3308_codec.c
index 85de64fcc529..41f7367f727d 100644
--- a/sound/soc/codecs/rk3308_codec.c
+++ b/sound/soc/codecs/rk3308_codec.c
@@ -1062,8 +1062,8 @@ static int rk3308_codec_platform_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id rk3308_codec_of_match[] = {
-	{ .compatible = "rockchip,rk3308-codec", },
-	{},
+	{ .compatible = "rockchip,rk3308-codec" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rk3308_codec_of_match);
 
diff --git a/sound/soc/codecs/rk3328_codec.c b/sound/soc/codecs/rk3328_codec.c
index d0a2f286d6bc..1edea5eee177 100644
--- a/sound/soc/codecs/rk3328_codec.c
+++ b/sound/soc/codecs/rk3328_codec.c
@@ -496,8 +496,8 @@ static int rk3328_platform_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id rk3328_codec_of_match[] = {
-		{ .compatible = "rockchip,rk3328-codec", },
-		{},
+		{ .compatible = "rockchip,rk3328-codec" },
+		{ }
 };
 MODULE_DEVICE_TABLE(of, rk3328_codec_of_match);
 
diff --git a/sound/soc/codecs/rt1011.c b/sound/soc/codecs/rt1011.c
index 752b3b908f9b..9f178729416d 100644
--- a/sound/soc/codecs/rt1011.c
+++ b/sound/soc/codecs/rt1011.c
@@ -2208,7 +2208,7 @@ static const struct regmap_config rt1011_regmap = {
 
 #if defined(CONFIG_OF)
 static const struct of_device_id rt1011_of_match[] = {
-	{ .compatible = "realtek,rt1011", },
+	{ .compatible = "realtek,rt1011" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt1011_of_match);
diff --git a/sound/soc/codecs/rt1015.c b/sound/soc/codecs/rt1015.c
index dbfbb9e0e84e..fddaa8a6e484 100644
--- a/sound/soc/codecs/rt1015.c
+++ b/sound/soc/codecs/rt1015.c
@@ -1160,7 +1160,7 @@ MODULE_DEVICE_TABLE(i2c, rt1015_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id rt1015_of_match[] = {
-	{ .compatible = "realtek,rt1015", },
+	{ .compatible = "realtek,rt1015" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt1015_of_match);
diff --git a/sound/soc/codecs/rt1015p.c b/sound/soc/codecs/rt1015p.c
index c1510a4e9f1b..699dfac12acf 100644
--- a/sound/soc/codecs/rt1015p.c
+++ b/sound/soc/codecs/rt1015p.c
@@ -126,7 +126,7 @@ static int rt1015p_platform_probe(struct platform_device *pdev)
 static const struct of_device_id rt1015p_device_id[] = {
 	{ .compatible = "realtek,rt1015p" },
 	{ .compatible = "realtek,rt1019p" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rt1015p_device_id);
 #endif
@@ -135,7 +135,7 @@ MODULE_DEVICE_TABLE(of, rt1015p_device_id);
 static const struct acpi_device_id rt1015p_acpi_match[] = {
 	{ .id = "RTL1015" },
 	{ .id = "RTL1019" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt1015p_acpi_match);
 #endif
diff --git a/sound/soc/codecs/rt1016.c b/sound/soc/codecs/rt1016.c
index 3d1420dba004..f939fbd0df9a 100644
--- a/sound/soc/codecs/rt1016.c
+++ b/sound/soc/codecs/rt1016.c
@@ -623,7 +623,7 @@ MODULE_DEVICE_TABLE(i2c, rt1016_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id rt1016_of_match[] = {
-	{ .compatible = "realtek,rt1016", },
+	{ .compatible = "realtek,rt1016" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt1016_of_match);
diff --git a/sound/soc/codecs/rt1019.c b/sound/soc/codecs/rt1019.c
index 2fd2149c6f5e..a51809e1c917 100644
--- a/sound/soc/codecs/rt1019.c
+++ b/sound/soc/codecs/rt1019.c
@@ -556,7 +556,7 @@ static const struct i2c_device_id rt1019_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, rt1019_i2c_id);
 
 static const struct of_device_id rt1019_of_match[] = {
-	{ .compatible = "realtek,rt1019", },
+	{ .compatible = "realtek,rt1019" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt1019_of_match);
diff --git a/sound/soc/codecs/rt1305.c b/sound/soc/codecs/rt1305.c
index 6e8918663888..ddac53cffaf1 100644
--- a/sound/soc/codecs/rt1305.c
+++ b/sound/soc/codecs/rt1305.c
@@ -972,8 +972,8 @@ static const struct regmap_config rt1305_regmap = {
 
 #if defined(CONFIG_OF)
 static const struct of_device_id rt1305_of_match[] = {
-	{ .compatible = "realtek,rt1305", },
-	{ .compatible = "realtek,rt1306", },
+	{ .compatible = "realtek,rt1305" },
+	{ .compatible = "realtek,rt1306" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt1305_of_match);
diff --git a/sound/soc/codecs/rt1308.c b/sound/soc/codecs/rt1308.c
index 8cfb268236f4..3bb341ace023 100644
--- a/sound/soc/codecs/rt1308.c
+++ b/sound/soc/codecs/rt1308.c
@@ -788,7 +788,7 @@ static const struct regmap_config rt1308_regmap = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id rt1308_of_match[] = {
-	{ .compatible = "realtek,rt1308", },
+	{ .compatible = "realtek,rt1308" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt1308_of_match);
diff --git a/sound/soc/codecs/rt1318.c b/sound/soc/codecs/rt1318.c
index b8914134c657..20c5bbc64d10 100644
--- a/sound/soc/codecs/rt1318.c
+++ b/sound/soc/codecs/rt1318.c
@@ -1154,7 +1154,7 @@ static const struct i2c_device_id rt1318_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, rt1318_i2c_id);
 
 static const struct of_device_id rt1318_of_match[] = {
-	{ .compatible = "realtek,rt1318", },
+	{ .compatible = "realtek,rt1318" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt1318_of_match);
diff --git a/sound/soc/codecs/rt274.c b/sound/soc/codecs/rt274.c
index 192248d241a4..46584a9b0239 100644
--- a/sound/soc/codecs/rt274.c
+++ b/sound/soc/codecs/rt274.c
@@ -1101,7 +1101,7 @@ static const struct regmap_config rt274_regmap = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id rt274_of_match[] = {
-	{.compatible = "realtek,rt274"},
+	{ .compatible = "realtek,rt274" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt274_of_match);
diff --git a/sound/soc/codecs/rt5514-spi.c b/sound/soc/codecs/rt5514-spi.c
index bcc2ff28b125..a881674da6ea 100644
--- a/sound/soc/codecs/rt5514-spi.c
+++ b/sound/soc/codecs/rt5514-spi.c
@@ -510,8 +510,8 @@ static const struct dev_pm_ops rt5514_pm_ops = {
 };
 
 static const struct of_device_id rt5514_of_match[] = {
-	{ .compatible = "realtek,rt5514", },
-	{},
+	{ .compatible = "realtek,rt5514" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5514_of_match);
 
diff --git a/sound/soc/codecs/rt5514.c b/sound/soc/codecs/rt5514.c
index cb2833c4e97d..587505f79fdf 100644
--- a/sound/soc/codecs/rt5514.c
+++ b/sound/soc/codecs/rt5514.c
@@ -1213,7 +1213,7 @@ MODULE_DEVICE_TABLE(i2c, rt5514_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id rt5514_of_match[] = {
-	{ .compatible = "realtek,rt5514", },
+	{ .compatible = "realtek,rt5514" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5514_of_match);
diff --git a/sound/soc/codecs/rt5616.c b/sound/soc/codecs/rt5616.c
index 92383879e2d6..14bc91765f4c 100644
--- a/sound/soc/codecs/rt5616.c
+++ b/sound/soc/codecs/rt5616.c
@@ -1332,8 +1332,8 @@ MODULE_DEVICE_TABLE(i2c, rt5616_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id rt5616_of_match[] = {
-	{ .compatible = "realtek,rt5616", },
-	{},
+	{ .compatible = "realtek,rt5616" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5616_of_match);
 #endif
diff --git a/sound/soc/codecs/rt5631.c b/sound/soc/codecs/rt5631.c
index 9e951ff3fbd3..98944c9d7822 100644
--- a/sound/soc/codecs/rt5631.c
+++ b/sound/soc/codecs/rt5631.c
@@ -1700,8 +1700,8 @@ MODULE_DEVICE_TABLE(i2c, rt5631_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id rt5631_i2c_dt_ids[] = {
-	{ .compatible = "realtek,rt5631"},
-	{ .compatible = "realtek,alc5631"},
+	{ .compatible = "realtek,rt5631" },
+	{ .compatible = "realtek,alc5631" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5631_i2c_dt_ids);
diff --git a/sound/soc/codecs/rt5640.c b/sound/soc/codecs/rt5640.c
index a95ba6471e96..1c772310de2f 100644
--- a/sound/soc/codecs/rt5640.c
+++ b/sound/soc/codecs/rt5640.c
@@ -3006,8 +3006,8 @@ MODULE_DEVICE_TABLE(i2c, rt5640_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id rt5640_of_match[] = {
-	{ .compatible = "realtek,rt5639", },
-	{ .compatible = "realtek,rt5640", },
+	{ .compatible = "realtek,rt5639" },
+	{ .compatible = "realtek,rt5640" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5640_of_match);
diff --git a/sound/soc/codecs/rt5645.c b/sound/soc/codecs/rt5645.c
index bb27067f6015..0004e63bf3f5 100644
--- a/sound/soc/codecs/rt5645.c
+++ b/sound/soc/codecs/rt5645.c
@@ -3703,8 +3703,8 @@ MODULE_DEVICE_TABLE(i2c, rt5645_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id rt5645_of_match[] = {
-	{ .compatible = "realtek,rt5645", },
-	{ .compatible = "realtek,rt5650", },
+	{ .compatible = "realtek,rt5645" },
+	{ .compatible = "realtek,rt5650" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5645_of_match);
diff --git a/sound/soc/codecs/rt5651.c b/sound/soc/codecs/rt5651.c
index afa27f3df6ea..49b0539e7b0e 100644
--- a/sound/soc/codecs/rt5651.c
+++ b/sound/soc/codecs/rt5651.c
@@ -2199,7 +2199,7 @@ static const struct regmap_config rt5651_regmap = {
 
 #if defined(CONFIG_OF)
 static const struct of_device_id rt5651_of_match[] = {
-	{ .compatible = "realtek,rt5651", },
+	{ .compatible = "realtek,rt5651" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5651_of_match);
diff --git a/sound/soc/codecs/rt5659.c b/sound/soc/codecs/rt5659.c
index 222ae5ad4fd4..f3c7f70661de 100644
--- a/sound/soc/codecs/rt5659.c
+++ b/sound/soc/codecs/rt5659.c
@@ -4377,8 +4377,8 @@ static void rt5659_i2c_shutdown(struct i2c_client *client)
 
 #ifdef CONFIG_OF
 static const struct of_device_id rt5659_of_match[] = {
-	{ .compatible = "realtek,rt5658", },
-	{ .compatible = "realtek,rt5659", },
+	{ .compatible = "realtek,rt5658" },
+	{ .compatible = "realtek,rt5659" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5659_of_match);
diff --git a/sound/soc/codecs/rt5660.c b/sound/soc/codecs/rt5660.c
index ab33087e3ab2..9513aed57bc6 100644
--- a/sound/soc/codecs/rt5660.c
+++ b/sound/soc/codecs/rt5660.c
@@ -1240,7 +1240,7 @@ MODULE_DEVICE_TABLE(i2c, rt5660_i2c_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id rt5660_of_match[] = {
-	{ .compatible = "realtek,rt5660", },
+	{ .compatible = "realtek,rt5660" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5660_of_match);
diff --git a/sound/soc/codecs/rt5663.c b/sound/soc/codecs/rt5663.c
index 837d0e99e10a..31518ea90f92 100644
--- a/sound/soc/codecs/rt5663.c
+++ b/sound/soc/codecs/rt5663.c
@@ -3335,7 +3335,7 @@ MODULE_DEVICE_TABLE(i2c, rt5663_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id rt5663_of_match[] = {
-	{ .compatible = "realtek,rt5663", },
+	{ .compatible = "realtek,rt5663" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5663_of_match);
diff --git a/sound/soc/codecs/rt5665.c b/sound/soc/codecs/rt5665.c
index 69703c49fb81..df1b878c436b 100644
--- a/sound/soc/codecs/rt5665.c
+++ b/sound/soc/codecs/rt5665.c
@@ -4849,8 +4849,8 @@ static void rt5665_i2c_remove(struct i2c_client *client)
 
 #ifdef CONFIG_OF
 static const struct of_device_id rt5665_of_match[] = {
-	{.compatible = "realtek,rt5665"},
-	{.compatible = "realtek,rt5666"},
+	{ .compatible = "realtek,rt5665" },
+	{ .compatible = "realtek,rt5666" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5665_of_match);
diff --git a/sound/soc/codecs/rt5668.c b/sound/soc/codecs/rt5668.c
index 95997dda0df6..b8b6af0fea8c 100644
--- a/sound/soc/codecs/rt5668.c
+++ b/sound/soc/codecs/rt5668.c
@@ -2613,7 +2613,7 @@ static void rt5668_i2c_shutdown(struct i2c_client *client)
 
 #ifdef CONFIG_OF
 static const struct of_device_id rt5668_of_match[] = {
-	{.compatible = "realtek,rt5668b"},
+	{ .compatible = "realtek,rt5668b" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5668_of_match);
diff --git a/sound/soc/codecs/rt5677-spi.c b/sound/soc/codecs/rt5677-spi.c
index 4b7e159f0778..f2f769b3ee4a 100644
--- a/sound/soc/codecs/rt5677-spi.c
+++ b/sound/soc/codecs/rt5677-spi.c
@@ -637,7 +637,7 @@ MODULE_DEVICE_TABLE(acpi, rt5677_spi_acpi_id);
 
 static const struct spi_device_id rt5677_spi_ids[] = {
 	{ .name = "rt5677" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, rt5677_spi_ids);
 
diff --git a/sound/soc/codecs/rt5682-i2c.c b/sound/soc/codecs/rt5682-i2c.c
index 7a31b64a498c..17a792a9d52d 100644
--- a/sound/soc/codecs/rt5682-i2c.c
+++ b/sound/soc/codecs/rt5682-i2c.c
@@ -311,7 +311,7 @@ static void rt5682_i2c_remove(struct i2c_client *client)
 }
 
 static const struct of_device_id rt5682_of_match[] = {
-	{.compatible = "realtek,rt5682i"},
+	{ .compatible = "realtek,rt5682i" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5682_of_match);
diff --git a/sound/soc/codecs/rt5682s.c b/sound/soc/codecs/rt5682s.c
index 18bbb02676a1..b5ff366c5e2c 100644
--- a/sound/soc/codecs/rt5682s.c
+++ b/sound/soc/codecs/rt5682s.c
@@ -3340,14 +3340,14 @@ static void rt5682s_i2c_remove(struct i2c_client *client)
 }
 
 static const struct of_device_id rt5682s_of_match[] = {
-	{.compatible = "realtek,rt5682s"},
-	{},
+	{ .compatible = "realtek,rt5682s" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rt5682s_of_match);
 
 static const struct acpi_device_id rt5682s_acpi_match[] = {
 	{ .id = "RTL5682" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt5682s_acpi_match);
 
diff --git a/sound/soc/codecs/rt9120.c b/sound/soc/codecs/rt9120.c
index aad752f60786..7e291f78ccf8 100644
--- a/sound/soc/codecs/rt9120.c
+++ b/sound/soc/codecs/rt9120.c
@@ -642,7 +642,7 @@ static const struct dev_pm_ops rt9120_pm_ops = {
 };
 
 static const struct of_device_id rt9120_device_table[] = {
-	{ .compatible = "richtek,rt9120", },
+	{ .compatible = "richtek,rt9120" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, rt9120_device_table);
diff --git a/sound/soc/codecs/rt9123.c b/sound/soc/codecs/rt9123.c
index 7ed41388c863..3436e92975d6 100644
--- a/sound/soc/codecs/rt9123.c
+++ b/sound/soc/codecs/rt9123.c
@@ -483,7 +483,7 @@ static const struct dev_pm_ops rt9123_dev_pm_ops = {
 #ifdef CONFIG_OF
 static const struct of_device_id rt9123_device_id[] = {
 	{ .compatible = "richtek,rt9123" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rt9123_device_id);
 #endif
@@ -491,7 +491,7 @@ MODULE_DEVICE_TABLE(of, rt9123_device_id);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt9123_acpi_match[] = {
 	{ .id = "RT9123" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt9123_acpi_match);
 #endif
diff --git a/sound/soc/codecs/rt9123p.c b/sound/soc/codecs/rt9123p.c
index 6da0fc20cc1e..5c98a5162edf 100644
--- a/sound/soc/codecs/rt9123p.c
+++ b/sound/soc/codecs/rt9123p.c
@@ -142,7 +142,7 @@ static int rt9123p_platform_probe(struct platform_device *pdev)
 #ifdef CONFIG_OF
 static const struct of_device_id rt9123p_device_id[] = {
 	{ .compatible = "richtek,rt9123p" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rt9123p_device_id);
 #endif
@@ -150,7 +150,7 @@ MODULE_DEVICE_TABLE(of, rt9123p_device_id);
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id rt9123p_acpi_match[] = {
 	{ .id = "RT9123P" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, rt9123p_acpi_match);
 #endif
diff --git a/sound/soc/codecs/rtq9124.c b/sound/soc/codecs/rtq9124.c
index 19ccca4738d0..92b258239dcb 100644
--- a/sound/soc/codecs/rtq9124.c
+++ b/sound/soc/codecs/rtq9124.c
@@ -531,7 +531,7 @@ static const struct dev_pm_ops rtq9124_dev_pm_ops = {
 #ifdef CONFIG_OF
 static const struct of_device_id rtq9124_device_id[] = {
 	{ .compatible = "richtek,rtq9124" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rtq9124_device_id);
 #endif
diff --git a/sound/soc/codecs/rtq9128.c b/sound/soc/codecs/rtq9128.c
index 8635ccba39a5..0fc0744585f2 100644
--- a/sound/soc/codecs/rtq9128.c
+++ b/sound/soc/codecs/rtq9128.c
@@ -879,7 +879,7 @@ static const struct dev_pm_ops rtq9128_pm_ops = {
 
 static const struct of_device_id rtq9128_device_table[] = {
 	{ .compatible = "richtek,rtq9128" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rtq9128_device_table);
 
diff --git a/sound/soc/codecs/sgtl5000.c b/sound/soc/codecs/sgtl5000.c
index c4f6c60bc5b5..cd97770ba6d4 100644
--- a/sound/soc/codecs/sgtl5000.c
+++ b/sound/soc/codecs/sgtl5000.c
@@ -1823,11 +1823,10 @@ static const struct i2c_device_id sgtl5000_id[] = {
 	{ .name = "sgtl5000" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, sgtl5000_id);
 
 static const struct of_device_id sgtl5000_dt_ids[] = {
-	{ .compatible = "fsl,sgtl5000", },
+	{ .compatible = "fsl,sgtl5000" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, sgtl5000_dt_ids);
diff --git a/sound/soc/codecs/simple-amplifier.c b/sound/soc/codecs/simple-amplifier.c
index 0df04c6cf386..2a8d12faaeed 100644
--- a/sound/soc/codecs/simple-amplifier.c
+++ b/sound/soc/codecs/simple-amplifier.c
@@ -949,10 +949,10 @@ static const struct simple_amp_data simple_audio_stereo_pga_data = {
 };
 
 static const struct of_device_id simple_amp_ids[] = {
-	{ .compatible = "dioo,dio2125",		  .data = &simple_audio_amplifier_data},
-	{ .compatible = "simple-audio-amplifier", .data = &simple_audio_amplifier_data},
-	{ .compatible = "gpio-audio-amp-mono",	  .data = &simple_audio_mono_pga_data},
-	{ .compatible = "gpio-audio-amp-stereo",  .data = &simple_audio_stereo_pga_data},
+	{ .compatible = "dioo,dio2125",		  .data = &simple_audio_amplifier_data },
+	{ .compatible = "simple-audio-amplifier", .data = &simple_audio_amplifier_data },
+	{ .compatible = "gpio-audio-amp-mono",	  .data = &simple_audio_mono_pga_data },
+	{ .compatible = "gpio-audio-amp-stereo",  .data = &simple_audio_stereo_pga_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, simple_amp_ids);
diff --git a/sound/soc/codecs/simple-mux.c b/sound/soc/codecs/simple-mux.c
index 2a2722dbc3a3..7d5721247026 100644
--- a/sound/soc/codecs/simple-mux.c
+++ b/sound/soc/codecs/simple-mux.c
@@ -171,7 +171,7 @@ static int simple_mux_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id simple_mux_ids[] = {
-	{ .compatible = "simple-audio-mux", },
+	{ .compatible = "simple-audio-mux" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, simple_mux_ids);
diff --git a/sound/soc/codecs/sma1303.c b/sound/soc/codecs/sma1303.c
index 5768e7639031..b34e37cb93a1 100644
--- a/sound/soc/codecs/sma1303.c
+++ b/sound/soc/codecs/sma1303.c
@@ -1801,7 +1801,7 @@ static const struct i2c_device_id sma1303_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, sma1303_i2c_id);
 
 static const struct of_device_id sma1303_of_match[] = {
-	{ .compatible = "irondevice,sma1303", },
+	{ .compatible = "irondevice,sma1303" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, sma1303_of_match);
diff --git a/sound/soc/codecs/sma1307.c b/sound/soc/codecs/sma1307.c
index e24d9d19f4f0..f177c741f48e 100644
--- a/sound/soc/codecs/sma1307.c
+++ b/sound/soc/codecs/sma1307.c
@@ -2038,7 +2038,6 @@ static const struct i2c_device_id sma1307_i2c_id[] = {
 	{ .name = "sma1307aq" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, sma1307_i2c_id);
 
 static const struct of_device_id sma1307_of_match[] = {
diff --git a/sound/soc/codecs/spdif_receiver.c b/sound/soc/codecs/spdif_receiver.c
index c9766979b1d7..78cb249d9d56 100644
--- a/sound/soc/codecs/spdif_receiver.c
+++ b/sound/soc/codecs/spdif_receiver.c
@@ -66,7 +66,7 @@ static int spdif_dir_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id spdif_dir_dt_ids[] = {
-	{ .compatible = "linux,spdif-dir", },
+	{ .compatible = "linux,spdif-dir" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, spdif_dir_dt_ids);
diff --git a/sound/soc/codecs/spdif_transmitter.c b/sound/soc/codecs/spdif_transmitter.c
index 2409fd834f84..973b7b229f45 100644
--- a/sound/soc/codecs/spdif_transmitter.c
+++ b/sound/soc/codecs/spdif_transmitter.c
@@ -66,7 +66,7 @@ static int spdif_dit_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id spdif_dit_dt_ids[] = {
-	{ .compatible = "linux,spdif-dit", },
+	{ .compatible = "linux,spdif-dit" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, spdif_dit_dt_ids);
diff --git a/sound/soc/codecs/src4xxx-i2c.c b/sound/soc/codecs/src4xxx-i2c.c
index f1e5fc949926..812e367c129b 100644
--- a/sound/soc/codecs/src4xxx-i2c.c
+++ b/sound/soc/codecs/src4xxx-i2c.c
@@ -24,7 +24,7 @@ static const struct i2c_device_id src4xxx_i2c_ids[] = {
 MODULE_DEVICE_TABLE(i2c, src4xxx_i2c_ids);
 
 static const struct of_device_id src4xxx_of_match[] = {
-	{ .compatible = "ti,src4392", },
+	{ .compatible = "ti,src4392" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, src4xxx_of_match);
diff --git a/sound/soc/codecs/ssm2305.c b/sound/soc/codecs/ssm2305.c
index c71623078494..dd2a2c0fc76e 100644
--- a/sound/soc/codecs/ssm2305.c
+++ b/sound/soc/codecs/ssm2305.c
@@ -78,7 +78,7 @@ static int ssm2305_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id ssm2305_of_match[] = {
-	{ .compatible = "adi,ssm2305", },
+	{ .compatible = "adi,ssm2305" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ssm2305_of_match);
diff --git a/sound/soc/codecs/ssm2518.c b/sound/soc/codecs/ssm2518.c
index 16d26baa440f..66de000c019d 100644
--- a/sound/soc/codecs/ssm2518.c
+++ b/sound/soc/codecs/ssm2518.c
@@ -800,7 +800,7 @@ static int ssm2518_i2c_probe(struct i2c_client *i2c)
 
 #ifdef CONFIG_OF
 static const struct of_device_id ssm2518_dt_ids[] = {
-	{ .compatible = "adi,ssm2518", },
+	{ .compatible = "adi,ssm2518" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ssm2518_dt_ids);
diff --git a/sound/soc/codecs/ssm2602-i2c.c b/sound/soc/codecs/ssm2602-i2c.c
index 23570d0a2f53..04d591f9dc5b 100644
--- a/sound/soc/codecs/ssm2602-i2c.c
+++ b/sound/soc/codecs/ssm2602-i2c.c
@@ -34,9 +34,9 @@ static const struct i2c_device_id ssm2602_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, ssm2602_i2c_id);
 
 static const struct of_device_id ssm2602_of_match[] = {
-	{ .compatible = "adi,ssm2602", },
-	{ .compatible = "adi,ssm2603", },
-	{ .compatible = "adi,ssm2604", },
+	{ .compatible = "adi,ssm2602" },
+	{ .compatible = "adi,ssm2603" },
+	{ .compatible = "adi,ssm2604" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ssm2602_of_match);
diff --git a/sound/soc/codecs/ssm2602-spi.c b/sound/soc/codecs/ssm2602-spi.c
index bb49fb6b62ad..dbd96ac37cc0 100644
--- a/sound/soc/codecs/ssm2602-spi.c
+++ b/sound/soc/codecs/ssm2602-spi.c
@@ -20,7 +20,7 @@ static int ssm2602_spi_probe(struct spi_device *spi)
 }
 
 static const struct of_device_id ssm2602_of_match[] = {
-	{ .compatible = "adi,ssm2602", },
+	{ .compatible = "adi,ssm2602" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ssm2602_of_match);
diff --git a/sound/soc/codecs/ssm3515.c b/sound/soc/codecs/ssm3515.c
index 8dafcaf30446..7f410c62f82c 100644
--- a/sound/soc/codecs/ssm3515.c
+++ b/sound/soc/codecs/ssm3515.c
@@ -440,7 +440,7 @@ static int ssm3515_i2c_probe(struct i2c_client *client)
 
 static const struct of_device_id ssm3515_of_match[] = {
 	{ .compatible = "adi,ssm3515" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ssm3515_of_match);
 
diff --git a/sound/soc/codecs/ssm4567.c b/sound/soc/codecs/ssm4567.c
index bb7f1512de49..6c08f434c4f9 100644
--- a/sound/soc/codecs/ssm4567.c
+++ b/sound/soc/codecs/ssm4567.c
@@ -492,7 +492,7 @@ MODULE_DEVICE_TABLE(i2c, ssm4567_i2c_ids);
 
 #ifdef CONFIG_OF
 static const struct of_device_id ssm4567_of_match[] = {
-	{ .compatible = "adi,ssm4567", },
+	{ .compatible = "adi,ssm4567" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ssm4567_of_match);
@@ -502,7 +502,7 @@ MODULE_DEVICE_TABLE(of, ssm4567_of_match);
 
 static const struct acpi_device_id ssm4567_acpi_match[] = {
 	{ .id = "INT343B" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, ssm4567_acpi_match);
 
diff --git a/sound/soc/codecs/sta32x.c b/sound/soc/codecs/sta32x.c
index 0d65912ecd10..e39b0e2989b3 100644
--- a/sound/soc/codecs/sta32x.c
+++ b/sound/soc/codecs/sta32x.c
@@ -1088,7 +1088,7 @@ static const struct regmap_config sta32x_regmap = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id st32x_dt_ids[] = {
-	{ .compatible = "st,sta32x", },
+	{ .compatible = "st,sta32x" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, st32x_dt_ids);
diff --git a/sound/soc/codecs/sta350.c b/sound/soc/codecs/sta350.c
index a0afc199abe1..4633bed766ac 100644
--- a/sound/soc/codecs/sta350.c
+++ b/sound/soc/codecs/sta350.c
@@ -1079,7 +1079,7 @@ static const struct regmap_config sta350_regmap = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id st350_dt_ids[] = {
-	{ .compatible = "st,sta350", },
+	{ .compatible = "st,sta350" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, st350_dt_ids);
diff --git a/sound/soc/codecs/sta529.c b/sound/soc/codecs/sta529.c
index d89a49ea9b9f..5ef64cceefc7 100644
--- a/sound/soc/codecs/sta529.c
+++ b/sound/soc/codecs/sta529.c
@@ -374,7 +374,7 @@ static const struct i2c_device_id sta529_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, sta529_i2c_id);
 
 static const struct of_device_id sta529_of_match[] = {
-	{ .compatible = "st,sta529", },
+	{ .compatible = "st,sta529" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, sta529_of_match);
diff --git a/sound/soc/codecs/sti-sas.c b/sound/soc/codecs/sti-sas.c
index f9f0b681118f..7a830e566ace 100644
--- a/sound/soc/codecs/sti-sas.c
+++ b/sound/soc/codecs/sti-sas.c
@@ -395,7 +395,7 @@ static const struct of_device_id sti_sas_dev_match[] = {
 		.compatible = "st,stih407-sas-codec",
 		.data = &stih407_data,
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sti_sas_dev_match);
 
diff --git a/sound/soc/codecs/tas2552.c b/sound/soc/codecs/tas2552.c
index 7fda383043ed..b589d526391e 100644
--- a/sound/soc/codecs/tas2552.c
+++ b/sound/soc/codecs/tas2552.c
@@ -774,8 +774,8 @@ MODULE_DEVICE_TABLE(i2c, tas2552_id);
 
 #if IS_ENABLED(CONFIG_OF)
 static const struct of_device_id tas2552_of_match[] = {
-	{ .compatible = "ti,tas2552", },
-	{},
+	{ .compatible = "ti,tas2552" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tas2552_of_match);
 #endif
diff --git a/sound/soc/codecs/tas2562.c b/sound/soc/codecs/tas2562.c
index 038e89bc708e..e2ac49a25785 100644
--- a/sound/soc/codecs/tas2562.c
+++ b/sound/soc/codecs/tas2562.c
@@ -786,10 +786,10 @@ static int tas2562_probe(struct i2c_client *client)
 
 #ifdef CONFIG_OF
 static const struct of_device_id tas2562_of_match[] = {
-	{ .compatible = "ti,tas2562", },
-	{ .compatible = "ti,tas2564", },
-	{ .compatible = "ti,tas2110", },
-	{ },
+	{ .compatible = "ti,tas2562" },
+	{ .compatible = "ti,tas2564" },
+	{ .compatible = "ti,tas2110" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tas2562_of_match);
 #endif
diff --git a/sound/soc/codecs/tas2764.c b/sound/soc/codecs/tas2764.c
index 17b993883185..5cc755008a6b 100644
--- a/sound/soc/codecs/tas2764.c
+++ b/sound/soc/codecs/tas2764.c
@@ -1056,7 +1056,7 @@ MODULE_DEVICE_TABLE(i2c, tas2764_i2c_id);
 static const struct of_device_id tas2764_of_match[] = {
 	{ .compatible = "ti,tas2764",  .data = (void *)DEVID_TAS2764 },
 	{ .compatible = "ti,sn012776", .data = (void *)DEVID_SN012776 },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tas2764_of_match);
 #endif
diff --git a/sound/soc/codecs/tas2770.c b/sound/soc/codecs/tas2770.c
index 96c4e3daffd9..d81fa3ec7a1e 100644
--- a/sound/soc/codecs/tas2770.c
+++ b/sound/soc/codecs/tas2770.c
@@ -986,7 +986,7 @@ MODULE_DEVICE_TABLE(i2c, tas2770_i2c_id);
 #if defined(CONFIG_OF)
 static const struct of_device_id tas2770_of_match[] = {
 	{ .compatible = "ti,tas2770" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tas2770_of_match);
 #endif
diff --git a/sound/soc/codecs/tas2780.c b/sound/soc/codecs/tas2780.c
index ca6beb41375c..32f1b198740d 100644
--- a/sound/soc/codecs/tas2780.c
+++ b/sound/soc/codecs/tas2780.c
@@ -638,7 +638,7 @@ MODULE_DEVICE_TABLE(i2c, tas2780_i2c_id);
 #if defined(CONFIG_OF)
 static const struct of_device_id tas2780_of_match[] = {
 	{ .compatible = "ti,tas2780" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tas2780_of_match);
 #endif
diff --git a/sound/soc/codecs/tas2781-i2c.c b/sound/soc/codecs/tas2781-i2c.c
index 89cb43b6dd3a..2bf4d55bb9ac 100644
--- a/sound/soc/codecs/tas2781-i2c.c
+++ b/sound/soc/codecs/tas2781-i2c.c
@@ -150,7 +150,7 @@ static const struct of_device_id tasdevice_of_match[] = {
 	{ .compatible = "ti,tas5830", .data = &tasdevice_id[TAS5830] },
 	{ .compatible = "ti,tas5832", .data = &tasdevice_id[TAS5832] },
 	{ .compatible = "ti,tas8501", .data = &tasdevice_id[TAS8501] },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tasdevice_of_match);
 
@@ -2521,9 +2521,8 @@ static const struct acpi_device_id tasdevice_acpi_match[] = {
 	{ .id = "TXNW5828", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5828] },
 	{ .id = "TXNW5830", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5830] },
 	{ .id = "TXNW5832", .driver_data = (kernel_ulong_t)&tasdevice_id[TAS5832] },
-	{},
+	{ }
 };
-
 MODULE_DEVICE_TABLE(acpi, tasdevice_acpi_match);
 
 static struct i2c_driver tasdevice_i2c_driver = {
diff --git a/sound/soc/codecs/tas5086.c b/sound/soc/codecs/tas5086.c
index 91ecb5977a79..68b1ed3674e3 100644
--- a/sound/soc/codecs/tas5086.c
+++ b/sound/soc/codecs/tas5086.c
@@ -814,7 +814,7 @@ static int tas5086_soc_resume(struct snd_soc_component *component)
 
 #ifdef CONFIG_OF
 static const struct of_device_id tas5086_dt_ids[] = {
-	{ .compatible = "ti,tas5086", },
+	{ .compatible = "ti,tas5086" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tas5086_dt_ids);
diff --git a/sound/soc/codecs/tas571x.c b/sound/soc/codecs/tas571x.c
index 48b0a0d1deb2..40aee9452a97 100644
--- a/sound/soc/codecs/tas571x.c
+++ b/sound/soc/codecs/tas571x.c
@@ -1059,13 +1059,13 @@ static void tas571x_i2c_remove(struct i2c_client *client)
 }
 
 static const struct of_device_id tas571x_of_match[] = {
-	{ .compatible = "ti,tas5707", .data = &tas5707_chip, },
-	{ .compatible = "ti,tas5711", .data = &tas5711_chip, },
-	{ .compatible = "ti,tas5717", .data = &tas5717_chip, },
-	{ .compatible = "ti,tas5719", .data = &tas5717_chip, },
-	{ .compatible = "ti,tas5721", .data = &tas5721_chip, },
-	{ .compatible = "ti,tas5733", .data = &tas5733_chip, },
-	{ .compatible = "ti,tas5753", .data = &tas5753_chip, },
+	{ .compatible = "ti,tas5707", .data = &tas5707_chip },
+	{ .compatible = "ti,tas5711", .data = &tas5711_chip },
+	{ .compatible = "ti,tas5717", .data = &tas5717_chip },
+	{ .compatible = "ti,tas5719", .data = &tas5717_chip },
+	{ .compatible = "ti,tas5721", .data = &tas5721_chip },
+	{ .compatible = "ti,tas5733", .data = &tas5733_chip },
+	{ .compatible = "ti,tas5753", .data = &tas5753_chip },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tas571x_of_match);
diff --git a/sound/soc/codecs/tas5720.c b/sound/soc/codecs/tas5720.c
index e4528b9a4494..68b664597046 100644
--- a/sound/soc/codecs/tas5720.c
+++ b/sound/soc/codecs/tas5720.c
@@ -812,10 +812,10 @@ static int tas5720_probe(struct i2c_client *client)
 
 #if IS_ENABLED(CONFIG_OF)
 static const struct of_device_id tas5720_of_match[] = {
-	{ .compatible = "ti,tas5720", },
-	{ .compatible = "ti,tas5720a-q1", },
-	{ .compatible = "ti,tas5722", },
-	{ },
+	{ .compatible = "ti,tas5720" },
+	{ .compatible = "ti,tas5720a-q1" },
+	{ .compatible = "ti,tas5722" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tas5720_of_match);
 #endif
diff --git a/sound/soc/codecs/tas5805m.c b/sound/soc/codecs/tas5805m.c
index 39b219867e67..8b1a25182909 100644
--- a/sound/soc/codecs/tas5805m.c
+++ b/sound/soc/codecs/tas5805m.c
@@ -577,7 +577,7 @@ MODULE_DEVICE_TABLE(i2c, tas5805m_i2c_id);
 
 #if IS_ENABLED(CONFIG_OF)
 static const struct of_device_id tas5805m_of_match[] = {
-	{ .compatible = "ti,tas5805m", },
+	{ .compatible = "ti,tas5805m" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tas5805m_of_match);
diff --git a/sound/soc/codecs/tas6424.c b/sound/soc/codecs/tas6424.c
index 5e42e0e3f194..a41f1cf1d5b5 100644
--- a/sound/soc/codecs/tas6424.c
+++ b/sound/soc/codecs/tas6424.c
@@ -685,8 +685,8 @@ static const struct regmap_config tas6424_regmap_config = {
 
 #if IS_ENABLED(CONFIG_OF)
 static const struct of_device_id tas6424_of_ids[] = {
-	{ .compatible = "ti,tas6424", },
-	{ },
+	{ .compatible = "ti,tas6424" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tas6424_of_ids);
 #endif
diff --git a/sound/soc/codecs/tda7419.c b/sound/soc/codecs/tda7419.c
index 9e47dcfe68ce..ed6e45b3c703 100644
--- a/sound/soc/codecs/tda7419.c
+++ b/sound/soc/codecs/tda7419.c
@@ -619,7 +619,7 @@ MODULE_DEVICE_TABLE(i2c, tda7419_i2c_id);
 
 static const struct of_device_id tda7419_of_match[] = {
 	{ .compatible = "st,tda7419" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tda7419_of_match);
 
diff --git a/sound/soc/codecs/tfa9879.c b/sound/soc/codecs/tfa9879.c
index 70b306d8679e..514fb69125cb 100644
--- a/sound/soc/codecs/tfa9879.c
+++ b/sound/soc/codecs/tfa9879.c
@@ -311,7 +311,7 @@ static const struct i2c_device_id tfa9879_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, tfa9879_i2c_id);
 
 static const struct of_device_id tfa9879_of_match[] = {
-	{ .compatible = "nxp,tfa9879", },
+	{ .compatible = "nxp,tfa9879" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tfa9879_of_match);
diff --git a/sound/soc/codecs/tlv320adc3xxx.c b/sound/soc/codecs/tlv320adc3xxx.c
index 286c5f4caf9f..a1d8ed250448 100644
--- a/sound/soc/codecs/tlv320adc3xxx.c
+++ b/sound/soc/codecs/tlv320adc3xxx.c
@@ -1505,9 +1505,9 @@ static void adc3xxx_i2c_remove(struct i2c_client *client)
 }
 
 static const struct of_device_id tlv320adc3xxx_of_match[] = {
-	{ .compatible = "ti,tlv320adc3001", },
-	{ .compatible = "ti,tlv320adc3101", },
-	{},
+	{ .compatible = "ti,tlv320adc3001" },
+	{ .compatible = "ti,tlv320adc3101" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tlv320adc3xxx_of_match);
 
diff --git a/sound/soc/codecs/tlv320adcx140.c b/sound/soc/codecs/tlv320adcx140.c
index e9d43c1c4267..28134f39a320 100644
--- a/sound/soc/codecs/tlv320adcx140.c
+++ b/sound/soc/codecs/tlv320adcx140.c
@@ -1259,7 +1259,7 @@ static const struct of_device_id tlv320adcx140_of_match[] = {
 	{ .compatible = "ti,tlv320adc3140" },
 	{ .compatible = "ti,tlv320adc5140" },
 	{ .compatible = "ti,tlv320adc6140" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tlv320adcx140_of_match);
 #endif
diff --git a/sound/soc/codecs/tlv320aic23-i2c.c b/sound/soc/codecs/tlv320aic23-i2c.c
index 2f928ae23887..6c469d2a2638 100644
--- a/sound/soc/codecs/tlv320aic23-i2c.c
+++ b/sound/soc/codecs/tlv320aic23-i2c.c
@@ -31,12 +31,11 @@ static const struct i2c_device_id tlv320aic23_id[] = {
 	{ .name = "tlv320aic23" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, tlv320aic23_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id tlv320aic23_of_match[] = {
-	{ .compatible = "ti,tlv320aic23", },
+	{ .compatible = "ti,tlv320aic23" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tlv320aic23_of_match);
diff --git a/sound/soc/codecs/tlv320aic31xx.c b/sound/soc/codecs/tlv320aic31xx.c
index 1390a33c6c02..88cac091905d 100644
--- a/sound/soc/codecs/tlv320aic31xx.c
+++ b/sound/soc/codecs/tlv320aic31xx.c
@@ -1473,7 +1473,7 @@ static const struct of_device_id tlv320aic31xx_of_match[] = {
 	{ .compatible = "ti,tlv320aic3111" },
 	{ .compatible = "ti,tlv320dac3100" },
 	{ .compatible = "ti,tlv320dac3101" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tlv320aic31xx_of_match);
 #endif /* CONFIG_OF */
diff --git a/sound/soc/codecs/tlv320aic3x-i2c.c b/sound/soc/codecs/tlv320aic3x-i2c.c
index 71528ad3a3b6..50856c97e862 100644
--- a/sound/soc/codecs/tlv320aic3x-i2c.c
+++ b/sound/soc/codecs/tlv320aic3x-i2c.c
@@ -46,12 +46,12 @@ static void aic3x_i2c_remove(struct i2c_client *i2c)
 }
 
 static const struct of_device_id aic3x_of_id[] = {
-	{ .compatible = "ti,tlv320aic3x", },
+	{ .compatible = "ti,tlv320aic3x" },
 	{ .compatible = "ti,tlv320aic33" },
 	{ .compatible = "ti,tlv320aic3007" },
 	{ .compatible = "ti,tlv320aic3104" },
 	{ .compatible = "ti,tlv320aic3106" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, aic3x_of_id);
 
diff --git a/sound/soc/codecs/tlv320aic3x-spi.c b/sound/soc/codecs/tlv320aic3x-spi.c
index 44c762d75a3a..53f7729f68e3 100644
--- a/sound/soc/codecs/tlv320aic3x-spi.c
+++ b/sound/soc/codecs/tlv320aic3x-spi.c
@@ -51,12 +51,12 @@ static const struct spi_device_id aic3x_spi_id[] = {
 MODULE_DEVICE_TABLE(spi, aic3x_spi_id);
 
 static const struct of_device_id aic3x_of_id[] = {
-	{ .compatible = "ti,tlv320aic3x", },
+	{ .compatible = "ti,tlv320aic3x" },
 	{ .compatible = "ti,tlv320aic33" },
 	{ .compatible = "ti,tlv320aic3007" },
 	{ .compatible = "ti,tlv320aic3104" },
 	{ .compatible = "ti,tlv320aic3106" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, aic3x_of_id);
 
diff --git a/sound/soc/codecs/tlv320dac33.c b/sound/soc/codecs/tlv320dac33.c
index 8730bfc59f12..874b8cc4901f 100644
--- a/sound/soc/codecs/tlv320dac33.c
+++ b/sound/soc/codecs/tlv320dac33.c
@@ -1534,7 +1534,7 @@ static void dac33_i2c_remove(struct i2c_client *client)
 
 static const struct i2c_device_id tlv320dac33_i2c_id[] = {
 	{ .name = "tlv320dac33" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, tlv320dac33_i2c_id);
 
diff --git a/sound/soc/codecs/tpa6130a2.c b/sound/soc/codecs/tpa6130a2.c
index ac9ef8fd67d7..3a496c164eb1 100644
--- a/sound/soc/codecs/tpa6130a2.c
+++ b/sound/soc/codecs/tpa6130a2.c
@@ -284,9 +284,9 @@ static int tpa6130a2_probe(struct i2c_client *client)
 
 #if IS_ENABLED(CONFIG_OF)
 static const struct of_device_id tpa6130a2_of_match[] = {
-	{ .compatible = "ti,tpa6130a2", },
+	{ .compatible = "ti,tpa6130a2" },
 	{ .compatible = "ti,tpa6140a2" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tpa6130a2_of_match);
 #endif
diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index 756d97242899..0da8895a6ec9 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -430,7 +430,7 @@ MODULE_DEVICE_TABLE(i2c, ts3a227e_i2c_ids);
 
 #ifdef CONFIG_OF
 static const struct of_device_id ts3a227e_of_match[] = {
-	{ .compatible = "ti,ts3a227e", },
+	{ .compatible = "ti,ts3a227e" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ts3a227e_of_match);
@@ -439,7 +439,7 @@ MODULE_DEVICE_TABLE(of, ts3a227e_of_match);
 #ifdef CONFIG_ACPI
 static struct acpi_device_id ts3a227e_acpi_match[] = {
 	{ .id = "104C227E" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, ts3a227e_acpi_match);
 #endif
diff --git a/sound/soc/codecs/tscs42xx.c b/sound/soc/codecs/tscs42xx.c
index 993233b0fd1e..157395094c58 100644
--- a/sound/soc/codecs/tscs42xx.c
+++ b/sound/soc/codecs/tscs42xx.c
@@ -1467,8 +1467,8 @@ static const struct i2c_device_id tscs42xx_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, tscs42xx_i2c_id);
 
 static const struct of_device_id tscs42xx_of_match[] = {
-	{ .compatible = "tempo,tscs42A1", },
-	{ .compatible = "tempo,tscs42A2", },
+	{ .compatible = "tempo,tscs42A1" },
+	{ .compatible = "tempo,tscs42A2" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tscs42xx_of_match);
diff --git a/sound/soc/codecs/tscs454.c b/sound/soc/codecs/tscs454.c
index 494170746a1a..9df7b8bd97aa 100644
--- a/sound/soc/codecs/tscs454.c
+++ b/sound/soc/codecs/tscs454.c
@@ -3452,7 +3452,7 @@ static const struct i2c_device_id tscs454_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, tscs454_i2c_id);
 
 static const struct of_device_id tscs454_of_match[] = {
-	{ .compatible = "tempo,tscs454", },
+	{ .compatible = "tempo,tscs454" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tscs454_of_match);
diff --git a/sound/soc/codecs/uda1380.c b/sound/soc/codecs/uda1380.c
index d2a64740d5df..57256a77f221 100644
--- a/sound/soc/codecs/uda1380.c
+++ b/sound/soc/codecs/uda1380.c
@@ -818,7 +818,7 @@ static const struct i2c_device_id uda1380_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, uda1380_i2c_id);
 
 static const struct of_device_id uda1380_of_match[] = {
-	{ .compatible = "nxp,uda1380", },
+	{ .compatible = "nxp,uda1380" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, uda1380_of_match);
diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584b5e..e9ffcf76bc07 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -3528,7 +3528,7 @@ static void wcd938x_remove(struct platform_device *pdev)
 static const struct of_device_id wcd938x_dt_match[] = {
 	{ .compatible = "qcom,wcd9380-codec" },
 	{ .compatible = "qcom,wcd9385-codec" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, wcd938x_dt_match);
 #endif
diff --git a/sound/soc/codecs/wcd939x.c b/sound/soc/codecs/wcd939x.c
index fd29c8119a76..80334d2a574a 100644
--- a/sound/soc/codecs/wcd939x.c
+++ b/sound/soc/codecs/wcd939x.c
@@ -3618,7 +3618,7 @@ static void wcd939x_remove(struct platform_device *pdev)
 static const struct of_device_id wcd939x_dt_match[] = {
 	{ .compatible = "qcom,wcd9390-codec" },
 	{ .compatible = "qcom,wcd9395-codec" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, wcd939x_dt_match);
 #endif
diff --git a/sound/soc/codecs/wm8510.c b/sound/soc/codecs/wm8510.c
index 8f9177ed1a5d..0ec3ed06b976 100644
--- a/sound/soc/codecs/wm8510.c
+++ b/sound/soc/codecs/wm8510.c
@@ -608,7 +608,7 @@ static const struct snd_soc_component_driver soc_component_dev_wm8510 = {
 
 static const struct of_device_id wm8510_of_match[] = {
 	{ .compatible = "wlf,wm8510" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8510_of_match);
 
diff --git a/sound/soc/codecs/wm8523.c b/sound/soc/codecs/wm8523.c
index 610282765d57..1667669723f4 100644
--- a/sound/soc/codecs/wm8523.c
+++ b/sound/soc/codecs/wm8523.c
@@ -439,7 +439,7 @@ static const struct snd_soc_component_driver soc_component_dev_wm8523 = {
 
 static const struct of_device_id wm8523_of_match[] = {
 	{ .compatible = "wlf,wm8523" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8523_of_match);
 
diff --git a/sound/soc/codecs/wm8711.c b/sound/soc/codecs/wm8711.c
index eb515a8277c0..99a624cc339d 100644
--- a/sound/soc/codecs/wm8711.c
+++ b/sound/soc/codecs/wm8711.c
@@ -394,7 +394,7 @@ static const struct snd_soc_component_driver soc_component_dev_wm8711 = {
 };
 
 static const struct of_device_id wm8711_of_match[] = {
-	{ .compatible = "wlf,wm8711", },
+	{ .compatible = "wlf,wm8711" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8711_of_match);
diff --git a/sound/soc/codecs/wm8728.c b/sound/soc/codecs/wm8728.c
index 5ede2164374c..55c2ee6dd33f 100644
--- a/sound/soc/codecs/wm8728.c
+++ b/sound/soc/codecs/wm8728.c
@@ -233,7 +233,7 @@ static const struct snd_soc_component_driver soc_component_dev_wm8728 = {
 };
 
 static const struct of_device_id wm8728_of_match[] = {
-	{ .compatible = "wlf,wm8728", },
+	{ .compatible = "wlf,wm8728" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8728_of_match);
diff --git a/sound/soc/codecs/wm8731-i2c.c b/sound/soc/codecs/wm8731-i2c.c
index 52c326115046..928f4a871992 100644
--- a/sound/soc/codecs/wm8731-i2c.c
+++ b/sound/soc/codecs/wm8731-i2c.c
@@ -17,7 +17,7 @@
 
 
 static const struct of_device_id wm8731_of_match[] = {
-	{ .compatible = "wlf,wm8731", },
+	{ .compatible = "wlf,wm8731" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8731_of_match);
diff --git a/sound/soc/codecs/wm8731-spi.c b/sound/soc/codecs/wm8731-spi.c
index fe18eac20b43..064d3f2c2b21 100644
--- a/sound/soc/codecs/wm8731-spi.c
+++ b/sound/soc/codecs/wm8731-spi.c
@@ -16,7 +16,7 @@
 #include "wm8731.h"
 
 static const struct of_device_id wm8731_of_match[] = {
-	{ .compatible = "wlf,wm8731", },
+	{ .compatible = "wlf,wm8731" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8731_of_match);
diff --git a/sound/soc/codecs/wm8737.c b/sound/soc/codecs/wm8737.c
index 10489c557f83..57d75dc99fe3 100644
--- a/sound/soc/codecs/wm8737.c
+++ b/sound/soc/codecs/wm8737.c
@@ -598,10 +598,9 @@ static const struct snd_soc_component_driver soc_component_dev_wm8737 = {
 };
 
 static const struct of_device_id wm8737_of_match[] = {
-	{ .compatible = "wlf,wm8737", },
+	{ .compatible = "wlf,wm8737" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(of, wm8737_of_match);
 
 static const struct regmap_config wm8737_regmap = {
diff --git a/sound/soc/codecs/wm8741.c b/sound/soc/codecs/wm8741.c
index 3fb02447f0f5..a036ab03d008 100644
--- a/sound/soc/codecs/wm8741.c
+++ b/sound/soc/codecs/wm8741.c
@@ -544,7 +544,7 @@ static const struct snd_soc_component_driver soc_component_dev_wm8741 = {
 };
 
 static const struct of_device_id wm8741_of_match[] = {
-	{ .compatible = "wlf,wm8741", },
+	{ .compatible = "wlf,wm8741" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8741_of_match);
diff --git a/sound/soc/codecs/wm8750.c b/sound/soc/codecs/wm8750.c
index d6f2e08adeb5..b1704c0e6002 100644
--- a/sound/soc/codecs/wm8750.c
+++ b/sound/soc/codecs/wm8750.c
@@ -736,8 +736,8 @@ static const struct snd_soc_component_driver soc_component_dev_wm8750 = {
 };
 
 static const struct of_device_id wm8750_of_match[] = {
-	{ .compatible = "wlf,wm8750", },
-	{ .compatible = "wlf,wm8987", },
+	{ .compatible = "wlf,wm8750" },
+	{ .compatible = "wlf,wm8987" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8750_of_match);
@@ -777,7 +777,7 @@ static int wm8750_spi_probe(struct spi_device *spi)
 static const struct spi_device_id wm8750_spi_ids[] = {
 	{ .name = "wm8750" },
 	{ .name = "wm8987" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, wm8750_spi_ids);
 
diff --git a/sound/soc/codecs/wm8753.c b/sound/soc/codecs/wm8753.c
index 86b0477c738b..7aeb3ad1de5f 100644
--- a/sound/soc/codecs/wm8753.c
+++ b/sound/soc/codecs/wm8753.c
@@ -1515,7 +1515,7 @@ static const struct snd_soc_component_driver soc_component_dev_wm8753 = {
 };
 
 static const struct of_device_id wm8753_of_match[] = {
-	{ .compatible = "wlf,wm8753", },
+	{ .compatible = "wlf,wm8753" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8753_of_match);
diff --git a/sound/soc/codecs/wm8770.c b/sound/soc/codecs/wm8770.c
index 6bc725547b24..8d87731fcc76 100644
--- a/sound/soc/codecs/wm8770.c
+++ b/sound/soc/codecs/wm8770.c
@@ -631,7 +631,7 @@ static const struct snd_soc_component_driver soc_component_dev_wm8770 = {
 };
 
 static const struct of_device_id wm8770_of_match[] = {
-	{ .compatible = "wlf,wm8770", },
+	{ .compatible = "wlf,wm8770" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8770_of_match);
diff --git a/sound/soc/codecs/wm8776.c b/sound/soc/codecs/wm8776.c
index 8fcc720859a6..899122f52de8 100644
--- a/sound/soc/codecs/wm8776.c
+++ b/sound/soc/codecs/wm8776.c
@@ -452,7 +452,7 @@ static const struct snd_soc_component_driver soc_component_dev_wm8776 = {
 };
 
 static const struct of_device_id wm8776_of_match[] = {
-	{ .compatible = "wlf,wm8776", },
+	{ .compatible = "wlf,wm8776" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8776_of_match);
diff --git a/sound/soc/codecs/wm8782.c b/sound/soc/codecs/wm8782.c
index 4df5835fc516..8d094e093fe4 100644
--- a/sound/soc/codecs/wm8782.c
+++ b/sound/soc/codecs/wm8782.c
@@ -174,7 +174,7 @@ static int wm8782_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id wm8782_of_match[] = {
-	{ .compatible = "wlf,wm8782", },
+	{ .compatible = "wlf,wm8782" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8782_of_match);
diff --git a/sound/soc/codecs/wm8804-i2c.c b/sound/soc/codecs/wm8804-i2c.c
index e504f1f77435..bd91f939950d 100644
--- a/sound/soc/codecs/wm8804-i2c.c
+++ b/sound/soc/codecs/wm8804-i2c.c
@@ -38,7 +38,7 @@ MODULE_DEVICE_TABLE(i2c, wm8804_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id wm8804_of_match[] = {
-	{ .compatible = "wlf,wm8804", },
+	{ .compatible = "wlf,wm8804" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8804_of_match);
@@ -48,7 +48,7 @@ MODULE_DEVICE_TABLE(of, wm8804_of_match);
 static const struct acpi_device_id wm8804_acpi_match[] = {
 	{ .id = "1AEC8804" }, /* Wolfson PCI ID + part ID */
 	{ .id = "10138804" }, /* Cirrus Logic PCI ID + part ID */
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, wm8804_acpi_match);
 #endif
diff --git a/sound/soc/codecs/wm8804-spi.c b/sound/soc/codecs/wm8804-spi.c
index cf74abfb1a2c..0c46b4886f43 100644
--- a/sound/soc/codecs/wm8804-spi.c
+++ b/sound/soc/codecs/wm8804-spi.c
@@ -30,7 +30,7 @@ static void wm8804_spi_remove(struct spi_device *spi)
 }
 
 static const struct of_device_id wm8804_of_match[] = {
-	{ .compatible = "wlf,wm8804", },
+	{ .compatible = "wlf,wm8804" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8804_of_match);
diff --git a/sound/soc/codecs/wm8903.c b/sound/soc/codecs/wm8903.c
index 9f988e217bbf..cacb61fdae1c 100644
--- a/sound/soc/codecs/wm8903.c
+++ b/sound/soc/codecs/wm8903.c
@@ -2218,8 +2218,8 @@ static void wm8903_i2c_remove(struct i2c_client *client)
 }
 
 static const struct of_device_id wm8903_of_match[] = {
-	{ .compatible = "wlf,wm8903", },
-	{},
+	{ .compatible = "wlf,wm8903" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8903_of_match);
 
diff --git a/sound/soc/codecs/wm8904.c b/sound/soc/codecs/wm8904.c
index ce93195942b4..191a02751f1b 100644
--- a/sound/soc/codecs/wm8904.c
+++ b/sound/soc/codecs/wm8904.c
@@ -2308,9 +2308,8 @@ static const struct of_device_id wm8904_of_match[] = {
 	}, {
 		.compatible = "wlf,wm8912",
 		.data = (void *)WM8912,
-	}, {
-		/* sentinel */
-	}
+	},
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, wm8904_of_match);
 #endif
diff --git a/sound/soc/codecs/wm8940.c b/sound/soc/codecs/wm8940.c
index 43d08d3bd4a1..0c183dd366ee 100644
--- a/sound/soc/codecs/wm8940.c
+++ b/sound/soc/codecs/wm8940.c
@@ -869,7 +869,7 @@ static const struct i2c_device_id wm8940_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, wm8940_i2c_id);
 
 static const struct of_device_id wm8940_of_match[] = {
-	{ .compatible = "wlf,wm8940", },
+	{ .compatible = "wlf,wm8940" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8940_of_match);
diff --git a/sound/soc/codecs/wm8960.c b/sound/soc/codecs/wm8960.c
index c61e83622914..a340b9a0e0ec 100644
--- a/sound/soc/codecs/wm8960.c
+++ b/sound/soc/codecs/wm8960.c
@@ -1570,8 +1570,8 @@ MODULE_DEVICE_TABLE(i2c, wm8960_i2c_id);
 
 #if defined(CONFIG_OF)
 static const struct of_device_id wm8960_of_match[] = {
-       { .compatible = "wlf,wm8960", },
-       { }
+	{ .compatible = "wlf,wm8960" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8960_of_match);
 #endif
@@ -1580,7 +1580,7 @@ MODULE_DEVICE_TABLE(of, wm8960_of_match);
 static const struct acpi_device_id wm8960_acpi_match[] = {
 	{ .id = "1AEC8960" }, /* Wolfson PCI ID + part ID */
 	{ .id = "10138960" }, /* Cirrus Logic PCI ID + part ID */
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, wm8960_acpi_match);
 #endif
diff --git a/sound/soc/codecs/wm8961.c b/sound/soc/codecs/wm8961.c
index 8b34395c0637..162ab4d66c8c 100644
--- a/sound/soc/codecs/wm8961.c
+++ b/sound/soc/codecs/wm8961.c
@@ -990,7 +990,7 @@ static const struct i2c_device_id wm8961_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, wm8961_i2c_id);
 
 static const struct of_device_id wm8961_of_match[] = {
-	{ .compatible = "wlf,wm8961", },
+	{ .compatible = "wlf,wm8961" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8961_of_match);
diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
index 5ea5b8d28577..0e6043c34255 100644
--- a/sound/soc/codecs/wm8962.c
+++ b/sound/soc/codecs/wm8962.c
@@ -4232,7 +4232,7 @@ static const struct i2c_device_id wm8962_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, wm8962_i2c_id);
 
 static const struct of_device_id wm8962_of_match[] = {
-	{ .compatible = "wlf,wm8962", },
+	{ .compatible = "wlf,wm8962" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8962_of_match);
diff --git a/sound/soc/codecs/wm8974.c b/sound/soc/codecs/wm8974.c
index 0c5aab627ba1..5ab4aa5a32f2 100644
--- a/sound/soc/codecs/wm8974.c
+++ b/sound/soc/codecs/wm8974.c
@@ -735,8 +735,8 @@ static const struct i2c_device_id wm8974_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, wm8974_i2c_id);
 
 static const struct of_device_id wm8974_of_match[] = {
-       { .compatible = "wlf,wm8974", },
-       { }
+	{ .compatible = "wlf,wm8974" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8974_of_match);
 
diff --git a/sound/soc/codecs/wm8978.c b/sound/soc/codecs/wm8978.c
index a1c1b076bdf6..882c43506d7f 100644
--- a/sound/soc/codecs/wm8978.c
+++ b/sound/soc/codecs/wm8978.c
@@ -1099,7 +1099,7 @@ static const struct i2c_device_id wm8978_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, wm8978_i2c_id);
 
 static const struct of_device_id wm8978_of_match[] = {
-	{ .compatible = "wlf,wm8978", },
+	{ .compatible = "wlf,wm8978" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, wm8978_of_match);
diff --git a/sound/soc/codecs/wm8995.c b/sound/soc/codecs/wm8995.c
index b18d82389d70..ffe63e7cad6a 100644
--- a/sound/soc/codecs/wm8995.c
+++ b/sound/soc/codecs/wm8995.c
@@ -2295,7 +2295,6 @@ static const struct i2c_device_id wm8995_i2c_id[] = {
 	{ .name = "wm8995" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, wm8995_i2c_id);
 
 static struct i2c_driver wm8995_i2c_driver = {
diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..258b535a6f20 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -1719,7 +1719,6 @@ static const struct sdw_device_id wsa883x_swr_id[] = {
 	SDW_SLAVE_ENTRY(0x0217, 0x0202, 0),
 	{},
 };
-
 MODULE_DEVICE_TABLE(sdw, wsa883x_swr_id);
 
 static struct sdw_driver wsa883x_codec_driver = {
diff --git a/sound/soc/codecs/wsa885x.c b/sound/soc/codecs/wsa885x.c
index 3becdd9ac43c..305031479cea 100644
--- a/sound/soc/codecs/wsa885x.c
+++ b/sound/soc/codecs/wsa885x.c
@@ -1514,13 +1514,13 @@ static const struct of_device_id wsa885x_dt_match[] = {
 	{
 		.compatible = "qcom,wsa8855",
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, wsa885x_dt_match);
 
 static const struct i2c_device_id wsa885x_id[] = {
 	{ .name = "wsa885x" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, wsa885x_id);
 
diff --git a/sound/soc/codecs/zl38060.c b/sound/soc/codecs/zl38060.c
index 4acfede6314e..a54e38791f62 100644
--- a/sound/soc/codecs/zl38060.c
+++ b/sound/soc/codecs/zl38060.c
@@ -616,7 +616,7 @@ static int zl38_spi_probe(struct spi_device *spi)
 }
 
 static const struct of_device_id zl38_dt_ids[] = {
-	{ .compatible = "mscc,zl38060", },
+	{ .compatible = "mscc,zl38060" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, zl38_dt_ids);
diff --git a/sound/soc/dwc/dwc-i2s.c b/sound/soc/dwc/dwc-i2s.c
index 8e4f0ed92d09..7904d47b8452 100644
--- a/sound/soc/dwc/dwc-i2s.c
+++ b/sound/soc/dwc/dwc-i2s.c
@@ -1075,13 +1075,12 @@ static const struct i2s_platform_data jh7110_i2srx_data = {
 };
 
 static const struct of_device_id dw_i2s_of_match[] = {
-	{ .compatible = "snps,designware-i2s",	 },
-	{ .compatible = "starfive,jh7110-i2stx0", .data = &jh7110_i2stx0_data, },
-	{ .compatible = "starfive,jh7110-i2stx1", .data = &jh7110_i2stx1_data,},
-	{ .compatible = "starfive,jh7110-i2srx", .data = &jh7110_i2srx_data,},
-	{},
+	{ .compatible = "snps,designware-i2s" },
+	{ .compatible = "starfive,jh7110-i2stx0", .data = &jh7110_i2stx0_data },
+	{ .compatible = "starfive,jh7110-i2stx1", .data = &jh7110_i2stx1_data },
+	{ .compatible = "starfive,jh7110-i2srx", .data = &jh7110_i2srx_data },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, dw_i2s_of_match);
 #endif
 
diff --git a/sound/soc/fsl/eukrea-tlv320.c b/sound/soc/fsl/eukrea-tlv320.c
index 5bb31a5cdf23..3bbd8818c833 100644
--- a/sound/soc/fsl/eukrea-tlv320.c
+++ b/sound/soc/fsl/eukrea-tlv320.c
@@ -205,7 +205,7 @@ static int eukrea_tlv320_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id imx_tlv320_dt_ids[] = {
-	{ .compatible = "eukrea,asoc-tlv320"},
+	{ .compatible = "eukrea,asoc-tlv320" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, imx_tlv320_dt_ids);
diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.c
index e0153dbc0b17..34f40ed652dc 100644
--- a/sound/soc/fsl/fsl-asoc-card.c
+++ b/sound/soc/fsl/fsl-asoc-card.c
@@ -1406,23 +1406,23 @@ static int fsl_asoc_card_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id fsl_asoc_card_dt_ids[] = {
-	{ .compatible = "fsl,imx-audio-ac97",           .data = &fsl_asoc_ac97_pdata },
-	{ .compatible = "fsl,imx-audio-cs42888",        .data = &fsl_asoc_cs42888_pdata },
-	{ .compatible = "fsl,imx-audio-cs427x",         .data = &fsl_asoc_cs427x_pdata },
-	{ .compatible = "fsl,imx-audio-tlv320aic32x4",  .data = &fsl_asoc_tlv320aic32x4_pdata },
-	{ .compatible = "fsl,imx-audio-tlv320aic31xx",  .data = &fsl_asoc_tlv320aic31xx_pdata },
-	{ .compatible = "fsl,imx-audio-sgtl5000",       .data = &fsl_asoc_sgtl5000_pdata },
-	{ .compatible = "fsl,imx-audio-wm8962",         .data = &fsl_asoc_wm8962_pdata },
-	{ .compatible = "fsl,imx-audio-wm8960",         .data = &fsl_asoc_wm8960_pdata },
-	{ .compatible = "fsl,imx-audio-mqs",            .data = &fsl_asoc_mqs_pdata },
-	{ .compatible = "fsl,imx-audio-wm8524",         .data = &fsl_asoc_wm8524_pdata },
-	{ .compatible = "fsl,imx-audio-si476x",         .data = &fsl_asoc_si476x_pdata },
-	{ .compatible = "fsl,imx-audio-wm8958",         .data = &fsl_asoc_wm8958_pdata },
-	{ .compatible = "fsl,imx-audio-nau8822",        .data = &fsl_asoc_nau8822_pdata },
-	{ .compatible = "fsl,imx-audio-wm8904",         .data = &fsl_asoc_wm8904_pdata },
-	{ .compatible = "fsl,imx-audio-spdif",          .data = &fsl_asoc_spdif_pdata },
-	{ .compatible = "fsl,imx95-navq-wm8962",        .data = &fsl_asoc_navq95_wm8962_pdata },
-	{}
+	{ .compatible = "fsl,imx-audio-ac97",		.data = &fsl_asoc_ac97_pdata },
+	{ .compatible = "fsl,imx-audio-cs42888",	.data = &fsl_asoc_cs42888_pdata },
+	{ .compatible = "fsl,imx-audio-cs427x",		.data = &fsl_asoc_cs427x_pdata },
+	{ .compatible = "fsl,imx-audio-tlv320aic32x4",	.data = &fsl_asoc_tlv320aic32x4_pdata },
+	{ .compatible = "fsl,imx-audio-tlv320aic31xx",	.data = &fsl_asoc_tlv320aic31xx_pdata },
+	{ .compatible = "fsl,imx-audio-sgtl5000",	.data = &fsl_asoc_sgtl5000_pdata },
+	{ .compatible = "fsl,imx-audio-wm8962",		.data = &fsl_asoc_wm8962_pdata },
+	{ .compatible = "fsl,imx-audio-wm8960",		.data = &fsl_asoc_wm8960_pdata },
+	{ .compatible = "fsl,imx-audio-mqs",		.data = &fsl_asoc_mqs_pdata },
+	{ .compatible = "fsl,imx-audio-wm8524",		.data = &fsl_asoc_wm8524_pdata },
+	{ .compatible = "fsl,imx-audio-si476x",		.data = &fsl_asoc_si476x_pdata },
+	{ .compatible = "fsl,imx-audio-wm8958",		.data = &fsl_asoc_wm8958_pdata },
+	{ .compatible = "fsl,imx-audio-nau8822",	.data = &fsl_asoc_nau8822_pdata },
+	{ .compatible = "fsl,imx-audio-wm8904",		.data = &fsl_asoc_wm8904_pdata },
+	{ .compatible = "fsl,imx-audio-spdif",		.data = &fsl_asoc_spdif_pdata },
+	{ .compatible = "fsl,imx95-navq-wm8962",	.data = &fsl_asoc_navq95_wm8962_pdata },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsl_asoc_card_dt_ids);
 
diff --git a/sound/soc/fsl/fsl_asrc.c b/sound/soc/fsl/fsl_asrc.c
index 9a24c944a071..849a58782750 100644
--- a/sound/soc/fsl/fsl_asrc.c
+++ b/sound/soc/fsl/fsl_asrc.c
@@ -1662,7 +1662,7 @@ static const struct of_device_id fsl_asrc_ids[] = {
 	{ .compatible = "fsl,imx8qm-asrc", .data = &fsl_asrc_imx8qm_data },
 	{ .compatible = "fsl,imx8qxp-asrc", .data = &fsl_asrc_imx8qxp_data },
 	{ .compatible = "fsl,imx952-asrc", .data = &fsl_asrc_imx952_data },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsl_asrc_ids);
 
diff --git a/sound/soc/fsl/fsl_aud2htx.c b/sound/soc/fsl/fsl_aud2htx.c
index b12bebf2f105..5bcfa6d011f3 100644
--- a/sound/soc/fsl/fsl_aud2htx.c
+++ b/sound/soc/fsl/fsl_aud2htx.c
@@ -172,8 +172,8 @@ static const struct regmap_config fsl_aud2htx_regmap_config = {
 };
 
 static const struct of_device_id fsl_aud2htx_dt_ids[] = {
-	{ .compatible = "fsl,imx8mp-aud2htx",},
-	{}
+	{ .compatible = "fsl,imx8mp-aud2htx" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsl_aud2htx_dt_ids);
 
diff --git a/sound/soc/fsl/fsl_dma.c b/sound/soc/fsl/fsl_dma.c
index 876b35120fcc..64a03e349a2e 100644
--- a/sound/soc/fsl/fsl_dma.c
+++ b/sound/soc/fsl/fsl_dma.c
@@ -881,8 +881,8 @@ static int fsl_soc_dma_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id fsl_soc_dma_ids[] = {
-	{ .compatible = "fsl,ssi-dma-channel", },
-	{}
+	{ .compatible = "fsl,ssi-dma-channel" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsl_soc_dma_ids);
 
diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index b5e48547b6df..b39149bf2e9c 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -2220,8 +2220,8 @@ static int fsl_easrc_m2m_get_cap(struct fsl_asrc_m2m_cap *cap)
 }
 
 static const struct of_device_id fsl_easrc_dt_ids[] = {
-	{ .compatible = "fsl,imx8mn-easrc",},
-	{}
+	{ .compatible = "fsl,imx8mn-easrc" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsl_easrc_dt_ids);
 
diff --git a/sound/soc/fsl/fsl_esai.c b/sound/soc/fsl/fsl_esai.c
index a19073cdd1cf..c53371f1dd7b 100644
--- a/sound/soc/fsl/fsl_esai.c
+++ b/sound/soc/fsl/fsl_esai.c
@@ -1111,7 +1111,7 @@ static const struct of_device_id fsl_esai_dt_ids[] = {
 	{ .compatible = "fsl,imx35-esai", .data = &fsl_esai_imx35 },
 	{ .compatible = "fsl,vf610-esai", .data = &fsl_esai_vf610 },
 	{ .compatible = "fsl,imx6ull-esai", .data = &fsl_esai_imx6ull },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsl_esai_dt_ids);
 
diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index f70b82794b4e..83ea36c56535 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -155,7 +155,7 @@ static const struct of_device_id fsl_micfil_dt_ids[] = {
 	{ .compatible = "fsl,imx8mp-micfil", .data = &fsl_micfil_imx8mp },
 	{ .compatible = "fsl,imx93-micfil", .data = &fsl_micfil_imx93 },
 	{ .compatible = "fsl,imx943-micfil", .data = &fsl_micfil_imx943 },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsl_micfil_dt_ids);
 
diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index cae27ad7405f..e443126e52dd 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -449,7 +449,7 @@ static const struct of_device_id fsl_mqs_dt_ids[] = {
 	{ .compatible = "fsl,imx95-netcmix-mqs", .data = &fsl_mqs_imx95_netc_data },
 	{ .compatible = "fsl,imx943-aonmix-mqs", .data = &fsl_mqs_imx943_aon_data },
 	{ .compatible = "fsl,imx943-wakeupmix-mqs", .data = &fsl_mqs_imx943_wakeup_data },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsl_mqs_dt_ids);
 
diff --git a/sound/soc/fsl/fsl_rpmsg.c b/sound/soc/fsl/fsl_rpmsg.c
index f71da1ed9c2f..35b4b03e7669 100644
--- a/sound/soc/fsl/fsl_rpmsg.c
+++ b/sound/soc/fsl/fsl_rpmsg.c
@@ -185,13 +185,13 @@ static const struct fsl_rpmsg_soc_data imx95_data = {
 };
 
 static const struct of_device_id fsl_rpmsg_ids[] = {
-	{ .compatible = "fsl,imx7ulp-rpmsg-audio", .data = &imx7ulp_data},
-	{ .compatible = "fsl,imx8mm-rpmsg-audio", .data = &imx8mm_data},
-	{ .compatible = "fsl,imx8mn-rpmsg-audio", .data = &imx8mn_data},
-	{ .compatible = "fsl,imx8mp-rpmsg-audio", .data = &imx8mp_data},
-	{ .compatible = "fsl,imx8ulp-rpmsg-audio", .data = &imx7ulp_data},
-	{ .compatible = "fsl,imx93-rpmsg-audio", .data = &imx93_data},
-	{ .compatible = "fsl,imx95-rpmsg-audio", .data = &imx95_data},
+	{ .compatible = "fsl,imx7ulp-rpmsg-audio", .data = &imx7ulp_data },
+	{ .compatible = "fsl,imx8mm-rpmsg-audio", .data = &imx8mm_data },
+	{ .compatible = "fsl,imx8mn-rpmsg-audio", .data = &imx8mn_data },
+	{ .compatible = "fsl,imx8mp-rpmsg-audio", .data = &imx8mp_data },
+	{ .compatible = "fsl,imx8ulp-rpmsg-audio", .data = &imx7ulp_data },
+	{ .compatible = "fsl,imx93-rpmsg-audio", .data = &imx93_data },
+	{ .compatible = "fsl,imx95-rpmsg-audio", .data = &imx95_data },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, fsl_rpmsg_ids);
diff --git a/sound/soc/fsl/fsl_spdif.c b/sound/soc/fsl/fsl_spdif.c
index d0ec2153bb29..8a0ce9605425 100644
--- a/sound/soc/fsl/fsl_spdif.c
+++ b/sound/soc/fsl/fsl_spdif.c
@@ -1742,13 +1742,13 @@ static const struct dev_pm_ops fsl_spdif_pm = {
 };
 
 static const struct of_device_id fsl_spdif_dt_ids[] = {
-	{ .compatible = "fsl,imx35-spdif", .data = &fsl_spdif_imx35, },
-	{ .compatible = "fsl,vf610-spdif", .data = &fsl_spdif_vf610, },
-	{ .compatible = "fsl,imx6sx-spdif", .data = &fsl_spdif_imx6sx, },
-	{ .compatible = "fsl,imx8qm-spdif", .data = &fsl_spdif_imx8qm, },
-	{ .compatible = "fsl,imx8mm-spdif", .data = &fsl_spdif_imx8mm, },
-	{ .compatible = "fsl,imx8ulp-spdif", .data = &fsl_spdif_imx8ulp, },
-	{}
+	{ .compatible = "fsl,imx35-spdif", .data = &fsl_spdif_imx35 },
+	{ .compatible = "fsl,vf610-spdif", .data = &fsl_spdif_vf610 },
+	{ .compatible = "fsl,imx6sx-spdif", .data = &fsl_spdif_imx6sx },
+	{ .compatible = "fsl,imx8qm-spdif", .data = &fsl_spdif_imx8qm },
+	{ .compatible = "fsl,imx8mm-spdif", .data = &fsl_spdif_imx8mm },
+	{ .compatible = "fsl,imx8ulp-spdif", .data = &fsl_spdif_imx8ulp },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsl_spdif_dt_ids);
 
diff --git a/sound/soc/fsl/fsl_ssi.c b/sound/soc/fsl/fsl_ssi.c
index 0a10ab6ad8c7..1cae0f10c227 100644
--- a/sound/soc/fsl/fsl_ssi.c
+++ b/sound/soc/fsl/fsl_ssi.c
@@ -345,7 +345,7 @@ static const struct of_device_id fsl_ssi_ids[] = {
 	{ .compatible = "fsl,imx51-ssi", .data = &fsl_ssi_imx51 },
 	{ .compatible = "fsl,imx35-ssi", .data = &fsl_ssi_imx35 },
 	{ .compatible = "fsl,imx21-ssi", .data = &fsl_ssi_imx21 },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsl_ssi_ids);
 
diff --git a/sound/soc/fsl/fsl_xcvr.c b/sound/soc/fsl/fsl_xcvr.c
index a65ce9b87495..d895397f52de 100644
--- a/sound/soc/fsl/fsl_xcvr.c
+++ b/sound/soc/fsl/fsl_xcvr.c
@@ -1610,8 +1610,8 @@ static const struct fsl_xcvr_soc_data fsl_xcvr_imx95_data = {
 
 static const struct of_device_id fsl_xcvr_dt_ids[] = {
 	{ .compatible = "fsl,imx8mp-xcvr", .data = &fsl_xcvr_imx8mp_data },
-	{ .compatible = "fsl,imx93-xcvr", .data = &fsl_xcvr_imx93_data},
-	{ .compatible = "fsl,imx95-xcvr", .data = &fsl_xcvr_imx95_data},
+	{ .compatible = "fsl,imx93-xcvr", .data = &fsl_xcvr_imx93_data },
+	{ .compatible = "fsl,imx95-xcvr", .data = &fsl_xcvr_imx95_data },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, fsl_xcvr_dt_ids);
diff --git a/sound/soc/fsl/imx-audmux.c b/sound/soc/fsl/imx-audmux.c
index edd5f99c8463..be89e44057d9 100644
--- a/sound/soc/fsl/imx-audmux.c
+++ b/sound/soc/fsl/imx-audmux.c
@@ -166,8 +166,8 @@ static enum imx_audmux_type {
 } audmux_type;
 
 static const struct of_device_id imx_audmux_dt_ids[] = {
-	{ .compatible = "fsl,imx21-audmux", .data = (void *)IMX21_AUDMUX, },
-	{ .compatible = "fsl,imx31-audmux", .data = (void *)IMX31_AUDMUX, },
+	{ .compatible = "fsl,imx21-audmux", .data = (void *)IMX21_AUDMUX },
+	{ .compatible = "fsl,imx31-audmux", .data = (void *)IMX31_AUDMUX },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, imx_audmux_dt_ids);
diff --git a/sound/soc/fsl/imx-card.c b/sound/soc/fsl/imx-card.c
index 6a97b3887d5e..0aa1834d715a 100644
--- a/sound/soc/fsl/imx-card.c
+++ b/sound/soc/fsl/imx-card.c
@@ -946,8 +946,8 @@ static int imx_card_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id imx_card_dt_ids[] = {
-	{ .compatible = "fsl,imx-audio-card", },
-	{ },
+	{ .compatible = "fsl,imx-audio-card" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, imx_card_dt_ids);
 
diff --git a/sound/soc/fsl/imx-es8328.c b/sound/soc/fsl/imx-es8328.c
index c1f5b0088519..e132c7cbc504 100644
--- a/sound/soc/fsl/imx-es8328.c
+++ b/sound/soc/fsl/imx-es8328.c
@@ -235,7 +235,7 @@ static int imx_es8328_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id imx_es8328_dt_ids[] = {
-	{ .compatible = "fsl,imx-audio-es8328", },
+	{ .compatible = "fsl,imx-audio-es8328" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, imx_es8328_dt_ids);
diff --git a/sound/soc/fsl/imx-hdmi.c b/sound/soc/fsl/imx-hdmi.c
index 59bbab22d5d4..9c1dbb8f1ac0 100644
--- a/sound/soc/fsl/imx-hdmi.c
+++ b/sound/soc/fsl/imx-hdmi.c
@@ -202,8 +202,8 @@ static int imx_hdmi_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id imx_hdmi_dt_ids[] = {
-	{ .compatible = "fsl,imx-audio-hdmi", },
-	{ .compatible = "fsl,imx-audio-sii902x", },
+	{ .compatible = "fsl,imx-audio-hdmi" },
+	{ .compatible = "fsl,imx-audio-sii902x" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, imx_hdmi_dt_ids);
diff --git a/sound/soc/fsl/imx-sgtl5000.c b/sound/soc/fsl/imx-sgtl5000.c
index fa9f610bb377..68211975c4ac 100644
--- a/sound/soc/fsl/imx-sgtl5000.c
+++ b/sound/soc/fsl/imx-sgtl5000.c
@@ -195,7 +195,7 @@ static int imx_sgtl5000_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id imx_sgtl5000_dt_ids[] = {
-	{ .compatible = "fsl,imx-audio-sgtl5000", },
+	{ .compatible = "fsl,imx-audio-sgtl5000" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, imx_sgtl5000_dt_ids);
diff --git a/sound/soc/fsl/lpc3xxx-i2s.c b/sound/soc/fsl/lpc3xxx-i2s.c
index 67bbc69dc2d2..b25263937f97 100644
--- a/sound/soc/fsl/lpc3xxx-i2s.c
+++ b/sound/soc/fsl/lpc3xxx-i2s.c
@@ -351,7 +351,7 @@ static int lpc32xx_i2s_probe(struct platform_device *pdev)
 
 static const struct of_device_id lpc32xx_i2s_match[] = {
 	{ .compatible = "nxp,lpc3220-i2s" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lpc32xx_i2s_match);
 
diff --git a/sound/soc/fsl/mpc5200_psc_ac97.c b/sound/soc/fsl/mpc5200_psc_ac97.c
index ccd8bda05860..9a765d2d1075 100644
--- a/sound/soc/fsl/mpc5200_psc_ac97.c
+++ b/sound/soc/fsl/mpc5200_psc_ac97.c
@@ -306,9 +306,9 @@ static void psc_ac97_of_remove(struct platform_device *op)
 
 /* Match table for of_platform binding */
 static const struct of_device_id psc_ac97_match[] = {
-	{ .compatible = "fsl,mpc5200-psc-ac97", },
-	{ .compatible = "fsl,mpc5200b-psc-ac97", },
-	{}
+	{ .compatible = "fsl,mpc5200-psc-ac97" },
+	{ .compatible = "fsl,mpc5200b-psc-ac97" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, psc_ac97_match);
 
diff --git a/sound/soc/fsl/mpc5200_psc_i2s.c b/sound/soc/fsl/mpc5200_psc_i2s.c
index c024a38e3b9c..f855b948b188 100644
--- a/sound/soc/fsl/mpc5200_psc_i2s.c
+++ b/sound/soc/fsl/mpc5200_psc_i2s.c
@@ -223,9 +223,9 @@ static void psc_i2s_of_remove(struct platform_device *op)
 
 /* Match table for of_platform binding */
 static const struct of_device_id psc_i2s_match[] = {
-	{ .compatible = "fsl,mpc5200-psc-i2s", },
-	{ .compatible = "fsl,mpc5200b-psc-i2s", },
-	{}
+	{ .compatible = "fsl,mpc5200-psc-i2s" },
+	{ .compatible = "fsl,mpc5200b-psc-i2s" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, psc_i2s_match);
 
diff --git a/sound/soc/fsl/pcm030-audio-fabric.c b/sound/soc/fsl/pcm030-audio-fabric.c
index d66094554c18..85142d6e8741 100644
--- a/sound/soc/fsl/pcm030-audio-fabric.c
+++ b/sound/soc/fsl/pcm030-audio-fabric.c
@@ -124,8 +124,8 @@ static void pcm030_fabric_remove(struct platform_device *op)
 }
 
 static const struct of_device_id pcm030_audio_match[] = {
-	{ .compatible = "phytec,pcm030-audio-fabric", },
-	{}
+	{ .compatible = "phytec,pcm030-audio-fabric" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, pcm030_audio_match);
 
diff --git a/sound/soc/generic/audio-graph-card.c b/sound/soc/generic/audio-graph-card.c
index 1362f895cc61..afb8de0d6b3b 100644
--- a/sound/soc/generic/audio-graph-card.c
+++ b/sound/soc/generic/audio-graph-card.c
@@ -638,10 +638,12 @@ static int graph_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id graph_of_match[] = {
-	{ .compatible = "audio-graph-card", },
-	{ .compatible = "audio-graph-scu-card",
-	  .data = (void *)DPCM_SELECTABLE },
-	{},
+	{ .compatible = "audio-graph-card" },
+	{
+		.compatible = "audio-graph-scu-card",
+		.data = (void *)DPCM_SELECTABLE,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, graph_of_match);
 
diff --git a/sound/soc/generic/audio-graph-card2-custom-sample.c b/sound/soc/generic/audio-graph-card2-custom-sample.c
index 9dbc22a5549d..3632649f6f05 100644
--- a/sound/soc/generic/audio-graph-card2-custom-sample.c
+++ b/sound/soc/generic/audio-graph-card2-custom-sample.c
@@ -165,8 +165,8 @@ static int custom_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id custom_of_match[] = {
-	{ .compatible = "audio-graph-card2-custom-sample", },
-	{},
+	{ .compatible = "audio-graph-card2-custom-sample" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, custom_of_match);
 
diff --git a/sound/soc/generic/audio-graph-card2.c b/sound/soc/generic/audio-graph-card2.c
index 245a822c3358..c070f3cd6a9a 100644
--- a/sound/soc/generic/audio-graph-card2.c
+++ b/sound/soc/generic/audio-graph-card2.c
@@ -1398,8 +1398,8 @@ static int graph_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id graph_of_match[] = {
-	{ .compatible = "audio-graph-card2", },
-	{},
+	{ .compatible = "audio-graph-card2" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, graph_of_match);
 
diff --git a/sound/soc/generic/simple-card.c b/sound/soc/generic/simple-card.c
index cb3f09e27881..17b3a6c519eb 100644
--- a/sound/soc/generic/simple-card.c
+++ b/sound/soc/generic/simple-card.c
@@ -771,10 +771,12 @@ static int simple_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id simple_of_match[] = {
-	{ .compatible = "simple-audio-card", },
-	{ .compatible = "simple-scu-audio-card",
-	  .data = (void *)DPCM_SELECTABLE },
-	{},
+	{ .compatible = "simple-audio-card" },
+	{
+		.compatible = "simple-scu-audio-card",
+		.data = (void *)DPCM_SELECTABLE,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, simple_of_match);
 
diff --git a/sound/soc/generic/test-component.c b/sound/soc/generic/test-component.c
index 87d0f0cc12e1..46683cc39227 100644
--- a/sound/soc/generic/test-component.c
+++ b/sound/soc/generic/test-component.c
@@ -498,15 +498,15 @@ static const struct test_adata test_codec_nv	= { .is_cpu = 0, .cmp_v = 0, .dai_v
 static const struct test_adata test_codec_vn	= { .is_cpu = 0, .cmp_v = 1, .dai_v = 0, };
 
 static const struct of_device_id test_of_match[] = {
-	{ .compatible = "test-cpu",			.data = (void *)&test_cpu,    },
-	{ .compatible = "test-cpu-verbose",		.data = (void *)&test_cpu_vv, },
-	{ .compatible = "test-cpu-verbose-dai",		.data = (void *)&test_cpu_nv, },
-	{ .compatible = "test-cpu-verbose-component",	.data = (void *)&test_cpu_vn, },
-	{ .compatible = "test-codec",			.data = (void *)&test_codec,    },
-	{ .compatible = "test-codec-verbose",		.data = (void *)&test_codec_vv, },
-	{ .compatible = "test-codec-verbose-dai",	.data = (void *)&test_codec_nv, },
-	{ .compatible = "test-codec-verbose-component",	.data = (void *)&test_codec_vn, },
-	{},
+	{ .compatible = "test-cpu",			.data = (void *)&test_cpu },
+	{ .compatible = "test-cpu-verbose",		.data = (void *)&test_cpu_vv },
+	{ .compatible = "test-cpu-verbose-dai",		.data = (void *)&test_cpu_nv },
+	{ .compatible = "test-cpu-verbose-component",	.data = (void *)&test_cpu_vn },
+	{ .compatible = "test-codec",			.data = (void *)&test_codec },
+	{ .compatible = "test-codec-verbose",		.data = (void *)&test_codec_vv },
+	{ .compatible = "test-codec-verbose-dai",	.data = (void *)&test_codec_nv },
+	{ .compatible = "test-codec-verbose-component", .data = (void *)&test_codec_vn },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, test_of_match);
 
diff --git a/sound/soc/google/chv3-i2s.c b/sound/soc/google/chv3-i2s.c
index 4bb03cc75de2..74684d087d77 100644
--- a/sound/soc/google/chv3-i2s.c
+++ b/sound/soc/google/chv3-i2s.c
@@ -318,7 +318,7 @@ static int chv3_i2s_probe(struct platform_device *pdev)
 
 static const struct of_device_id chv3_i2s_of_match[] = {
 	{ .compatible = "google,chv3-i2s" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, chv3_i2s_of_match);
 
diff --git a/sound/soc/hisilicon/hi6210-i2s.c b/sound/soc/hisilicon/hi6210-i2s.c
index 554f44cd0d9a..a10fd03d4bc4 100644
--- a/sound/soc/hisilicon/hi6210-i2s.c
+++ b/sound/soc/hisilicon/hi6210-i2s.c
@@ -594,7 +594,6 @@ static const struct of_device_id hi6210_i2s_dt_ids[] = {
 	{ .compatible = "hisilicon,hi6210-i2s" },
 	{ /* sentinel */ }
 };
-
 MODULE_DEVICE_TABLE(of, hi6210_i2s_dt_ids);
 
 static struct platform_driver hi6210_i2s_driver = {
diff --git a/sound/soc/img/img-i2s-in.c b/sound/soc/img/img-i2s-in.c
index f52456be010b..7ada83ad09f5 100644
--- a/sound/soc/img/img-i2s-in.c
+++ b/sound/soc/img/img-i2s-in.c
@@ -602,7 +602,7 @@ static int img_i2s_in_resume(struct device *dev)
 
 static const struct of_device_id img_i2s_in_of_match[] = {
 	{ .compatible = "img,i2s-in" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, img_i2s_in_of_match);
 
diff --git a/sound/soc/img/img-i2s-out.c b/sound/soc/img/img-i2s-out.c
index 8531b8cbae29..8d01138673a9 100644
--- a/sound/soc/img/img-i2s-out.c
+++ b/sound/soc/img/img-i2s-out.c
@@ -603,7 +603,7 @@ static int img_i2s_out_resume(struct device *dev)
 
 static const struct of_device_id img_i2s_out_of_match[] = {
 	{ .compatible = "img,i2s-out" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, img_i2s_out_of_match);
 
diff --git a/sound/soc/img/img-parallel-out.c b/sound/soc/img/img-parallel-out.c
index 344d900dc0bf..8463936b260f 100644
--- a/sound/soc/img/img-parallel-out.c
+++ b/sound/soc/img/img-parallel-out.c
@@ -301,7 +301,7 @@ static void img_prl_out_dev_remove(struct platform_device *pdev)
 
 static const struct of_device_id img_prl_out_of_match[] = {
 	{ .compatible = "img,parallel-out" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, img_prl_out_of_match);
 
diff --git a/sound/soc/img/img-spdif-in.c b/sound/soc/img/img-spdif-in.c
index fb7e9e0f3fdc..9147158ae228 100644
--- a/sound/soc/img/img-spdif-in.c
+++ b/sound/soc/img/img-spdif-in.c
@@ -826,7 +826,7 @@ static int img_spdif_in_resume(struct device *dev)
 
 static const struct of_device_id img_spdif_in_of_match[] = {
 	{ .compatible = "img,spdif-in" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, img_spdif_in_of_match);
 
diff --git a/sound/soc/img/img-spdif-out.c b/sound/soc/img/img-spdif-out.c
index 9190aa17e502..ea0e77d1167d 100644
--- a/sound/soc/img/img-spdif-out.c
+++ b/sound/soc/img/img-spdif-out.c
@@ -446,7 +446,7 @@ static int img_spdif_out_resume(struct device *dev)
 
 static const struct of_device_id img_spdif_out_of_match[] = {
 	{ .compatible = "img,spdif-out" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, img_spdif_out_of_match);
 
diff --git a/sound/soc/img/pistachio-internal-dac.c b/sound/soc/img/pistachio-internal-dac.c
index 19fe71be482d..0669a7e5c54b 100644
--- a/sound/soc/img/pistachio-internal-dac.c
+++ b/sound/soc/img/pistachio-internal-dac.c
@@ -258,7 +258,7 @@ static const struct dev_pm_ops pistachio_internal_dac_pm_ops = {
 
 static const struct of_device_id pistachio_internal_dac_of_match[] = {
 	{ .compatible = "img,pistachio-internal-dac" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, pistachio_internal_dac_of_match);
 
diff --git a/sound/soc/intel/atom/sst/sst_acpi.c b/sound/soc/intel/atom/sst/sst_acpi.c
index f683c08233e6..2a62564e7b95 100644
--- a/sound/soc/intel/atom/sst/sst_acpi.c
+++ b/sound/soc/intel/atom/sst/sst_acpi.c
@@ -405,9 +405,8 @@ static const struct acpi_device_id sst_acpi_ids[] = {
 	{ .id = "LPE0F28", .driver_data = (unsigned long)&snd_soc_acpi_intel_baytrail_machines },
 	{ .id = "80860F28", .driver_data = (unsigned long)&snd_soc_acpi_intel_baytrail_machines },
 	{ .id = "808622A8", .driver_data = (unsigned long)&snd_soc_acpi_intel_cherrytrail_machines },
-	{ },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(acpi, sst_acpi_ids);
 
 static struct platform_driver sst_acpi_driver = {
diff --git a/sound/soc/intel/keembay/kmb_platform.c b/sound/soc/intel/keembay/kmb_platform.c
index 2a8cc47ae3b3..44bea77c0e43 100644
--- a/sound/soc/intel/keembay/kmb_platform.c
+++ b/sound/soc/intel/keembay/kmb_platform.c
@@ -809,10 +809,10 @@ static struct snd_soc_dai_driver intel_kmb_tdm_dai[] = {
 };
 
 static const struct of_device_id kmb_plat_of_match[] = {
-	{ .compatible = "intel,keembay-i2s", .data = &intel_kmb_i2s_dai},
-	{ .compatible = "intel,keembay-hdmi-i2s", .data = &intel_kmb_hdmi_dai},
-	{ .compatible = "intel,keembay-tdm", .data = &intel_kmb_tdm_dai},
-	{}
+	{ .compatible = "intel,keembay-i2s", .data = &intel_kmb_i2s_dai },
+	{ .compatible = "intel,keembay-hdmi-i2s", .data = &intel_kmb_hdmi_dai },
+	{ .compatible = "intel,keembay-tdm", .data = &intel_kmb_tdm_dai },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, kmb_plat_of_match);
 
diff --git a/sound/soc/kirkwood/armada-370-db.c b/sound/soc/kirkwood/armada-370-db.c
index 304cdb6d8f27..5acdc0b6fcc2 100644
--- a/sound/soc/kirkwood/armada-370-db.c
+++ b/sound/soc/kirkwood/armada-370-db.c
@@ -166,7 +166,7 @@ static int a370db_probe(struct platform_device *pdev)
 
 static const struct of_device_id a370db_dt_ids[] = {
 	{ .compatible = "marvell,a370db-audio" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, a370db_dt_ids);
 
diff --git a/sound/soc/loongson/loongson_card.c b/sound/soc/loongson/loongson_card.c
index b4dc3cd6e4d6..325bc57cf63b 100644
--- a/sound/soc/loongson/loongson_card.c
+++ b/sound/soc/loongson/loongson_card.c
@@ -349,17 +349,17 @@ static const struct of_device_id loongson_asoc_dt_ids[] = {
 	/* Loongson-2K1000/Loongson-2K2000/LS7A */
 	{
 		.compatible = "loongson,ls-audio-card",
-		.data = &ls2k1000_card_config
+		.data = &ls2k1000_card_config,
 	},
 	{
 		.compatible = "loongson,ls2k0300-forever-pi-audio-card",
-		.data = &ls2k0300_forever_pi_card_config
+		.data = &ls2k0300_forever_pi_card_config,
 	},
 	{
 		.compatible = "loongson,ls2k0300-dl2k0300b-audio-card",
-		.data = &ls2k0300_dl2k0300b_card_config
+		.data = &ls2k0300_dl2k0300b_card_config,
 	},
-	{ /* sentinel */ },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, loongson_asoc_dt_ids);
 
diff --git a/sound/soc/loongson/loongson_i2s_plat.c b/sound/soc/loongson/loongson_i2s_plat.c
index 1b12b325b87c..39ef5f0286e0 100644
--- a/sound/soc/loongson/loongson_i2s_plat.c
+++ b/sound/soc/loongson/loongson_i2s_plat.c
@@ -131,7 +131,7 @@ static int loongson_i2s_plat_probe(struct platform_device *pdev)
 static const struct of_device_id loongson_i2s_ids[] = {
 	{ .compatible = "loongson,ls2k0300-i2s", .data = &ls2k0300_i2s_plat_config },
 	{ .compatible = "loongson,ls2k1000-i2s", .data = &ls2k1000_i2s_plat_config },
-	{ /* sentinel */ },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, loongson_i2s_ids);
 
diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/common/mtk-btcvsd.c
index 19329dd7c0d7..752b81e735b9 100644
--- a/sound/soc/mediatek/common/mtk-btcvsd.c
+++ b/sound/soc/mediatek/common/mtk-btcvsd.c
@@ -1378,8 +1378,8 @@ static void mtk_btcvsd_snd_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mtk_btcvsd_snd_dt_match[] = {
-	{ .compatible = "mediatek,mtk-btcvsd-snd", },
-	{},
+	{ .compatible = "mediatek,mtk-btcvsd-snd" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mtk_btcvsd_snd_dt_match);
 
diff --git a/sound/soc/mediatek/mt2701/mt2701-afe-pcm.c b/sound/soc/mediatek/mt2701/mt2701-afe-pcm.c
index 5b0677a00fd5..ac4b248e70c9 100644
--- a/sound/soc/mediatek/mt2701/mt2701-afe-pcm.c
+++ b/sound/soc/mediatek/mt2701/mt2701-afe-pcm.c
@@ -1740,7 +1740,7 @@ static const struct mt2701_soc_variants mt2701_soc_v2 = {
 static const struct of_device_id mt2701_afe_pcm_dt_match[] = {
 	{ .compatible = "mediatek,mt2701-audio", .data = &mt2701_soc_v1 },
 	{ .compatible = "mediatek,mt7622-audio", .data = &mt2701_soc_v2 },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt2701_afe_pcm_dt_match);
 
diff --git a/sound/soc/mediatek/mt2701/mt2701-cs42448.c b/sound/soc/mediatek/mt2701/mt2701-cs42448.c
index 2490e764107b..30b22993cb61 100644
--- a/sound/soc/mediatek/mt2701/mt2701-cs42448.c
+++ b/sound/soc/mediatek/mt2701/mt2701-cs42448.c
@@ -409,8 +409,8 @@ static int mt2701_cs42448_machine_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id mt2701_cs42448_machine_dt_match[] = {
-	{.compatible = "mediatek,mt2701-cs42448-machine",},
-	{}
+	{ .compatible = "mediatek,mt2701-cs42448-machine" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt2701_cs42448_machine_dt_match);
 #endif
diff --git a/sound/soc/mediatek/mt2701/mt2701-hdmi.c b/sound/soc/mediatek/mt2701/mt2701-hdmi.c
index a84907879c04..353b2265e79e 100644
--- a/sound/soc/mediatek/mt2701/mt2701-hdmi.c
+++ b/sound/soc/mediatek/mt2701/mt2701-hdmi.c
@@ -95,7 +95,7 @@ static int mt2701_hdmi_machine_probe(struct platform_device *pdev)
 static const struct of_device_id mt2701_hdmi_machine_dt_match[] = {
 	{ .compatible = "mediatek,mt2701-hdmi-audio" },
 	{ .compatible = "mediatek,mt7623n-hdmi-audio" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt2701_hdmi_machine_dt_match);
 
diff --git a/sound/soc/mediatek/mt2701/mt2701-wm8960.c b/sound/soc/mediatek/mt2701/mt2701-wm8960.c
index 25ea3e274aa8..1e2e983864f4 100644
--- a/sound/soc/mediatek/mt2701/mt2701-wm8960.c
+++ b/sound/soc/mediatek/mt2701/mt2701-wm8960.c
@@ -154,8 +154,8 @@ static int mt2701_wm8960_machine_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id mt2701_wm8960_machine_dt_match[] = {
-	{.compatible = "mediatek,mt2701-wm8960-machine",},
-	{}
+	{ .compatible = "mediatek,mt2701-wm8960-machine" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt2701_wm8960_machine_dt_match);
 #endif
diff --git a/sound/soc/mediatek/mt6797/mt6797-afe-pcm.c b/sound/soc/mediatek/mt6797/mt6797-afe-pcm.c
index 2069c340ca39..ae3fb720e5a9 100644
--- a/sound/soc/mediatek/mt6797/mt6797-afe-pcm.c
+++ b/sound/soc/mediatek/mt6797/mt6797-afe-pcm.c
@@ -866,8 +866,8 @@ static void mt6797_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt6797_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt6797-audio", },
-	{},
+	{ .compatible = "mediatek,mt6797-audio" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt6797_afe_pcm_dt_match);
 
diff --git a/sound/soc/mediatek/mt6797/mt6797-mt6351.c b/sound/soc/mediatek/mt6797/mt6797-mt6351.c
index daad9544a8d4..25aa3a1a404a 100644
--- a/sound/soc/mediatek/mt6797/mt6797-mt6351.c
+++ b/sound/soc/mediatek/mt6797/mt6797-mt6351.c
@@ -229,8 +229,8 @@ static int mt6797_mt6351_dev_probe(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id mt6797_mt6351_dt_match[] = {
-	{.compatible = "mediatek,mt6797-mt6351-sound",},
-	{}
+	{ .compatible = "mediatek,mt6797-mt6351-sound" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt6797_mt6351_dt_match);
 #endif
diff --git a/sound/soc/mediatek/mt7986/mt7986-wm8960.c b/sound/soc/mediatek/mt7986/mt7986-wm8960.c
index 4517af9e2d14..aaf17c3ea5b2 100644
--- a/sound/soc/mediatek/mt7986/mt7986-wm8960.c
+++ b/sound/soc/mediatek/mt7986/mt7986-wm8960.c
@@ -151,7 +151,7 @@ static int mt7986_wm8960_machine_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt7986_wm8960_machine_dt_match[] = {
-	{.compatible = "mediatek,mt7986-wm8960-sound"},
+	{ .compatible = "mediatek,mt7986-wm8960-sound" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, mt7986_wm8960_machine_dt_match);
diff --git a/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c b/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c
index 8694e823a888..00c89f100623 100644
--- a/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c
+++ b/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c
@@ -1174,7 +1174,7 @@ static void mt8173_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8173_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt8173-afe-pcm", },
+	{ .compatible = "mediatek,mt8173-afe-pcm" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8173_afe_pcm_dt_match);
diff --git a/sound/soc/mediatek/mt8173/mt8173-max98090.c b/sound/soc/mediatek/mt8173/mt8173-max98090.c
index 7533c6e4955b..da5de120e14a 100644
--- a/sound/soc/mediatek/mt8173/mt8173-max98090.c
+++ b/sound/soc/mediatek/mt8173/mt8173-max98090.c
@@ -184,7 +184,7 @@ static int mt8173_max98090_dev_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8173_max98090_dt_match[] = {
-	{ .compatible = "mediatek,mt8173-max98090", },
+	{ .compatible = "mediatek,mt8173-max98090" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8173_max98090_dt_match);
diff --git a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5514.c b/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5514.c
index dc063d85e62f..3aab93fc09c8 100644
--- a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5514.c
+++ b/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5514.c
@@ -233,7 +233,7 @@ static int mt8173_rt5650_rt5514_dev_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8173_rt5650_rt5514_dt_match[] = {
-	{ .compatible = "mediatek,mt8173-rt5650-rt5514", },
+	{ .compatible = "mediatek,mt8173-rt5650-rt5514" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8173_rt5650_rt5514_dt_match);
diff --git a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c b/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c
index a1ba5df87e1e..807cf525cf45 100644
--- a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c
+++ b/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c
@@ -301,7 +301,7 @@ static int mt8173_rt5650_rt5676_dev_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8173_rt5650_rt5676_dt_match[] = {
-	{ .compatible = "mediatek,mt8173-rt5650-rt5676", },
+	{ .compatible = "mediatek,mt8173-rt5650-rt5676" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8173_rt5650_rt5676_dt_match);
diff --git a/sound/soc/mediatek/mt8173/mt8173-rt5650.c b/sound/soc/mediatek/mt8173/mt8173-rt5650.c
index 8c5096482520..e5e29eb8cceb 100644
--- a/sound/soc/mediatek/mt8173/mt8173-rt5650.c
+++ b/sound/soc/mediatek/mt8173/mt8173-rt5650.c
@@ -338,7 +338,7 @@ static int mt8173_rt5650_dev_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8173_rt5650_dt_match[] = {
-	{ .compatible = "mediatek,mt8173-rt5650", },
+	{ .compatible = "mediatek,mt8173-rt5650" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8173_rt5650_dt_match);
diff --git a/sound/soc/mediatek/mt8183/mt8183-afe-pcm.c b/sound/soc/mediatek/mt8183/mt8183-afe-pcm.c
index 978fb4ac4759..e012eef7c9d0 100644
--- a/sound/soc/mediatek/mt8183/mt8183-afe-pcm.c
+++ b/sound/soc/mediatek/mt8183/mt8183-afe-pcm.c
@@ -950,8 +950,8 @@ static void mt8183_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8183_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt8183-audio", },
-	{},
+	{ .compatible = "mediatek,mt8183-audio" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8183_afe_pcm_dt_match);
 
diff --git a/sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c b/sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c
index fdcfd7cf8759..a95dfc2608cc 100644
--- a/sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c
+++ b/sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c
@@ -862,7 +862,7 @@ static const struct of_device_id mt8183_da7219_max98357_dt_match[] = {
 		.compatible = "mediatek,mt8183_da7219_rt1015p",
 		.data = &mt8183_da7219_rt1015p_card,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8183_da7219_max98357_dt_match);
 #endif
diff --git a/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c b/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
index e46f832cd60c..1f8973650723 100644
--- a/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
+++ b/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
@@ -874,7 +874,7 @@ static const struct of_device_id mt8183_mt6358_ts3a227_max98357_dt_match[] = {
 		.compatible = "mediatek,mt8183_mt6358_ts3a227_rt1015p",
 		.data = &mt8183_mt6358_ts3a227_rt1015p_card,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8183_mt6358_ts3a227_max98357_dt_match);
 #endif
diff --git a/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c b/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c
index d435392e9631..b47249d6679f 100644
--- a/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c
+++ b/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c
@@ -2994,8 +2994,8 @@ static void mt8186_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8186_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt8186-sound", },
-	{},
+	{ .compatible = "mediatek,mt8186-sound" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8186_afe_pcm_dt_match);
 
diff --git a/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c b/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c
index bbd0a15b84ee..e6e5ab594648 100644
--- a/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c
+++ b/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c
@@ -3370,8 +3370,8 @@ static int mt8188_afe_pcm_dev_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8188_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt8188-afe", },
-	{},
+	{ .compatible = "mediatek,mt8188-afe" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8188_afe_pcm_dt_match);
 
diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index f07aeb637108..fddbb72eac8a 100644
--- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
+++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
@@ -1455,11 +1455,11 @@ static const struct mtk_soundcard_pdata mt8188_es8326_card = {
 };
 
 static const struct of_device_id mt8188_mt6359_dt_match[] = {
-	{ .compatible = "mediatek,mt8188-mt6359-evb", .data = &mt8188_evb_card, },
-	{ .compatible = "mediatek,mt8188-nau8825", .data = &mt8188_nau8825_card, },
-	{ .compatible = "mediatek,mt8188-rt5682s", .data = &mt8188_rt5682s_card, },
-	{ .compatible = "mediatek,mt8188-es8326", .data = &mt8188_es8326_card, },
-	{ /* sentinel */ },
+	{ .compatible = "mediatek,mt8188-mt6359-evb", .data = &mt8188_evb_card },
+	{ .compatible = "mediatek,mt8188-nau8825", .data = &mt8188_nau8825_card },
+	{ .compatible = "mediatek,mt8188-rt5682s", .data = &mt8188_rt5682s_card },
+	{ .compatible = "mediatek,mt8188-es8326", .data = &mt8188_es8326_card },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, mt8188_mt6359_dt_match);
 
diff --git a/sound/soc/mediatek/mt8189/mt8189-afe-pcm.c b/sound/soc/mediatek/mt8189/mt8189-afe-pcm.c
index 8f2acbaa04e0..9873225034a9 100644
--- a/sound/soc/mediatek/mt8189/mt8189-afe-pcm.c
+++ b/sound/soc/mediatek/mt8189/mt8189-afe-pcm.c
@@ -2616,8 +2616,8 @@ static void mt8189_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8189_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt8189-afe-pcm", },
-	{},
+	{ .compatible = "mediatek,mt8189-afe-pcm" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8189_afe_pcm_dt_match);
 
diff --git a/sound/soc/mediatek/mt8189/mt8189-nau8825.c b/sound/soc/mediatek/mt8189/mt8189-nau8825.c
index b551477cef51..cfa78b01a30b 100644
--- a/sound/soc/mediatek/mt8189/mt8189-nau8825.c
+++ b/sound/soc/mediatek/mt8189/mt8189-nau8825.c
@@ -1154,12 +1154,12 @@ static const struct mtk_soundcard_pdata mt8188_es8326_card = {
 };
 
 static const struct of_device_id mt8189_nau8825_dt_match[] = {
-	{.compatible = "mediatek,mt8189-nau8825", .data = &mt8189_nau8825_card,},
-	{.compatible = "mediatek,mt8189-rt5650", .data = &mt8189_rt5650_card,},
-	{.compatible = "mediatek,mt8189-rt5682s", .data = &mt8189_rt5682s_card,},
-	{.compatible = "mediatek,mt8189-rt5682i", .data = &mt8189_rt5682i_card,},
-	{.compatible = "mediatek,mt8189-es8326", .data = &mt8188_es8326_card,},
-	{}
+	{ .compatible = "mediatek,mt8189-nau8825", .data = &mt8189_nau8825_card },
+	{ .compatible = "mediatek,mt8189-rt5650", .data = &mt8189_rt5650_card },
+	{ .compatible = "mediatek,mt8189-rt5682s", .data = &mt8189_rt5682s_card },
+	{ .compatible = "mediatek,mt8189-rt5682i", .data = &mt8189_rt5682i_card },
+	{ .compatible = "mediatek,mt8189-es8326", .data = &mt8188_es8326_card },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8189_nau8825_dt_match);
 
diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
index d8d75b0b8bdc..8bb46534a505 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -2317,8 +2317,8 @@ static void mt8192_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8192_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt8192-audio", },
-	{},
+	{ .compatible = "mediatek,mt8192-audio" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8192_afe_pcm_dt_match);
 
diff --git a/sound/soc/mediatek/mt8192/mt8192-mt6359-rt1015-rt5682.c b/sound/soc/mediatek/mt8192/mt8192-mt6359-rt1015-rt5682.c
index b010726e9b57..9c2cd831d93f 100644
--- a/sound/soc/mediatek/mt8192/mt8192-mt6359-rt1015-rt5682.c
+++ b/sound/soc/mediatek/mt8192/mt8192-mt6359-rt1015-rt5682.c
@@ -1222,7 +1222,7 @@ static const struct of_device_id mt8192_mt6359_dt_match[] = {
 		.compatible = RT1015P_RT5682S_OF_NAME,
 		.data = &mt8192_mt6359_rt1015p_rt5682s_pdata,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8192_mt6359_dt_match);
 #endif
diff --git a/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c b/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c
index 8ad4600ca9c2..8dc988ff9526 100644
--- a/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c
+++ b/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c
@@ -3219,8 +3219,8 @@ static void mt8195_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8195_afe_pcm_dt_match[] = {
-	{.compatible = "mediatek,mt8195-audio", },
-	{},
+	{ .compatible = "mediatek,mt8195-audio" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8195_afe_pcm_dt_match);
 
diff --git a/sound/soc/mediatek/mt8195/mt8195-mt6359.c b/sound/soc/mediatek/mt8195/mt8195-mt6359.c
index 0040787df22f..2480fb25bd5a 100644
--- a/sound/soc/mediatek/mt8195/mt8195-mt6359.c
+++ b/sound/soc/mediatek/mt8195/mt8195-mt6359.c
@@ -1558,7 +1558,7 @@ static const struct of_device_id mt8195_mt6359_dt_match[] = {
 		.compatible = "mediatek,mt8195_mt6359",
 		.data = &mt8195_mt6359_card,
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8195_mt6359_dt_match);
 
diff --git a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
index 1194f0557eb8..5946b7805369 100644
--- a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
+++ b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
@@ -2494,8 +2494,8 @@ static void mt8196_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8196_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt8196-afe", },
-	{ /* sentinel */ },
+	{ .compatible = "mediatek,mt8196-afe" },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, mt8196_afe_pcm_dt_match);
 
diff --git a/sound/soc/mediatek/mt8196/mt8196-nau8825.c b/sound/soc/mediatek/mt8196/mt8196-nau8825.c
index dae62d684fea..7e43d01c1b97 100644
--- a/sound/soc/mediatek/mt8196/mt8196-nau8825.c
+++ b/sound/soc/mediatek/mt8196/mt8196-nau8825.c
@@ -843,10 +843,10 @@ static const struct mtk_soundcard_pdata mt8196_rt5650_card = {
 };
 
 static const struct of_device_id mt8196_nau8825_dt_match[] = {
-	{.compatible = "mediatek,mt8196-nau8825-sound", .data = &mt8196_nau8825_card,},
-	{.compatible = "mediatek,mt8196-rt5682s-sound", .data = &mt8196_rt5682s_card,},
-	{.compatible = "mediatek,mt8196-rt5650-sound", .data = &mt8196_rt5650_card,},
-	{}
+	{ .compatible = "mediatek,mt8196-nau8825-sound", .data = &mt8196_nau8825_card },
+	{ .compatible = "mediatek,mt8196-rt5682s-sound", .data = &mt8196_rt5682s_card },
+	{ .compatible = "mediatek,mt8196-rt5650-sound", .data = &mt8196_rt5650_card },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8196_nau8825_dt_match);
 
diff --git a/sound/soc/mediatek/mt8365/mt8365-afe-pcm.c b/sound/soc/mediatek/mt8365/mt8365-afe-pcm.c
index 7e5c9ffb8314..816fbaf74387 100644
--- a/sound/soc/mediatek/mt8365/mt8365-afe-pcm.c
+++ b/sound/soc/mediatek/mt8365/mt8365-afe-pcm.c
@@ -2247,7 +2247,7 @@ static void mt8365_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8365_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt8365-afe-pcm", },
+	{ .compatible = "mediatek,mt8365-afe-pcm" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, mt8365_afe_pcm_dt_match);
diff --git a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
index fc85481b7721..6a32108e8e0b 100644
--- a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
+++ b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
@@ -592,7 +592,7 @@ static void mt8901_card_remove(struct platform_device *pdev)
 
 static const struct platform_device_id mc_id_table[] = {
 	{ .name = "mtk_sdw_mc" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(platform, mc_id_table);
 
diff --git a/sound/soc/meson/aiu.c b/sound/soc/meson/aiu.c
index 7be288cbdec6..c7cecf9dd56c 100644
--- a/sound/soc/meson/aiu.c
+++ b/sound/soc/meson/aiu.c
@@ -371,7 +371,7 @@ static const struct of_device_id aiu_of_match[] = {
 	{ .compatible = "amlogic,aiu-gxl", .data = &aiu_gxl_pdata },
 	{ .compatible = "amlogic,aiu-meson8", .data = &aiu_meson8_pdata },
 	{ .compatible = "amlogic,aiu-meson8b", .data = &aiu_meson8_pdata },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, aiu_of_match);
 
diff --git a/sound/soc/meson/axg-card.c b/sound/soc/meson/axg-card.c
index 540dd51fd898..cfa725f1ce2e 100644
--- a/sound/soc/meson/axg-card.c
+++ b/sound/soc/meson/axg-card.c
@@ -356,7 +356,8 @@ static const struct of_device_id axg_card_of_match[] = {
 	{
 		.compatible = "amlogic,axg-sound-card",
 		.data = &axg_card_match_data,
-	}, {}
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axg_card_of_match);
 
diff --git a/sound/soc/meson/axg-frddr.c b/sound/soc/meson/axg-frddr.c
index e70c8c34c7db..98633ff6a6d0 100644
--- a/sound/soc/meson/axg-frddr.c
+++ b/sound/soc/meson/axg-frddr.c
@@ -382,7 +382,8 @@ static const struct of_device_id axg_frddr_of_match[] = {
 	}, {
 		.compatible = "amlogic,sm1-frddr",
 		.data = &sm1_frddr_match_data,
-	}, {}
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axg_frddr_of_match);
 
diff --git a/sound/soc/meson/axg-pdm.c b/sound/soc/meson/axg-pdm.c
index 7e54bbb05b3a..12c54372994d 100644
--- a/sound/soc/meson/axg-pdm.c
+++ b/sound/soc/meson/axg-pdm.c
@@ -579,7 +579,8 @@ static const struct of_device_id axg_pdm_of_match[] = {
 	{
 		.compatible = "amlogic,axg-pdm",
 		.data = &axg_pdm_config,
-	}, {}
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axg_pdm_of_match);
 
diff --git a/sound/soc/meson/axg-spdifin.c b/sound/soc/meson/axg-spdifin.c
index b9c3c6ff59ab..cc0d9b2ca266 100644
--- a/sound/soc/meson/axg-spdifin.c
+++ b/sound/soc/meson/axg-spdifin.c
@@ -400,7 +400,8 @@ static const struct of_device_id axg_spdifin_of_match[] = {
 	{
 		.compatible = "amlogic,axg-spdifin",
 		.data = &axg_cfg,
-	}, {}
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axg_spdifin_of_match);
 
diff --git a/sound/soc/meson/axg-spdifout.c b/sound/soc/meson/axg-spdifout.c
index e2374ea16ffc..4f7e399a39fd 100644
--- a/sound/soc/meson/axg-spdifout.c
+++ b/sound/soc/meson/axg-spdifout.c
@@ -394,8 +394,8 @@ static const struct regmap_config axg_spdifout_regmap_cfg = {
 };
 
 static const struct of_device_id axg_spdifout_of_match[] = {
-	{ .compatible = "amlogic,axg-spdifout", },
-	{}
+	{ .compatible = "amlogic,axg-spdifout" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axg_spdifout_of_match);
 
diff --git a/sound/soc/meson/axg-tdm-interface.c b/sound/soc/meson/axg-tdm-interface.c
index 9617bad0b572..0ba3df225e32 100644
--- a/sound/soc/meson/axg-tdm-interface.c
+++ b/sound/soc/meson/axg-tdm-interface.c
@@ -519,8 +519,8 @@ static const struct snd_soc_component_driver axg_tdm_iface_component_drv = {
 };
 
 static const struct of_device_id axg_tdm_iface_of_match[] = {
-	{ .compatible = "amlogic,axg-tdm-iface", },
-	{}
+	{ .compatible = "amlogic,axg-tdm-iface" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axg_tdm_iface_of_match);
 
diff --git a/sound/soc/meson/axg-tdmin.c b/sound/soc/meson/axg-tdmin.c
index c8f6ea24ae78..c47c4ef56eda 100644
--- a/sound/soc/meson/axg-tdmin.c
+++ b/sound/soc/meson/axg-tdmin.c
@@ -242,7 +242,8 @@ static const struct of_device_id axg_tdmin_of_match[] = {
 	}, {
 		.compatible = "amlogic,sm1-tdmin",
 		.data = &axg_tdmin_drv,
-	}, {}
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axg_tdmin_of_match);
 
diff --git a/sound/soc/meson/axg-tdmout.c b/sound/soc/meson/axg-tdmout.c
index c4039e4f0847..60b18d80bc1a 100644
--- a/sound/soc/meson/axg-tdmout.c
+++ b/sound/soc/meson/axg-tdmout.c
@@ -321,7 +321,8 @@ static const struct of_device_id axg_tdmout_of_match[] = {
 	}, {
 		.compatible = "amlogic,sm1-tdmout",
 		.data = &sm1_tdmout_drv,
-	}, {}
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axg_tdmout_of_match);
 
diff --git a/sound/soc/meson/axg-toddr.c b/sound/soc/meson/axg-toddr.c
index 03512da4092b..cd3500a5712b 100644
--- a/sound/soc/meson/axg-toddr.c
+++ b/sound/soc/meson/axg-toddr.c
@@ -335,7 +335,8 @@ static const struct of_device_id axg_toddr_of_match[] = {
 	}, {
 		.compatible = "amlogic,sm1-toddr",
 		.data = &sm1_toddr_match_data,
-	}, {}
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axg_toddr_of_match);
 
diff --git a/sound/soc/meson/g12a-toacodec.c b/sound/soc/meson/g12a-toacodec.c
index ecee099ac8bf..2fa6cd9efadb 100644
--- a/sound/soc/meson/g12a-toacodec.c
+++ b/sound/soc/meson/g12a-toacodec.c
@@ -349,7 +349,7 @@ static const struct of_device_id g12a_toacodec_of_match[] = {
 		.compatible = "amlogic,s4-toacodec",
 		.data = &s4_toacodec_match_data,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, g12a_toacodec_of_match);
 
diff --git a/sound/soc/meson/g12a-tohdmitx.c b/sound/soc/meson/g12a-tohdmitx.c
index 967109ca2b57..0ae94afd79a2 100644
--- a/sound/soc/meson/g12a-tohdmitx.c
+++ b/sound/soc/meson/g12a-tohdmitx.c
@@ -237,8 +237,8 @@ static const struct regmap_config g12a_tohdmitx_regmap_cfg = {
 };
 
 static const struct of_device_id g12a_tohdmitx_of_match[] = {
-	{ .compatible = "amlogic,g12a-tohdmitx", },
-	{}
+	{ .compatible = "amlogic,g12a-tohdmitx" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, g12a_tohdmitx_of_match);
 
diff --git a/sound/soc/meson/gx-card.c b/sound/soc/meson/gx-card.c
index c99cc7adb92b..263ee936f24d 100644
--- a/sound/soc/meson/gx-card.c
+++ b/sound/soc/meson/gx-card.c
@@ -127,7 +127,8 @@ static const struct of_device_id gx_card_of_match[] = {
 	{
 		.compatible = "amlogic,gx-sound-card",
 		.data = &gx_card_match_data,
-	}, {}
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, gx_card_of_match);
 
diff --git a/sound/soc/meson/t9015.c b/sound/soc/meson/t9015.c
index 3e03df893f4a..d7b7f0c2fd41 100644
--- a/sound/soc/meson/t9015.c
+++ b/sound/soc/meson/t9015.c
@@ -298,7 +298,7 @@ static int t9015_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id t9015_ids[] = {
-	{ .compatible = "amlogic,t9015", },
+	{ .compatible = "amlogic,t9015" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, t9015_ids);
diff --git a/sound/soc/mxs/mxs-saif.c b/sound/soc/mxs/mxs-saif.c
index abdead349a4d..217268cc9fc2 100644
--- a/sound/soc/mxs/mxs-saif.c
+++ b/sound/soc/mxs/mxs-saif.c
@@ -876,7 +876,7 @@ static int mxs_saif_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id mxs_saif_dt_ids[] = {
-	{ .compatible = "fsl,imx28-saif", },
+	{ .compatible = "fsl,imx28-saif" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, mxs_saif_dt_ids);
diff --git a/sound/soc/mxs/mxs-sgtl5000.c b/sound/soc/mxs/mxs-sgtl5000.c
index a253a48ca59c..d6c7ab14368c 100644
--- a/sound/soc/mxs/mxs-sgtl5000.c
+++ b/sound/soc/mxs/mxs-sgtl5000.c
@@ -175,7 +175,7 @@ static void mxs_sgtl5000_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mxs_sgtl5000_dt_ids[] = {
-	{ .compatible = "fsl,mxs-audio-sgtl5000", },
+	{ .compatible = "fsl,mxs-audio-sgtl5000" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, mxs_sgtl5000_dt_ids);
diff --git a/sound/soc/pxa/mmp-sspa.c b/sound/soc/pxa/mmp-sspa.c
index 48f028e04dad..800e3c80299c 100644
--- a/sound/soc/pxa/mmp-sspa.c
+++ b/sound/soc/pxa/mmp-sspa.c
@@ -581,9 +581,8 @@ static void asoc_mmp_sspa_remove(struct platform_device *pdev)
 #ifdef CONFIG_OF
 static const struct of_device_id mmp_sspa_of_match[] = {
 	{ .compatible = "marvell,mmp-sspa" },
-	{},
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, mmp_sspa_of_match);
 #endif
 
diff --git a/sound/soc/pxa/pxa-ssp.c b/sound/soc/pxa/pxa-ssp.c
index 53682c9f2ccc..758d736dc0b5 100644
--- a/sound/soc/pxa/pxa-ssp.c
+++ b/sound/soc/pxa/pxa-ssp.c
@@ -867,7 +867,7 @@ static const struct snd_soc_component_driver pxa_ssp_component = {
 #ifdef CONFIG_OF
 static const struct of_device_id pxa_ssp_of_ids[] = {
 	{ .compatible = "mrvl,pxa-ssp-dai" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, pxa_ssp_of_ids);
 #endif
diff --git a/sound/soc/pxa/pxa2xx-ac97.c b/sound/soc/pxa/pxa2xx-ac97.c
index 7b9036947dfc..1b4d612163cd 100644
--- a/sound/soc/pxa/pxa2xx-ac97.c
+++ b/sound/soc/pxa/pxa2xx-ac97.c
@@ -210,9 +210,9 @@ static const struct snd_soc_component_driver pxa_ac97_component = {
 
 #ifdef CONFIG_OF
 static const struct of_device_id pxa2xx_ac97_dt_ids[] = {
-	{ .compatible = "marvell,pxa250-ac97", },
-	{ .compatible = "marvell,pxa270-ac97", },
-	{ .compatible = "marvell,pxa300-ac97", },
+	{ .compatible = "marvell,pxa250-ac97" },
+	{ .compatible = "marvell,pxa270-ac97" },
+	{ .compatible = "marvell,pxa300-ac97" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pxa2xx_ac97_dt_ids);
diff --git a/sound/soc/qcom/apq8016_sbc.c b/sound/soc/qcom/apq8016_sbc.c
index f2dc9a93beb5..9084f44fd7e6 100644
--- a/sound/soc/qcom/apq8016_sbc.c
+++ b/sound/soc/qcom/apq8016_sbc.c
@@ -337,7 +337,7 @@ static int apq8016_sbc_platform_probe(struct platform_device *pdev)
 static const struct of_device_id apq8016_sbc_device_id[] = {
 	{ .compatible = "qcom,apq8016-sbc-sndcard", .data = apq8016_sbc_add_ops },
 	{ .compatible = "qcom,msm8916-qdsp6-sndcard", .data = msm8916_qdsp6_add_ops },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, apq8016_sbc_device_id);
 
diff --git a/sound/soc/qcom/apq8096.c b/sound/soc/qcom/apq8096.c
index 9a7cdf02f883..d2b4730d4b53 100644
--- a/sound/soc/qcom/apq8096.c
+++ b/sound/soc/qcom/apq8096.c
@@ -125,10 +125,9 @@ static int apq8096_platform_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id msm_snd_apq8096_dt_match[] = {
-	{.compatible = "qcom,apq8096-sndcard"},
-	{}
+	{ .compatible = "qcom,apq8096-sndcard" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, msm_snd_apq8096_dt_match);
 
 static struct platform_driver msm_snd_apq8096_driver = {
diff --git a/sound/soc/qcom/lpass-apq8016.c b/sound/soc/qcom/lpass-apq8016.c
index aafb14904d74..922d4a009781 100644
--- a/sound/soc/qcom/lpass-apq8016.c
+++ b/sound/soc/qcom/lpass-apq8016.c
@@ -291,7 +291,7 @@ static const struct lpass_variant apq8016_data = {
 static const struct of_device_id apq8016_lpass_cpu_device_id[] = {
 	{ .compatible = "qcom,lpass-cpu-apq8016", .data = &apq8016_data },
 	{ .compatible = "qcom,apq8016-lpass-cpu", .data = &apq8016_data },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, apq8016_lpass_cpu_device_id);
 
diff --git a/sound/soc/qcom/lpass-ipq806x.c b/sound/soc/qcom/lpass-ipq806x.c
index 86ada6bec203..e0d9a9b2c914 100644
--- a/sound/soc/qcom/lpass-ipq806x.c
+++ b/sound/soc/qcom/lpass-ipq806x.c
@@ -162,7 +162,7 @@ static const struct lpass_variant ipq806x_data = {
 
 static const struct of_device_id ipq806x_lpass_cpu_device_id[] = {
 	{ .compatible = "qcom,lpass-cpu", .data = &ipq806x_data },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ipq806x_lpass_cpu_device_id);
 
diff --git a/sound/soc/qcom/lpass-sc7180.c b/sound/soc/qcom/lpass-sc7180.c
index f96dab8d188c..7831f5ef2e61 100644
--- a/sound/soc/qcom/lpass-sc7180.c
+++ b/sound/soc/qcom/lpass-sc7180.c
@@ -305,8 +305,8 @@ static const struct lpass_variant sc7180_data = {
 };
 
 static const struct of_device_id sc7180_lpass_cpu_device_id[] = {
-	{.compatible = "qcom,sc7180-lpass-cpu", .data = &sc7180_data},
-	{}
+	{ .compatible = "qcom,sc7180-lpass-cpu", .data = &sc7180_data },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sc7180_lpass_cpu_device_id);
 
diff --git a/sound/soc/qcom/lpass-sc7280.c b/sound/soc/qcom/lpass-sc7280.c
index 6f9094eb8eb4..bee1757018e1 100644
--- a/sound/soc/qcom/lpass-sc7280.c
+++ b/sound/soc/qcom/lpass-sc7280.c
@@ -435,8 +435,8 @@ static const struct lpass_variant sc7280_data = {
 };
 
 static const struct of_device_id sc7280_lpass_cpu_device_id[] = {
-	{.compatible = "qcom,sc7280-lpass-cpu", .data = &sc7280_data},
-	{}
+	{ .compatible = "qcom,sc7280-lpass-cpu", .data = &sc7280_data },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sc7280_lpass_cpu_device_id);
 
diff --git a/sound/soc/qcom/lpass-sm8650.c b/sound/soc/qcom/lpass-sm8650.c
index 53c155e1b639..8bc5f88fda9d 100644
--- a/sound/soc/qcom/lpass-sm8650.c
+++ b/sound/soc/qcom/lpass-sm8650.c
@@ -631,8 +631,8 @@ static const struct lpass_variant sm8650_data = {
 };
 
 static const struct of_device_id sm8650_lpass_cpu_device_id[] = {
-	{.compatible = "qcom,sm8650-lpass-cpu", .data = &sm8650_data},
-	{}
+	{ .compatible = "qcom,sm8650-lpass-cpu", .data = &sm8650_data },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sm8650_lpass_cpu_device_id);
 
diff --git a/sound/soc/qcom/qaif-shikra.c b/sound/soc/qcom/qaif-shikra.c
index 2db3995a2de0..6881252451bb 100644
--- a/sound/soc/qcom/qaif-shikra.c
+++ b/sound/soc/qcom/qaif-shikra.c
@@ -426,7 +426,7 @@ static const struct qaif_variant shikra_qaif_data = {
 
 static const struct of_device_id shikra_qaif_cpu_device_id[] = {
 	{ .compatible = "qcom,shikra-qaif-cpu", .data = &shikra_qaif_data },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, shikra_qaif_cpu_device_id);
 
diff --git a/sound/soc/qcom/qdsp6/q6adm.c b/sound/soc/qcom/qdsp6/q6adm.c
index 39296f5b2ec1..71063e292568 100644
--- a/sound/soc/qcom/qdsp6/q6adm.c
+++ b/sound/soc/qcom/qdsp6/q6adm.c
@@ -592,7 +592,7 @@ static int q6adm_probe(struct apr_device *adev)
 #ifdef CONFIG_OF
 static const struct of_device_id q6adm_device_id[]  = {
 	{ .compatible = "qcom,q6adm" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6adm_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6afe-clocks.c b/sound/soc/qcom/qdsp6/q6afe-clocks.c
index 84b9018c36ba..0b15098f28db 100644
--- a/sound/soc/qcom/qdsp6/q6afe-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6afe-clocks.c
@@ -102,7 +102,7 @@ static const struct q6dsp_clk_desc q6dsp_clk_q6afe __maybe_unused = {
 #ifdef CONFIG_OF
 static const struct of_device_id q6afe_clock_device_id[] = {
 	{ .compatible = "qcom,q6afe-clocks", .data = &q6dsp_clk_q6afe },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6afe_clock_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6afe-dai.c
index ddcae0c382fe..addf847189b9 100644
--- a/sound/soc/qcom/qdsp6/q6afe-dai.c
+++ b/sound/soc/qcom/qdsp6/q6afe-dai.c
@@ -1183,7 +1183,7 @@ static int q6afe_dai_dev_probe(struct platform_device *pdev)
 #ifdef CONFIG_OF
 static const struct of_device_id q6afe_dai_device_id[] = {
 	{ .compatible = "qcom,q6afe-dais" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6afe_dai_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6afe.c b/sound/soc/qcom/qdsp6/q6afe.c
index 4b2620cb9c4a..22126b5972ce 100644
--- a/sound/soc/qcom/qdsp6/q6afe.c
+++ b/sound/soc/qcom/qdsp6/q6afe.c
@@ -1994,7 +1994,7 @@ static int q6afe_probe(struct apr_device *adev)
 #ifdef CONFIG_OF
 static const struct of_device_id q6afe_device_id[]  = {
 	{ .compatible = "qcom,q6afe" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6afe_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..82f721612985 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -1480,7 +1480,7 @@ static int q6apm_dai_probe(struct platform_device *pdev)
 #ifdef CONFIG_OF
 static const struct of_device_id q6apm_dai_device_id[] = {
 	{ .compatible = "qcom,q6apm-dais" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6apm_dai_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6apm-lpass-dais.c b/sound/soc/qcom/qdsp6/q6apm-lpass-dais.c
index d43d97d13841..85184be4c7e3 100644
--- a/sound/soc/qcom/qdsp6/q6apm-lpass-dais.c
+++ b/sound/soc/qcom/qdsp6/q6apm-lpass-dais.c
@@ -554,7 +554,7 @@ static int q6apm_lpass_dai_dev_probe(struct platform_device *pdev)
 #ifdef CONFIG_OF
 static const struct of_device_id q6apm_lpass_dai_device_id[] = {
 	{ .compatible = "qcom,q6apm-lpass-dais" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6apm_lpass_dai_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index bf95796aa5ee..4da20476d3a6 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -1038,7 +1038,7 @@ static int apm_callback(const struct gpr_resp_pkt *data, void *priv, int op)
 #ifdef CONFIG_OF
 static const struct of_device_id apm_device_id[]  = {
 	{ .compatible = "qcom,q6apm" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, apm_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 57cbce2bb0cb..3d51be62f0b5 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -1345,7 +1345,7 @@ static int q6asm_dai_probe(struct platform_device *pdev)
 #ifdef CONFIG_OF
 static const struct of_device_id q6asm_dai_device_id[] = {
 	{ .compatible = "qcom,q6asm-dais" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6asm_dai_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6asm.c b/sound/soc/qcom/qdsp6/q6asm.c
index ee1930e41d4b..0405630445d2 100644
--- a/sound/soc/qcom/qdsp6/q6asm.c
+++ b/sound/soc/qcom/qdsp6/q6asm.c
@@ -1796,7 +1796,7 @@ static int q6asm_probe(struct apr_device *adev)
 #ifdef CONFIG_OF
 static const struct of_device_id q6asm_device_id[]  = {
 	{ .compatible = "qcom,q6asm" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6asm_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6core.c b/sound/soc/qcom/qdsp6/q6core.c
index 48825756a7ab..6ea8e1db23d7 100644
--- a/sound/soc/qcom/qdsp6/q6core.c
+++ b/sound/soc/qcom/qdsp6/q6core.c
@@ -355,7 +355,7 @@ static void q6core_exit(struct apr_device *adev)
 #ifdef CONFIG_OF
 static const struct of_device_id q6core_device_id[]  = {
 	{ .compatible = "qcom,q6core" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6core_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6prm-clocks.c b/sound/soc/qcom/qdsp6/q6prm-clocks.c
index b4f9abbe02cb..355d647a4de0 100644
--- a/sound/soc/qcom/qdsp6/q6prm-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6prm-clocks.c
@@ -111,7 +111,7 @@ static const struct q6dsp_clk_desc q6dsp_clk_q6prm __maybe_unused = {
 #ifdef CONFIG_OF
 static const struct of_device_id q6prm_clock_device_id[] = {
 	{ .compatible = "qcom,q6prm-lpass-clocks", .data = &q6dsp_clk_q6prm },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6prm_clock_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6prm.c b/sound/soc/qcom/qdsp6/q6prm.c
index b58496c34c80..7660715c5754 100644
--- a/sound/soc/qcom/qdsp6/q6prm.c
+++ b/sound/soc/qcom/qdsp6/q6prm.c
@@ -241,7 +241,7 @@ static int prm_probe(gpr_device_t *gdev)
 #ifdef CONFIG_OF
 static const struct of_device_id prm_device_id[]  = {
 	{ .compatible = "qcom,q6prm" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, prm_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6routing.c
index 5e532b8336df..f1a54691850f 100644
--- a/sound/soc/qcom/qdsp6/q6routing.c
+++ b/sound/soc/qcom/qdsp6/q6routing.c
@@ -1244,7 +1244,7 @@ static void q6pcm_routing_remove(struct platform_device *pdev)
 #ifdef CONFIG_OF
 static const struct of_device_id q6pcm_routing_device_id[] = {
 	{ .compatible = "qcom,q6adm-routing" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6pcm_routing_device_id);
 #endif
diff --git a/sound/soc/qcom/qdsp6/q6usb.c b/sound/soc/qcom/qdsp6/q6usb.c
index bf1d42780b70..d5ddf57d88e8 100644
--- a/sound/soc/qcom/qdsp6/q6usb.c
+++ b/sound/soc/qcom/qdsp6/q6usb.c
@@ -408,7 +408,7 @@ static int q6usb_dai_dev_probe(struct platform_device *pdev)
 
 static const struct of_device_id q6usb_dai_device_id[] = {
 	{ .compatible = "qcom,q6usb" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, q6usb_dai_device_id);
 
diff --git a/sound/soc/qcom/sc7180.c b/sound/soc/qcom/sc7180.c
index 3b34e11d5dc6..a01d61c4a587 100644
--- a/sound/soc/qcom/sc7180.c
+++ b/sound/soc/qcom/sc7180.c
@@ -561,10 +561,10 @@ static int sc7180_snd_platform_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id sc7180_snd_device_id[]  = {
-	{.compatible = "google,sc7180-trogdor"},
-	{.compatible = "google,sc7180-coachz"},
-	{.compatible = "qcom,sc7180-qdsp6-sndcard"},
-	{},
+	{ .compatible = "google,sc7180-trogdor" },
+	{ .compatible = "google,sc7180-coachz" },
+	{ .compatible = "qcom,sc7180-qdsp6-sndcard" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sc7180_snd_device_id);
 
diff --git a/sound/soc/qcom/sc7280.c b/sound/soc/qcom/sc7280.c
index b17285bf66fe..e894baad058f 100644
--- a/sound/soc/qcom/sc7280.c
+++ b/sound/soc/qcom/sc7280.c
@@ -381,7 +381,7 @@ static int sc7280_snd_platform_probe(struct platform_device *pdev)
 
 static const struct of_device_id sc7280_snd_device_id[]  = {
 	{ .compatible = "google,sc7280-herobrine" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sc7280_snd_device_id);
 
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 89f14d435005..f3c5200aa342 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -970,9 +970,8 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,sm8550-sndcard", .data = &sm8550_priv_data },
 	{ .compatible = "qcom,sm8650-sndcard", .data = &sm8650_priv_data },
 	{ .compatible = "qcom,sm8750-sndcard", .data = &sm8750_priv_data },
-	{}
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, snd_sc8280xp_dt_match);
 
 static struct platform_driver snd_sc8280xp_driver = {
diff --git a/sound/soc/qcom/sdm845.c b/sound/soc/qcom/sdm845.c
index 0fa2fa6201e2..6c20547f07a5 100644
--- a/sound/soc/qcom/sdm845.c
+++ b/sound/soc/qcom/sdm845.c
@@ -614,7 +614,7 @@ static const struct of_device_id sdm845_snd_device_id[]  = {
 	/* Do not grow the list for compatible devices */
 	{ .compatible = "qcom,db845c-sndcard" },
 	{ .compatible = "lenovo,yoga-c630-sndcard" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sdm845_snd_device_id);
 
diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index 89e5259388b9..88ca78c1cb90 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -230,9 +230,8 @@ static const struct of_device_id snd_sm8250_dt_match[] = {
 	{ .compatible = "qcom,sdm660-sndcard", .data = "sdm660" },
 	{ .compatible = "qcom,sm8250-sndcard", .data = "sm8250" },
 	{ .compatible = "qcom,sm8350-sndcard", .data = "sm8350" },
-	{}
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, snd_sm8250_dt_match);
 
 static struct platform_driver snd_sm8250_driver = {
diff --git a/sound/soc/qcom/storm.c b/sound/soc/qcom/storm.c
index 3bca122fd712..674ff79d564e 100644
--- a/sound/soc/qcom/storm.c
+++ b/sound/soc/qcom/storm.c
@@ -124,7 +124,7 @@ static int storm_platform_probe(struct platform_device *pdev)
 #ifdef CONFIG_OF
 static const struct of_device_id storm_device_id[]  = {
 	{ .compatible = "google,storm-audio" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, storm_device_id);
 #endif
diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 4fe86ec062c4..97a936570291 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -427,7 +427,7 @@ static int x1e80100_platform_probe(struct platform_device *pdev)
 static const struct of_device_id snd_x1e80100_dt_match[] = {
 	{ .compatible = "qcom,x1e80100-sndcard", .data = "x1e80100" },
 	{ .compatible = "qcom,glymur-sndcard", .data = "glymur" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, snd_x1e80100_dt_match);
 
diff --git a/sound/soc/renesas/fsi.c b/sound/soc/renesas/fsi.c
index 35c3bc456dc1..cf0694aa424f 100644
--- a/sound/soc/renesas/fsi.c
+++ b/sound/soc/renesas/fsi.c
@@ -1978,9 +1978,9 @@ static const struct fsi_core fsi2_core = {
 };
 
 static const struct of_device_id fsi_of_match[] = {
-	{ .compatible = "renesas,sh_fsi",	.data = &fsi1_core},
-	{ .compatible = "renesas,sh_fsi2",	.data = &fsi2_core},
-	{},
+	{ .compatible = "renesas,sh_fsi", .data = &fsi1_core },
+	{ .compatible = "renesas,sh_fsi2", .data = &fsi2_core },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fsi_of_match);
 
diff --git a/sound/soc/renesas/rcar/core.c b/sound/soc/renesas/rcar/core.c
index d42abd2fc766..233e81315dad 100644
--- a/sound/soc/renesas/rcar/core.c
+++ b/sound/soc/renesas/rcar/core.c
@@ -108,7 +108,7 @@ static const struct of_device_id rsnd_of_match[] = {
 	{ .compatible = "renesas,rcar_sound-r8a77990", .data = (void *)(RSND_GEN3 | RSND_SOC_E) },
 	{ .compatible = "renesas,r9a09g047-sound",
 			.data = (void *)(RSND_RZ3 | RSND_RZG3E | RSND_SSIU_BUSIF_STATUS_COUNT_2) },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rsnd_of_match);
 
diff --git a/sound/soc/renesas/rcar/msiof.c b/sound/soc/renesas/rcar/msiof.c
index 42049a9a2349..7c560ae7ea32 100644
--- a/sound/soc/renesas/rcar/msiof.c
+++ b/sound/soc/renesas/rcar/msiof.c
@@ -601,8 +601,8 @@ static int msiof_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id msiof_of_match[] = {
-	{ .compatible = "renesas,rcar-gen4-msiof", },
-	{},
+	{ .compatible = "renesas,rcar-gen4-msiof" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, msiof_of_match);
 
diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index b9ce2a8c4885..fc986acba147 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -1165,7 +1165,7 @@ static int rz_ssi_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id rz_ssi_of_match[] = {
-	{ .compatible = "renesas,rz-ssi", },
+	{ .compatible = "renesas,rz-ssi" },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, rz_ssi_of_match);
diff --git a/sound/soc/rockchip/rk3288_hdmi_analog.c b/sound/soc/rockchip/rk3288_hdmi_analog.c
index 036bb958acd2..5e4d15350dd4 100644
--- a/sound/soc/rockchip/rk3288_hdmi_analog.c
+++ b/sound/soc/rockchip/rk3288_hdmi_analog.c
@@ -257,10 +257,9 @@ static void snd_rk_mc_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id rockchip_sound_of_match[] = {
-	{ .compatible = "rockchip,rk3288-hdmi-analog", },
-	{},
+	{ .compatible = "rockchip,rk3288-hdmi-analog" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, rockchip_sound_of_match);
 
 static struct platform_driver rockchip_sound_driver = {
diff --git a/sound/soc/rockchip/rk3399_gru_sound.c b/sound/soc/rockchip/rk3399_gru_sound.c
index 0ace657c41c0..18ed9a84e65f 100644
--- a/sound/soc/rockchip/rk3399_gru_sound.c
+++ b/sound/soc/rockchip/rk3399_gru_sound.c
@@ -616,8 +616,8 @@ static int rockchip_sound_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id rockchip_sound_of_match[] = {
-	{ .compatible = "rockchip,rk3399-gru-sound", },
-	{},
+	{ .compatible = "rockchip,rk3399-gru-sound" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rockchip_sound_of_match);
 
diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 6dbc6067fd92..f3ed9864e625 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -660,22 +660,22 @@ static const struct rk_i2s_pins rk3399_i2s_pins = {
 };
 
 static const struct of_device_id rockchip_i2s_match[] = {
-	{ .compatible = "rockchip,px30-i2s", },
-	{ .compatible = "rockchip,rk1808-i2s", },
-	{ .compatible = "rockchip,rk3036-i2s", },
-	{ .compatible = "rockchip,rk3066-i2s", },
-	{ .compatible = "rockchip,rk3128-i2s", },
-	{ .compatible = "rockchip,rk3188-i2s", },
-	{ .compatible = "rockchip,rk3228-i2s", },
-	{ .compatible = "rockchip,rk3288-i2s", },
-	{ .compatible = "rockchip,rk3308-i2s", },
-	{ .compatible = "rockchip,rk3328-i2s", },
-	{ .compatible = "rockchip,rk3366-i2s", },
-	{ .compatible = "rockchip,rk3368-i2s", },
+	{ .compatible = "rockchip,px30-i2s" },
+	{ .compatible = "rockchip,rk1808-i2s" },
+	{ .compatible = "rockchip,rk3036-i2s" },
+	{ .compatible = "rockchip,rk3066-i2s" },
+	{ .compatible = "rockchip,rk3128-i2s" },
+	{ .compatible = "rockchip,rk3188-i2s" },
+	{ .compatible = "rockchip,rk3228-i2s" },
+	{ .compatible = "rockchip,rk3288-i2s" },
+	{ .compatible = "rockchip,rk3308-i2s" },
+	{ .compatible = "rockchip,rk3328-i2s" },
+	{ .compatible = "rockchip,rk3366-i2s" },
+	{ .compatible = "rockchip,rk3368-i2s" },
 	{ .compatible = "rockchip,rk3399-i2s", .data = &rk3399_i2s_pins },
-	{ .compatible = "rockchip,rk3588-i2s", },
-	{ .compatible = "rockchip,rv1126-i2s", },
-	{},
+	{ .compatible = "rockchip,rk3588-i2s" },
+	{ .compatible = "rockchip,rv1126-i2s" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rockchip_i2s_match);
 
diff --git a/sound/soc/rockchip/rockchip_i2s_tdm.c b/sound/soc/rockchip/rockchip_i2s_tdm.c
index 9f575d12d11a..76f8c05bcec7 100644
--- a/sound/soc/rockchip/rockchip_i2s_tdm.c
+++ b/sound/soc/rockchip/rockchip_i2s_tdm.c
@@ -1095,7 +1095,7 @@ static const struct of_device_id rockchip_i2s_tdm_match[] = {
 	{ .compatible = "rockchip,rk3568-i2s-tdm", .data = &rk3568_i2s_soc_data },
 	{ .compatible = "rockchip,rk3588-i2s-tdm" },
 	{ .compatible = "rockchip,rv1126-i2s-tdm", .data = &rv1126_i2s_soc_data },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rockchip_i2s_tdm_match);
 
diff --git a/sound/soc/rockchip/rockchip_max98090.c b/sound/soc/rockchip/rockchip_max98090.c
index de392b420ebd..8e6102346cb5 100644
--- a/sound/soc/rockchip/rockchip_max98090.c
+++ b/sound/soc/rockchip/rockchip_max98090.c
@@ -454,10 +454,9 @@ static int snd_rk_mc_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id rockchip_max98090_of_match[] = {
-	{ .compatible = "rockchip,rockchip-audio-max98090", },
-	{},
+	{ .compatible = "rockchip,rockchip-audio-max98090" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, rockchip_max98090_of_match);
 
 static struct platform_driver snd_rk_mc_driver = {
diff --git a/sound/soc/rockchip/rockchip_pdm.c b/sound/soc/rockchip/rockchip_pdm.c
index bb733d0b36d1..c68d0dd80a3c 100644
--- a/sound/soc/rockchip/rockchip_pdm.c
+++ b/sound/soc/rockchip/rockchip_pdm.c
@@ -535,19 +535,31 @@ static const struct regmap_config rockchip_pdm_regmap_config = {
 };
 
 static const struct of_device_id rockchip_pdm_match[] = {
-	{ .compatible = "rockchip,pdm",
-	  .data = (void *)RK_PDM_RK3229 },
-	{ .compatible = "rockchip,px30-pdm",
-	  .data = (void *)RK_PDM_RK3308 },
-	{ .compatible = "rockchip,rk1808-pdm",
-	  .data = (void *)RK_PDM_RK3308 },
-	{ .compatible = "rockchip,rk3308-pdm",
-	  .data = (void *)RK_PDM_RK3308 },
-	{ .compatible = "rockchip,rk3568-pdm",
-	  .data = (void *)RK_PDM_RV1126 },
-	{ .compatible = "rockchip,rv1126-pdm",
-	  .data = (void *)RK_PDM_RV1126 },
-	{},
+	{
+		.compatible = "rockchip,pdm",
+		.data = (void *)RK_PDM_RK3229,
+	},
+	{
+		.compatible = "rockchip,px30-pdm",
+		.data = (void *)RK_PDM_RK3308,
+	},
+	{
+		.compatible = "rockchip,rk1808-pdm",
+		.data = (void *)RK_PDM_RK3308,
+	},
+	{
+		.compatible = "rockchip,rk3308-pdm",
+		.data = (void *)RK_PDM_RK3308,
+	},
+	{
+		.compatible = "rockchip,rk3568-pdm",
+		.data = (void *)RK_PDM_RV1126,
+	},
+	{
+		.compatible = "rockchip,rv1126-pdm",
+		.data = (void *)RK_PDM_RV1126,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rockchip_pdm_match);
 
diff --git a/sound/soc/rockchip/rockchip_rt5645.c b/sound/soc/rockchip/rockchip_rt5645.c
index 0432eeabc64e..b4f9bb104ab0 100644
--- a/sound/soc/rockchip/rockchip_rt5645.c
+++ b/sound/soc/rockchip/rockchip_rt5645.c
@@ -222,10 +222,9 @@ static void snd_rk_mc_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id rockchip_rt5645_of_match[] = {
-	{ .compatible = "rockchip,rockchip-audio-rt5645", },
-	{},
+	{ .compatible = "rockchip,rockchip-audio-rt5645" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, rockchip_rt5645_of_match);
 
 static struct platform_driver snd_rk_mc_driver = {
diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 866b68cc706c..8b70eb01bae1 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1541,8 +1541,8 @@ static const struct dev_pm_ops rockchip_sai_pm_ops = {
 };
 
 static const struct of_device_id rockchip_sai_match[] = {
-	{ .compatible = "rockchip,rk3576-sai", },
-	{},
+	{ .compatible = "rockchip,rk3576-sai" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rockchip_sai_match);
 
diff --git a/sound/soc/rockchip/rockchip_spdif.c b/sound/soc/rockchip/rockchip_spdif.c
index 969cc95410d2..eaa004a75599 100644
--- a/sound/soc/rockchip/rockchip_spdif.c
+++ b/sound/soc/rockchip/rockchip_spdif.c
@@ -412,25 +412,43 @@ static const struct dev_pm_ops rk_spdif_pm_ops = {
 };
 
 static const struct of_device_id rk_spdif_match[] = {
-	{ .compatible = "rockchip,rk3066-spdif",
-	  .data = (void *)RK_SPDIF_RK3066 },
-	{ .compatible = "rockchip,rk3188-spdif",
-	  .data = (void *)RK_SPDIF_RK3188 },
-	{ .compatible = "rockchip,rk3228-spdif",
-	  .data = (void *)RK_SPDIF_RK3366 },
-	{ .compatible = "rockchip,rk3288-spdif",
-	  .data = (void *)RK_SPDIF_RK3288 },
-	{ .compatible = "rockchip,rk3328-spdif",
-	  .data = (void *)RK_SPDIF_RK3366 },
-	{ .compatible = "rockchip,rk3366-spdif",
-	  .data = (void *)RK_SPDIF_RK3366 },
-	{ .compatible = "rockchip,rk3368-spdif",
-	  .data = (void *)RK_SPDIF_RK3366 },
-	{ .compatible = "rockchip,rk3399-spdif",
-	  .data = (void *)RK_SPDIF_RK3366 },
-	{ .compatible = "rockchip,rk3568-spdif",
-	  .data = (void *)RK_SPDIF_RK3366 },
-	{},
+	{
+		.compatible = "rockchip,rk3066-spdif",
+		.data = (void *)RK_SPDIF_RK3066,
+	},
+	{
+		.compatible = "rockchip,rk3188-spdif",
+		.data = (void *)RK_SPDIF_RK3188,
+	},
+	{
+		.compatible = "rockchip,rk3228-spdif",
+		.data = (void *)RK_SPDIF_RK3366,
+	},
+	{
+		.compatible = "rockchip,rk3288-spdif",
+		.data = (void *)RK_SPDIF_RK3288,
+	},
+	{
+		.compatible = "rockchip,rk3328-spdif",
+		.data = (void *)RK_SPDIF_RK3366,
+	},
+	{
+		.compatible = "rockchip,rk3366-spdif",
+		.data = (void *)RK_SPDIF_RK3366,
+	},
+	{
+		.compatible = "rockchip,rk3368-spdif",
+		.data = (void *)RK_SPDIF_RK3366,
+	},
+	{
+		.compatible = "rockchip,rk3399-spdif",
+		.data = (void *)RK_SPDIF_RK3366,
+	},
+	{
+		.compatible = "rockchip,rk3568-spdif",
+		.data = (void *)RK_SPDIF_RK3366,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rk_spdif_match);
 
diff --git a/sound/soc/samsung/aries_wm8994.c b/sound/soc/samsung/aries_wm8994.c
index 4f383f977fb8..239e0634fa1a 100644
--- a/sound/soc/samsung/aries_wm8994.c
+++ b/sound/soc/samsung/aries_wm8994.c
@@ -528,7 +528,7 @@ static const struct of_device_id samsung_wm8994_of_match[] = {
 		.compatible = "samsung,aries-wm8994",
 		.data = &aries_variant,
 	},
-	{ /* sentinel */ },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, samsung_wm8994_of_match);
 
diff --git a/sound/soc/samsung/arndale.c b/sound/soc/samsung/arndale.c
index 172943bb3b24..778cf5353158 100644
--- a/sound/soc/samsung/arndale.c
+++ b/sound/soc/samsung/arndale.c
@@ -193,10 +193,10 @@ static void arndale_audio_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id arndale_audio_of_match[] = {
-	{ .compatible = "samsung,arndale-rt5631",  .data = &arndale_rt5631 },
+	{ .compatible = "samsung,arndale-rt5631", .data = &arndale_rt5631 },
 	{ .compatible = "samsung,arndale-alc5631", .data = &arndale_rt5631 },
-	{ .compatible = "samsung,arndale-wm1811",  .data = &arndale_wm1811 },
-	{},
+	{ .compatible = "samsung,arndale-wm1811", .data = &arndale_wm1811 },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, arndale_audio_of_match);
 
diff --git a/sound/soc/samsung/i2s.c b/sound/soc/samsung/i2s.c
index fdddd3d4eb65..1a92d0d6a944 100644
--- a/sound/soc/samsung/i2s.c
+++ b/sound/soc/samsung/i2s.c
@@ -1722,7 +1722,7 @@ static const struct of_device_id exynos_i2s_match[] = {
 		.compatible = "tesla,fsd-i2s",
 		.data = &fsd_dai_type,
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, exynos_i2s_match);
 #endif
diff --git a/sound/soc/samsung/midas_wm1811.c b/sound/soc/samsung/midas_wm1811.c
index 872bb7af9e6e..bab12e6e5a14 100644
--- a/sound/soc/samsung/midas_wm1811.c
+++ b/sound/soc/samsung/midas_wm1811.c
@@ -761,7 +761,7 @@ static int midas_probe(struct platform_device *pdev)
 
 static const struct of_device_id midas_of_match[] = {
 	{ .compatible = "samsung,midas-audio" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, midas_of_match);
 
diff --git a/sound/soc/samsung/odroid.c b/sound/soc/samsung/odroid.c
index 1ca87f16887a..965d8b54a078 100644
--- a/sound/soc/samsung/odroid.c
+++ b/sound/soc/samsung/odroid.c
@@ -316,11 +316,11 @@ static void odroid_audio_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id odroid_audio_of_match[] = {
-	{ .compatible	= "hardkernel,odroid-xu3-audio" },
-	{ .compatible	= "hardkernel,odroid-xu4-audio" },
-	{ .compatible	= "samsung,odroid-xu3-audio" },
-	{ .compatible	= "samsung,odroid-xu4-audio" },
-	{ },
+	{ .compatible = "hardkernel,odroid-xu3-audio" },
+	{ .compatible = "hardkernel,odroid-xu4-audio" },
+	{ .compatible = "samsung,odroid-xu3-audio" },
+	{ .compatible = "samsung,odroid-xu4-audio" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, odroid_audio_of_match);
 
diff --git a/sound/soc/samsung/smdk_wm8994.c b/sound/soc/samsung/smdk_wm8994.c
index a8cf07313d24..3ceed30a9331 100644
--- a/sound/soc/samsung/smdk_wm8994.c
+++ b/sound/soc/samsung/smdk_wm8994.c
@@ -128,7 +128,7 @@ static struct snd_soc_card smdk = {
 
 static const struct of_device_id samsung_wm8994_of_match[] = {
 	{ .compatible = "samsung,smdk-wm8994" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, samsung_wm8994_of_match);
 
diff --git a/sound/soc/samsung/snow.c b/sound/soc/samsung/snow.c
index a1a34ec95c82..f7b3b7c73670 100644
--- a/sound/soc/samsung/snow.c
+++ b/sound/soc/samsung/snow.c
@@ -233,10 +233,10 @@ static void snow_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id snow_of_match[] = {
-	{ .compatible = "google,snow-audio-max98090", },
-	{ .compatible = "google,snow-audio-max98091", },
-	{ .compatible = "google,snow-audio-max98095", },
-	{},
+	{ .compatible = "google,snow-audio-max98090" },
+	{ .compatible = "google,snow-audio-max98091" },
+	{ .compatible = "google,snow-audio-max98095" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, snow_of_match);
 
diff --git a/sound/soc/samsung/tm2_wm5110.c b/sound/soc/samsung/tm2_wm5110.c
index 076c8bfc119c..3d988939e953 100644
--- a/sound/soc/samsung/tm2_wm5110.c
+++ b/sound/soc/samsung/tm2_wm5110.c
@@ -652,7 +652,7 @@ static const struct dev_pm_ops tm2_pm_ops = {
 
 static const struct of_device_id tm2_of_match[] = {
 	{ .compatible = "samsung,tm2-audio" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tm2_of_match);
 
diff --git a/sound/soc/sdca/sdca_class_function.c b/sound/soc/sdca/sdca_class_function.c
index 2483ecca7469..8b84dc67b96d 100644
--- a/sound/soc/sdca/sdca_class_function.c
+++ b/sound/soc/sdca/sdca_class_function.c
@@ -610,7 +610,7 @@ static const struct auxiliary_device_id class_function_id_table[] = {
 		.name = "snd_soc_sdca." SDCA_FUNCTION_TYPE_SIMPLE_NAME,
 		.driver_data = SDCA_FUNCTION_TYPE_SIMPLE_JACK,
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(auxiliary, class_function_id_table);
 
diff --git a/sound/soc/sof/imx/imx9.c b/sound/soc/sof/imx/imx9.c
index e56e8a1c8022..933d78a1c6ac 100644
--- a/sound/soc/sof/imx/imx9.c
+++ b/sound/soc/sof/imx/imx9.c
@@ -96,8 +96,7 @@ static const struct of_device_id sof_of_imx9_ids[] = {
 		.compatible = "fsl,imx95-cm7-sof",
 		.data = &IMX_SOF_DEV_DESC_NAME(imx95),
 	},
-	{
-	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sof_of_imx9_ids);
 
diff --git a/sound/soc/sof/mediatek/mt8186/mt8186.c b/sound/soc/sof/mediatek/mt8186/mt8186.c
index 5d3b8bf766d5..d542b6b92533 100644
--- a/sound/soc/sof/mediatek/mt8186/mt8186.c
+++ b/sound/soc/sof/mediatek/mt8186/mt8186.c
@@ -545,8 +545,8 @@ static const struct sof_dev_desc sof_of_mt8188_desc = {
 };
 
 static const struct of_device_id sof_of_mt8186_ids[] = {
-	{ .compatible = "mediatek,mt8186-dsp", .data = &sof_of_mt8186_desc},
-	{ .compatible = "mediatek,mt8188-dsp", .data = &sof_of_mt8188_desc},
+	{ .compatible = "mediatek,mt8186-dsp", .data = &sof_of_mt8186_desc },
+	{ .compatible = "mediatek,mt8188-dsp", .data = &sof_of_mt8188_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, sof_of_mt8186_ids);
diff --git a/sound/soc/sof/mediatek/mt8195/mt8195.c b/sound/soc/sof/mediatek/mt8195/mt8195.c
index ee9be49014f1..c10c199ad503 100644
--- a/sound/soc/sof/mediatek/mt8195/mt8195.c
+++ b/sound/soc/sof/mediatek/mt8195/mt8195.c
@@ -502,7 +502,7 @@ static const struct sof_dev_desc sof_of_mt8195_desc = {
 };
 
 static const struct of_device_id sof_of_mt8195_ids[] = {
-	{ .compatible = "mediatek,mt8195-dsp", .data = &sof_of_mt8195_desc},
+	{ .compatible = "mediatek,mt8195-dsp", .data = &sof_of_mt8195_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, sof_of_mt8195_ids);
diff --git a/sound/soc/sof/sof-client-ipc-flood-test.c b/sound/soc/sof/sof-client-ipc-flood-test.c
index b0d8419addc7..42f3ededbdf0 100644
--- a/sound/soc/sof/sof-client-ipc-flood-test.c
+++ b/sound/soc/sof/sof-client-ipc-flood-test.c
@@ -356,7 +356,7 @@ static void sof_ipc_flood_remove(struct auxiliary_device *auxdev)
 
 static const struct auxiliary_device_id sof_ipc_flood_client_id_table[] = {
 	{ .name = "snd_sof.ipc_flood" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(auxiliary, sof_ipc_flood_client_id_table);
 
diff --git a/sound/soc/sof/sof-client-ipc-kernel-injector.c b/sound/soc/sof/sof-client-ipc-kernel-injector.c
index 16deb117b7b9..6ce9bfd2dbf9 100644
--- a/sound/soc/sof/sof-client-ipc-kernel-injector.c
+++ b/sound/soc/sof/sof-client-ipc-kernel-injector.c
@@ -136,7 +136,7 @@ static void sof_msg_inject_remove(struct auxiliary_device *auxdev)
 
 static const struct auxiliary_device_id sof_msg_inject_client_id_table[] = {
 	{ .name = "snd_sof.kernel_injector" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(auxiliary, sof_msg_inject_client_id_table);
 
diff --git a/sound/soc/sof/sof-client-ipc-msg-injector.c b/sound/soc/sof/sof-client-ipc-msg-injector.c
index bd10fb39457a..d993dc812faa 100644
--- a/sound/soc/sof/sof-client-ipc-msg-injector.c
+++ b/sound/soc/sof/sof-client-ipc-msg-injector.c
@@ -316,7 +316,7 @@ static void sof_msg_inject_remove(struct auxiliary_device *auxdev)
 
 static const struct auxiliary_device_id sof_msg_inject_client_id_table[] = {
 	{ .name = "snd_sof.msg_injector" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(auxiliary, sof_msg_inject_client_id_table);
 
diff --git a/sound/soc/sof/sof-client-probes.c b/sound/soc/sof/sof-client-probes.c
index b3ae232e578a..de8c25fdc7c1 100644
--- a/sound/soc/sof/sof-client-probes.c
+++ b/sound/soc/sof/sof-client-probes.c
@@ -574,9 +574,9 @@ static void sof_probes_client_remove(struct auxiliary_device *auxdev)
 }
 
 static const struct auxiliary_device_id sof_probes_client_id_table[] = {
-	{ .name = "snd_sof.hda-probes", },
-	{ .name = "snd_sof.acp-probes", },
-	{},
+	{ .name = "snd_sof.hda-probes" },
+	{ .name = "snd_sof.acp-probes" },
+	{ }
 };
 MODULE_DEVICE_TABLE(auxiliary, sof_probes_client_id_table);
 
diff --git a/sound/soc/sophgo/cv1800b-sound-adc.c b/sound/soc/sophgo/cv1800b-sound-adc.c
index 5ad4ff52e2c8..d1820e13de86 100644
--- a/sound/soc/sophgo/cv1800b-sound-adc.c
+++ b/sound/soc/sophgo/cv1800b-sound-adc.c
@@ -307,7 +307,6 @@ static const struct of_device_id cv1800b_adc_of_match[] = {
 	{ .compatible = "sophgo,cv1800b-sound-adc" },
 	{ /* sentinel */ }
 };
-
 MODULE_DEVICE_TABLE(of, cv1800b_adc_of_match);
 
 static struct platform_driver cv1800b_adc_driver = {
diff --git a/sound/soc/sophgo/cv1800b-tdm.c b/sound/soc/sophgo/cv1800b-tdm.c
index a70b7281b015..95762b38819a 100644
--- a/sound/soc/sophgo/cv1800b-tdm.c
+++ b/sound/soc/sophgo/cv1800b-tdm.c
@@ -690,7 +690,6 @@ static const struct of_device_id cv1800b_i2s_of_match[] = {
 	{ .compatible = "sophgo,cv1800b-i2s" },
 	{ /* sentinel */ }
 };
-
 MODULE_DEVICE_TABLE(of, cv1800b_i2s_of_match);
 
 static struct platform_driver cv1800b_i2s_driver = {
diff --git a/sound/soc/spacemit/k1_i2s.c b/sound/soc/spacemit/k1_i2s.c
index 6e68decd0c27..7d8d66a2560e 100644
--- a/sound/soc/spacemit/k1_i2s.c
+++ b/sound/soc/spacemit/k1_i2s.c
@@ -489,8 +489,8 @@ static int spacemit_i2s_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id spacemit_i2s_of_match[] = {
-	{ .compatible = "spacemit,k1-i2s", },
-	{ .compatible = "spacemit,k3-i2s", },
+	{ .compatible = "spacemit,k1-i2s" },
+	{ .compatible = "spacemit,k3-i2s" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, spacemit_i2s_of_match);
diff --git a/sound/soc/sprd/sprd-mcdt.c b/sound/soc/sprd/sprd-mcdt.c
index 289e95ce15ab..9e0fe35b8fd6 100644
--- a/sound/soc/sprd/sprd-mcdt.c
+++ b/sound/soc/sprd/sprd-mcdt.c
@@ -950,7 +950,7 @@ static void sprd_mcdt_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id sprd_mcdt_of_match[] = {
-	{ .compatible = "sprd,sc9860-mcdt", },
+	{ .compatible = "sprd,sc9860-mcdt" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, sprd_mcdt_of_match);
diff --git a/sound/soc/sprd/sprd-pcm-dma.c b/sound/soc/sprd/sprd-pcm-dma.c
index ba0784efa910..af6015f108e2 100644
--- a/sound/soc/sprd/sprd-pcm-dma.c
+++ b/sound/soc/sprd/sprd-pcm-dma.c
@@ -475,8 +475,8 @@ static int sprd_soc_platform_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id sprd_pcm_of_match[] = {
-	{ .compatible = "sprd,pcm-platform", },
-	{ },
+	{ .compatible = "sprd,pcm-platform" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sprd_pcm_of_match);
 
diff --git a/sound/soc/starfive/jh7110_tdm.c b/sound/soc/starfive/jh7110_tdm.c
index 44971cf99446..e9b80d55efb7 100644
--- a/sound/soc/starfive/jh7110_tdm.c
+++ b/sound/soc/starfive/jh7110_tdm.c
@@ -622,10 +622,9 @@ static void jh7110_tdm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id jh7110_tdm_of_match[] = {
-	{ .compatible = "starfive,jh7110-tdm", },
-	{}
+	{ .compatible = "starfive,jh7110-tdm" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, jh7110_tdm_of_match);
 
 static const struct dev_pm_ops jh7110_tdm_pm_ops = {
diff --git a/sound/soc/sti/sti_uniperif.c b/sound/soc/sti/sti_uniperif.c
index d30d5b3efad6..2da9f054844e 100644
--- a/sound/soc/sti/sti_uniperif.c
+++ b/sound/soc/sti/sti_uniperif.c
@@ -77,25 +77,31 @@ static const struct sti_uniperiph_dev_data sti_unireader_hdmi_in = {
 };
 
 static const struct of_device_id snd_soc_sti_match[] = {
-	{ .compatible = "st,stih407-uni-player-hdmi",
-	  .data = &sti_uniplayer_hdmi
+	{
+		.compatible = "st,stih407-uni-player-hdmi",
+		.data = &sti_uniplayer_hdmi,
 	},
-	{ .compatible = "st,stih407-uni-player-pcm-out",
-	  .data = &sti_uniplayer_pcm_out
+	{
+		.compatible = "st,stih407-uni-player-pcm-out",
+		.data = &sti_uniplayer_pcm_out,
 	},
-	{ .compatible = "st,stih407-uni-player-dac",
-	  .data = &sti_uniplayer_dac
+	{
+		.compatible = "st,stih407-uni-player-dac",
+		.data = &sti_uniplayer_dac,
 	},
-	{ .compatible = "st,stih407-uni-player-spdif",
-	  .data = &sti_uniplayer_spdif
+	{
+		.compatible = "st,stih407-uni-player-spdif",
+		.data = &sti_uniplayer_spdif,
 	},
-	{ .compatible = "st,stih407-uni-reader-pcm_in",
-	  .data = &sti_unireader_pcm_in
+	{
+		.compatible = "st,stih407-uni-reader-pcm_in",
+		.data = &sti_unireader_pcm_in,
 	},
-	{ .compatible = "st,stih407-uni-reader-hdmi",
-	  .data = &sti_unireader_hdmi_in
+	{
+		.compatible = "st,stih407-uni-reader-hdmi",
+		.data = &sti_unireader_hdmi_in,
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, snd_soc_sti_match);
 
diff --git a/sound/soc/stm/stm32_adfsdm.c b/sound/soc/stm/stm32_adfsdm.c
index cd54fd071b2b..787c2ff44a72 100644
--- a/sound/soc/stm/stm32_adfsdm.c
+++ b/sound/soc/stm/stm32_adfsdm.c
@@ -316,8 +316,8 @@ static const struct snd_soc_component_driver stm32_adfsdm_soc_platform = {
 };
 
 static const struct of_device_id stm32_adfsdm_of_match[] = {
-	{.compatible = "st,stm32h7-dfsdm-dai"},
-	{}
+	{ .compatible = "st,stm32h7-dfsdm-dai" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, stm32_adfsdm_of_match);
 
diff --git a/sound/soc/stm/stm32_i2s.c b/sound/soc/stm/stm32_i2s.c
index 80ad54fb8dc3..9c6f7da0f327 100644
--- a/sound/soc/stm/stm32_i2s.c
+++ b/sound/soc/stm/stm32_i2s.c
@@ -1172,7 +1172,7 @@ static const struct stm32_i2s_conf stm32_i2s_conf_mp25 = {
 static const struct of_device_id stm32_i2s_ids[] = {
 	{ .compatible = "st,stm32h7-i2s", .data = &stm32_i2s_conf_h7 },
 	{ .compatible = "st,stm32mp25-i2s", .data = &stm32_i2s_conf_mp25 },
-	{},
+	{ }
 };
 
 static int stm32_i2s_get_parent_clk(struct stm32_i2s_data *i2s)
@@ -1339,7 +1339,6 @@ static int stm32_i2s_probe(struct platform_device *pdev)
 
 	return 0;
 }
-
 MODULE_DEVICE_TABLE(of, stm32_i2s_ids);
 
 static int stm32_i2s_suspend(struct device *dev)
diff --git a/sound/soc/stm/stm32_sai.c b/sound/soc/stm/stm32_sai.c
index c5d092d07b82..ded27380f367 100644
--- a/sound/soc/stm/stm32_sai.c
+++ b/sound/soc/stm/stm32_sai.c
@@ -55,7 +55,7 @@ static const struct of_device_id stm32_sai_ids[] = {
 	{ .compatible = "st,stm32f4-sai", .data = (void *)&stm32_sai_conf_f4 },
 	{ .compatible = "st,stm32h7-sai", .data = (void *)&stm32_sai_conf_h7 },
 	{ .compatible = "st,stm32mp25-sai", .data = (void *)&stm32_sai_conf_mp25 },
-	{}
+	{ }
 };
 
 static int stm32_sai_pclk_disable(struct device *dev)
@@ -296,7 +296,6 @@ static int stm32_sai_resume(struct device *dev)
 static const struct dev_pm_ops stm32_sai_pm_ops = {
 	SYSTEM_SLEEP_PM_OPS(stm32_sai_suspend, stm32_sai_resume)
 };
-
 MODULE_DEVICE_TABLE(of, stm32_sai_ids);
 
 static struct platform_driver stm32_sai_driver = {
diff --git a/sound/soc/stm/stm32_sai_sub.c b/sound/soc/stm/stm32_sai_sub.c
index 5d88507b4d0f..c2e82cda96be 100644
--- a/sound/soc/stm/stm32_sai_sub.c
+++ b/sound/soc/stm/stm32_sai_sub.c
@@ -1502,11 +1502,14 @@ static const struct snd_soc_component_driver stm32_component = {
 };
 
 static const struct of_device_id stm32_sai_sub_ids[] = {
-	{ .compatible = "st,stm32-sai-sub-a",
-	  .data = (void *)STM_SAI_A_ID},
-	{ .compatible = "st,stm32-sai-sub-b",
-	  .data = (void *)STM_SAI_B_ID},
-	{}
+	{
+		.compatible = "st,stm32-sai-sub-a",
+		.data = (void *)STM_SAI_A_ID,
+	}, {
+		.compatible = "st,stm32-sai-sub-b",
+		.data = (void *)STM_SAI_B_ID,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, stm32_sai_sub_ids);
 
diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index a05febf817d5..6b35a0556abd 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -879,10 +879,11 @@ static const struct snd_dmaengine_pcm_config stm32_spdifrx_pcm_config = {
 static const struct of_device_id stm32_spdifrx_ids[] = {
 	{
 		.compatible = "st,stm32h7-spdifrx",
-		.data = &stm32_h7_spdifrx_regmap_conf
+		.data = &stm32_h7_spdifrx_regmap_conf,
 	},
-	{}
+	{ }
 };
+MODULE_DEVICE_TABLE(of, stm32_spdifrx_ids);
 
 static int stm32_spdifrx_parse_of(struct platform_device *pdev,
 				  struct stm32_spdifrx_data *spdifrx)
@@ -990,8 +991,6 @@ static int stm32_spdifrx_probe(struct platform_device *pdev)
 					       ARRAY_SIZE(stm32_spdifrx_dai));
 }
 
-MODULE_DEVICE_TABLE(of, stm32_spdifrx_ids);
-
 static int stm32_spdifrx_suspend(struct device *dev)
 {
 	struct stm32_spdifrx_data *spdifrx = dev_get_drvdata(dev);
diff --git a/sound/soc/sunxi/sun4i-codec.c b/sound/soc/sunxi/sun4i-codec.c
index 9d5bc3d7b4df..2bb519bcfc4d 100644
--- a/sound/soc/sunxi/sun4i-codec.c
+++ b/sound/soc/sunxi/sun4i-codec.c
@@ -2285,7 +2285,7 @@ static const struct of_device_id sun4i_codec_of_match[] = {
 		.compatible = "allwinner,suniv-f1c100s-codec",
 		.data = &suniv_f1c100s_codec_quirks,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sun4i_codec_of_match);
 
diff --git a/sound/soc/sunxi/sun4i-i2s.c b/sound/soc/sunxi/sun4i-i2s.c
index 83ed04b7216e..6dc2ace112aa 100644
--- a/sound/soc/sunxi/sun4i-i2s.c
+++ b/sound/soc/sunxi/sun4i-i2s.c
@@ -1682,7 +1682,7 @@ static const struct of_device_id sun4i_i2s_match[] = {
 		.compatible = "allwinner,sun50i-r329-i2s",
 		.data = &sun50i_r329_i2s_quirks,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sun4i_i2s_match);
 
diff --git a/sound/soc/sunxi/sun50i-codec-analog.c b/sound/soc/sunxi/sun50i-codec-analog.c
index 50c0dee8c433..e83fcb42229d 100644
--- a/sound/soc/sunxi/sun50i-codec-analog.c
+++ b/sound/soc/sunxi/sun50i-codec-analog.c
@@ -540,7 +540,7 @@ static const struct of_device_id sun50i_codec_analog_of_match[] = {
 	{
 		.compatible = "allwinner,sun50i-a64-codec-analog",
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sun50i_codec_analog_of_match);
 
diff --git a/sound/soc/sunxi/sun8i-codec-analog.c b/sound/soc/sunxi/sun8i-codec-analog.c
index e24fd7bd0613..8d3a61d1be3b 100644
--- a/sound/soc/sunxi/sun8i-codec-analog.c
+++ b/sound/soc/sunxi/sun8i-codec-analog.c
@@ -819,7 +819,7 @@ static const struct of_device_id sun8i_codec_analog_of_match[] = {
 		.compatible = "allwinner,sun8i-v3s-codec-analog",
 		.data = &sun8i_v3s_quirks,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sun8i_codec_analog_of_match);
 
diff --git a/sound/soc/sunxi/sun8i-codec.c b/sound/soc/sunxi/sun8i-codec.c
index d71ae68e0cc1..fb7ab090284f 100644
--- a/sound/soc/sunxi/sun8i-codec.c
+++ b/sound/soc/sunxi/sun8i-codec.c
@@ -1708,7 +1708,7 @@ static const struct sun8i_codec_quirks sun50i_a64_quirks = {
 static const struct of_device_id sun8i_codec_of_match[] = {
 	{ .compatible = "allwinner,sun8i-a33-codec", .data = &sun8i_a33_quirks },
 	{ .compatible = "allwinner,sun50i-a64-codec", .data = &sun50i_a64_quirks },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sun8i_codec_of_match);
 
diff --git a/sound/soc/tegra/tegra186_asrc.c b/sound/soc/tegra/tegra186_asrc.c
index a86db35cf920..1dad0d0d5c70 100644
--- a/sound/soc/tegra/tegra186_asrc.c
+++ b/sound/soc/tegra/tegra186_asrc.c
@@ -1132,7 +1132,7 @@ static const struct tegra_asrc_soc_data soc_data_tegra264 = {
 static const struct of_device_id tegra186_asrc_of_match[] = {
 	{ .compatible = "nvidia,tegra186-asrc", .data = &soc_data_tegra186 },
 	{ .compatible = "nvidia,tegra264-asrc", .data = &soc_data_tegra264 },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra186_asrc_of_match);
 
diff --git a/sound/soc/tegra/tegra186_dspk.c b/sound/soc/tegra/tegra186_dspk.c
index 98c6afdf8a66..5810d2e70d3b 100644
--- a/sound/soc/tegra/tegra186_dspk.c
+++ b/sound/soc/tegra/tegra186_dspk.c
@@ -472,7 +472,7 @@ static const struct regmap_config tegra186_dspk_regmap = {
 
 static const struct of_device_id tegra186_dspk_of_match[] = {
 	{ .compatible = "nvidia,tegra186-dspk" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra186_dspk_of_match);
 
diff --git a/sound/soc/tegra/tegra20_ac97.c b/sound/soc/tegra/tegra20_ac97.c
index e48157d8e092..a724511c5526 100644
--- a/sound/soc/tegra/tegra20_ac97.c
+++ b/sound/soc/tegra/tegra20_ac97.c
@@ -437,8 +437,8 @@ static void tegra20_ac97_platform_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id tegra20_ac97_of_match[] = {
-	{ .compatible = "nvidia,tegra20-ac97", },
-	{},
+	{ .compatible = "nvidia,tegra20-ac97" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra20_ac97_of_match);
 
diff --git a/sound/soc/tegra/tegra20_das.c b/sound/soc/tegra/tegra20_das.c
index 0fdd65d1cac3..f6ebae1135bf 100644
--- a/sound/soc/tegra/tegra20_das.c
+++ b/sound/soc/tegra/tegra20_das.c
@@ -184,8 +184,8 @@ static int tegra20_das_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id tegra20_das_of_match[] = {
-	{ .compatible = "nvidia,tegra20-das", },
-	{},
+	{ .compatible = "nvidia,tegra20-das" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra20_das_of_match);
 
diff --git a/sound/soc/tegra/tegra20_i2s.c b/sound/soc/tegra/tegra20_i2s.c
index 2978c9d6f483..e3cbf6741ac9 100644
--- a/sound/soc/tegra/tegra20_i2s.c
+++ b/sound/soc/tegra/tegra20_i2s.c
@@ -492,8 +492,8 @@ static void tegra20_i2s_platform_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id tegra20_i2s_of_match[] = {
-	{ .compatible = "nvidia,tegra20-i2s", },
-	{},
+	{ .compatible = "nvidia,tegra20-i2s" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra20_i2s_of_match);
 
diff --git a/sound/soc/tegra/tegra20_spdif.c b/sound/soc/tegra/tegra20_spdif.c
index b6cb41ef57bc..7b71f4608cc5 100644
--- a/sound/soc/tegra/tegra20_spdif.c
+++ b/sound/soc/tegra/tegra20_spdif.c
@@ -407,8 +407,8 @@ static const struct dev_pm_ops tegra20_spdif_pm_ops = {
 };
 
 static const struct of_device_id tegra20_spdif_of_match[] = {
-	{ .compatible = "nvidia,tegra20-spdif", },
-	{},
+	{ .compatible = "nvidia,tegra20-spdif" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra20_spdif_of_match);
 
diff --git a/sound/soc/tegra/tegra210_admaif.c b/sound/soc/tegra/tegra210_admaif.c
index 31c0f893eb20..96a988d14a4a 100644
--- a/sound/soc/tegra/tegra210_admaif.c
+++ b/sound/soc/tegra/tegra210_admaif.c
@@ -1041,7 +1041,7 @@ static const struct of_device_id tegra_admaif_of_match[] = {
 	{ .compatible = "nvidia,tegra186-admaif", .data = &soc_data_tegra186 },
 	{ .compatible = "nvidia,tegra264-admaif", .data = &soc_data_tegra264 },
 	{ .compatible = "nvidia,tegra268-admaif", .data = &soc_data_tegra268 },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra_admaif_of_match);
 
diff --git a/sound/soc/tegra/tegra210_adx.c b/sound/soc/tegra/tegra210_adx.c
index 238527382a11..928ca6b76130 100644
--- a/sound/soc/tegra/tegra210_adx.c
+++ b/sound/soc/tegra/tegra210_adx.c
@@ -664,7 +664,7 @@ static const struct tegra210_adx_soc_data soc_data_tegra264 = {
 static const struct of_device_id tegra210_adx_of_match[] = {
 	{ .compatible = "nvidia,tegra210-adx", .data = &soc_data_tegra210 },
 	{ .compatible = "nvidia,tegra264-adx", .data = &soc_data_tegra264 },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra210_adx_of_match);
 
diff --git a/sound/soc/tegra/tegra210_ahub.c b/sound/soc/tegra/tegra210_ahub.c
index 943bd335eadc..5eb88a95eae2 100644
--- a/sound/soc/tegra/tegra210_ahub.c
+++ b/sound/soc/tegra/tegra210_ahub.c
@@ -2566,7 +2566,7 @@ static const struct of_device_id tegra_ahub_of_match[] = {
 	{ .compatible = "nvidia,tegra234-ahub", .data = &soc_data_tegra234 },
 	{ .compatible = "nvidia,tegra264-ahub", .data = &soc_data_tegra264 },
 	{ .compatible = "nvidia,tegra268-ahub", .data = &soc_data_tegra268 },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra_ahub_of_match);
 
diff --git a/sound/soc/tegra/tegra210_amx.c b/sound/soc/tegra/tegra210_amx.c
index a549995896ff..d3750d2e89c8 100644
--- a/sound/soc/tegra/tegra210_amx.c
+++ b/sound/soc/tegra/tegra210_amx.c
@@ -715,7 +715,7 @@ static const struct of_device_id tegra210_amx_of_match[] = {
 	{ .compatible = "nvidia,tegra210-amx", .data = &soc_data_tegra210 },
 	{ .compatible = "nvidia,tegra194-amx", .data = &soc_data_tegra194 },
 	{ .compatible = "nvidia,tegra264-amx", .data = &soc_data_tegra264 },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra210_amx_of_match);
 
diff --git a/sound/soc/tegra/tegra210_dmic.c b/sound/soc/tegra/tegra210_dmic.c
index 4a9e7d0f1c57..37afc64abc0e 100644
--- a/sound/soc/tegra/tegra210_dmic.c
+++ b/sound/soc/tegra/tegra210_dmic.c
@@ -544,7 +544,7 @@ static const struct dev_pm_ops tegra210_dmic_pm_ops = {
 
 static const struct of_device_id tegra210_dmic_of_match[] = {
 	{ .compatible = "nvidia,tegra210-dmic" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra210_dmic_of_match);
 
diff --git a/sound/soc/tegra/tegra210_i2s.c b/sound/soc/tegra/tegra210_i2s.c
index d585d6474a36..a51212180a4f 100644
--- a/sound/soc/tegra/tegra210_i2s.c
+++ b/sound/soc/tegra/tegra210_i2s.c
@@ -1178,7 +1178,7 @@ static const struct tegra_i2s_soc_data soc_data_tegra264 = {
 static const struct of_device_id tegra210_i2s_of_match[] = {
 	{ .compatible = "nvidia,tegra210-i2s", .data = &soc_data_tegra210 },
 	{ .compatible = "nvidia,tegra264-i2s", .data = &soc_data_tegra264 },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra210_i2s_of_match);
 
diff --git a/sound/soc/tegra/tegra210_mixer.c b/sound/soc/tegra/tegra210_mixer.c
index c97b8491f661..26bbf668ef20 100644
--- a/sound/soc/tegra/tegra210_mixer.c
+++ b/sound/soc/tegra/tegra210_mixer.c
@@ -888,7 +888,7 @@ static const struct regmap_config tegra210_mixer_regmap_config = {
 
 static const struct of_device_id tegra210_mixer_of_match[] = {
 	{ .compatible = "nvidia,tegra210-amixer" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra210_mixer_of_match);
 
diff --git a/sound/soc/tegra/tegra210_mvc.c b/sound/soc/tegra/tegra210_mvc.c
index c39d29566209..a2af5e989b63 100644
--- a/sound/soc/tegra/tegra210_mvc.c
+++ b/sound/soc/tegra/tegra210_mvc.c
@@ -707,7 +707,7 @@ static const struct regmap_config tegra210_mvc_regmap_config = {
 
 static const struct of_device_id tegra210_mvc_of_match[] = {
 	{ .compatible = "nvidia,tegra210-mvc" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra210_mvc_of_match);
 
diff --git a/sound/soc/tegra/tegra210_ope.c b/sound/soc/tegra/tegra210_ope.c
index e753664e388e..92ff2f75ed69 100644
--- a/sound/soc/tegra/tegra210_ope.c
+++ b/sound/soc/tegra/tegra210_ope.c
@@ -391,7 +391,7 @@ static const struct dev_pm_ops tegra210_ope_pm_ops = {
 
 static const struct of_device_id tegra210_ope_of_match[] = {
 	{ .compatible = "nvidia,tegra210-ope" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra210_ope_of_match);
 
diff --git a/sound/soc/tegra/tegra210_sfc.c b/sound/soc/tegra/tegra210_sfc.c
index d9e5b5a6fb47..f4222f643435 100644
--- a/sound/soc/tegra/tegra210_sfc.c
+++ b/sound/soc/tegra/tegra210_sfc.c
@@ -3575,7 +3575,7 @@ static const struct regmap_config tegra210_sfc_regmap_config = {
 
 static const struct of_device_id tegra210_sfc_of_match[] = {
 	{ .compatible = "nvidia,tegra210-sfc" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra210_sfc_of_match);
 
diff --git a/sound/soc/tegra/tegra30_ahub.c b/sound/soc/tegra/tegra30_ahub.c
index ab6970c008d2..bcbfc7ef79d6 100644
--- a/sound/soc/tegra/tegra30_ahub.c
+++ b/sound/soc/tegra/tegra30_ahub.c
@@ -507,7 +507,7 @@ static const struct of_device_id tegra30_ahub_of_match[] = {
 	{ .compatible = "nvidia,tegra124-ahub", .data = &soc_data_tegra124 },
 	{ .compatible = "nvidia,tegra114-ahub", .data = &soc_data_tegra114 },
 	{ .compatible = "nvidia,tegra30-ahub",  .data = &soc_data_tegra30 },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra30_ahub_of_match);
 
diff --git a/sound/soc/tegra/tegra30_i2s.c b/sound/soc/tegra/tegra30_i2s.c
index e5e648d00621..9f7b5f566d3c 100644
--- a/sound/soc/tegra/tegra30_i2s.c
+++ b/sound/soc/tegra/tegra30_i2s.c
@@ -410,7 +410,7 @@ static const struct tegra30_i2s_soc_data tegra124_i2s_config = {
 static const struct of_device_id tegra30_i2s_of_match[] = {
 	{ .compatible = "nvidia,tegra124-i2s", .data = &tegra124_i2s_config },
 	{ .compatible = "nvidia,tegra30-i2s", .data = &tegra30_i2s_config },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra30_i2s_of_match);
 
diff --git a/sound/soc/tegra/tegra_asoc_machine.c b/sound/soc/tegra/tegra_asoc_machine.c
index fcb5ff58414c..4eaf78706048 100644
--- a/sound/soc/tegra/tegra_asoc_machine.c
+++ b/sound/soc/tegra/tegra_asoc_machine.c
@@ -1226,7 +1226,7 @@ static const struct of_device_id tegra_machine_of_match[] = {
 	{ .compatible = "nvidia,tegra-audio-wm8962", .data = &tegra_wm8962_data },
 	{ .compatible = "nvidia,tegra-audio-wm8994", .data = &tegra_wm8994_data },
 	{ .compatible = "nvidia,tegra-audio-wm9712", .data = &tegra_wm9712_data },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tegra_machine_of_match);
 
diff --git a/sound/soc/tegra/tegra_audio_graph_card.c b/sound/soc/tegra/tegra_audio_graph_card.c
index 5cd3e30be94b..30a851482091 100644
--- a/sound/soc/tegra/tegra_audio_graph_card.c
+++ b/sound/soc/tegra/tegra_audio_graph_card.c
@@ -253,15 +253,23 @@ static const struct tegra_audio_cdata tegra264_data = {
 };
 
 static const struct of_device_id graph_of_tegra_match[] = {
-	{ .compatible = "nvidia,tegra210-audio-graph-card",
-	  .data = &tegra210_data },
-	{ .compatible = "nvidia,tegra186-audio-graph-card",
-	  .data = &tegra186_data },
-	{ .compatible = "nvidia,tegra238-audio-graph-card",
-	  .data = &tegra238_data },
-	{ .compatible = "nvidia,tegra264-audio-graph-card",
-	  .data = &tegra264_data },
-	{},
+	{
+		.compatible = "nvidia,tegra210-audio-graph-card",
+		.data = &tegra210_data,
+	},
+	{
+		.compatible = "nvidia,tegra186-audio-graph-card",
+		.data = &tegra186_data,
+	},
+	{
+		.compatible = "nvidia,tegra238-audio-graph-card",
+		.data = &tegra238_data,
+	},
+	{
+		.compatible = "nvidia,tegra264-audio-graph-card",
+		.data = &tegra264_data,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, graph_of_tegra_match);
 
diff --git a/sound/soc/ti/davinci-i2s.c b/sound/soc/ti/davinci-i2s.c
index 839a74ab7d2b..8a8c5a37efeb 100644
--- a/sound/soc/ti/davinci-i2s.c
+++ b/sound/soc/ti/davinci-i2s.c
@@ -923,7 +923,7 @@ static void davinci_i2s_remove(struct platform_device *pdev)
 
 static const struct of_device_id davinci_i2s_match[] = {
 	{ .compatible = "ti,da850-mcbsp" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, davinci_i2s_match);
 
diff --git a/sound/soc/ti/j721e-evm.c b/sound/soc/ti/j721e-evm.c
index 78d73dbed653..b04b2cd00ee5 100644
--- a/sound/soc/ti/j721e-evm.c
+++ b/sound/soc/ti/j721e-evm.c
@@ -546,7 +546,7 @@ static const struct of_device_id j721e_audio_of_match[] = {
 		.compatible = "ti,j7200-cpb-audio",
 		.data = &j7200_cpb_data,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, j721e_audio_of_match);
 
diff --git a/sound/soc/ti/omap-abe-twl6040.c b/sound/soc/ti/omap-abe-twl6040.c
index e5ec7ac69df6..ed477fa4b38e 100644
--- a/sound/soc/ti/omap-abe-twl6040.c
+++ b/sound/soc/ti/omap-abe-twl6040.c
@@ -318,8 +318,8 @@ static int omap_abe_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id omap_abe_of_match[] = {
-	{.compatible = "ti,abe-twl6040", },
-	{ },
+	{ .compatible = "ti,abe-twl6040" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, omap_abe_of_match);
 
diff --git a/sound/soc/ti/omap-dmic.c b/sound/soc/ti/omap-dmic.c
index dc54162f2d6b..007ba6cc4fa4 100644
--- a/sound/soc/ti/omap-dmic.c
+++ b/sound/soc/ti/omap-dmic.c
@@ -496,7 +496,7 @@ static int asoc_dmic_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id omap_dmic_of_match[] = {
-	{ .compatible = "ti,omap4-dmic", },
+	{ .compatible = "ti,omap4-dmic" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, omap_dmic_of_match);
diff --git a/sound/soc/ti/omap-mcbsp.c b/sound/soc/ti/omap-mcbsp.c
index 0f3925622106..6eaa348ebf38 100644
--- a/sound/soc/ti/omap-mcbsp.c
+++ b/sound/soc/ti/omap-mcbsp.c
@@ -1701,7 +1701,7 @@ static const struct of_device_id omap_mcbsp_of_match[] = {
 		.compatible = "ti,omap4-mcbsp",
 		.data = &omap4_pdata,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, omap_mcbsp_of_match);
 
diff --git a/sound/soc/ti/omap-mcpdm.c b/sound/soc/ti/omap-mcpdm.c
index 85892f8730cb..cd7234bc32ba 100644
--- a/sound/soc/ti/omap-mcpdm.c
+++ b/sound/soc/ti/omap-mcpdm.c
@@ -578,7 +578,7 @@ static int asoc_mcpdm_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id omap_mcpdm_of_match[] = {
-	{ .compatible = "ti,omap4-mcpdm", },
+	{ .compatible = "ti,omap4-mcpdm" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, omap_mcpdm_of_match);
diff --git a/sound/soc/ti/omap-twl4030.c b/sound/soc/ti/omap-twl4030.c
index b52466dacbcf..423f27517db0 100644
--- a/sound/soc/ti/omap-twl4030.c
+++ b/sound/soc/ti/omap-twl4030.c
@@ -267,8 +267,8 @@ static int omap_twl4030_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id omap_twl4030_of_match[] = {
-	{.compatible = "ti,omap-twl4030", },
-	{ },
+	{ .compatible = "ti,omap-twl4030" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, omap_twl4030_of_match);
 
diff --git a/sound/soc/ti/rx51.c b/sound/soc/ti/rx51.c
index 7a626c11fa98..c2bafaa41a7d 100644
--- a/sound/soc/ti/rx51.c
+++ b/sound/soc/ti/rx51.c
@@ -446,8 +446,8 @@ static int rx51_soc_probe(struct platform_device *pdev)
 
 #if defined(CONFIG_OF)
 static const struct of_device_id rx51_audio_of_match[] = {
-	{ .compatible = "nokia,n900-audio", },
-	{},
+	{ .compatible = "nokia,n900-audio" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rx51_audio_of_match);
 #endif
diff --git a/sound/soc/uniphier/aio-ld11.c b/sound/soc/uniphier/aio-ld11.c
index 5af23c398a8f..55ca9612c7f5 100644
--- a/sound/soc/uniphier/aio-ld11.c
+++ b/sound/soc/uniphier/aio-ld11.c
@@ -337,7 +337,7 @@ static const struct of_device_id uniphier_aio_of_match[] = {
 		.compatible = "socionext,uniphier-ld20-aio",
 		.data = &uniphier_aio_ld20_spec,
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, uniphier_aio_of_match);
 
diff --git a/sound/soc/uniphier/aio-pxs2.c b/sound/soc/uniphier/aio-pxs2.c
index 502674223a67..10e4799a5811 100644
--- a/sound/soc/uniphier/aio-pxs2.c
+++ b/sound/soc/uniphier/aio-pxs2.c
@@ -246,7 +246,7 @@ static const struct of_device_id uniphier_aio_of_match[] = {
 		.compatible = "socionext,uniphier-pxs2-aio",
 		.data = &uniphier_aio_pxs2_spec,
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, uniphier_aio_of_match);
 
diff --git a/sound/soc/uniphier/evea.c b/sound/soc/uniphier/evea.c
index 5783a6e7c218..a346de2a4a56 100644
--- a/sound/soc/uniphier/evea.c
+++ b/sound/soc/uniphier/evea.c
@@ -549,8 +549,8 @@ static void evea_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id evea_of_match[] = {
-	{ .compatible = "socionext,uniphier-evea", },
-	{}
+	{ .compatible = "socionext,uniphier-evea" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, evea_of_match);
 
diff --git a/sound/soc/ux500/ux500_msp_dai.c b/sound/soc/ux500/ux500_msp_dai.c
index d191298a6574..e4bc1c9cb4c9 100644
--- a/sound/soc/ux500/ux500_msp_dai.c
+++ b/sound/soc/ux500/ux500_msp_dai.c
@@ -743,8 +743,8 @@ static void ux500_msp_drv_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id ux500_msp_i2s_match[] = {
-	{ .compatible = "stericsson,ux500-msp-i2s", },
-	{},
+	{ .compatible = "stericsson,ux500-msp-i2s" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ux500_msp_i2s_match);
 
diff --git a/sound/soc/xilinx/xlnx_formatter_pcm.c b/sound/soc/xilinx/xlnx_formatter_pcm.c
index ad28f0dee81c..6178b0b87a9b 100644
--- a/sound/soc/xilinx/xlnx_formatter_pcm.c
+++ b/sound/soc/xilinx/xlnx_formatter_pcm.c
@@ -704,8 +704,8 @@ static void xlnx_formatter_pcm_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id xlnx_formatter_pcm_of_match[] = {
-	{ .compatible = "xlnx,audio-formatter-1.0"},
-	{},
+	{ .compatible = "xlnx,audio-formatter-1.0" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, xlnx_formatter_pcm_of_match);
 
diff --git a/sound/soc/xilinx/xlnx_i2s.c b/sound/soc/xilinx/xlnx_i2s.c
index 090d59c0781d..6e9f0b538a2e 100644
--- a/sound/soc/xilinx/xlnx_i2s.c
+++ b/sound/soc/xilinx/xlnx_i2s.c
@@ -161,9 +161,9 @@ static const struct snd_soc_component_driver xlnx_i2s_component = {
 };
 
 static const struct of_device_id xlnx_i2s_of_match[] = {
-	{ .compatible = "xlnx,i2s-transmitter-1.0", },
-	{ .compatible = "xlnx,i2s-receiver-1.0", },
-	{},
+	{ .compatible = "xlnx,i2s-transmitter-1.0" },
+	{ .compatible = "xlnx,i2s-receiver-1.0" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, xlnx_i2s_of_match);
 
diff --git a/sound/soc/xilinx/xlnx_spdif.c b/sound/soc/xilinx/xlnx_spdif.c
index 3e36d0e8c9f5..46c6392c32d1 100644
--- a/sound/soc/xilinx/xlnx_spdif.c
+++ b/sound/soc/xilinx/xlnx_spdif.c
@@ -248,8 +248,8 @@ static const struct snd_soc_component_driver xlnx_spdif_component = {
 };
 
 static const struct of_device_id xlnx_spdif_of_match[] = {
-	{ .compatible = "xlnx,spdif-2.0", },
-	{},
+	{ .compatible = "xlnx,spdif-2.0" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, xlnx_spdif_of_match);
 
diff --git a/sound/soc/xtensa/xtfpga-i2s.c b/sound/soc/xtensa/xtfpga-i2s.c
index 15ebda17e578..c79689e17c8a 100644
--- a/sound/soc/xtensa/xtfpga-i2s.c
+++ b/sound/soc/xtensa/xtfpga-i2s.c
@@ -612,8 +612,8 @@ static void xtfpga_i2s_remove(struct platform_device *pdev)
 
 #ifdef CONFIG_OF
 static const struct of_device_id xtfpga_i2s_of_match[] = {
-	{ .compatible = "cdns,xtfpga-i2s", },
-	{},
+	{ .compatible = "cdns,xtfpga-i2s" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, xtfpga_i2s_of_match);
 #endif
-- 
2.56.0.rc1


