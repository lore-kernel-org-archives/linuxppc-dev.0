Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CE4606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2rgvCcY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhqG3FwRz3c1C;
	Sat, 12 Dec 2026 21:03:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1341"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069834;
	cv=none; b=ZFaW+Bk/pJasC1EVaABOphNHFGvYnpk505GgqR353Mp6mmkobxSSJLAGXa7T7CvMXzadJUDOQAI6ZC4zBmsrcYpfMRsa6/V7eqJV1JtFmp1q6gpSwTndCONwHlMecWFJf3c+ioUume18CCPEIGDaoDgZXh1zdjXaTi2oNyXJ9xBT14n/J1OQWPx3cmJeb0nuxd7yPVLbaErlFmMDtaBIU1jymKCVbuKHUhhQTraakY0SbfgLyMfGvrjnwpaW+bGBOZB3fzXje5S7N7gOjXm1CUHBnyhJ+k2COKwJWQdsCiKKPF4kFzuCywJIBTuGEc7X8varmnzmcZ5ON6r9dZXmag==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069834; c=relaxed/relaxed;
	bh=yLg/GBqrEjB2+Q0Ofw/bCKNJMmXPECgxSUK0EKH9M00=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=N7XUh2ZTBRLSN230+ZsIS0we9De2qD5w175Ras7/H7PaeTPZkXK1R65gPuG6Jok1+ymtodqvwR63Na0SFLH0YI4Ef/NLJbVXH/YRVxSgWYDWX7bSVsfKg/dUqwG1YHvxrEkbRFGWDsIES8jzDPteF1ct+yJePSaMAxZCecS/il14p9czuWb6E20SrczweJWwaP1hRR7waSiS8F/rM6u2zPscIRVm5gtgrLZ6fMdxd8Vu4RBYBmyMiGN7ZYLDHwPQYR2DKob5Hil/P40dZK7/MkAwXa9d3J+/sHas04fXxKHWhgjnGh/ijSiGu2TvVin5jhB0a75m7jTWgpC5rpgzMQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2rgvCcY; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1341; helo=mail-dy1-x1341.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2rgvCcY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1341; helo=mail-dy1-x1341.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1341.google.com (mail-dy1-x1341.google.com [IPv6:2607:f8b0:4864:20::1341])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhqF5yM9z3c1B
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:03:53 +1100 (AEDT)
Received: by mail-dy1-x1341.google.com with SMTP id 5a478bee46e88-387609bc451so1364123eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069832; x=1797674632; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLg/GBqrEjB2+Q0Ofw/bCKNJMmXPECgxSUK0EKH9M00=;
        b=b2rgvCcYmMgosllC7Mjpak7E9hy6i7E7gu5xd9L7mvLOTzvV/76RPXppT14czA1Noz
         Sen1v/fdEVRlbNXla9bsP2iWUpm83MG/GFmEoRR/i5lX/zVgWyZvXwyQIdSS6npjludG
         QY2y2Ked5Cm6NO5O6mC7GM8g3aBOypoU60Im6KrJDb+3d0/pfyHYD10P2xCO+e7H3Lqk
         tGmZarCw4j8G43tisxdZd6pUZ7LXrm7hac7OPUfINEmDCWv4ek8KmYmtwEaQGda9SS0r
         v0yxNEKoPxmVTvOETlwFBcmn4N56W8NeYQPn2NP6ufsucxbn7aHCRvKZlllAA+sGvmEo
         ujDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069832; x=1797674632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yLg/GBqrEjB2+Q0Ofw/bCKNJMmXPECgxSUK0EKH9M00=;
        b=xqpEjBgb/OS4W0LKuv4YTJOtUqb1CK5G1akwA+2QTupkFJICdx8cIA47h9OL+1njE6
         Jab1KA7hK4jGjZLhdjsN6N0vL6S9TDA3ZodCjOYv0vuWw8uD1LzST6ETndCX17D5zgI7
         /6dcq23y34JFaZwbGRZbvH0eSfg1d0AeCTGBS2qFI19ESAdEuellSxO9iJBACZIJJdI3
         7DTQFIYGdyhf9dbx44O1lN7h2Jo0r8O4U0i2niX2ii5xURRN0CgZ/3UeoxwAQRF3JgLW
         DBmy3oBl03STXypBRLAcMEtGDK89L/+lkHb3Fphwsq1SrMWxeIycM7zogAL1tEH0SKX9
         NuQQ==
X-Forwarded-Encrypted: i=1; AL+hErEVuYWgujgqDjUCa6euuWBtk+EI7Wty8uBgmIr7KsUFHDML6TQdUqnd4FNoDC00gcQdkXtXuTsKvqMlDlk=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8apeihnRgooVetwvIgpmzq3/p6cgYZLsLmGW/2IllAbeFd/WY6
	R2I3wlnrguY4NdTHB/7tN2XuaziOc3Q8lS8xE1I8CPXBAtd5XlTgTb90
