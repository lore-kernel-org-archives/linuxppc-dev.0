Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24AE960A6F7F
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mnkU4I86
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf5gv4WvTz3dX4;
	Wed, 02 Dec 2026 03:19:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796141979;
	cv=none; b=bUpbJe0FgRmXweIFw3x7QQIH0Dz2EEsEdwGhB29vuF6aGCHDHGdKj7EWbKCoVYBaTC9DpPKYiK1KaOagc6kIRu+XQ84unFefs5WdvZQ6ZyRzX3uuQ6zVwHfP99LCZcaLto/9zKqsb5Hs6ScryOZI8F2lDB20U+ZnpuRsXe1+XBvy2qD+V5gfjNPrYPxY+K6Ei6k/b/TDgIKJeBTZIe+mohFG8QnFCMITCwXmqCjLozAwpOZbLhY64o809Jjuyh1lha6Wvt4uZV1+V7zq7ZXeJajKv9o2WTVaLlJgPeAhJvTeCvyTV8Wc8YzxMgdfAApfl0uFKTUWSwLuDB0T9vemVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796141979; c=relaxed/relaxed;
	bh=/T0MJiueAQ0UWBzkdde8JSuQhhtg04RKlcDrGqfxOrA=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=INTBVL3DpW9MVRuT1BmUgdxX4m4VuLDp4uMZee9OAdlJh5fqU5yHfR0N/N2ZaR93Rcft7b1cFvch2Bkeie1y3vTFvLxHauoYF+Ea+F8cSOlL533xqxax/QCaKyG+l+yH4A2Y6YNam5eCE8hVeQgR7eUIizAiBCpguP0UmqdW7HM9k99j/M/BXP7kRwf1b2hNol0tR8/T4HHVsTD/uhU30NyCA/NFkjtixRNT//lCEWT589nMhgAlj7IR/f7mU7PFhta7i/wAWtlooBMvaR9BJq8f19AhUrDeVMykcLOblRwfSCnznPD9SDrOCqMKqfbUnALVOd8AFm3jS7p9m7Ya8g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk; dkim=pass (2048-bit key; unprotected) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mnkU4I86; dkim-atps=neutral; spf=pass (client-ip=209.85.128.48; helo=mail-wm1-f48.google.com; envelope-from=pzalewski@thegoodpenguin.co.uk; receiver=lists.ozlabs.org) smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mnkU4I86;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=thegoodpenguin.co.uk (client-ip=209.85.128.48; helo=mail-wm1-f48.google.com; envelope-from=pzalewski@thegoodpenguin.co.uk; receiver=lists.ozlabs.org)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf5gt56wnz3f1x
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:19:38 +1100 (AEDT)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so107986645e9.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141970; x=1796746770; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/T0MJiueAQ0UWBzkdde8JSuQhhtg04RKlcDrGqfxOrA=;
        b=mnkU4I86w0CR/nRpk4sXfK6jyuUt+jPPCaDFcsNybB352ad+k3ouyFRMry4hgcTJTx
         gOFPEm+wsnAzuOntNwFU1elz+p7BuBXp+2KREJWh/V2nDiWtfGdB4VOTcBxt2w0G7VqL
         wwzXo/yHqDCWSJi+0nLovFSsQPZxXLfyG+idZQb218PEXhRV/GPjcj48OnK3F/wLqw1F
         VulgSn9is8nCAjuAeGMYhB/pmLDsL0+WLW0j6DZZemljL5n9LWSjZDs0u094KCDHcWgJ
         X4KA44EietkpwaurjByplH30blfd1dLONTzn8DFBp2GfDynut7JiaZRu1EgaPxlmGqgn
         6oqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141970; x=1796746770;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/T0MJiueAQ0UWBzkdde8JSuQhhtg04RKlcDrGqfxOrA=;
        b=MZshbk880GtAwPKfH7wj/NroAOhwMfUHgAipdiEFz2V1PdvKyRGNj9EdnUeegfMaMk
         CceHjQnY/O47WIIrdh7TgYsi1BEQEBqTUB+ZlVe3VbkQb+rekNBrc0T7wW/1cIwtOlpg
         YB6ddW0HtzkmD5SvDLKq9XpjZenjKEJyPkoi/jfai7o2CbIQ0fyf51eEnbsxocPJ459R
         VMWu1dJmTDN4TF7nUzcMudtY9G3xiAzs5IR3Az0hScqYMjSufmi3AcCSoH/5geNJpxh7
         SKVlExygrUsDXx4hw06oNt63G3ibr5M3Xw/ZZfyRR2KYDEMqZd1jBdTSSI5esuV7UsWm
         aJgg==
