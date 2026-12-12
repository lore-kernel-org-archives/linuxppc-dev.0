Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02B9606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjVINPtY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhtw4Vj4z3c8Y;
	Sat, 12 Dec 2026 21:07:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::8"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797070024;
	cv=none; b=Mi1IM70dLjWi58eRB292DjjZ2TNugu6BXj2evmjq8SG2Q+xDacHGwDBQec3vYOHoJz5N6sfwogvY2irWm9bJBWbltoNmlV+4o96bXdynBL7V16Jvvmk8l3MIQ+4EncvwYuKtuaISyyxJ1sXs3Jh2O0BqwUsn+LvrKHBiLWE/7RGOpo25dEvc9IGVJ4NKNlVPUZe+CsBedFfu2Ypl3b3BJbTOxx94ljY3JBhuO+QAn5+6DF+1+MEVeR0wpF+3HbQTNv14fRzC0H5w4yoOaYEV/Y5H+3+SzOAE5ZyfyhtxsAG0XVvdXs1gzCZBNe1U+aS4FtLOm+RzmWmV9btq6Xa9NA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797070024; c=relaxed/relaxed;
	bh=dg0Ro06Zfs2SDDEQ4uisqTGFB0lQ7RBLXjIoztb+sb4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=eNdvON3Wvms9+exSwiV7oeY9mfdl9eN0RHLLQov/imIrjKWaUFC7uT4nF2cDMNbviDM7cYTFnHUXHhYzTGGP7FGZWhcehUGnbz3epUHWAEVExD+3sFKBkFj7XkaPb4o+lWARl7a9ItM2vvg5wNgurTB0y4Z9pN1fTjnV/ABSBQv90arHT8n7Eb4dY6F2uxnlzjjfHJFEoqMD2dD85KAbKJ40lrJcjySYmKVMsnmgLds2tZkZOfCzVtK82/oE2ziNtL2Q4vIjcRciVoVm3IdfMkjXxaGWdzuiF7U12lOnoI35wEf28dAIgHYDt7l3yQLKSRxVVSJ9sRV+cOdHnCN/dA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjVINPtY; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::8; helo=mail-dl2-x08.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjVINPtY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::8; helo=mail-dl2-x08.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x08.google.com (mail-dl2-x08.google.com [IPv6:2607:f8b0:4864:38::8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhtv6YN9z3c2F
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:07:03 +1100 (AEDT)
Received: by mail-dl2-x08.google.com with SMTP id a92af1059eb24-1379d236149so605021c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:07:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070022; x=1797674822; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dg0Ro06Zfs2SDDEQ4uisqTGFB0lQ7RBLXjIoztb+sb4=;
        b=bjVINPtYF6rlg8eNwBmM8v2zzP/uUtTnjZradTE7HSgOY4e/4gagmLVdmFWhUr4q99
         53nz7UlXm7pkUmy/YqcB+fimtNy1yuwZOpRcvhbAKZcvSlKI0j8OFyaTaC6LezAfvglK
         oLwV9IT9mSvovzeY+31XFmdf2LuUsjriz7+yg/JPTPO0SO1mPfCIhEmF8XxgorYjFxcx
         76mPQ3IIUxJNoS/MMhnVUV+q+85TqVPH25+nAETh739RpATRxHcnnFetbD32hZVOq7vi
         zYJXhh+rYG2T07uEGOAk/R2Q8Dm9p3tIbMY1I+CwzCiv3XFSehg83z6cVhvGLRDp8Sym
         fiVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070022; x=1797674822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dg0Ro06Zfs2SDDEQ4uisqTGFB0lQ7RBLXjIoztb+sb4=;
        b=VFdJ31Ftbl2WKJbyrvieycoHe34H0CCTZV1rJrpT9mZIld1mb1RPCYztQp08xLT7CD
         6nxvvMzxDFEsNHjJxRv+/2KlFYdMnolFxwVIWmtwMNWnU2KVJtdN7V/P/0ZlpLoZSAlD
         LgcCKJYVaSD+/EDI9aTDY8Kjg3QHFdW896yHEgBbIwxIVEzOm7HPtqLeumKNIBfb/xnW
         RRX2iUwHpq27xy1Xwq5EBkAq2Fivq9C15ublEEKA9/Q99wH57A61XIWa47gBz599B0Tr
         kuuBUIlAnw/VxrVD7S/xpEBfMoBmTusgXoDYJDUIdqy4VBkIIQanCnJ10yAijWz0LCYh
         A+xQ==
X-Forwarded-Encrypted: i=1; AL+hErGfxeuqn3MVjJzaWkPkqQtIhd4jHQ9ebf1n9zcklfOHZR6HVTfWPNt5dfBRI/LNFxOy8bo+hOcA4vtTeAs=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8R5TAeGhR+9xeKkOBiNLHAEDtlcH4iIaiBKV1OBcmeavqhblCd
	bbU1ZzQyuK/ar8I0yTaqA5GO3llnspc4p5H8buB6q5lWNMY3EZuMsez6
X-Gm-Gg: AZFdTZeMysiTKxWYFJZMFhwW4xG20dstJT9ZPWB6lylrR+FlUQe4gR3+nIS1PSEAAgV
	Vr3+MzfXIRne7itT/zWtdLSgJ8syBT5UzD9bUZM5pC9CnXa2F3vZHx8XtT1hRk1a0s7Hcm+PjMc
	A9SwhSLLWLk4TkFyqm4e7unMM8sciMLYeCZkw7xIUfQdNfGqbt1Q7d4702VX8TKdFS7IH4pbyq5
	1DDaRqYhmZwKyC7ELHzIWGsnBhD9KBL/zjF26N44Aen44rpwu6q9Kq8uws0yewuFdaHZ+p1t7Tr
	J1vYGneumopKHJMSkme/DTsI273h5f6wEHgj6Gh4ihny+4QcOG1Cb9cO0kFrXXFgf3rvVA3wGOw
	Ywm490F1yQiuyLCGosX8VtHFS1O671nyEZc48cacKwJOZadsJYxtKm8SWTWrcnaTWRVemYunrqa
	7HJbaY1t6gpNLnPwtMGMFPh/38hNBQhSPSM5J4qK0u9wqQ8fn+k3PvmHl9pl+NX6+HtY4FgjZXS
	LcWaDrRdMHiRqWuTv80MjtYwNX7AeQ4ieAqJCa92xSUX5lnHUAoDaQCd1JOCkXcN+ghs1ti+KI8
	aatDiG+Id8N6cvFLbUEFVVh0pl7P4DlfHzsLh9go4aKXAydcUUOTKB0P461QsYntJGq1tPGnlTg
	rhkZpR4TUeU3tgZKDUTIblrUpZqmoGRrcRuRTeNocBWNihKp+e9ZNeJ71UUZdq7DeqKjJYRC48u
	mBVbSgrY6fXbmrnDk/g68=
X-Received: by 2002:a05:7023:cd6:20b0:1b6:21ef:d44e with SMTP id a92af1059eb24-1b62529f7ccmr270972c88.20.1797070021849;
        Sat, 12 Dec 2026 02:07:01 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:07:01 -0800 (PST)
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
Subject: [PATCH 26/30] ALSA: ymfpci: remove gameport support
Date: Sat, 12 Dec 2026 02:02:31 -0800
Message-ID: <20261212100235.42454-27-enelsonmoore@gmail.com>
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
it from the ymfpci sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   3 -
 sound/pci/ymfpci/ymfpci.c                  | 104 ---------------------
 sound/pci/ymfpci/ymfpci.h                  |  13 ---
 sound/pci/ymfpci/ymfpci_main.c             |   2 -
 4 files changed, 122 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 7ed1611b531d..b256431d5a6b 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2581,9 +2581,6 @@ mpu_port
 fm_port
     0x388,0x398,0x3a0,0x3a8, 0 (disable) by default
     1 (auto-detect for YMF744/754 only)
-joystick_port
-    0x201,0x202,0x204,0x205, 0 (disable) by default,
-    1 (auto-detect)
 rear_switch
     enable shared rear/line-in switch (bool)
 
diff --git a/sound/pci/ymfpci/ymfpci.c b/sound/pci/ymfpci/ymfpci.c
index 5e8c7e318138..eadf1fb48c71 100644
--- a/sound/pci/ymfpci/ymfpci.c
+++ b/sound/pci/ymfpci/ymfpci.c
@@ -23,9 +23,6 @@ static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
 static long fm_port[SNDRV_CARDS];
 static long mpu_port[SNDRV_CARDS];
-#ifdef SUPPORT_JOYSTICK
-static long joystick_port[SNDRV_CARDS];
-#endif
 static bool rear_switch[SNDRV_CARDS];
 
 module_param_array(index, int, NULL, 0444);
@@ -38,10 +35,6 @@ module_param_hw_array(mpu_port, long, ioport, NULL, 0444);
 MODULE_PARM_DESC(mpu_port, "MPU-401 Port.");
 module_param_hw_array(fm_port, long, ioport, NULL, 0444);
 MODULE_PARM_DESC(fm_port, "FM OPL-3 Port.");
-#ifdef SUPPORT_JOYSTICK
-module_param_hw_array(joystick_port, long, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port address");
-#endif
 module_param_array(rear_switch, bool, NULL, 0444);
 MODULE_PARM_DESC(rear_switch, "Enable shared rear/line-in switch");
 
@@ -57,101 +50,6 @@ static const struct pci_device_id snd_ymfpci_ids[] = {
 
 MODULE_DEVICE_TABLE(pci, snd_ymfpci_ids);
 
-#ifdef SUPPORT_JOYSTICK
-static int snd_ymfpci_create_gameport(struct snd_ymfpci *chip, int dev,
-				      int legacy_ctrl, int legacy_ctrl2)
-{
-	struct gameport *gp;
-	struct resource *r = NULL;
-	int io_port = joystick_port[dev];
-
-	if (!io_port)
-		return -ENODEV;
-
-	if (chip->pci->device >= 0x0010) { /* YMF 744/754 */
-
-		if (io_port == 1) {
-			/* auto-detect */
-			io_port = pci_resource_start(chip->pci, 2);
-			if (!io_port)
-				return -ENODEV;
-		}
-	} else {
-		if (io_port == 1) {
-			/* auto-detect */
-			for (io_port = 0x201; io_port <= 0x205; io_port++) {
-				if (io_port == 0x203)
-					continue;
-				r = request_region(io_port, 1, "YMFPCI gameport");
-				if (r)
-					break;
-			}
-			if (!r) {
-				dev_err(chip->card->dev,
-					"no gameport ports available\n");
-				return -EBUSY;
-			}
-		}
-		switch (io_port) {
-		case 0x201: legacy_ctrl2 |= 0 << 6; break;
-		case 0x202: legacy_ctrl2 |= 1 << 6; break;
-		case 0x204: legacy_ctrl2 |= 2 << 6; break;
-		case 0x205: legacy_ctrl2 |= 3 << 6; break;
-		default:
-			if (io_port > 0)
-				dev_err(chip->card->dev,
-					"The %s does not support arbitrary IO ports for the game port (requested 0x%x)\n",
-					chip->card->shortname, (unsigned int)io_port);
-			return -EINVAL;
-		}
-	}
-
-	if (!r) {
-		r = devm_request_region(&chip->pci->dev, io_port, 1,
-					"YMFPCI gameport");
-		if (!r) {
-			dev_err(chip->card->dev,
-				"joystick port %#x is in use.\n", io_port);
-			return -EBUSY;
-		}
-	}
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-
-	gameport_set_name(gp, "Yamaha YMF Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = io_port;
-
-	if (chip->pci->device >= 0x0010) /* YMF 744/754 */
-		pci_write_config_word(chip->pci, PCIR_DSXG_JOYBASE, io_port);
-
-	pci_write_config_word(chip->pci, PCIR_DSXG_LEGACY, legacy_ctrl | YMFPCI_LEGACY_JPEN);
-	pci_write_config_word(chip->pci, PCIR_DSXG_ELEGACY, legacy_ctrl2);
-
-	gameport_register_port(chip->gameport);
-
-	return 0;
-}
-
-void snd_ymfpci_free_gameport(struct snd_ymfpci *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_ymfpci_create_gameport(struct snd_ymfpci *chip, int dev, int l, int l2) { return -ENOSYS; }
-void snd_ymfpci_free_gameport(struct snd_ymfpci *chip) { }
-#endif /* SUPPORT_JOYSTICK */
-
 static int snd_card_ymfpci_probe(struct pci_dev *pci,
 				 const struct pci_device_id *pci_id)
 {
@@ -337,8 +235,6 @@ static int snd_card_ymfpci_probe(struct pci_dev *pci,
 		}
 	}
 
-	snd_ymfpci_create_gameport(chip, dev, legacy_ctrl, legacy_ctrl2);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
diff --git a/sound/pci/ymfpci/ymfpci.h b/sound/pci/ymfpci/ymfpci.h
index a408785cfa1b..415b96a06116 100644
--- a/sound/pci/ymfpci/ymfpci.h
+++ b/sound/pci/ymfpci/ymfpci.h
@@ -11,7 +11,6 @@
 #include <sound/rawmidi.h>
 #include <sound/ac97_codec.h>
 #include <sound/timer.h>
-#include <linux/gameport.h>
 
 /*
  *  Direct registers
@@ -161,14 +160,6 @@
 #define YMFPCI_LEGACY2_IMOD	(1 << 15)	/* legacy IRQ mode */
 /* SIEN:IMOD 0:0 = legacy irq, 0:1 = INTA, 1:0 = serialized IRQ */
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK
-#endif
-
-/*
- *
- */
-
 struct snd_ymfpci_playback_bank {
 	__le32 format;
 	__le32 loop_default;
@@ -320,9 +311,6 @@ struct snd_ymfpci {
 	void __iomem *reg_area_virt;
 
 	u16 old_legacy_ctrl;
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 
 	struct snd_dma_buffer *work_ptr;
 
@@ -396,7 +384,6 @@ struct snd_ymfpci {
 int snd_ymfpci_create(struct snd_card *card,
 		      struct pci_dev *pci,
 		      u16 old_legacy_ctrl);
-void snd_ymfpci_free_gameport(struct snd_ymfpci *chip);
 
 extern const struct dev_pm_ops snd_ymfpci_pm;
 
diff --git a/sound/pci/ymfpci/ymfpci_main.c b/sound/pci/ymfpci/ymfpci_main.c
index 2ccb976e68e0..9ecb4c6eb7db 100644
--- a/sound/pci/ymfpci/ymfpci_main.c
+++ b/sound/pci/ymfpci/ymfpci_main.c
@@ -2173,8 +2173,6 @@ static void snd_ymfpci_free(struct snd_card *card)
 
 	snd_ymfpci_ac3_done(chip);
 
-	snd_ymfpci_free_gameport(chip);
-	
 	pci_write_config_word(chip->pci, PCIR_DSXG_LEGACY, chip->old_legacy_ctrl);
 	
 	release_firmware(chip->dsp_microcode);
-- 
2.43.0