X-Gm-Gg: AZFdTZcOZbqtl1sru5YkBfUe1I2+4W78izxRllM/TFKv7NL6/ZiXf30umjnIYpRem8V
	dC5kHPRYPQkatdvT2DRzgRskfonCCZzSruqQU+kHuYraYD+Ys4PScFzLCBIZe1ucmUMQBGlYQs3
	0rsm0RBZ/qF+gWRwcjqg+YUyH2s9Z7RtA/76e2nmHZ/j8Pts6ei/OdrnP/1E4QgyS1mZAuTEEKW
	7snpE/JjqnPzwxfiQXacz9ciHAFTyFfxl3IfXGIfTHIjtwOiIc2/3cCOJk9rGCr2Q1CcLqrYBZr
	N2Y13VCtssdrrLNa3u7dBtmu0cwiGKUMjKsVLzb581kvzzaoyNJvHKKiO/0ADxq80/aNhCXOHZc
	Hxj47ImYhrdhYmm8gtva8KZQOhPIACT7LSiRE91wn1kxWLIvEASexgxSIe/8VoqfOQrzpVB2lOT
	KeVHhru3s6cHFCI/j5KaU0tdw0Y3uPToH/AwuUMJUAeo8Phj90zj8JmDdegm/nU4g/EbhO5uLT/
	kh5RhQVadtwffUKPyo14zhy7dL9FAjEIQJhAyDwI1elrGQBN2myW4GQenyagQgfDam1SgmcnpE5
	pCMqbon13xrktk4XJFCeaX9LoLdj/1RkGa7JbNLvz6/fW02VrmA7k2WcRZa9DT2DofDr5yCDjVR
	P5OU5BR0iLA/2zADkPCfPHH39GcYmBOg/4pjoe8NYhEF0b0qrChPuqSbdSn1aUNC0Lcy08iItJw
	gQeH60RzB+GIMkxeSHiTM=
X-Received: by 2002:a05:7022:318:b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1b621119c5emr1979948c88.11.1797069831456;
        Sat, 12 Dec 2026 02:03:51 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:51 -0800 (PST)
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
Subject: [PATCH 07/30] ALSA: cmipci: remove gameport support
Date: Sat, 12 Dec 2026 02:02:12 -0800
Message-ID: <20261212100235.42454-8-enelsonmoore@gmail.com>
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
it from the cmipci sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 -
 Documentation/sound/cards/cmipci.rst       |  8 +--
 sound/pci/cmipci.c                         | 84 +---------------------
 3 files changed, 4 insertions(+), 90 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index e9b2c62157f9..fede8db2dde4 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -519,8 +519,6 @@ fm_port
     0 = disable
 soft_ac3
     Software-conversion of raw SPDIF packets (model 033 only) (default = 1)
-joystick_port
-    Joystick port address (0 = disable, 1 = auto-detect)
 
 This module supports autoprobe and multiple cards.
 
diff --git a/Documentation/sound/cards/cmipci.rst b/Documentation/sound/cards/cmipci.rst
index 9ea1de6ec4ce..623f5109a97b 100644
--- a/Documentation/sound/cards/cmipci.rst
+++ b/Documentation/sound/cards/cmipci.rst
@@ -254,12 +254,8 @@ I don't know why..
 CMI8768 and newer chips do not have the FM synth.
 
 
-Joystick and Modem
-------------------
-
-The legacy joystick is supported.  To enable the joystick support, pass
-joystick_port=1 module option.  The value 1 means the auto-detection.
-If the auto-detection fails, try to pass the exact I/O address.
+Modem
+-----
 
 The modem is enabled dynamically via a card control switch "Modem".
 
diff --git a/sound/pci/cmipci.c b/sound/pci/cmipci.c
index d120b7bbe024..ff34fc47589e 100644
--- a/sound/pci/cmipci.c
+++ b/sound/pci/cmipci.c
@@ -13,7 +13,6 @@
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <sound/core.h>
@@ -31,19 +30,12 @@ MODULE_AUTHOR("Takashi Iwai <tiwai@suse.de>");
 MODULE_DESCRIPTION("C-Media CMI8x38 PCI");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable switches */
 static long mpu_port[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS-1)] = 1};
 static long fm_port[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS-1)]=1};
 static bool soft_ac3[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS-1)]=1};
-#ifdef SUPPORT_JOYSTICK
-static int joystick_port[SNDRV_CARDS];
-#endif
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index value for C-Media PCI soundcard.");
@@ -57,10 +49,6 @@ module_param_hw_array(fm_port, long, ioport, NULL, 0444);
 MODULE_PARM_DESC(fm_port, "FM port.");
 module_param_array(soft_ac3, bool, NULL, 0444);
 MODULE_PARM_DESC(soft_ac3, "Software-conversion of raw SPDIF packets (model 033 only).");
