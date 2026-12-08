Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798D6606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ie8fScN/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkXBf0HRJz2xsW;
	Wed, 09 Dec 2026 08:28:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796734492;
	cv=none; b=aohYCW6HkrUxvyFlOz31SkJ+veFarBiEa4svMP9CVP08TGQ9TvU01boRubNifIPX320dC69hE7M2brpUzsGximn2CQn5ba5VYdmdoWtEE0Lo5yYI3b1i5yKc6OxPaWuIvVsSv93I3OwfPIckV+vRX9M6zVm6Wsy4OYTBTYVyKeo1O06WXE6Yif6UwKVLP8Ii3QvRIgk9hSZ0r0UNqWeXVubGvhJh66+Q+pD2Sa3pCtthls22+u1i2LViTXlUJwJE+iADUltRvY/NMIKAJmtAuZTSHakprLTewQs4WYLieMJCedlNZDN7T5TF5AqGE24E5UcKbLRQLsX2iMBZxN31/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796734492; c=relaxed/relaxed;
	bh=qtOpK6lMKmBmffqC1Al2rTOPdSl8ID/DsdjZeuGYO7o=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=CmOJDo1nn//CF9zs22Nos3KLGARY9bfzyHFkg13hGCUkbe7z4vh4/ueCnGZEgVeUjOtWMYmC91OBqCjvG/yFHDVbUwUfh/52Qr1g7oD2BVbNzriRFm2f6nzAiIoy3mbes6lMok55WsuygTs0dYgsumXEIsxBqznO1MaogtFUsV/q9NtQ/6hF+Cxww3Mhj9trtcOrT1X4BHUmn3blmrsCINNZDv2qySggXjja85AxMC1obWAbBCdOm+K10usoqEQWhWZ/5uq9jAYZlqIqyAQGSXNqTD2MhFLDPczgz0rUw1f9CzHkKPFMLmRp2HMEf3J/020uac8dqNbd+FIjgXAfMw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ie8fScN/; dkim-atps=neutral; spf=pass (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=thomas.richard@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ie8fScN/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=thomas.richard@bootlin.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 411 seconds by postgrey-1.37 at boromir; Tue, 08 Dec 2026 23:54:50 AEDT
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkJpL5pVFz2ySN
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 23:54:50 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EE7BFC08C93;
	Tue,  8 Dec 2026 12:48:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1943C60259;
	Tue,  8 Dec 2026 12:47:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 67AEB11EA161D;
	Tue, 08 Dec 2026 13:47:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796734068; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qtOpK6lMKmBmffqC1Al2rTOPdSl8ID/DsdjZeuGYO7o=;
	b=ie8fScN/bGfLgj1AOvGXrJWVkf6+0Mo7753vIzL71HvQeYAXU+KIuXWqizvnrRUit/ACZ6
	K0oIiVDtEYvnv2vdfOxW2YUcNsnoqhxp+oI2mvNnc05rHY8jvGcYw0KtNmfCaVOC1Lwhw3
	lzF+9BefmzGQCetLTs4NvPz96M24q4j/B32Q/hNC4mCQkQsx2AyPFkR4txudCd9G+LD3jZ
	VnspQWJjCSbEPq+AOP/4UvYRMcBMtqMJOqmFKZLEscEVpEbo65Pr/26kzU0Y8xo9aJ9NVg
	63798CY1cEXLRWGyPEGdbKYrbbwS4lwc4GK33T+w/r/JGr7mKXoVYwbxDgi1tg==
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Ajay Neeli <ajay.neeli@amd.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, Josua Mayer <josua@solid-run.com>, 
 Enrico Zanda <e.zanda1@gmail.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Abdurrahman Hussain <abdurrahman@nexthop.ai>, linux-i2c@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, imx@lists.linux.dev, 
 openbmc@lists.ozlabs.org, linux-omap@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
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
 Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
 Alain Volmat <alain.volmat@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Ard Biesheuvel <ardb@kernel.org>
In-Reply-To: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
Date: Tue, 08 Dec 2026 13:47:11 +0100
Message-Id: <179673403185.1250497.15124791351020476700.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The drivers may use predefined constants where it is appropriate.
> Some of them are already using these under slightly different names.
> We will convert them later to use newly introduced defines.
> 
> While at it, replace the kernel.h with units.h.
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>


