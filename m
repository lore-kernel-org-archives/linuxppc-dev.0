Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE6D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiL7quh+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhsv2PQdz3c0n;
	Sat, 12 Dec 2026 21:06:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::7"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069971;
	cv=none; b=X8tQZHKw4xUeKx2pRXgYs+Eb9aL1jCHB41qmXjgd9rU7wkULhHYe51hLGntRGmV1sezaUWVedGJN3Jfl27tS/tRzQ/2BlUqQ1RtqniH4jIDaOlzZN5kdPhIR7kuZ2B/QMYIupv1akIYjxPau77xayoX+J7bupDeauvUXbPf+wjDqRig3IUoC96Zi75WbBJzEwBmeB6vYhgepE9bwOPzeKgdt4Nyykz5MZAuA6a1vhRhp2u4CiSRqTOAe+mk2LiK4R5sTIcrulGmr8qSDvaIAIU6hoZekbwUMxsspUp+E24Z59mspJEOiNykSlRJqOaDpvDbj8UhRFqVmCyUj0uXC/g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069971; c=relaxed/relaxed;
	bh=0Q1Qbse84knp1i4nOxmvuJU3vaYePugO9ZKK/OSaZcU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Nhdwe/WJ9wtUggqQLYRB2luI2Q049UXRK7YgCyZ8ClVOkIHYaw/PWwhjkM0e+DEOTEAQk9wi08gphqvt7UGJ8GPjpdu4Q7Kg2Ll6I5TtTvCmi+Hv0jzufzFyH0+UDkI8NW9SDUYbQfdJ4j7bHWxnt/J3g+yz6YEiISMMXRBcxA6WDtRi2zOFfoXIEjOw1M7wIrtvPx11MxDNLM6ItjCyJq5z5r3epgtb/CQwdawlAGUpzFo0Jt5PPZndoyVaHpyQMoF9FdVEX5R64+kQ54wRqQLdkHMX6tAzqXkgz3BLzLXkR/i/kduy0X6UmP9XRGpTT2yHcKCk74RMJGFgRSD7cg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiL7quh+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::7; helo=mail-dy2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiL7quh+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::7; helo=mail-dy2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x07.google.com (mail-dy2-x07.google.com [IPv6:2607:f8b0:4864:36::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhst3Sw5z3c6q
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:06:10 +1100 (AEDT)
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-36a6ce64b95so526091eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069969; x=1797674769; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Q1Qbse84knp1i4nOxmvuJU3vaYePugO9ZKK/OSaZcU=;
        b=FiL7quh+fg+0baFTNUHcAUApWlWtferi24vZRRGkN2bVlsmSltCZyEWHLbIbe73LP+
         QSZfZHzQ14/+dBXbTWwRp58ptI8mj85qPYZbWM5JQZDrDtZ295sR7gs5d59tvUBF6Uf9
         a7IRF8u7snIwobUjLlrjJOmB8X7qWjt/w5NcGQNe1LfZxkCMDhac0ghpsfEtgK1zlNF3
         cnXfLeMm9mWRSLCzTc0c7LbWKtCr5sWnmzIdNEpN16CraQNkM63f1gDVsKcrbKwP9dzw
         CTDUGyPUwlAR9LKCKaUkGWnJwlGWnNfjvzHSNGMv+k35vJYrAi/imTn+TBj0M9WZaOcK
         uCFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069969; x=1797674769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Q1Qbse84knp1i4nOxmvuJU3vaYePugO9ZKK/OSaZcU=;
        b=A8n/8FvX2ZoM/sLBEY6WkCVDGyQ9/WAer2ZoE3L4gxkIAfOyk5wOSZ6GKf7wsDa9vu
         MzfFQGW5EvHp85WArdWb3wVJzBgsrb/c99F218Ir8+Noap7l4LSJ6LOlUiKkqrzgl7fI
         WguwT4zxQUzBk+ZTvLN8RcRP11KDQrAVLQHRnfIhiAwCTB06UqMAeJzeNmaEEkjLRoUz
         RpujzSio7qonZEscRzxjL8bZ28Q5Gz/0/BKHOCg5E6i1QIcwZ9UaS2SlIy8W2bn2gU6f
         qr9QIZs6c/ZTj2aRyGf8v4rDlS94D/eDfILFjCk/Xiv4BRjxhE8JQqHRdsfkqbvrFEX3
         AcrA==
X-Forwarded-Encrypted: i=1; AL+hErHeoKr4Ain183kUjZAL9O5xL6W/k8k9EhE4FT85xmJF7/XVExf8U7uZJbKlhG+wabLWc+FCp2XC2Z93TtI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8/Ff1ZMEZ2ukUYdHQq+M8ygYkF28ugqo8zeKbdlbdNZskvanS7
	Vob2N9Y84oUy4OUuuAFmcPhb+Woeu8hP6IGpOmUN50NDP47yatVebw7i
X-Gm-Gg: AZFdTZeMORjlVPRRFGXreQ3r21GTA5z4tHkHc4TrOz+6x2IZVKRVjwMHf9wrwkAzeFo
	jHHj/O6mfm1udHHbGdfXTU+7jsv6XHX+PL6DBpGzQZNSFuleANp0r2FPJxw0PIMUh3TKD7y934g
	clJVjX+1Jj+Nh05EPHkpgg5MKsRVIseRKV4IzMr53DxQeIv9wCu6uOoq50ftL4BjkSIY0FeJybQ
	tCf6TqKixdjHkxHCiqVqy+2wD2FDrp3lNcs0d0LfMpka7/EDnwQOnqr36S1YM8xp9NTmMT7rBU7
	J112QN7Jm/F2FbX3Qef8L0ujNFg9aNO5hoCN+o3n6iXhk3d2yAIA+zr4at+7iVVHJaXkUTgNYQY
	2wc5JcTNwPatzFtRZ8R9GkuZsFYDpGjvjBbIsx1bMarmH0y46vH+p9EzHt5GaqbjZKlZGMqk3Od
	PgJX5nIgb5mmKI4QNxLWe4cBszYb6RT5NYnzRI4A8nA8p0a84nBdB3sJ61ZH/XRiqWkfuWhGGlS
	2pCc6qNoAGU7AwMtlw1+KEcp3uRhe7EpqHx0pTbMhqRKOP06Rw9gI6bj2sxmQnZBVbpsuTALXJn
	aX0w7ZFv1hOfd4LHXeMCqOwRuZ9V5b2/zS1yrTa4dcP/htJC3VjywT4usaeZEPrTFtceQLgwlrQ
	3qxTWA+Pn7nQlgsTR4h+f4kgEwivgQe6qrqCm5KKLedS3yyZgobnR0CGetcky1wYP4aWS65vYFV
	gZ3ix2u0Qr6lSsB0b3RgA=
X-Received: by 2002:a05:7301:6787:b0:386:b823:d6c0 with SMTP id 5a478bee46e88-389fc806b71mr473867eec.4.1797069968640;
        Sat, 12 Dec 2026 02:06:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:08 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr,
	linux-parisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 20/30] ALSA: riptide: remove gameport support
Date: Sat, 12 Dec 2026 02:02:25 -0800
Message-ID: <20261212100235.42454-21-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

As part of removing gameport support entirely from the kernel, remove
it from the riptide sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   2 -
 sound/pci/riptide/riptide.c                | 136 +--------------------
 2 files changed, 2 insertions(+), 136 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 44f98d1abd72..9290b8c451fc 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1874,8 +1874,6 @@ Module snd-riptide
 
 Module for Conexant Riptide chip
 
-joystick_port
-    Joystick port # (default: 0x200)
 mpu_port
     MPU401 port # (default: 0x330)
 opl3_port
diff --git a/sound/pci/riptide/riptide.c b/sound/pci/riptide/riptide.c
index 0d9110558ce4..eaebb7e52ea7 100644
--- a/sound/pci/riptide/riptide.c
+++ b/sound/pci/riptide/riptide.c
@@ -81,7 +81,6 @@
 #include <linux/pci.h>
 #include <linux/slab.h>
 #include <linux/wait.h>
-#include <linux/gameport.h>
 #include <linux/device.h>
 #include <linux/firmware.h>
 #include <linux/kernel.h>
@@ -97,10 +96,6 @@
 #include <sound/opl3.h>
 #include <sound/initval.h>
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 MODULE_AUTHOR("Peter Gruber <nokos@gmx.net>");
 MODULE_DESCRIPTION("riptide");
 MODULE_LICENSE("GPL");
@@ -110,9 +105,6 @@ static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE;
 
-#ifdef SUPPORT_JOYSTICK
-static int joystick_port[SNDRV_CARDS] = { [0 ... (SNDRV_CARDS - 1)] = 0x200 };
-#endif
 static int mpu_port[SNDRV_CARDS] = { [0 ... (SNDRV_CARDS - 1)] = 0x330 };
 static int opl3_port[SNDRV_CARDS] = { [0 ... (SNDRV_CARDS - 1)] = 0x388 };
 
@@ -122,10 +114,6 @@ module_param_array(id, charp, NULL, 0444);
 MODULE_PARM_DESC(id, "ID string for Riptide soundcard.");
 module_param_array(enable, bool, NULL, 0444);
 MODULE_PARM_DESC(enable, "Enable Riptide soundcard.");
-#ifdef SUPPORT_JOYSTICK
-module_param_hw_array(joystick_port, int, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port # for Riptide soundcard.");
-#endif
 module_param_hw_array(mpu_port, int, ioport, NULL, 0444);
 MODULE_PARM_DESC(mpu_port, "MPU401 port # for Riptide driver.");
 module_param_hw_array(opl3_port, int, ioport, NULL, 0444);
@@ -436,9 +424,6 @@ struct snd_riptide {
 	unsigned long port;
 	unsigned short mpuaddr;
 	unsigned short opladdr;
-#ifdef SUPPORT_JOYSTICK
-	unsigned short gameaddr;
-#endif
 	struct resource *res_port;
 
 	unsigned short device_id;
@@ -500,16 +485,6 @@ static const struct pci_device_id snd_riptide_ids[] = {
 	{0,},
 };
 
-#ifdef SUPPORT_JOYSTICK
-static const struct pci_device_id snd_riptide_joystick_ids[] = {
-	{ PCI_DEVICE(0x127a, 0x4312) },
-	{ PCI_DEVICE(0x127a, 0x4322) },
-	{ PCI_DEVICE(0x127a, 0x4332) },
-	{ PCI_DEVICE(0x127a, 0x4342) },
-	{0,},
-};
-#endif
-
 MODULE_DEVICE_TABLE(pci, snd_riptide_ids);
 
 /*
@@ -1963,62 +1938,6 @@ static int snd_riptide_mixer(struct snd_riptide *chip)
 	return err;
 }
 
-#ifdef SUPPORT_JOYSTICK
-
-static int
-snd_riptide_joystick_probe(struct pci_dev *pci, const struct pci_device_id *id)
-{
-	static int dev;
-	struct gameport *gameport;
-	int ret;
-
-	if (dev >= SNDRV_CARDS)
-		return -ENODEV;
-
-	if (!enable[dev]) {
-		ret = -ENOENT;
-		goto inc_dev;
-	}
-
-	if (!joystick_port[dev]) {
-		ret = 0;
-		goto inc_dev;
-	}
-
-	gameport = gameport_allocate_port();
-	if (!gameport) {
-		ret = -ENOMEM;
-		goto inc_dev;
-	}
-	if (!request_region(joystick_port[dev], 8, "Riptide gameport")) {
-		dev_err(&pci->dev,
-			"Riptide: cannot grab gameport 0x%x\n",
-			joystick_port[dev]);
-		gameport_free_port(gameport);
-		ret = -EBUSY;
-		goto inc_dev;
-	}
-
-	gameport->io = joystick_port[dev];
-	gameport_register_port(gameport);
-	pci_set_drvdata(pci, gameport);
-
-	ret = 0;
-inc_dev:
-	dev++;
-	return ret;
-}
-
-static void snd_riptide_joystick_remove(struct pci_dev *pci)
-{
-	struct gameport *gameport = pci_get_drvdata(pci);
-	if (gameport) {
-		release_region(gameport->io, 8);
-		gameport_unregister_port(gameport);
-	}
-}
-#endif
-
 static int
 snd_card_riptide_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 {
@@ -2053,10 +1972,6 @@ snd_card_riptide_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 	val = LEGACY_ENABLE_ALL;
 	if (opl3_port[dev])
 		val |= LEGACY_ENABLE_FM;
-#ifdef SUPPORT_JOYSTICK
-	if (joystick_port[dev])
-		val |= LEGACY_ENABLE_GAMEPORT;
-#endif
 	if (mpu_port[dev])
 		val |= LEGACY_ENABLE_MPU_INT | LEGACY_ENABLE_MPU;
 	val |= (chip->irq << 4) & 0xf0;
@@ -2091,27 +2006,13 @@ snd_card_riptide_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 					 "Riptide: Can't Allocate OPL3-HWDEP\n");
 		}
 	}
-#ifdef SUPPORT_JOYSTICK
-	if (joystick_port[dev]) {
-		val = joystick_port[dev];
-		pci_write_config_word(chip->pci, PCI_EXT_Game_Base, val);
-		chip->gameaddr = val;
-	}
-#endif
 
 	strscpy(card->driver, "RIPTIDE");
 	strscpy(card->shortname, "Riptide");
-#ifdef SUPPORT_JOYSTICK
-	scnprintf(card->longname, sizeof(card->longname),
-		  "%s at 0x%lx, irq %i mpu 0x%x opl3 0x%x gameport 0x%x",
-		  card->shortname, chip->port, chip->irq, chip->mpuaddr,
-		  chip->opladdr, chip->gameaddr);
-#else
 	scnprintf(card->longname, sizeof(card->longname),
 		  "%s at 0x%lx, irq %i mpu 0x%x opl3 0x%x",
 		  card->shortname, chip->port, chip->irq, chip->mpuaddr,
 		  chip->opladdr);
-#endif
 	snd_riptide_proc_init(chip);
 	err = snd_card_register(card);
 	if (err < 0)
@@ -2122,7 +2023,7 @@ snd_card_riptide_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 	return 0;
 }
 
-static struct pci_driver driver = {
+static struct pci_driver riptide_driver = {
 	.name = KBUILD_MODNAME,
 	.id_table = snd_riptide_ids,
 	.probe = snd_card_riptide_probe,
@@ -2131,37 +2032,4 @@ static struct pci_driver driver = {
 	},
 };
 
-#ifdef SUPPORT_JOYSTICK
-static struct pci_driver joystick_driver = {
-	.name = KBUILD_MODNAME "-joystick",
-	.id_table = snd_riptide_joystick_ids,
-	.probe = snd_riptide_joystick_probe,
-	.remove = snd_riptide_joystick_remove,
-};
-#endif
-
-static int __init alsa_card_riptide_init(void)
-{
-	int err;
-	err = pci_register_driver(&driver);
-	if (err < 0)
-		return err;
-#if defined(SUPPORT_JOYSTICK)
-	err = pci_register_driver(&joystick_driver);
-	/* On failure unregister formerly registered audio driver */
-	if (err < 0)
-		pci_unregister_driver(&driver);
-#endif
-	return err;
-}
-
-static void __exit alsa_card_riptide_exit(void)
-{
-	pci_unregister_driver(&driver);
-#if defined(SUPPORT_JOYSTICK)
-	pci_unregister_driver(&joystick_driver);
-#endif
-}
-
-module_init(alsa_card_riptide_init);
-module_exit(alsa_card_riptide_exit);
+module_pci_driver(riptide_driver);
-- 
2.43.0