-#ifdef SUPPORT_JOYSTICK
-module_param_hw_array(joystick_port, int, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port address.");
-#endif
 
 /*
  * CM8x38 registers definition
@@ -480,10 +468,6 @@ struct cmipci {
 	/* external MIDI */
 	struct snd_rawmidi *rmidi;
 
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
-
 	spinlock_t reg_lock;
 
 	unsigned int saved_regs[0x20];
@@ -2384,7 +2368,6 @@ DEFINE_SWITCH_ARG(exchange_dac, CM_REG_MISC_CTRL, CM_XCHGDAC, CM_XCHGDAC, 0, 0);
 DEFINE_BIT_SWITCH_ARG(fourch, CM_REG_MISC_CTRL, CM_N4SPK3D, 0, 0);
 // DEFINE_BIT_SWITCH_ARG(line_rear, CM_REG_MIXER1, CM_REAR2LIN, 1, 0);
 // DEFINE_BIT_SWITCH_ARG(line_bass, CM_REG_LEGACY_CTRL, CM_CENTR2LIN|CM_BASE2LIN, 0, 0);
-// DEFINE_BIT_SWITCH_ARG(joystick, CM_REG_FUNCTRL1, CM_JYSTK_EN, 0, 0); /* now module option */
 DEFINE_SWITCH_ARG(modem, CM_REG_MISC_CTRL, CM_FLINKON|CM_FLINKOFF, CM_FLINKON, 0, 0);
 
 #define DEFINE_SWITCH(sname, stype, sarg) \
@@ -2788,67 +2771,6 @@ static void query_chip(struct cmipci *cm)
 	}
 }
 
-#ifdef SUPPORT_JOYSTICK
-static int snd_cmipci_create_gameport(struct cmipci *cm, int dev)
-{
-	static const int ports[] = { 0x201, 0x200, 0 }; /* FIXME: majority is 0x201? */
-	struct gameport *gp;
-	struct resource *r = NULL;
-	int i, io_port = 0;
-
-	if (joystick_port[dev] == 0)
-		return -ENODEV;
-
-	if (joystick_port[dev] == 1) { /* auto-detect */
-		for (i = 0; ports[i]; i++) {
-			io_port = ports[i];
-			r = devm_request_region(&cm->pci->dev, io_port, 1,
-						"CMIPCI gameport");
-			if (r)
-				break;
-		}
-	} else {
-		io_port = joystick_port[dev];
-		r = devm_request_region(&cm->pci->dev, io_port, 1,
-					"CMIPCI gameport");
-	}
-
-	if (!r) {
-		dev_warn(cm->card->dev, "cannot reserve joystick ports\n");
-		return -EBUSY;
-	}
-
-	cm->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(cm->card->dev, "cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-	gameport_set_name(gp, "C-Media Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(cm->pci));
-	gameport_set_dev_parent(gp, &cm->pci->dev);
-	gp->io = io_port;
-
-	snd_cmipci_set_bit(cm, CM_REG_FUNCTRL1, CM_JYSTK_EN);
-
-	gameport_register_port(cm->gameport);
-
-	return 0;
-}
-
-static void snd_cmipci_free_gameport(struct cmipci *cm)
-{
-	if (cm->gameport) {
-		gameport_unregister_port(cm->gameport);
-		cm->gameport = NULL;
-
-		snd_cmipci_clear_bit(cm, CM_REG_FUNCTRL1, CM_JYSTK_EN);
-	}
-}
-#else
-static inline int snd_cmipci_create_gameport(struct cmipci *cm, int dev) { return -ENOSYS; }
-static inline void snd_cmipci_free_gameport(struct cmipci *cm) { }
-#endif
-
 static void snd_cmipci_free(struct snd_card *card)
 {
 	struct cmipci *cm = card->private_data;
@@ -2863,8 +2785,6 @@ static void snd_cmipci_free(struct snd_card *card)
 
 	/* reset mixer */
 	snd_cmipci_mixer_write(cm, 0, 0);
-
-	snd_cmipci_free_gameport(cm);
 }
 
 static int snd_cmipci_create_fm(struct cmipci *cm, long fm_port)
@@ -3155,8 +3075,8 @@ static int snd_cmipci_create(struct snd_card *card, struct pci_dev *pci,
 	snd_cmipci_set_bit(cm, CM_REG_MISC_CTRL, CM_SPDIF48K|CM_SPDF_AC97);
 #endif /* USE_VAR48KRATE */
 
-	if (snd_cmipci_create_gameport(cm, dev) < 0)
-		snd_cmipci_clear_bit(cm, CM_REG_FUNCTRL1, CM_JYSTK_EN);
+	/* Disable gameport */
+	snd_cmipci_clear_bit(cm, CM_REG_FUNCTRL1, CM_JYSTK_EN);
 
 	return 0;
 }
-- 
2.43.0


