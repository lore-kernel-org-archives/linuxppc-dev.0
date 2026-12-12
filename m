Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF429606A331
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykCyNuwp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhqx0JvNz3c2t;
	Sat, 12 Dec 2026 21:04:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::7"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069869;
	cv=none; b=Y+JlsNdsS6XGJoqTGAcCy3vCgICio7K6jCi2yuIIn0axpUYmEO/nE00wNbRzQbtSvT5Rfh27Zhtr8IKDrnbuUINsLPjMlk7TVujcmGsDUfXVflJSxUwmxbOg3lcjkHAkj3SxN920r+skwbvEe8Pp976FwkMIq/al5h1D8RDIXLYklItUT761dr8ZOglq91rKhzYZJ52xLYiiW8S2Ji/JQaMqWpdYddRNZZH/JxHTNPCCzEjLopXTiy/zxzfSEuYlFCf6M/fX9vYDYwSlcNRZ4R8uOlDGfyvdjfUB2msEMbnQWWIyF8jC37dDAtVGOpLFM15Ws6KHsE/reZYgZf5XmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069869; c=relaxed/relaxed;
	bh=6aYbOLucEvIGrX/d3iL5s/mBjF2TybPmoe0WKNew8Io=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TdnL2ROjzNVgd2XKiNs+Oc0MHIv/DQuqIeDMyG3yr2qZpjEPskzHuCECHxOr0qBGpPI0tW+D7pQ8mUInuGWOnA6+EorDfPR/ZiDDoRPDBPUDkyBxx5/QjTds8RKm8LURLvPIgtwmGR90b29YLl/8qgIGuNA9BMB4ogEFaY4IeEID3P59R4tVuq258uBCY7wfEcoEq1yf5k/yzzt5oTHIUSnVHBhhSFX31vGYSm0qbkHpjxePekfHFqWE/+/yKpDKUFqtUeerEAYhYF09L0RsSmOkriBBr4vxgZ6EE7RTvoQmQsSdiN+hCz+IhgphnINm7mys0aBrJFchIMyRKCQfEQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykCyNuwp; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::7; helo=mail-dl2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykCyNuwp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::7; helo=mail-dl2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x07.google.com (mail-dl2-x07.google.com [IPv6:2607:f8b0:4864:38::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhqw1mnmz3c2h
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:04:28 +1100 (AEDT)
Received: by mail-dl2-x07.google.com with SMTP id a92af1059eb24-13985f8229aso1608176c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069866; x=1797674666; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6aYbOLucEvIGrX/d3iL5s/mBjF2TybPmoe0WKNew8Io=;
        b=ykCyNuwp+fTCiSoMtJPLR7gMvrNWaG/1NpCtUUc9Xdh/KdA4k5FrlZTIi/1aRX6vFN
         mlCXV9kOYH+Zs618yAX827eVwvIHcVCQO4B72ZBqyXoaWPB2jnJbJ8vTySFeb8XzqdZv
         adOwb7mR3j9oUVnDQBnrebI1/DHxDHEUr6XAng8pMGNAhesQrvUbFFGVPTIEpJJwpQYq
         GpsKnjbdCVeprWeD2l2Tt6A4cG297O20OJ0qOTkxAVYbHOiiAGhW/qVi6YelWJPpKabB
         QsizpBX5ZspfBD3sPNSfszogRjIQBMjKZtRvuKPb0lyWuR/OOCvWHsRFsU/goAaU/vhW
         yBug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069866; x=1797674666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6aYbOLucEvIGrX/d3iL5s/mBjF2TybPmoe0WKNew8Io=;
        b=oQTrWq9eufjnwEOjEvnBzGOuTcB7secHIBjU3W5bmXk0piId1QvP5ehbUQxYuN7Cof
         UFzN67psMjGPKbzgsMWviZfmn0MkP6sXKYcVJm6C1lsu6pBkaxUldAdrOoXJMso/DyIV
         bFYRorfquQHsvqf460f4fwsEGrvure1OBq4WPB09Imi3TuGJH0BeGRSPchPVYy1NCKQK
         QaKbJU3+5SGT/XUMunxkMGivbcxUPuRr/R6pSORpRO7+nIj0d3TaFvVOIDC+eRtUBZHm
         9lP7cBFS/zZQY0Mz1Rlp4LnBBqQ0SBfy/zQn75kdJnHtKGRCZi0+dZBUUUb+7DQHRf8T
         +C7Q==
X-Forwarded-Encrypted: i=1; AL+hErGBiTBXCkQOhJK41+9bWrBh6xa4Avkof8GoolpRMYEoTwjdOZ7jaEj34Y5YXYVhfa6nbnLMPS0uv28KmnE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9hLXkeQFS0WwjhZ3CDt1kzn43sN8ye1s+6LEM3eRMKGR1BjXhu
	jIms/9wxpp3fNAiMWuhHqia4wa5YKEv8zcdoNcOmFS2dBeQrZAdURCfi
X-Gm-Gg: AZFdTZfZEQPRhTZ0dn4XLajRq5mKox081GQAwKrWuFCOHFWtLV9zDUa5VZ1p7RRiIBC
	lYv4kbr/jdbsW6uXB+Lq1RTjcp2nH8Tj76fmW/8Jkgrp2MEsTXkLxiUVg/aL1AOWpasxljkb9d1
	jxwXNCMHPZoqVnEihFYqvc+cDYrkcvAwYHjknOxXSb+rGhN3v3BevnAm76yXRAe6+uG8fJMc7hK
	gBmZjjWNxxDJODVFZ242cAsPqvWg+lKDn38+t+76iVeB2cogQyimHBzaGfBrjWKys4gKNO2XQem
	Hbws2P8WYaPGR1NbwfEsE3Ra5Aftw9DMpAA1xodJhXo/mFge4Xo1yD7C1Nm151TKfkCfTa4klTi
	+2eNcMMixKt6WUUIB1btvesDXPeipKSKe0CwL55M0himmZeipjDn2nu8T9cFiXq0fOiQEgo/QUW
	H3Ephf6EhGPLCgOOtvfTQ6osG1z0yvpcXXqO6dFprwhn1LzLIP+lXwVGCSCS9mz5N+qdivO0AGi
	ieH0GbjiZOxgtw8LGLOmKXp9J3dFrduE8ch3SG04rd+b7m1PGJTcWaqePOBIGNexmDFg43cly5y
	nitxfvKhn7R2p+4DNbv/JzuvQzbw5RbuYNYcSctddPbNdZVxfY/roQv0Q/Vu8gR5nij7WpZ/cwU
	fNfHU1YOBsa4UyAkFPRMZadruDa4HUyXur7oY7CnyUxKVlWj6VwfVbkamusagYJPgrGTy46zUbK
	ui6gAtt5ixuaz0P1aA27Or34LAmEhluvNVyEecF0bo
X-Received: by 2002:a05:7022:b15f:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b621ab3a56mr951692c88.1.1797069866187;
        Sat, 12 Dec 2026 02:04:26 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:25 -0800 (PST)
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
Subject: [PATCH 11/30] ALSA: ens1370: remove gameport support
Date: Sat, 12 Dec 2026 02:02:16 -0800
Message-ID: <20261212100235.42454-12-enelsonmoore@gmail.com>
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
it from the ens1370 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   7 --
 sound/pci/ens1370.c                        | 133 ---------------------
 2 files changed, 140 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index fede8db2dde4..2fde210284db 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -778,9 +778,6 @@ Module for Ensoniq AudioPCI ES1370 PCI sound cards.
 * SoundBlaster PCI 64
 * SoundBlaster PCI 128
     
-joystick
-    Enable joystick (default off)
-  
 This module supports multiple cards and autoprobe.
 
 The power-management is supported.
@@ -794,10 +791,6 @@ Module for Ensoniq AudioPCI ES1371 PCI sound cards.
 * SoundBlaster PCI 128
 * SoundBlaster Vibra PCI
       
-joystick_port
-    port # for joystick (0x200,0x208,0x210,0x218), 0 = disable
-    (default), 1 = auto-detect
-  
 This module supports multiple cards and autoprobe.
 
 The power-management is supported.
diff --git a/sound/pci/ens1370.c b/sound/pci/ens1370.c
index c2af7eab633c..8ad42e41b356 100644
--- a/sound/pci/ens1370.c
+++ b/sound/pci/ens1370.c
@@ -18,7 +18,6 @@
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 
@@ -57,20 +56,9 @@ MODULE_DESCRIPTION("Ensoniq AudioPCI ES1370");
 MODULE_DESCRIPTION("Ensoniq/Creative AudioPCI ES1371+");
 #endif
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable switches */
-#ifdef SUPPORT_JOYSTICK
-#ifdef CHIP1371
-static int joystick_port[SNDRV_CARDS];
-#else
-static bool joystick[SNDRV_CARDS];
-#endif
-#endif
 #ifdef CHIP1371
 static int spdif[SNDRV_CARDS];
 static int lineio[SNDRV_CARDS];
@@ -82,15 +70,6 @@ module_param_array(id, charp, NULL, 0444);
 MODULE_PARM_DESC(id, "ID string for Ensoniq AudioPCI soundcard.");
 module_param_array(enable, bool, NULL, 0444);
 MODULE_PARM_DESC(enable, "Enable Ensoniq AudioPCI soundcard.");
-#ifdef SUPPORT_JOYSTICK
-#ifdef CHIP1371
-module_param_hw_array(joystick_port, int, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port address.");
-#else
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable joystick.");
-#endif
-#endif /* SUPPORT_JOYSTICK */
 #ifdef CHIP1371
 module_param_array(spdif, int, NULL, 0444);
 MODULE_PARM_DESC(spdif, "S/PDIF output (-1 = none, 0 = auto, 1 = force).");
@@ -416,10 +395,6 @@ struct ensoniq {
 #ifdef CHIP1370
 	struct snd_dma_buffer *dma_bug;
 #endif
-
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static irqreturn_t snd_audiopci_interrupt(int irq, void *dev_id);
@@ -1715,111 +1690,6 @@ static int snd_ensoniq_1370_mixer(struct ensoniq *ensoniq)
 
 #endif /* CHIP1370 */
 
-#ifdef SUPPORT_JOYSTICK
-
-#ifdef CHIP1371
-static int snd_ensoniq_get_joystick_port(struct ensoniq *ensoniq, int dev)
-{
-	switch (joystick_port[dev]) {
-	case 0: /* disabled */
-	case 1: /* auto-detect */
-	case 0x200:
-	case 0x208:
-	case 0x210:
-	case 0x218:
-		return joystick_port[dev];
-
-	default:
-		dev_err(ensoniq->card->dev,
-			"invalid joystick port %#x", joystick_port[dev]);
-		return 0;
-	}
-}
-#else
-static int snd_ensoniq_get_joystick_port(struct ensoniq *ensoniq, int dev)
-{
-	return joystick[dev] ? 0x200 : 0;
-}
-#endif
-
-static int snd_ensoniq_create_gameport(struct ensoniq *ensoniq, int dev)
-{
-	struct gameport *gp;
-	int io_port;
-
-	io_port = snd_ensoniq_get_joystick_port(ensoniq, dev);
-
-	switch (io_port) {
-	case 0:
-		return -ENOSYS;
-
-	case 1: /* auto_detect */
-		for (io_port = 0x200; io_port <= 0x218; io_port += 8)
-			if (request_region(io_port, 8, "ens137x: gameport"))
-				break;
-		if (io_port > 0x218) {
-			dev_warn(ensoniq->card->dev,
-				 "no gameport ports available\n");
-			return -EBUSY;
-		}
-		break;
-
-	default:
-		if (!request_region(io_port, 8, "ens137x: gameport")) {
-			dev_warn(ensoniq->card->dev,
-				 "gameport io port %#x in use\n",
-			       io_port);
-			return -EBUSY;
-		}
-		break;
-	}
-
-	ensoniq->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(ensoniq->card->dev,
-			"cannot allocate memory for gameport\n");
-		release_region(io_port, 8);
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "ES137x");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(ensoniq->pci));
-	gameport_set_dev_parent(gp, &ensoniq->pci->dev);
-	gp->io = io_port;
-
-	ensoniq->ctrl |= ES_JYSTK_EN;
-#ifdef CHIP1371
-	ensoniq->ctrl &= ~ES_1371_JOY_ASELM;
-	ensoniq->ctrl |= ES_1371_JOY_ASEL((io_port - 0x200) / 8);
-#endif
-	outl(ensoniq->ctrl, ES_REG(ensoniq, CONTROL));
-
-	gameport_register_port(ensoniq->gameport);
-
-	return 0;
-}
-
-static void snd_ensoniq_free_gameport(struct ensoniq *ensoniq)
-{
-	if (ensoniq->gameport) {
-		int port = ensoniq->gameport->io;
-
-		gameport_unregister_port(ensoniq->gameport);
-		ensoniq->gameport = NULL;
-		ensoniq->ctrl &= ~ES_JYSTK_EN;
-		outl(ensoniq->ctrl, ES_REG(ensoniq, CONTROL));
-		release_region(port, 8);
-	}
-}
-#else
-static inline int snd_ensoniq_create_gameport(struct ensoniq *ensoniq, long port) { return -ENOSYS; }
-static inline void snd_ensoniq_free_gameport(struct ensoniq *ensoniq) { }
-#endif /* SUPPORT_JOYSTICK */
-
-/*
-
- */
-
 static void snd_ensoniq_proc_read(struct snd_info_entry *entry, 
 				  struct snd_info_buffer *buffer)
 {
@@ -1853,7 +1723,6 @@ static void snd_ensoniq_free(struct snd_card *card)
 {
 	struct ensoniq *ensoniq = card->private_data;
 
-	snd_ensoniq_free_gameport(ensoniq);
 #ifdef CHIP1370
 	outl(ES_1370_SERR_DISABLE, ES_REG(ensoniq, CONTROL));	/* switch everything off */
 	outl(0, ES_REG(ensoniq, SERIAL));	/* clear serial interface */
@@ -2312,8 +2181,6 @@ static int snd_audiopci_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	snd_ensoniq_create_gameport(ensoniq, dev);
-
 	strscpy(card->driver, DRIVER_NAME);
 
 	strscpy(card->shortname, "Ensoniq AudioPCI");
-- 
2.43.0