>
> diff --git a/drivers/i2c/busses/i2c-altera.c b/drivers/i2c/busses/i2c-altera.c
> index 0174805ff822..8733a57fe1b9 100644
> --- a/drivers/i2c/busses/i2c-altera.c
> +++ b/drivers/i2c/busses/i2c-altera.c
> @@ -12,8 +12,8 @@
>  #include <linux/interrupt.h>
>  #include <linux/module.h>
>  #include <linux/io.h>
> -#include <linux/kernel.h>
>  #include <linux/platform_device.h>
> +#include <linux/units.h>
>  
>  #define ALTR_I2C_TFR_CMD	0x00	/* Transfer Command register */
>  #define     ALTR_I2C_TFR_CMD_STA	BIT(9)	/* send START before byte */
> @@ -137,7 +137,7 @@ static inline void altr_i2c_stop(struct altr_i2c_dev *idev)
>  static void altr_i2c_init(struct altr_i2c_dev *idev)
>  {
>  	u32 divisor = clk_get_rate(idev->i2c_clk) / idev->bus_clk_rate;
> -	u32 clk_mhz = clk_get_rate(idev->i2c_clk) / 1000000;
> +	u32 clk_mhz = clk_get_rate(idev->i2c_clk) / HZ_PER_MHZ;
>  	u32 tmp = (ALTR_I2C_THRESHOLD << ALTR_I2C_CTRL_RXT_SHFT) |
>  		  (ALTR_I2C_THRESHOLD << ALTR_I2C_CTRL_TCT_SHFT);
>  	u32 t_high, t_low;
> diff --git a/drivers/i2c/busses/i2c-at91-master.c b/drivers/i2c/busses/i2c-at91-master.c
> index e0c3de5e8203..c2e5fa21b3f4 100644
> --- a/drivers/i2c/busses/i2c-at91-master.c
> +++ b/drivers/i2c/busses/i2c-at91-master.c
> @@ -27,6 +27,7 @@
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/string_choices.h>
> +#include <linux/units.h>
>  
>  #include "i2c-at91.h"
>  
> @@ -93,7 +94,7 @@ static void at91_calc_twi_clock(struct at91_twi_dev *dev)
>  		 * hold.
>  		 */
>  		hold = DIV_ROUND_UP(t->sda_hold_ns
> -				    * (clk_get_rate(dev->clk) / 1000), 1000000);
> +				    * (clk_get_rate(dev->clk) / HZ_PER_KHZ), 1000000);
>  		hold -= 3;
>  		if (hold < 0)
>  			hold = 0;
> @@ -111,7 +112,7 @@ static void at91_calc_twi_clock(struct at91_twi_dev *dev)
>  		 * peripheral clocks
>  		 */
>  		filter_width = DIV_ROUND_UP(t->digital_filter_width_ns
> -				* (clk_get_rate(dev->clk) / 1000), 1000000);
> +					    * (clk_get_rate(dev->clk) / HZ_PER_KHZ), 1000000);
>  		if (filter_width > AT91_TWI_FILTR_THRES_MAX) {
>  			dev_warn(dev->dev,
>  				"Filter threshold set to its maximum value (%d instead of %d)\n",
> diff --git a/drivers/i2c/busses/i2c-axxia.c b/drivers/i2c/busses/i2c-axxia.c
> index d1744c0ae7bb..d29a8ee0bd4e 100644
> --- a/drivers/i2c/busses/i2c-axxia.c
> +++ b/drivers/i2c/busses/i2c-axxia.c
> @@ -16,8 +16,8 @@
>  #include <linux/interrupt.h>
>  #include <linux/module.h>
>  #include <linux/io.h>
> -#include <linux/kernel.h>
>  #include <linux/platform_device.h>
> +#include <linux/units.h>
>  
>  #define SCL_WAIT_TIMEOUT_NS 25000000
>  #define I2C_XFER_TIMEOUT    (msecs_to_jiffies(250))
> @@ -178,7 +178,7 @@ static u32 ns_to_clk(u64 ns, u32 clk_mhz)
>  static int axxia_i2c_init(struct axxia_i2c_dev *idev)
>  {
>  	u32 divisor = clk_get_rate(idev->i2c_clk) / idev->bus_clk_rate;
> -	u32 clk_mhz = clk_get_rate(idev->i2c_clk) / 1000000;
> +	u32 clk_mhz = clk_get_rate(idev->i2c_clk) / HZ_PER_MHZ;
>  	u32 t_setup;
>  	u32 t_high, t_low;
>  	u32 tmo_clk;
> diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
> index 0c6887da47d1..401618b02412 100644
> --- a/drivers/i2c/busses/i2c-cadence.c
> +++ b/drivers/i2c/busses/i2c-cadence.c
> @@ -17,6 +17,7 @@
>  #include <linux/pm_runtime.h>
>  #include <linux/pinctrl/consumer.h>
>  #include <linux/reset.h>
> +#include <linux/units.h>
>  
>  /* Register offsets for the I2C device. */
>  #define CDNS_I2C_CR_OFFSET		0x00 /* Control Register, RW */
> @@ -1601,8 +1602,8 @@ static int cdns_i2c_probe(struct platform_device *pdev)
>  	if (ret < 0)
>  		goto err_clk_notifier_unregister;
>  
> -	dev_info(&pdev->dev, "%u kHz mmio %08lx irq %d\n",
> -		 id->i2c_clk / 1000, (unsigned long)r_mem->start, irq);
> +	dev_info(&pdev->dev, "%lu kHz %pR irq %d\n",
> +		 id->i2c_clk / HZ_PER_KHZ, r_mem, irq);
>  
>  	return 0;
>  
> diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgbc.c
> index 164be9b99eb3..5f599637275d 100644
> --- a/drivers/i2c/busses/i2c-cgbc.c
> +++ b/drivers/i2c/busses/i2c-cgbc.c
> @@ -11,6 +11,7 @@
>  #include <linux/mfd/cgbc.h>
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
> +#include <linux/units.h>
>  
>  #define CGBC_I2C_PRIMARY_BUS_ID	0
>  #define CGBC_I2C_PM_BUS_ID	4
> @@ -35,8 +36,8 @@
>   * 1kHz is not functional (minimal working freq is 50kHz).
>   * So use these values as limits.
>   */
> -#define CGBC_I2C_FREQ_MIN_HZ	50000	/* 50 kHz */
> -#define CGBC_I2C_FREQ_MAX_HZ	1000000 /* 1 MHz */
> +#define CGBC_I2C_FREQ_MIN_HZ	(50 * HZ_PER_KHZ)	/* 50 kHz */
> +#define CGBC_I2C_FREQ_MAX_HZ	(1 * HZ_PER_MHZ)	/* 1 MHz */
>  
>  #define CGBC_I2C_FREQ_UNIT_1KHZ		0x40
>  #define CGBC_I2C_FREQ_UNIT_10KHZ	0x80
> @@ -90,12 +91,12 @@ static u8 cgbc_i2c_freq_to_reg(unsigned int bus_frequency)
>  {
>  	u8 reg;
>  
> -	if (bus_frequency <= 10000)
> -		reg = CGBC_I2C_FREQ_UNIT_1KHZ | (bus_frequency / 1000);
> -	else if (bus_frequency <= 100000)
> -		reg = CGBC_I2C_FREQ_UNIT_10KHZ | (bus_frequency / 10000);
> +	if (bus_frequency <= (10 * HZ_PER_KHZ))
> +		reg = CGBC_I2C_FREQ_UNIT_1KHZ | (bus_frequency / (1 * HZ_PER_KHZ));
> +	else if (bus_frequency <= (100 * HZ_PER_KHZ))
> +		reg = CGBC_I2C_FREQ_UNIT_10KHZ | (bus_frequency / (10 * HZ_PER_KHZ));
>  	else
> -		reg = CGBC_I2C_FREQ_UNIT_100KHZ | (bus_frequency / 100000);
> +		reg = CGBC_I2C_FREQ_UNIT_100KHZ | (bus_frequency / (100 * HZ_PER_KHZ));
>  
>  	return reg;
>  }
> @@ -106,11 +107,11 @@ static unsigned int cgbc_i2c_reg_to_freq(u8 reg)
>  	u8 unit = reg & CGBC_I2C_FREQ_UNIT_MASK;
>  
>  	if (unit == CGBC_I2C_FREQ_UNIT_100KHZ)
> -		return freq * 100000;
> +		return freq * 100 * HZ_PER_KHZ;
>  	else if (unit == CGBC_I2C_FREQ_UNIT_10KHZ)
> -		return freq * 10000;
> +		return freq * 10 * HZ_PER_KHZ;
>  	else
> -		return freq * 1000;
> +		return freq * 1 * HZ_PER_KHZ;
>  }
>  
>  static int cgbc_i2c_get_status(struct i2c_adapter *adap)
> diff --git a/drivers/i2c/busses/i2c-cpm.c b/drivers/i2c/busses/i2c-cpm.c
> index 2cb6a233d313..21037dcc694d 100644
> --- a/drivers/i2c/busses/i2c-cpm.c
> +++ b/drivers/i2c/busses/i2c-cpm.c
> @@ -16,7 +16,6 @@
>   * (C) 2007,2008 Jochen Friedrich <jochen@scram.de>
>   */
>  
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/delay.h>
>  #include <linux/slab.h>
> @@ -30,6 +29,7 @@
>  #include <linux/of_address.h>
>  #include <linux/of_irq.h>
>  #include <linux/platform_device.h>
> +#include <linux/units.h>
>  #include <sysdev/fsl_soc.h>
>  #include <asm/cpm.h>
>  
> @@ -504,7 +504,7 @@ static int cpm_i2c_setup(struct cpm_i2c *cpm)
>  	if (data && len == 4)
>  		cpm->freq = *data;
>  	else
> -		cpm->freq = 60000; /* use 60kHz i2c clock by default */
> +		cpm->freq = 60 * HZ_PER_KHZ; /* use 60kHz i2c clock by default */
>  
>  	/*
>  	 * Allocate space for CPM_MAXBD transmit and receive buffer
> diff --git a/drivers/i2c/busses/i2c-davinci.c b/drivers/i2c/busses/i2c-davinci.c
> index 34f5f99dfd62..3eebe5e52f42 100644
> --- a/drivers/i2c/busses/i2c-davinci.c
> +++ b/drivers/i2c/busses/i2c-davinci.c
> @@ -21,13 +21,13 @@
>  #include <linux/i2c.h>
>  #include <linux/interrupt.h>
>  #include <linux/io.h>
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/property.h>
>  #include <linux/sched.h>
>  #include <linux/slab.h>
> +#include <linux/units.h>
>  
>  /* ----- global defines ----------------------------------------------- */
>  
> @@ -199,17 +199,17 @@ static void i2c_davinci_calc_clk_dividers(struct davinci_i2c_dev *dev)
>  	 * bigger is the margin, providing more reliable communication.
>  	 * So we better target for 12MHz.
>  	 */
> -	psc = (input_clock / 12000000) - 1;
> -	if ((input_clock / (psc + 1)) > 12000000)
> +	psc = (input_clock / (12 * HZ_PER_MHZ)) - 1;
> +	if ((input_clock / (psc + 1)) > (12 * HZ_PER_MHZ))
>  		psc++;	/* better to run under spec than over */
>  	d = (psc >= 2) ? 5 : 7 - psc;
>  
>  	if (device_is_compatible(dev->dev, "ti,keystone-i2c"))
>  		d = 6;
>  
> -	clk = ((input_clock / (psc + 1)) / (dev->bus_freq * 1000));
> +	clk = ((input_clock / (psc + 1)) / (dev->bus_freq * HZ_PER_KHZ));
>  	/* Avoid driving the bus too fast because of rounding errors above */
> -	if (input_clock / (psc + 1) / clk > dev->bus_freq * 1000)
> +	if (input_clock / (psc + 1) / clk > dev->bus_freq * HZ_PER_KHZ)
>  		clk++;
>  	/*
>  	 * According to I2C-BUS Spec 2.1, in FAST-MODE LOW period should be at
> @@ -760,7 +760,7 @@ static int davinci_i2c_probe(struct platform_device *pdev)
>  	if (r)
>  		prop = I2C_MAX_STANDARD_MODE_FREQ;
>  
> -	dev->bus_freq = prop / 1000;
> +	dev->bus_freq = prop / HZ_PER_KHZ;
>  
>  	dev->has_pfunc = device_property_present(&pdev->dev, "ti,has-pfunc");
>  
> diff --git a/drivers/i2c/busses/i2c-designware-amdisp.c b/drivers/i2c/busses/i2c-designware-amdisp.c
> index 04137def8b24..cb4761c5b9aa 100644
> --- a/drivers/i2c/busses/i2c-designware-amdisp.c
> +++ b/drivers/i2c/busses/i2c-designware-amdisp.c
> @@ -9,12 +9,13 @@
>  #include <linux/platform_device.h>
>  #include <linux/pm_domain.h>
>  #include <linux/pm_runtime.h>
> +#include <linux/units.h>
> +
>  #include <linux/soc/amd/isp4_misc.h>
>  
>  #include "i2c-designware-core.h"
>  
>  #define DRV_NAME		"amd_isp_i2c_designware"
> -#define AMD_ISP_I2C_INPUT_CLK	100 /* Mhz */
>  
>  static void amd_isp_dw_i2c_plat_pm_cleanup(struct dw_i2c_dev *i2c_dev)
>  {
> @@ -23,7 +24,7 @@ static void amd_isp_dw_i2c_plat_pm_cleanup(struct dw_i2c_dev *i2c_dev)
>  
>  static inline u32 amd_isp_dw_i2c_get_clk_rate(struct dw_i2c_dev *i2c_dev)
>  {
> -	return AMD_ISP_I2C_INPUT_CLK * 1000;
> +	return 100 * KHZ_PER_MHZ;
>  }
>  
>  static int amd_isp_dw_i2c_plat_probe(struct platform_device *pdev)
> diff --git a/drivers/i2c/busses/i2c-designware-pcidrv.c b/drivers/i2c/busses/i2c-designware-pcidrv.c
> index ce9b5afad95d..d941c0db7e15 100644
> --- a/drivers/i2c/busses/i2c-designware-pcidrv.c
> +++ b/drivers/i2c/busses/i2c-designware-pcidrv.c
> @@ -15,7 +15,6 @@
>  #include <linux/i2c.h>
>  #include <linux/interrupt.h>
>  #include <linux/io.h>
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/pci.h>
>  #include <linux/pm.h>
> @@ -23,6 +22,7 @@
>  #include <linux/power_supply.h>
>  #include <linux/sched.h>
>  #include <linux/slab.h>
> +#include <linux/units.h>
>  
>  #include "i2c-designware-core.h"
>  #include "i2c-ccgx-ucsi.h"
> @@ -97,7 +97,7 @@ static struct dw_scl_sda_cfg navi_amd_config = {
>  
>  static u32 mfld_get_clk_rate_khz(struct dw_i2c_dev *dev)
>  {
> -	return 25000;
> +	return 25 * KHZ_PER_MHZ;
>  }
>  
>  static int mfld_setup(struct pci_dev *pdev, struct dw_pci_controller *c)
> @@ -142,12 +142,12 @@ static int mrfld_setup(struct pci_dev *pdev, struct dw_pci_controller *c)
>  
>  static u32 ehl_get_clk_rate_khz(struct dw_i2c_dev *dev)
>  {
> -	return 100000;
> +	return 100 * KHZ_PER_MHZ;
>  }
>  
>  static u32 navi_amd_get_clk_rate_khz(struct dw_i2c_dev *dev)
>  {
> -	return 100000;
> +	return 100 * KHZ_PER_MHZ;
>  }
>  
>  static int navi_amd_setup(struct pci_dev *pdev, struct dw_pci_controller *c)
> diff --git a/drivers/i2c/busses/i2c-eg20t.c b/drivers/i2c/busses/i2c-eg20t.c
> index 8c67ab4f2aad..9e14ee99685f 100644
> --- a/drivers/i2c/busses/i2c-eg20t.c
> +++ b/drivers/i2c/busses/i2c-eg20t.c
> @@ -4,7 +4,6 @@
>   */
>  
>  #include <linux/module.h>
> -#include <linux/kernel.h>
>  #include <linux/delay.h>
>  #include <linux/errno.h>
>  #include <linux/i2c.h>
> @@ -17,10 +16,11 @@
>  #include <linux/mutex.h>
>  #include <linux/ktime.h>
>  #include <linux/slab.h>
> +#include <linux/units.h>
>  
>  #define PCH_EVENT_SET	0	/* I2C Interrupt Event Set Status */
>  #define PCH_EVENT_NONE	1	/* I2C Interrupt Event Clear Status */
> -#define PCH_MAX_CLK		100000	/* Maximum Clock speed in MHz */
> +#define PCH_MAX_CLK	(100 * KHZ_PER_MHZ)	/* Maximum Clock speed in kHz */
>  #define PCH_BUFFER_MODE_ENABLE	0x0002	/* flag for Buffer mode enable */
>  #define PCH_EEPROM_SW_RST_MODE_ENABLE	0x0008	/* EEPROM SW RST enable flag */
>  
> @@ -159,7 +159,7 @@ struct adapter_info {
>  
>  
>  static int pch_i2c_speed = 100; /* I2C bus speed in Kbps */
> -static int pch_clk = 50000;	/* specifies I2C clock speed in KHz */
> +static int pch_clk = 50 * KHZ_PER_MHZ;	/* specifies I2C clock speed in KHz */
>  static wait_queue_head_t pch_event;
>  static DEFINE_MUTEX(pch_mutex);
>  
> diff --git a/drivers/i2c/busses/i2c-img-scb.c b/drivers/i2c/busses/i2c-img-scb.c
> index 9d2ee449a40b..7b2a8800757f 100644
> --- a/drivers/i2c/busses/i2c-img-scb.c
> +++ b/drivers/i2c/busses/i2c-img-scb.c
> @@ -75,13 +75,13 @@
>  #include <linux/init.h>
>  #include <linux/interrupt.h>
>  #include <linux/io.h>
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/of_platform.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/slab.h>
>  #include <linux/timer.h>
> +#include <linux/units.h>
>  
>  /* Register offsets */
>  
> @@ -1188,8 +1188,8 @@ static int img_i2c_init(struct img_i2c *i2c)
>  		i2c->bitrate = timing.max_bitrate;
>  	}
>  
> -	bitrate_khz = i2c->bitrate / 1000;
> -	clk_khz = clk_get_rate(i2c->scb_clk) / 1000;
> +	bitrate_khz = i2c->bitrate / HZ_PER_KHZ;
> +	clk_khz = clk_get_rate(i2c->scb_clk) / HZ_PER_KHZ;
>  
>  	/* Find the prescale that would give us that inc (approx delay = 0) */
>  	prescale = SCB_OPT_INC * clk_khz / (256 * 16 * bitrate_khz);
> @@ -1207,16 +1207,16 @@ static int img_i2c_init(struct img_i2c *i2c)
>  	 * If it's between the 20-40 MHz range, there's no need to divide
>  	 * the clock to get a filter.
>  	 */
> -	if (clk_khz < 20000) {
> +	if (clk_khz < (20 * KHZ_PER_MHZ)) {
>  		filt = SCB_FILT_DISABLE;
> -	} else if (clk_khz < 40000) {
> +	} else if (clk_khz < (40 * KHZ_PER_MHZ)) {
>  		filt = SCB_FILT_BYPASS;
>  	} else {
>  		/* Calculate filter clock */
> -		filt = (64000 / ((clk_khz / 1000) * SCB_FILT_GLITCH));
> +		filt = (64000 / ((clk_khz / KHZ_PER_MHZ) * SCB_FILT_GLITCH));
>  
>  		/* Scale up if needed */
> -		if (64000 % ((clk_khz / 1000) * SCB_FILT_GLITCH))
> +		if (64000 % ((clk_khz / KHZ_PER_MHZ) * SCB_FILT_GLITCH))
>  			inc++;
>  
>  		if (filt > SCB_FILT_INC_MASK)
> diff --git a/drivers/i2c/busses/i2c-jz4780.c b/drivers/i2c/busses/i2c-jz4780.c
> index f771c6025b4b..ab33487a9cfc 100644
> --- a/drivers/i2c/busses/i2c-jz4780.c
> +++ b/drivers/i2c/busses/i2c-jz4780.c
> @@ -16,13 +16,13 @@
>  #include <linux/init.h>
>  #include <linux/interrupt.h>
>  #include <linux/io.h>
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
>  #include <linux/sched.h>
>  #include <linux/slab.h>
>  #include <linux/time.h>
> +#include <linux/units.h>
>  
>  #define JZ4780_I2C_CTRL		0x00
>  #define JZ4780_I2C_TAR		0x04
> @@ -806,7 +806,7 @@ static int jz4780_i2c_probe(struct platform_device *pdev)
>  		return ret;
>  	}
>  
> -	i2c->speed = clk_freq / 1000;
> +	i2c->speed = clk_freq / HZ_PER_KHZ;
>  	if (i2c->speed == 0) {
>  		ret = -EINVAL;
>  		dev_err(&pdev->dev, "clock-frequency minimum is 1000\n");


> diff --git a/drivers/i2c/busses/i2c-mt7621.c b/drivers/i2c/busses/i2c-mt7621.c
> index 826abb9252e3..cbb8a30da838 100644
> --- a/drivers/i2c/busses/i2c-mt7621.c
> +++ b/drivers/i2c/busses/i2c-mt7621.c
> @@ -19,6 +19,7 @@
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
> +#include <linux/units.h>
>  
>  #define REG_SM0CFG2_REG		0x28
>  #define REG_SM0CTL0_REG		0x40
> @@ -316,7 +317,7 @@ static int mtk_i2c_probe(struct platform_device *pdev)
>  	if (ret < 0)
>  		return ret;
>  
> -	dev_info(&pdev->dev, "clock %u kHz\n", i2c->bus_freq / 1000);
> +	dev_info(&pdev->dev, "clock %lu kHz\n", i2c->bus_freq / HZ_PER_KHZ);
>  
>  	return 0;
>  }
> diff --git a/drivers/i2c/busses/i2c-mxs.c b/drivers/i2c/busses/i2c-mxs.c
> index 0e634c23919b..4307c44b7234 100644
> --- a/drivers/i2c/busses/i2c-mxs.c
> +++ b/drivers/i2c/busses/i2c-mxs.c
> @@ -25,6 +25,7 @@
>  #include <linux/dma-mapping.h>
>  #include <linux/dmaengine.h>
>  #include <linux/dma/mxs-dma.h>
> +#include <linux/units.h>
>  
>  #define DRIVER_NAME "mxs-i2c"
>  
> @@ -706,7 +707,7 @@ static const struct i2c_adapter_quirks mxs_i2c_quirks = {
>  static void mxs_i2c_derive_timing(struct mxs_i2c_dev *i2c, uint32_t speed)
>  {
>  	/* The I2C block clock runs at 24MHz */
> -	const uint32_t clk = 24000000;
> +	const uint32_t clk = 24 * HZ_PER_MHZ;
>  	uint32_t divider;
>  	uint16_t high_count, low_count, rcv_count, xmit_count;
>  	uint32_t bus_free, leadin;
> @@ -721,9 +722,9 @@ static void mxs_i2c_derive_timing(struct mxs_i2c_dev *i2c, uint32_t speed)
>  		 */
>  		divider = 25;
>  		dev_warn(dev,
> -			"Speed too high (%u.%03u kHz), using %u.%03u kHz\n",
> -			speed / 1000, speed % 1000,
> -			clk / divider / 1000, clk / divider % 1000);
> +			"Speed too high (%lu.%03lu kHz), using %lu.%03lu kHz\n",
> +			speed / HZ_PER_KHZ, speed % HZ_PER_KHZ,
> +			clk / divider / HZ_PER_KHZ, clk / divider % HZ_PER_KHZ);
>  	} else if (divider > 1897) {
>  		/*
>  		 * limit the divider, so that max(low_count, high_count)
> @@ -731,9 +732,9 @@ static void mxs_i2c_derive_timing(struct mxs_i2c_dev *i2c, uint32_t speed)
>  		 */
>  		divider = 1897;
>  		dev_warn(dev,
> -			"Speed too low (%u.%03u kHz), using %u.%03u kHz\n",
> -			speed / 1000, speed % 1000,
> -			clk / divider / 1000, clk / divider % 1000);
> +			"Speed too low (%lu.%03lu kHz), using %lu.%03lu kHz\n",
> +			speed / HZ_PER_KHZ, speed % HZ_PER_KHZ,
> +			clk / divider / HZ_PER_KHZ, clk / divider % HZ_PER_KHZ);
>  	}
>  
>  	/*
> @@ -754,14 +755,14 @@ static void mxs_i2c_derive_timing(struct mxs_i2c_dev *i2c, uint32_t speed)
>  		/* fast mode */
>  		low_count = DIV_ROUND_CLOSEST(divider * 13, (13 + 6));
>  		high_count = DIV_ROUND_CLOSEST(divider * 6, (13 + 6));
> -		leadin = DIV_ROUND_UP(600 * (clk / 1000000), 1000);
> -		bus_free = DIV_ROUND_UP(1300 * (clk / 1000000), 1000);
> +		leadin = DIV_ROUND_UP(600 * (clk / HZ_PER_MHZ), 1000);
> +		bus_free = DIV_ROUND_UP(1300 * (clk / HZ_PER_MHZ), 1000);
>  	} else {
>  		/* normal mode */
>  		low_count = DIV_ROUND_CLOSEST(divider * 47, (47 + 40));
>  		high_count = DIV_ROUND_CLOSEST(divider * 40, (47 + 40));
> -		leadin = DIV_ROUND_UP(4700 * (clk / 1000000), 1000);
> -		bus_free = DIV_ROUND_UP(4700 * (clk / 1000000), 1000);
> +		leadin = DIV_ROUND_UP(4700 * (clk / HZ_PER_MHZ), 1000);
> +		bus_free = DIV_ROUND_UP(4700 * (clk / HZ_PER_MHZ), 1000);
>  	}
>  	rcv_count = high_count * 3 / 8;
>  	xmit_count = low_count * 3 / 8;
> diff --git a/drivers/i2c/busses/i2c-npcm7xx.c b/drivers/i2c/busses/i2c-npcm7xx.c
> index 8e75795aa3fe..acc4f51792d1 100644
> --- a/drivers/i2c/busses/i2c-npcm7xx.c
> +++ b/drivers/i2c/busses/i2c-npcm7xx.c
> @@ -13,12 +13,12 @@
>  #include <linux/iopoll.h>
>  #include <linux/irq.h>
>  #include <linux/jiffies.h>
> -#include <linux/kernel.h>
>  #include <linux/mfd/syscon.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
>  #include <linux/regmap.h>
> +#include <linux/units.h>
>  
>  enum i2c_mode {
>  	I2C_MASTER,
> @@ -260,8 +260,8 @@ static const int npcm_i2caddr[I2C_NUM_OWN_ADDR] = {
>  #define SCLFRQ_7_TO_8			GENMASK(8, 7)
>  
>  /* supported clk settings. values in Hz. */
> -#define I2C_FREQ_MIN_HZ			10000
> -#define I2C_FREQ_MAX_HZ			I2C_MAX_FAST_MODE_PLUS_FREQ
> +#define I2C_FREQ_MIN_HZ			(10 * HZ_PER_KHZ)
> +#define I2C_FREQ_MAX_HZ			(100 * HZ_PER_KHZ)
>  
>  struct smb_timing_t {
>  	u32 core_clk;


> diff --git a/drivers/i2c/busses/i2c-ocores.c b/drivers/i2c/busses/i2c-ocores.c
> index 2c87a77f4d58..860e3fd3b585 100644
> --- a/drivers/i2c/busses/i2c-ocores.c
> +++ b/drivers/i2c/busses/i2c-ocores.c
> @@ -12,12 +12,12 @@
>  #include <linux/clk.h>
>  #include <linux/delay.h>
>  #include <linux/err.h>
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/errno.h>
>  #include <linux/platform_device.h>
>  #include <linux/i2c.h>
>  #include <linux/interrupt.h>
> +#include <linux/units.h>
>  #include <linux/wait.h>
>  #include <linux/platform_data/i2c-ocores.h>
>  #include <linux/slab.h>
> @@ -540,9 +540,9 @@ static int ocores_i2c_of_probe(struct platform_device *pdev,
>  		return dev_err_probe(&pdev->dev, PTR_ERR(i2c->clk),
>  				     "devm_clk_get_optional_enabled failed\n");
>  
> -	i2c->ip_clock_khz = clk_get_rate(i2c->clk) / 1000;
> +	i2c->ip_clock_khz = clk_get_rate(i2c->clk) / HZ_PER_KHZ;
>  	if (clock_frequency_present)
> -		i2c->bus_clock_khz = clock_frequency / 1000;
> +		i2c->bus_clock_khz = clock_frequency / HZ_PER_KHZ;
>  	if (i2c->ip_clock_khz == 0) {
>  		if (of_property_read_u32(np, "opencores,ip-clock-frequency",
>  						&val)) {
> @@ -551,13 +551,13 @@ static int ocores_i2c_of_probe(struct platform_device *pdev,
>  					"Missing required parameter 'opencores,ip-clock-frequency'\n");
>  				return -ENODEV;
>  			}
> -			i2c->ip_clock_khz = clock_frequency / 1000;
> +			i2c->ip_clock_khz = clock_frequency / HZ_PER_KHZ;
>  			dev_warn(&pdev->dev,
>  				 "Deprecated usage of the 'clock-frequency' property, please update to 'opencores,ip-clock-frequency'\n");
>  		} else {
> -			i2c->ip_clock_khz = val / 1000;
> +			i2c->ip_clock_khz = val / HZ_PER_KHZ;
>  			if (clock_frequency_present)
> -				i2c->bus_clock_khz = clock_frequency / 1000;
> +				i2c->bus_clock_khz = clock_frequency / HZ_PER_KHZ;
>  		}
>  	}
>  
> @@ -752,7 +752,7 @@ static int ocores_i2c_resume(struct device *dev)
>  	ret = clk_prepare_enable(i2c->clk);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "clk_prepare_enable failed\n");
> -	rate = clk_get_rate(i2c->clk) / 1000;
> +	rate = clk_get_rate(i2c->clk) / HZ_PER_KHZ;
>  	if (rate)
>  		i2c->ip_clock_khz = rate;
>  	ret = ocores_init(dev, i2c);
> diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
> index d3c576ca7681..ab6e4441cc63 100644
> --- a/drivers/i2c/busses/i2c-omap.c
> +++ b/drivers/i2c/busses/i2c-omap.c
> @@ -31,6 +31,7 @@
>  #include <linux/pm_runtime.h>
>  #include <linux/pinctrl/consumer.h>
>  #include <linux/property.h>
> +#include <linux/units.h>
>  
>  /* I2C controller revisions */
>  #define OMAP_I2C_OMAP1_REV_2		0x20
> @@ -1371,7 +1372,7 @@ omap_i2c_probe(struct platform_device *pdev)
>  
>  		of_property_read_u32(node, "clock-frequency", &freq);
>  		/* convert DT freq value in Hz into kHz for speed */
> -		omap->speed = freq / 1000;
> +		omap->speed = freq / HZ_PER_KHZ;
>  	} else if (pdata != NULL) {
>  		omap->speed = pdata->clkrate;
>  		omap->flags = pdata->flags;
> diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
> index 9ec3beced9f9..a9a6f8617f27 100644
> --- a/drivers/i2c/busses/i2c-rk3x.c
> +++ b/drivers/i2c/busses/i2c-rk3x.c
> @@ -6,7 +6,6 @@
>   * based on the patches by Rockchip Inc.
>   */
>  
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/i2c.h>
>  #include <linux/interrupt.h>
> @@ -78,7 +77,6 @@ enum {
>  
>  /* Constants */
>  #define WAIT_TIMEOUT      1000 /* ms */
> -#define DEFAULT_SCL_RATE  (100 * 1000) /* Hz */
>  
>  /**
>   * struct i2c_spec_values - I2C specification values for various modes
> @@ -587,8 +585,8 @@ static int rk3x_i2c_v0_calc_timings(unsigned long clk_rate,
>  		t->bus_freq_hz = I2C_MAX_FAST_MODE_FREQ;
>  
>  	/* prevent scl_rate_khz from becoming 0 */
> -	if (WARN_ON(t->bus_freq_hz < 1000))
> -		t->bus_freq_hz = 1000;
> +	if (WARN_ON(t->bus_freq_hz < (1 * HZ_PER_KHZ)))
> +		t->bus_freq_hz = 1 * HZ_PER_KHZ;
>  
>  	/*
>  	 * min_low_ns:  The minimum number of ns we need to hold low to
> @@ -624,8 +622,8 @@ static int rk3x_i2c_v0_calc_timings(unsigned long clk_rate,
>  	min_total_ns = min_low_ns + min_high_ns;
>  
>  	/* Adjust to avoid overflow */
> -	clk_rate_khz = DIV_ROUND_UP(clk_rate, 1000);
> -	scl_rate_khz = t->bus_freq_hz / 1000;
> +	clk_rate_khz = DIV_ROUND_UP(clk_rate, HZ_PER_KHZ);
> +	scl_rate_khz = t->bus_freq_hz / HZ_PER_KHZ;
>  
>  	/*
>  	 * We need the total div to be >= this number
> @@ -766,8 +764,8 @@ static int rk3x_i2c_v1_calc_timings(unsigned long clk_rate,
>  		t->bus_freq_hz = I2C_MAX_FAST_MODE_PLUS_FREQ;
>  
>  	/* prevent scl_rate_khz from becoming 0 */
> -	if (WARN_ON(t->bus_freq_hz < 1000))
> -		t->bus_freq_hz = 1000;
> +	if (WARN_ON(t->bus_freq_hz < (1 * HZ_PER_KHZ)))
> +		t->bus_freq_hz = 1 * HZ_PER_KHZ;
>  
>  	/*
>  	 * min_low_ns: The minimum number of ns we need to hold low to
> @@ -778,8 +776,8 @@ static int rk3x_i2c_v1_calc_timings(unsigned long clk_rate,
>  	spec = rk3x_i2c_get_spec(t->bus_freq_hz);
>  
>  	/* calculate min-divh and min-divl */
> -	clk_rate_khz = DIV_ROUND_UP(clk_rate, 1000);
> -	scl_rate_khz = t->bus_freq_hz / 1000;
> +	clk_rate_khz = DIV_ROUND_UP(clk_rate, HZ_PER_KHZ);
> +	scl_rate_khz = t->bus_freq_hz / HZ_PER_KHZ;
>  	min_total_div = DIV_ROUND_UP(clk_rate_khz, scl_rate_khz * 8);
>  
>  	min_high_ns = t->scl_rise_ns + spec->min_high_ns;
> diff --git a/drivers/i2c/busses/i2c-s3c2410.c b/drivers/i2c/busses/i2c-s3c2410.c
> index 35583d7f34a7..596696c205fb 100644
> --- a/drivers/i2c/busses/i2c-s3c2410.c
> +++ b/drivers/i2c/busses/i2c-s3c2410.c
> @@ -7,7 +7,6 @@
>   * S3C2410 I2C Controller
>  */
>  
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  
>  #include <linux/i2c.h>
> @@ -28,6 +27,7 @@
>  #include <linux/pinctrl/consumer.h>
>  #include <linux/mfd/syscon.h>
>  #include <linux/regmap.h>
> +#include <linux/units.h>
>  
>  #include <asm/irq.h>
>  
> @@ -852,13 +852,13 @@ static int s3c24xx_i2c_clockrate(struct s3c24xx_i2c *i2c, unsigned int *got)
>  	int freq;
>  
>  	i2c->clkrate = clkin;
> -	clkin /= 1000;	/* clkin now in KHz */
> +	clkin /= HZ_PER_KHZ;	/* clkin now in KHz */
>  
>  	dev_dbg(i2c->dev, "pdata desired frequency %lu\n", pdata->frequency);
>  
>  	target_frequency = pdata->frequency ?: I2C_MAX_STANDARD_MODE_FREQ;
>  
> -	target_frequency /= 1000; /* Target frequency now in KHz */
> +	target_frequency /= HZ_PER_KHZ; /* Target frequency now in KHz */
>  
>  	freq = s3c24xx_i2c_calcdivisor(clkin, target_frequency, &div1, &divs);
>  
> diff --git a/drivers/i2c/busses/i2c-sh7760.c b/drivers/i2c/busses/i2c-sh7760.c
> index ba0cbb36ab15..33658ca4f522 100644
> --- a/drivers/i2c/busses/i2c-sh7760.c
> +++ b/drivers/i2c/busses/i2c-sh7760.c
> @@ -17,6 +17,7 @@
>  #include <linux/slab.h>
>  #include <linux/io.h>
>  #include <linux/module.h>
> +#include <linux/units.h>
>  
>  #include <asm/clock.h>
>  #include <asm/i2c-sh7760.h>
> @@ -408,7 +409,7 @@ static int calc_CCR(unsigned long scl_hz)
>  	scgdm = cdfm = m1 = 0;
>  	for (cdf = 3; cdf >= 0; cdf--) {
>  		iclk = mck / (1 + cdf);
> -		if (iclk >= 20000000)
> +		if (iclk >= (20 * HZ_PER_MHZ))
>  			continue;
>  		scgds = ((iclk / scl_hz) - 20) >> 3;
>  		for (scgd = scgds; (scgd < 63) && scgd <= scgds + 1; scgd++) {
> @@ -496,7 +497,7 @@ static int sh7760_i2c_probe(struct platform_device *pdev)
>  	OUT32(id, I2CFCR, FCR_RFRST | FCR_TFRST);
>  	OUT32(id, I2CFSR, 0);
>  
> -	ret = calc_CCR(pd->speed_khz * 1000);
> +	ret = calc_CCR(pd->speed_khz * HZ_PER_KHZ);
>  	if (ret < 0) {
>  		dev_err(&pdev->dev, "invalid SCL clock: %dkHz\n",
>  			pd->speed_khz);
> diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
> index 1aefa1bb54ce..1f4287808648 100644
> --- a/drivers/i2c/busses/i2c-sh_mobile.c
> +++ b/drivers/i2c/busses/i2c-sh_mobile.c
> @@ -18,13 +18,13 @@
>  #include <linux/init.h>
>  #include <linux/interrupt.h>
>  #include <linux/io.h>
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/slab.h>
>  #include <linux/string_choices.h>
> +#include <linux/units.h>
>  
>  /* Transmit operation:                                                      */
>  /*                                                                          */
> @@ -267,8 +267,6 @@ static int sh_mobile_i2c_init(struct sh_mobile_i2c_data *pd)
>  	unsigned long i2c_clk_khz;
>  	u32 tHIGH, tLOW, tf;
>  
> -	i2c_clk_khz = clk_get_rate(pd->clk) / 1000 / pd->clks_per_count;
> -
>  	if (pd->bus_speed == I2C_MAX_STANDARD_MODE_FREQ) {
>  		tLOW	= 47;	/* tLOW = 4.7 us */
>  		tHIGH	= 40;	/* tHD;STA = tHIGH = 4.0 us */
> @@ -283,6 +281,8 @@ static int sh_mobile_i2c_init(struct sh_mobile_i2c_data *pd)
>  		return -EINVAL;
>  	}
>  
> +	i2c_clk_khz = clk_get_rate(pd->clk) / HZ_PER_KHZ / pd->clks_per_count;
> +
>  	pd->iccl = sh_mobile_i2c_iccl(i2c_clk_khz, tLOW, tf);
>  	pd->icch = sh_mobile_i2c_icch(i2c_clk_khz, tHIGH, tf);
>  
> diff --git a/drivers/i2c/busses/i2c-stm32f4.c b/drivers/i2c/busses/i2c-stm32f4.c
> index 48c95e09e86e..898f3dd4ebf9 100644
> --- a/drivers/i2c/busses/i2c-stm32f4.c
> +++ b/drivers/i2c/busses/i2c-stm32f4.c
> @@ -27,6 +27,7 @@
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
> +#include <linux/units.h>
>  
>  #include "i2c-stm32.h"
>  
> @@ -91,7 +92,6 @@
>  #define STM32F4_I2C_MIN_STANDARD_FREQ	2U
>  #define STM32F4_I2C_MIN_FAST_FREQ	6U
>  #define STM32F4_I2C_MAX_FREQ		46U
> -#define HZ_TO_MHZ			1000000
>  
>  /**
>   * struct stm32f4_i2c_msg - client specific data
> @@ -154,7 +154,7 @@ static int stm32f4_i2c_set_periph_clk_freq(struct stm32f4_i2c_dev *i2c_dev)
>  	u32 cr2 = 0;
>  
>  	i2c_dev->parent_rate = clk_get_rate(i2c_dev->clk);
> -	freq = DIV_ROUND_UP(i2c_dev->parent_rate, HZ_TO_MHZ);
> +	freq = DIV_ROUND_UP(i2c_dev->parent_rate, HZ_PER_MHZ);
>  
>  	if (i2c_dev->speed == STM32_I2C_SPEED_STANDARD) {
>  		/*
> @@ -186,7 +186,7 @@ static int stm32f4_i2c_set_periph_clk_freq(struct stm32f4_i2c_dev *i2c_dev)
>  
>  static void stm32f4_i2c_set_rise_time(struct stm32f4_i2c_dev *i2c_dev)
>  {
> -	u32 freq = DIV_ROUND_UP(i2c_dev->parent_rate, HZ_TO_MHZ);
> +	u32 freq = DIV_ROUND_UP(i2c_dev->parent_rate, HZ_PER_MHZ);
>  	u32 trise;
>  
>  	/*
> diff --git a/drivers/i2c/busses/i2c-synquacer.c b/drivers/i2c/busses/i2c-synquacer.c
> index b34dd9b5c793..da4a1e1b7eb0 100644
> --- a/drivers/i2c/busses/i2c-synquacer.c
> +++ b/drivers/i2c/busses/i2c-synquacer.c
> @@ -12,7 +12,6 @@
>  #include <linux/i2c.h>
>  #include <linux/interrupt.h>
>  #include <linux/io.h>
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
>  #include <linux/sched.h>
> @@ -64,7 +63,7 @@
>  #define SYNQUACER_I2C_BC2R_SDAS		BIT(5)	// SDA Status
>  
>  /* PCLK frequency */
> -#define SYNQUACER_I2C_BUS_CLK_FR(rate)	(((rate) / 20000000) + 1)
> +#define SYNQUACER_I2C_BUS_CLK_FR(rate)	(((rate) / (20 * HZ_PER_MHZ)) + 1)
>  
>  /* STANDARD MODE frequency */
>  #define SYNQUACER_I2C_CLK_MASTER_STD(rate)			\
> @@ -73,7 +72,7 @@
>  #define SYNQUACER_I2C_CLK_MASTER_FAST(rate)			\
>  	DIV_ROUND_UP((DIV_ROUND_UP((rate), I2C_MAX_FAST_MODE_FREQ) - 2) * 2, 3)
>  
> -/* (clkrate <= 18000000) */
> +/* (clkrate <= 18 MHz) */
>  /* calculate the value of CS bits in CCR register on standard mode */
>  #define SYNQUACER_I2C_CCR_CS_STD_MAX_18M(rate)			\
>  	   ((SYNQUACER_I2C_CLK_MASTER_STD(rate) - 65)		\
> @@ -90,7 +89,7 @@
>  /* calculate the value of CS bits in CSR register on fast mode */
>  #define SYNQUACER_I2C_CSR_CS_FAST_MAX_18M(rate)		0x00
>  
> -/* (clkrate > 18000000) */
> +/* (clkrate > 18 MHz) */
>  /* calculate the value of CS bits in CCR register on standard mode */
>  #define SYNQUACER_I2C_CCR_CS_STD_MIN_18M(rate)			\
>  	   ((SYNQUACER_I2C_CLK_MASTER_STD(rate) - 1)		\
> @@ -112,11 +111,11 @@
>  					& SYNQUACER_I2C_CSR_CS_MASK)
>  
>  /* min I2C clock frequency 14M */
> -#define SYNQUACER_I2C_MIN_CLK_RATE	(14 * 1000000)
> +#define SYNQUACER_I2C_MIN_CLK_RATE	(14 * HZ_PER_MHZ)
>  /* max I2C clock frequency 200M */
> -#define SYNQUACER_I2C_MAX_CLK_RATE	(200 * 1000000)
> +#define SYNQUACER_I2C_MAX_CLK_RATE	(200 * HZ_PER_MHZ)
>  /* I2C clock frequency 18M */
> -#define SYNQUACER_I2C_CLK_RATE_18M	(18 * 1000000)
> +#define SYNQUACER_I2C_CLK_RATE_18M	(18 * HZ_PER_MHZ)
>  
>  #define SYNQUACER_I2C_SPEED_FM		400	// Fast Mode
>  #define SYNQUACER_I2C_SPEED_SM		100	// Standard Mode
> diff --git a/drivers/i2c/busses/i2c-xiic.c b/drivers/i2c/busses/i2c-xiic.c
> index ab7916745ad3..edc8d4a64270 100644
> --- a/drivers/i2c/busses/i2c-xiic.c
> +++ b/drivers/i2c/busses/i2c-xiic.c
> @@ -15,7 +15,6 @@
>  /* Supports:
>   * Xilinx IIC
>   */
> -#include <linux/kernel.h>
>  #include <linux/module.h>
>  #include <linux/errno.h>
>  #include <linux/err.h>
> @@ -31,6 +30,7 @@
>  #include <linux/pm_runtime.h>
>  #include <linux/iopoll.h>
>  #include <linux/spinlock.h>
> +#include <linux/units.h>
>  
>  #define DRIVER_NAME "xiic-i2c"
>  #define DYNAMIC_MODE_READ_BROKEN_BIT	BIT(0)
> @@ -421,7 +421,7 @@ static int xiic_setclk(struct xiic_i2c *i2c)
>  	if (!i2c->i2c_clk || !i2c->input_clk)
>  		return 0;
>  
> -	clk_in_mhz = DIV_ROUND_UP(i2c->input_clk, 1000000);
> +	clk_in_mhz = DIV_ROUND_UP(i2c->input_clk, HZ_PER_MHZ);
>  
>  	switch (i2c->i2c_clk) {
>  	case I2C_MAX_FAST_MODE_PLUS_FREQ:

Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com> # i2c-cgbc.c

-- 
Best Regards,
Thomas Richard


