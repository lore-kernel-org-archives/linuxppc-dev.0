Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A6A60A263A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EtABe5aM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf5gl0sZXz3f46;
	Wed, 02 Dec 2026 03:19:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796141971;
	cv=none; b=fm/yPdzgVI4IS29SHtx6OjGN6FLIUNjhRsFyIh7Z2mR+1zAyLJUX6/y304BAMR/ASplf+2DCYjlYf+yz5aiICYnxm9ZuLtPT1A3T92mKgF+H8mbcABZp3qbGKesT9zUbG0560EAYAZ0jPpmXERWLg/MU5bgXLVITKSXFPZhV7gBrRtQmGrVDVIFy4oe711G/u53SrYuFFENJ5b/XkbfRqfTyb+qif2woSHNbdqThMafrARQCttUiLu1Oze6becaR3ipczUDcjOtYzuM1boiEkPEjS+hnIkcDuw7ieqHbHs4yxEvE+LwmdbuaVTpNQe6Poyh+GAphK07KLJWSE5Tbaw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796141971; c=relaxed/relaxed;
	bh=nfzAcnWpNjnxeOWw+zLQXzkNmKR+gmiCSCcp5wN1OF0=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=lFaG1+xqYUOCu3iBAsYVN5yXQWQpj/cSUUT2uhhdQwW5VvT40qMve6J9GwlzYWDBrsXZ8iYLqPhnHFuGkiOK0NkfbZvgqmkn9WVsILnId8wMYRMCBQOfCEYfVLrBjB6TztiQQj/te30WBlhIzE2Br6Sd4vB+cwnp+puVTkv2X6YOOrZVBnTDXRRsSm6RFhcBFHgFhd5BoamhIwB+fxXNrrAJc7rxDXp80d0hL31OEXHSLk7xoIwTvZcMNRszzeRCdxIADEKW+TSXx7lbwR+qsoKnCJM6FWMoJiQLNw/DKT/Lv1M3HaGgMahLS6glJF5yl7DZpDZoTOdDewJ14RhS/Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk; dkim=pass (2048-bit key; unprotected) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EtABe5aM; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=pzalewski@thegoodpenguin.co.uk; receiver=lists.ozlabs.org) smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EtABe5aM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=thegoodpenguin.co.uk (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=pzalewski@thegoodpenguin.co.uk; receiver=lists.ozlabs.org)
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com [IPv6:2a00:1450:4864:20::331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf5gk1LhTz3f1x
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:19:30 +1100 (AEDT)
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso111320785e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141967; x=1796746767; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfzAcnWpNjnxeOWw+zLQXzkNmKR+gmiCSCcp5wN1OF0=;
        b=EtABe5aMRqE6FrGvdEkjnKFwKy8ZtGIJ68IIZ2/HAAriYBbK1lYvQehLqfU889AUun
         PJupANltDm+z9Scx9LhfRuRZZeNOVzSw4F0x8aRpx4sQrzOfdIwtXNUgA4lLgmn0OiHX
         0A+8ZU3735ENTD8rkB+CU1VtUYxON+LytnOzyXx2ID0Ft8mNWpj4YTT54Bs7HD5bZ5K9
         +xrlNMYPF0NsP+Sd2y9lwV8WostYdUoDrlNqMZL8e4v8a36y6GxDRreadsjnwtAmx+Qs
         LNg09zvS6qcATogLXOUyfZLxkWDcouZGUqoDJm/yx813Vwy0ck9wEIJa91HDtMJJcHGP
         Cl/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141967; x=1796746767;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfzAcnWpNjnxeOWw+zLQXzkNmKR+gmiCSCcp5wN1OF0=;
        b=T3oZamMq/rhlilT7qQzaaip2Yk5gjT1lyDHQosEL+Bpbh3NLzE4FDf0VOS07OT12XS
         gQ+ohUR8vG8OkClmfQxWN5/zIQ8d0ZxhUDyRsBEh18+kPRazKjQj2/N2/TRFNBTtZnZ4
         xqb7L0k9P0NhbVnoRkRhuaRRLT7MOvHyPGTNhWlribe2EgC8jZWcPmqRaslaUB8oWjKw
         C9UgULHtmXRzDAwAYEDe57XS+rzsaIEDvXGRF5bzB8J+sY8acicWDp1jb0Uzf9BmYMkJ
         AFNabEsUwbd7Gx3o3zp23J+pIqW3DWadMBn8dMER5EHyWO+6Gmc/U0WFX+rtENmiool8
         12dQ==
X-Forwarded-Encrypted: i=1; AL+hErE2DImLlwANjAY1eJAK1a04sk76XNhTln0YLyqTNuB8ra1AWeVi/mC6xz/JwlqM4uOJ9yhEFQhbU1SRBjk=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+CVzcYisgIGz1BUvrG75+2Bnz06ITTsB7Uy+VbqM6PcKj8rLgo
	F+xXVY5CBjl+YXBaZtJPuf1ODtypGOW9gHqF7Z+T8tNW08O/9ED3wcw8sluFWv6aRyk=
X-Gm-Gg: AZFdTZfE3hXkAyvMYLuTMhJrV1K/XPSgEJnIBkKFPK5VCR9SE2SAL6wX7rNYieCHNLS
	EBlVE4IfQU6Gg8xYlzd6/SF+YBYRoRyIc3O9aILNwpP5pgyuIIrn8e+HgaVAoquJvfDLvioD4aN
	M++zaNj0m1RFsgfouP5kX5ahVFcZZXCk1EZztuIyCIrPnY7QHKEhGFJ3UybfBPSbGYL0GFXLDXa
	H8UfLpl4sP3hkAqTUmCyuIGh0amHlOzB1tpj0yN7nW3r1x8IUZ+EUbTKAsHIa3lrsmAzzHCZLJq
	yq+3/Xhoj3Y1fJjXFmo6M+aEQpSBtdjXo8chYl8WRtc8BrHtBKwN4/2ylsX73UM2KXxLBPhx8yn
	8lWg0AETGAi8veCEjsF04trqMI3/Lsr8KWZxgpbITajiDfAZFQ6j9rCoS0V3mru+mD5MTUFFF6m
	WpYJl4e4ru/YDszwGDWUqz2prpKPqTxn/Yi3ZuvjkTewZ9JTfhDEKiFOcYGAnXdnCvF7wsk3cGi
	u2EA/iTVGR7rKu8WwGpS7NPkLSkdzr3y9egxouooUEyPwjoqGCvt7AWq9p2VH11w7qzLZhz+MXg
	dq9hc0dBVUMtXGmuCn9dwoE6Wsf9v693uyXfGg5KorBwS0EMVvJJ4UfBl8YjTo/v61kUABKsl8K
	ZWL9EAOuTieGJzoDfpULjBvxOKA==
X-Received: by 2002:a05:600c:848a:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bb887fb678mr694764765e9.4.1796141966796;
        Tue, 01 Dec 2026 08:19:26 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:26 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:55 +0000
Subject: [PATCH v2 09/10] mtd: nand: Unify list terminator for *_device_id
 lists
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-acpi-mtd-v2-9-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=3617;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=L57desKnq4SweqpLVEYKz76WqgUpkqaspEqOMVMB2qw=;
 b=V/NYWXNyWWrDM04ATJ61U/zz4SqMZwNUtsgEq7tuOYglSL1CDPrJo84kJwA0q6e/O8w11/xkq
 ySVhgPIryBaAlZj+sUKejxwAbM4XYgF/mIoA1Xd0sNzzCJyGHaaqxaw
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unify the list terminator to have a single space between the brackets and
no trailing comma. This change doesn't introduce any diffs between
pre/post to the compiled binaries of the modified drivers and just aligns
these to the common style with other *_device_id arrays.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/nand/ecc-mtk.c                 | 2 +-
 drivers/mtd/nand/ecc-mxic.c                | 2 +-
 drivers/mtd/nand/ecc-realtek.c             | 2 +-
 drivers/mtd/nand/onenand/onenand_omap2.c   | 2 +-
 drivers/mtd/nand/onenand/onenand_samsung.c | 3 ++-
 drivers/mtd/nand/spi/core.c                | 4 ++--
 6 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/nand/ecc-mtk.c b/drivers/mtd/nand/ecc-mtk.c
index a3a285170fcd..854f513c4952 100644
--- a/drivers/mtd/nand/ecc-mtk.c
+++ b/drivers/mtd/nand/ecc-mtk.c
@@ -530,7 +530,7 @@ static const struct of_device_id mtk_ecc_dt_match[] = {
 		.compatible = "mediatek,mt7986-ecc",
 		.data = &mtk_ecc_caps_mt7986,
 	},
-	{},
+	{ }
 };
 
 static int mtk_ecc_probe(struct platform_device *pdev)