X-Forwarded-Encrypted: i=1; AL+hErGmEWuz6gpZWpbOFCE3XHpRjdyeRUYL+KjLDvCih0PuLgWTwuId4mwjyxpr63FD0+g7pfGR+HVjo4v3XxI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8d88QEGg/zAnbNffCHQjeBgRzs29aq22ZCfUfAvaExELiPNy+W
	/1uiZbli+V2jE6AMAnJf/oeEwIVbd4jsfnvlr04hOuJh4Drr3Yu5SfWYiGb6dLsOTgg=
X-Gm-Gg: AZFdTZca9K2u5phOhh/Rac2+VjL9gax+Lk7u7od3sdS9k5TGKQjnqCkAYtjAZjXRgau
	kDXRj8BM6lb01azFIeB+KT7Osk+9WxQLXLSJymWI/1VK0yobiJeoBsDo0I1rb/Ta06ULW0zW9pw
	Di96qQsLBq0S8eTHzghqmvj0I6nX1JeGN82fPHfA69NE2PiiS7ZeIXWIY09x9LKJrbXhQLcWT7W
	mcOkPtlY4lz7sWRcxS5SId3YeZJovorWPO21/cfrOI3UY05BbhuF+O2hVpRpLltZF0Bopdy8OEj
	IpgZTKrDgxkoy8iad41wjjHcaUBNP2aGNXeMMHKaAxUUzRj+JvJ6ZJk2yeaNTHm+Bx7xiT3GA0g
	ItugMzGF//cEiCr8vY61NcK9+JyJBL9+SZ/l1ivbVVcgf7wEhmqEtkO3/0gtjiBdePb8s+bavVh
	ivTjj/GM2ELq46QXjIFZYjQ5PxjS4dCRLXGaTqonaLtYMd8M2cw433r/PUJ5RONXWTfUvV3lIj8
	xdkowh8Ck8szs4iflyha8nd51oHPT+ATHL00FBS3ryI/JQQLIT634PuL4EsVS8ETjmepecz+44c
	aaCkZvxbDi9cMI+I0rANHyTJOl1E94frz8ZMQy4TAx/BqWaa+kShraSatszXOESx/T7bTsAyjjO
	hSv2r
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr823239685e9.18.1796141969663;
        Tue, 01 Dec 2026 08:19:29 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:29 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:56 +0000
Subject: [PATCH v2 10/10] mtd: parsers: Unify list terminator for
 of_device_id lists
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
Message-Id: <20261201-acpi-mtd-v2-10-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=5834;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=n0V8FBFYc5sKRbF0OnKETX2XFrkFf+3q2kgMi+Qkznc=;
 b=gjf9m1s/t12cxail5VKgTOQpjQU+KocyWkLijXhvvfEEtmhwsnfIt1365r/+k1mevzG66zsAD
 YtR8KMmc2PoCDw300m+f033Riy+eKndWD3L3K4guvflvImOqwj3Ys6f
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
 drivers/mtd/parsers/afs.c               | 2 +-
 drivers/mtd/parsers/bcm47xxpart.c       | 2 +-
 drivers/mtd/parsers/bcm63xxpart.c       | 2 +-
 drivers/mtd/parsers/brcm_u-boot.c       | 2 +-
 drivers/mtd/parsers/parser_imagetag.c   | 2 +-
 drivers/mtd/parsers/parser_trx.c        | 2 +-
 drivers/mtd/parsers/qcomsmempart.c      | 2 +-
 drivers/mtd/parsers/redboot.c           | 2 +-
 drivers/mtd/parsers/scpart.c            | 2 +-
 drivers/mtd/parsers/tplink_safeloader.c | 2 +-
 10 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/mtd/parsers/afs.c b/drivers/mtd/parsers/afs.c
