Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8650F606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NcpzwSN0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhtr1qmJz3c89;
	Sat, 12 Dec 2026 21:07:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::9"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797070020;
	cv=none; b=U3Aqf3cG7Hk8/yH5AT5ZRF/RdKYTgWEAm1TeiogX/HZlk3c5bTYvG9WthQwcaY3NsrQ/jNsiMGJzXOksHnRDVQv7nuA4BdSJ8uOCZxWvGVamTegsCupto81AwOCCPiX5/h2sakP8xfLFobWZPEQDen3Md6pcWmdgJ34e7YAtNDhZkmr5uQywwbuMlcDQ8HPj2zx0L829FzXb/TIp0h9hh9YOZLV9cTiQNIfnwNN7CLUdiGZUwp3lm7RG73WS25kK+fPDZ+qiEeVDE4gjAWXzX/lP9+60UfJaMyvZ8k70zPau8s/3ejfeEegyMpC4GVUAW4h6/egf+BiA+0frbvcfQA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797070020; c=relaxed/relaxed;
	bh=V1lWEeGPqWg4YZ261v4waCjwgIPaVnlw53/uxnldCTo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=R3JWOYBWrW68iXVxfwq6Sk1hVh6p5OBrLhBVtiobg7ti5uQbLs59N0QhJI1dSgsQs1+bq/5u3p9S8u0H+ixXjvZjha6VQxPYrwEo+4XIdmLKodv0HwefcS1kx25lXehlmxaF26sWlNSAcFF4xJjsW24sCQaNw+x+ytC6I2ObKNnxxJCFfooQHG75WbiyoMTYTv36mdTuQ65s+yAf23RfrumyS0TDw0NHJV9ABr81mS98HsWvLdnGOa/HAsld+CALYLDFgz2vTxBm6brJ6G9R6NXYDIHlDWS0fSBm+UVqq3wVDWCsc1i59L3p1anIcBAF3X9B6KdIjtcXGvRotUcWVg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NcpzwSN0; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::9; helo=mail-dy2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NcpzwSN0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::9; helo=mail-dy2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x09.google.com (mail-dy2-x09.google.com [IPv6:2607:f8b0:4864:36::9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhtq3mf9z3c88
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:06:59 +1100 (AEDT)
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-35adc681e1aso2124690eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070018; x=1797674818; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1lWEeGPqWg4YZ261v4waCjwgIPaVnlw53/uxnldCTo=;
        b=NcpzwSN05HALGFTSf+QWZksGV31zbc5/280Sm4HId/D5OPJQeo7jVc35/AproPFrIU
         zaKsCaGu2+8p1rR/ai9IhFJ4LhU7n/cU6dNd0tVBGhM5p+mw7UeysG3fvucS4KAyveXk
         oMVC+p2+wbNgSBDIuoNBNYnJMWTpu/a7RdFlfDKmKZfHPU4vKiUsFjXHZ5fZYu+1KuCD
         p8w+53m+vhIkuGJbfdgdPemOMVrjUOWiz2FBvNrXOV7tJLNKYtzDwDcSEipfsC2p34XR
         GdF4hZHf46ztcPAA+EmAOP2QYb+QvOVtG5eMUQrWDmXb1pmstwz0TBno5/W397vhnkPT
         ey0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070018; x=1797674818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1lWEeGPqWg4YZ261v4waCjwgIPaVnlw53/uxnldCTo=;
        b=yk+vFlFPclsCF4jXKMC2z61jMemiHFgXVbgv5SqRsxl/0hCEH6wLi+J8vZ7kUdzyQY
         /LBTpyNUviifJaVBLA+9zZTFyTFlmqoUxt8YjtnuIzIXcdzwlAluQlG/n4NxVBMEgCUW
         oWgKx+9W0+DO5VDJSM9001GZq0CJR+kDKaRe2TJqpLOGx9JeeuwasRVfHM72MU8REfn3
         SM7yXlX6FU6C54+aJYokXxVD3lDFSesLrSagEbk1AtWHb7L6k4vUhfDqTT4b4BjEzPps
         xetTSPajHbKPt4KcfSTU5HFyNV1tSauhG2DLlAyUL085O0dJzF+kcqUiTg2Blo2zeZgn
         kqVg==
X-Forwarded-Encrypted: i=1; AL+hErEuBAfp/B53SfTjC+6f4Osp77gNBrwnZmSTcD95xXeJv7f9DvtXtFGLuKQh6DK1Nik4jK0afIQhELLZgwM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9k3+A/tz5ikCzOkQ0gldJeIVcpSQqLokVblwwABqxe8Z2VCD2T
	5KSBW7bGLp1rGShzoskkzSfpOw+uDlQABUr6HEqErlY7Mj1dWET/MCNK
X-Gm-Gg: AZFdTZcWSd8pay0XI9GHA+4k0omB+1MDNILj6jYAvNs1i6jGw5XPXVYS2czELtACcR3
	f3VtQE+R8P4xWKvHnhK5/4cDaFVSlNseVrZYxILZKBIcDN9jHuSMIuhsWx45DNCg0kvx8L6UAhZ
	NZ9t9jbkdgrM33Ez1/ZbAiG+RqBEAd1I5pWwttv8sBr+5R8BJcUedCVsiEE+ZyVpnnyD5P/8oUc
	WW+Oja3N4mdGAQ5jk2//jvHsVis2xgCwJbvTvw7HOxfxIb6+K8YwxIdY+1JglQJsCuQ1UHyOaNx
	OlRpWRroAeQaViWiHpJ0XgYPkgSunvzjvKsyjxpZ9b3e8TYkq87gwnKbLSsoBAUhofbTb/fVGPn
	lo1FfRQaXMGnuqHNYcylvujG3Cg3skV86quGZ15zPL8T82PTMZXYLSmc5lahXmV6JoKX2wc9zT0
	AbvkbCuFpxx4eZ9i02BGeMysU/KOp77LnU2Ou0QNq96wOSg2MSDSAecIqBqy5q8gd/fKQpuZpS+
	pyaIOL5NrSeS6R3IBln1g5rGfJgZ4ur8sY8/yMITo03NqptvMaaG1D0as8n2yCyoPXkMxwJAMpX
	HiV8biR/PzaLQwIKTHZH7M765nUdAwx9ffwKmFHFAa+WDqomG0Bbwl2ro7wQJaHnhC2gJRuQG8n
	dFy5AaqF/MQxdt/ZhZJNrcOe8oU9GrIad0QSk2OnN8iq8pnnnxpm8M5OeI1EseMUbtBx5ujxy7I
	WgJ9C/4nR1Nd5l3x7ypjg=
X-Received: by 2002:a05:7023:e51:20b0:193:9aa3:474c with SMTP id a92af1059eb24-1b62530fad2mr301756c88.21.1797070017668;
        Sat, 12 Dec 2026 02:06:57 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:56 -0800 (PST)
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
Subject: [PATCH 25/30] ALSA: via82xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:30 -0800
Message-ID: <20261212100235.42454-26-enelsonmoore@gmail.com>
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
it from the via82xx sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 -
 sound/pci/via82xx.c                        | 76 ----------------------
 2 files changed, 78 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 920443d1cf2b..7ed1611b531d 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2424,8 +2424,6 @@ Module for AC'97 motherboards based on VIA 82C686A/686B, 8233, 8233A,
 mpu_port
     0x300,0x310,0x320,0x330, otherwise obtain BIOS setup
     [VIA686A/686B only]
-joystick
-    Enable joystick (default off) [VIA686A/686B only]
 ac97_clock
     AC'97 codec clock base (default 48000Hz)
 dxs_support
diff --git a/sound/pci/via82xx.c b/sound/pci/via82xx.c
index 1d711b059924..08a3d8aa23d9 100644
--- a/sound/pci/via82xx.c
+++ b/sound/pci/via82xx.c
@@ -38,7 +38,6 @@
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <sound/core.h>
 #include <sound/pcm.h>
@@ -57,16 +56,9 @@ MODULE_AUTHOR("Jaroslav Kysela <perex@perex.cz>");
 MODULE_DESCRIPTION("VIA VT82xx audio");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index = SNDRV_DEFAULT_IDX1;	/* Index 0-MAX */
 static char *id = SNDRV_DEFAULT_STR1;	/* ID for this card */
 static long mpu_port;
-#ifdef SUPPORT_JOYSTICK
-static bool joystick;
-#endif
 static int ac97_clock = 48000;
 static char *ac97_quirk;
 static int dxs_support;
@@ -79,10 +71,6 @@ module_param(id, charp, 0444);
 MODULE_PARM_DESC(id, "ID string for VIA 82xx bridge.");
 module_param_hw(mpu_port, long, ioport, 0444);
 MODULE_PARM_DESC(mpu_port, "MPU-401 port. (VT82C686x only)");
-#ifdef SUPPORT_JOYSTICK
-module_param(joystick, bool, 0444);
-MODULE_PARM_DESC(joystick, "Enable joystick. (VT82C686x only)");
-#endif
 module_param(ac97_clock, int, 0444);
 MODULE_PARM_DESC(ac97_clock, "AC'97 codec clock (default 48000Hz).");
 module_param(ac97_quirk, charp, 0444);
@@ -376,10 +364,6 @@ struct via82xx {
 
 	spinlock_t reg_lock;
 	struct snd_info_entry *proc_entry;
-
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static const struct pci_device_id snd_via82xx_ids[] = {
@@ -1884,63 +1868,6 @@ static int snd_via82xx_mixer_new(struct via82xx *chip, const char *quirk_overrid
 	return 0;
 }
 
-#ifdef SUPPORT_JOYSTICK
-#define JOYSTICK_ADDR	0x200
-static int snd_via686_create_gameport(struct via82xx *chip, unsigned char *legacy)
-{
-	struct gameport *gp;
-
-	if (!joystick)
-		return -ENODEV;
-
-	if (!devm_request_region(chip->card->dev, JOYSTICK_ADDR, 8,
-				 "VIA686 gameport")) {
-		dev_warn(chip->card->dev, "cannot reserve joystick port %#x\n",
-		       JOYSTICK_ADDR);
-		return -EBUSY;
-	}
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "VIA686 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = JOYSTICK_ADDR;
-
-	/* Enable legacy joystick port */
-	*legacy |= VIA_FUNC_ENABLE_GAME;
-	pci_write_config_byte(chip->pci, VIA_FUNC_ENABLE, *legacy);
-
-	gameport_register_port(chip->gameport);
-
-	return 0;
-}
-
-static void snd_via686_free_gameport(struct via82xx *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_via686_create_gameport(struct via82xx *chip, unsigned char *legacy)
-{
-	return -ENOSYS;
-}
-static inline void snd_via686_free_gameport(struct via82xx *chip) { }
-#endif
-
-
-/*
- *
- */
-
 static int snd_via8233_init_misc(struct via82xx *chip)
 {
 	int i, err, caps;
@@ -2059,8 +1986,6 @@ static int snd_via686_init_misc(struct via82xx *chip)
 		pci_write_config_byte(chip->pci, VIA_FUNC_ENABLE, legacy);
 	}
 
-	snd_via686_create_gameport(chip, &legacy);
-
 	chip->legacy_saved = legacy;
 	chip->legacy_cfg_saved = legacy_cfg;
 
@@ -2272,7 +2197,6 @@ static void snd_via82xx_free(struct snd_card *card)
 		snd_via82xx_channel_reset(chip, &chip->devs[i]);
 
 	if (chip->chip_type == TYPE_VIA686) {
-		snd_via686_free_gameport(chip);
 		pci_write_config_byte(chip->pci, VIA_FUNC_ENABLE, chip->old_legacy);
 		pci_write_config_byte(chip->pci, VIA_PNP_CONTROL, chip->old_legacy_cfg);
 	}
-- 
2.43.0