diff --git a/drivers/mtd/nand/ecc-mxic.c b/drivers/mtd/nand/ecc-mxic.c
index 41ee49419798..30434ec8f6a0 100644
--- a/drivers/mtd/nand/ecc-mxic.c
+++ b/drivers/mtd/nand/ecc-mxic.c
@@ -859,7 +859,7 @@ static const struct of_device_id mxic_ecc_of_ids[] = {
 	{
 		.compatible = "mxicy,nand-ecc-engine-rev3",
 	},
-	{ /* sentinel */ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mxic_ecc_of_ids);
 
diff --git a/drivers/mtd/nand/ecc-realtek.c b/drivers/mtd/nand/ecc-realtek.c
index fb573c7f2280..a59b6ecbdd19 100644
--- a/drivers/mtd/nand/ecc-realtek.c
+++ b/drivers/mtd/nand/ecc-realtek.c
@@ -448,7 +448,7 @@ static const struct of_device_id rtl_ecc_of_ids[] = {
 	{
 		.compatible = "realtek,rtl9301-ecc",
 	},
-	{ /* sentinel */ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rtl_ecc_of_ids);
 
diff --git a/drivers/mtd/nand/onenand/onenand_omap2.c b/drivers/mtd/nand/onenand/onenand_omap2.c
index 4c1379343fbd..9efde604e0eb 100644
--- a/drivers/mtd/nand/onenand/onenand_omap2.c
+++ b/drivers/mtd/nand/onenand/onenand_omap2.c
@@ -587,7 +587,7 @@ static void omap2_onenand_remove(struct platform_device *pdev)
 
 static const struct of_device_id omap2_onenand_id_table[] = {
 	{ .compatible = "ti,omap2-onenand", },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, omap2_onenand_id_table);
 
diff --git a/drivers/mtd/nand/onenand/onenand_samsung.c b/drivers/mtd/nand/onenand/onenand_samsung.c
index 8c2d3866a6d6..bf516130130e 100644
--- a/drivers/mtd/nand/onenand/onenand_samsung.c
+++ b/drivers/mtd/nand/onenand/onenand_samsung.c
@@ -984,7 +984,8 @@ static const struct platform_device_id s3c_onenand_driver_ids[] = {
 	}, {
 		.name		= "s5pc110-onenand",
 		.driver_data	= TYPE_S5PC110,
-	}, { },
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(platform, s3c_onenand_driver_ids);
 
diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 22756832eacf..75a012770f63 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -2104,14 +2104,14 @@ static int spinand_remove(struct spi_mem *mem)
 
 static const struct spi_device_id spinand_ids[] = {
 	{ .name = "spi-nand" },
-	{ /* sentinel */ },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, spinand_ids);
 
 #ifdef CONFIG_OF
 static const struct of_device_id spinand_of_ids[] = {
 	{ .compatible = "spi-nand" },
-	{ /* sentinel */ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, spinand_of_ids);
 #endif

-- 
2.53.0