index 7ab3d50f565e..eb6abf5330ca 100644
--- a/drivers/mtd/parsers/afs.c
+++ b/drivers/mtd/parsers/afs.c
@@ -386,7 +386,7 @@ static int parse_afs_partitions(struct mtd_info *mtd,
 
 static const struct of_device_id mtd_parser_afs_of_match_table[] = {
 	{ .compatible = "arm,arm-firmware-suite" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mtd_parser_afs_of_match_table);
 
diff --git a/drivers/mtd/parsers/bcm47xxpart.c b/drivers/mtd/parsers/bcm47xxpart.c
index a412c0e7bd4e..ee7c81894b9c 100644
--- a/drivers/mtd/parsers/bcm47xxpart.c
+++ b/drivers/mtd/parsers/bcm47xxpart.c
@@ -301,7 +301,7 @@ static int bcm47xxpart_parse(struct mtd_info *master,
 
 static const struct of_device_id bcm47xxpart_of_match_table[] = {
 	{ .compatible = "brcm,bcm947xx-cfe-partitions" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, bcm47xxpart_of_match_table);
 
diff --git a/drivers/mtd/parsers/bcm63xxpart.c b/drivers/mtd/parsers/bcm63xxpart.c
index 6e7b1ae8f58f..78fbe8a681cb 100644
--- a/drivers/mtd/parsers/bcm63xxpart.c
+++ b/drivers/mtd/parsers/bcm63xxpart.c
@@ -153,7 +153,7 @@ static int bcm63xx_parse_cfe_partitions(struct mtd_info *master,
 
 static const struct of_device_id parse_bcm63xx_cfe_match_table[] = {
 	{ .compatible = "brcm,bcm963xx-cfe-nor-partitions" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, parse_bcm63xx_cfe_match_table);
 
diff --git a/drivers/mtd/parsers/brcm_u-boot.c b/drivers/mtd/parsers/brcm_u-boot.c
index cd78e432f1de..d48d8ed73ca0 100644
--- a/drivers/mtd/parsers/brcm_u-boot.c
+++ b/drivers/mtd/parsers/brcm_u-boot.c
@@ -70,7 +70,7 @@ static int brcm_u_boot_parse(struct mtd_info *mtd,
 
 static const struct of_device_id brcm_u_boot_of_match_table[] = {
 	{ .compatible = "brcm,u-boot" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, brcm_u_boot_of_match_table);
 
diff --git a/drivers/mtd/parsers/parser_imagetag.c b/drivers/mtd/parsers/parser_imagetag.c
index fab0949aabba..686ef88e3099 100644
--- a/drivers/mtd/parsers/parser_imagetag.c
+++ b/drivers/mtd/parsers/parser_imagetag.c
@@ -202,7 +202,7 @@ static int bcm963xx_parse_imagetag_partitions(struct mtd_info *master,
 
 static const struct of_device_id parse_bcm963xx_imagetag_match_table[] = {
 	{ .compatible = "brcm,bcm963xx-imagetag" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, parse_bcm963xx_imagetag_match_table);
 
diff --git a/drivers/mtd/parsers/parser_trx.c b/drivers/mtd/parsers/parser_trx.c
index cf3bc9735238..db1129919084 100644
--- a/drivers/mtd/parsers/parser_trx.c
+++ b/drivers/mtd/parsers/parser_trx.c
@@ -120,7 +120,7 @@ static int parser_trx_parse(struct mtd_info *mtd,
 
 static const struct of_device_id mtd_parser_trx_of_match_table[] = {
 	{ .compatible = "brcm,trx" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mtd_parser_trx_of_match_table);
 
diff --git a/drivers/mtd/parsers/qcomsmempart.c b/drivers/mtd/parsers/qcomsmempart.c
index 1591aea48b28..d46555138978 100644
--- a/drivers/mtd/parsers/qcomsmempart.c
+++ b/drivers/mtd/parsers/qcomsmempart.c
@@ -180,7 +180,7 @@ static void parse_qcomsmem_cleanup(const struct mtd_partition *pparts,
 
 static const struct of_device_id qcomsmem_of_match_table[] = {
 	{ .compatible = "qcom,smem-part" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, qcomsmem_of_match_table);
 
diff --git a/drivers/mtd/parsers/redboot.c b/drivers/mtd/parsers/redboot.c
index 120b2eab21fc..f8d421a88748 100644
--- a/drivers/mtd/parsers/redboot.c
+++ b/drivers/mtd/parsers/redboot.c
@@ -312,7 +312,7 @@ static int parse_redboot_partitions(struct mtd_info *master,
 
 static const struct of_device_id mtd_parser_redboot_of_match_table[] = {
 	{ .compatible = "redboot-fis" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mtd_parser_redboot_of_match_table);
 
diff --git a/drivers/mtd/parsers/scpart.c b/drivers/mtd/parsers/scpart.c
index ad6e9d5c3daa..e0bed5ef04d8 100644
--- a/drivers/mtd/parsers/scpart.c
+++ b/drivers/mtd/parsers/scpart.c
@@ -229,7 +229,7 @@ static int scpart_parse(struct mtd_info *master,
 
 static const struct of_device_id scpart_parser_of_match_table[] = {
 	{ .compatible = "sercomm,sc-partitions" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, scpart_parser_of_match_table);
 
diff --git a/drivers/mtd/parsers/tplink_safeloader.c b/drivers/mtd/parsers/tplink_safeloader.c
index b770f41ef874..e9b25e236eb9 100644
--- a/drivers/mtd/parsers/tplink_safeloader.c
+++ b/drivers/mtd/parsers/tplink_safeloader.c
@@ -138,7 +138,7 @@ static void mtd_parser_tplink_safeloader_cleanup(const struct mtd_partition *ppa
 
 static const struct of_device_id mtd_parser_tplink_safeloader_of_match_table[] = {
 	{ .compatible = "tplink,safeloader-partitions" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mtd_parser_tplink_safeloader_of_match_table);
 

-- 
2.53.0


