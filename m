Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB02606A334
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuTbDy7P
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhs136bQz3cdM;
	Sat, 12 Dec 2026 21:05:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::9"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069925;
	cv=none; b=jX3O6Lp1puSFwIapMczLAS1VFAtj1cI/1ym49sZm6jecH+/dVTDjvOrE11p5BPzkOBh1/fUmuv4dJlREiYhj6ATSewH10xLb+AnFAMZAOhXQj++yYuf9jEK1rLhl8FgMnqYnKkgFdFycMieHrU8gV8hxiSwtMNuey8ll8F/ELondIZPXeG9h424/ByXtjlPR0w7QwwkRSodL72uJGnvtc8ibJXYwyDQM8yVAE3jo8i4ZrwtishOGu16BUkagaFa7qp0wP1xLZ+KZUXGaKk6hJbpULq6uHdtTpcjMumQ0gX+MxUQHdecGNeek7bY4cT6HVE2CjFtUHEHeVSoDRwAeqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069925; c=relaxed/relaxed;
	bh=DWXeHY9PVsm8XZ7gkopSdZ/qraCYJ5LAtaHBgk6759w=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=V4CDZJNvIo8MCXH69R3tYOPW6/EDx1pVPEXy4kMzJays4dVi0iWTeVED5RTdf8iufAhPxuc7L1CDuZSNX9aRfDQHHWoMi3M2Azdd0g7CZEIw6rILuoy7K0Ak1ZY6aHW+FZwrExaZKfc0LzS7hVNdW76wG3R6Kz7ggk+5HxzChATX/TZSoUbKXLVh5TjdqRN8mryw44LGmoDvymaZcZwtjq6V8N2blAMvCaEreb8bNLbpxzKGSaP9BCCRkXuRjDfAK51YUpOukhbthWCn5+rVgFnCuduHQUjxY+Oj4A/K7T1XDHa5Rz6K4do+RvzSOLfiUGNZywl3dedmkpvtZnnyUA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuTbDy7P; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::9; helo=mail-dy2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuTbDy7P;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::9; helo=mail-dy2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x09.google.com (mail-dy2-x09.google.com [IPv6:2607:f8b0:4864:36::9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhs05r0tz3c55
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:05:24 +1100 (AEDT)
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-35adc681e1aso2123074eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069923; x=1797674723; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWXeHY9PVsm8XZ7gkopSdZ/qraCYJ5LAtaHBgk6759w=;
        b=iuTbDy7Pwhzl5w+mF05nD6KL1mLTGMaSLCUEaoLI/30iBtjh66kx+1fFZfzF4txadB
         05+4BaPcIrOOm0GPWIdW8fTzuHOyK6ONxjsaOBnfABc2PWGZm1jwDRouCItO2HGgnMMl
         MWQfKDdtixs5lJkGZqGBcLF+jim238iaold+Rq/TPs4LuO+OTxU0eMpfQHlAzKvoQcJb
         erZh/rjqNSkuxfkoltrIn5cN/N3+MIb/6bSMJFB9smCKV8xUYTK+O07tRm3Xbw74x4BP
         3dkeICFvEWsKZUgydlJHJI/r8Zrhsy7Vr8LotHzA31RxnyoL/57Ts4URzZlX+EqLaufK
         To/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069923; x=1797674723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DWXeHY9PVsm8XZ7gkopSdZ/qraCYJ5LAtaHBgk6759w=;
        b=vVwEMRUjPSpOnHixUa25VDQGjDDEMYPK+uPF4pRE5k+YKzSyihllLS41lfqFaHWoKi
         MD6TA1IFYxr3q2hdd+dCX/aCUEqfgU65iYqqdjXFX0z8sIk5F0fAyvKHGPZtidtDVye9
         2wgi7JUcXa8/ElPHg1w6FN9lw7BnB0r8TkukEHFoJ81rNXXkcXQlG2+Cgr+GaW0glQWR
         mnPvErNLephyovCH5EMUUnSOXGEE4R79KAeMhcwjbm0N/nvrorrw5+Bu8BGNKxxu1EtW
         nyRoPztNs7EWwDeXaWCmu6XEGDLd4TzQvqxUoAbhq939NooCfAPtiPl10zsYGVe/zprL
         ah7A==
X-Forwarded-Encrypted: i=1; AL+hErEozgaNbrjI9hR9rDATRd4LBY7Z6HzU5lAoBq6FKX4Yc7XIw4SF5DJZE+sw2/UwMc3YkpHHHfJ1tae44lo=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFLLDBpoD6fRmywfIJcl6nYVFPWSasPNxOTSxrZMQUy9WwbPkSL
	jWTQhXNVDcw7vEePjze1n3DlgvyZQSwzNvK0vyR+m2Hbx+QUzV7oApwH
X-Gm-Gg: AZFdTZeiYkg2xcKmAcmTHkHIf4QRq31qDJ+CoqLClvoSOWJtd+AVWQzYOx1bc0SVlps
	B8AyxrBorOf03kU2aB3HUw71XYOH2TW4GSIzy0Qt5fDyvLHQvAdbZH4mRV7w/77wVHfF8YLtMoR
	+2B0KcW9FO9rqtYY4E1cDVRrirniQKSu6+A7ADrJ5vkROMsV9ri7DLl2KTuWAc+otjxOfBRw7ez
	xIA2+oBJF/MIZ/LzrJx/NB0nntdK2Ja8EK91XscVXVa0StMe/57TNldjXWuCrvDDubWZPvPpFjg
	u+923xOAD5ZHCKg4Fvg2OvLUM1FNZDMHng5h3loXa9FNHIiYvQYcewAwCB53IHGBxnsNQ4nMPdv
	0xCt7TuRw+tBkF3ODLnW//drBS3sroaZGmnZf9oezylQJOIbCT49Yzj9BUxpivxqabdD6oPvSWT
	y2hNhtBH5kZc95WKb8EZB0A6AsMNVdd3EyPjGZQ7gjAie3B0VdS5/75iCaBC2sgNb2N2fGgavdV
	6LSOrsLoLywn8eroXPtFnYFtW4AYRaUW3mbWSGQ0ilQ0mUye9TEd5PFs/U5daSbM31SppvAnvOZ
	doQYljNmaVWKXNLzBKJKL0eMVpKVgYm2Gsru35keXI/mc7b3Vf+VlAnsyEdfYJdXaUFMMT2VG8x
	W8xh5Gequs2YAwlU+qs8WPXa8oy7fvbxsy16yaMyFn9BHXZI9sMnxZiPSyMPDccKLYGn10NEMnj
	7utPRsetX26cs7P3H5Bi4=
X-Received: by 2002:a05:7301:578b:b0:387:48ee:d9e with SMTP id 5a478bee46e88-389fc912a83mr453459eec.6.1797069922859;
        Sat, 12 Dec 2026 02:05:22 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:22 -0800 (PST)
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
Subject: [PATCH 15/30] ALSA: es1968: remove gameport support
Date: Sat, 12 Dec 2026 02:02:20 -0800
Message-ID: <20261212100235.42454-16-enelsonmoore@gmail.com>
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
it from the es1968 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 -
 sound/pci/es1968.c                         | 68 ----------------------
 2 files changed, 70 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 2fde210284db..b651f3c7318f 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -876,8 +876,6 @@ use_pm
     support the power-management (0 = off, 1 = on, 2 = auto (default))
 enable_mpu
     enable MPU401 (0 = off, 1 = on, 2 = auto (default))
-joystick
-    enable joystick (default off)       
 
 This module supports multiple cards and autoprobe.
 
diff --git a/sound/pci/es1968.c b/sound/pci/es1968.c
index b0abbea2a992..bb0a842d8e18 100644
--- a/sound/pci/es1968.c
+++ b/sound/pci/es1968.c
@@ -87,7 +87,6 @@
 #include <linux/pci.h>
 #include <linux/dma-mapping.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/input.h>
@@ -108,10 +107,6 @@
 MODULE_DESCRIPTION("ESS Maestro");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 1-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
@@ -121,9 +116,6 @@ static int pcm_substreams_c[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 1 };
 static int clock[SNDRV_CARDS];
 static int use_pm[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 2};
 static int enable_mpu[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 2};
-#ifdef SUPPORT_JOYSTICK
-static bool joystick[SNDRV_CARDS];
-#endif
 static int radio_nr[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = -1};
 
 module_param_array(index, int, NULL, 0444);
@@ -144,10 +136,6 @@ module_param_array(use_pm, int, NULL, 0444);
 MODULE_PARM_DESC(use_pm, "Toggle power-management.  (0 = off, 1 = on, 2 = auto)");
 module_param_array(enable_mpu, int, NULL, 0444);
 MODULE_PARM_DESC(enable_mpu, "Enable MPU401.  (0 = off, 1 = on, 2 = auto)");
-#ifdef SUPPORT_JOYSTICK
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable joystick.");
-#endif
 module_param_array(radio_nr, int, NULL, 0444);
 MODULE_PARM_DESC(radio_nr, "Radio device numbers");
 
@@ -526,10 +514,6 @@ struct es1968 {
 
 	u16 apu_map[NR_APUS][NR_APU_REGS];
 
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
-
 #ifdef CONFIG_SND_ES1968_INPUT
 	struct input_dev *input_dev;
 	char phys[64];			/* physical device path */
@@ -2382,54 +2366,6 @@ static int es1968_resume(struct device *dev)
 
 static DEFINE_SIMPLE_DEV_PM_OPS(es1968_pm, es1968_suspend, es1968_resume);
 
-#ifdef SUPPORT_JOYSTICK
-#define JOYSTICK_ADDR	0x200
-static int snd_es1968_create_gameport(struct es1968 *chip, int dev)
-{
-	struct gameport *gp;
-	struct resource *r;
-	u16 val;
-
-	if (!joystick[dev])
-		return -ENODEV;
-
-	r = devm_request_region(&chip->pci->dev, JOYSTICK_ADDR, 8,
-				"ES1968 gameport");
-	if (!r)
-		return -EBUSY;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	pci_read_config_word(chip->pci, ESM_LEGACY_AUDIO_CONTROL, &val);
-	pci_write_config_word(chip->pci, ESM_LEGACY_AUDIO_CONTROL, val | 0x04);
-
-	gameport_set_name(gp, "ES1968 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = JOYSTICK_ADDR;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void snd_es1968_free_gameport(struct es1968 *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_es1968_create_gameport(struct es1968 *chip, int dev) { return -ENOSYS; }
-static inline void snd_es1968_free_gameport(struct es1968 *chip) { }
-#endif
-
 #ifdef CONFIG_SND_ES1968_INPUT
 static int snd_es1968_input_register(struct es1968 *chip)
 {
@@ -2556,8 +2492,6 @@ static void snd_es1968_free(struct snd_card *card)
 	snd_tea575x_exit(&chip->tea);
 	v4l2_device_unregister(&chip->v4l2_dev);
 #endif
-
-	snd_es1968_free_gameport(chip);
 }
 
 struct ess_device_list {
@@ -2773,8 +2707,6 @@ static int snd_es1968_probe(struct pci_dev *pci,
 			dev_warn(card->dev, "skipping MPU-401 MIDI support..\n");
 	}
 
-	snd_es1968_create_gameport(chip, dev);
-
 #ifdef CONFIG_SND_ES1968_INPUT
 	err = snd_es1968_input_register(chip);
 	if (err)
-- 
2.43.0


