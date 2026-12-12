Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DEE606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gA70tEJx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhry09ZSz3c4y;
	Sat, 12 Dec 2026 21:05:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::7"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069921;
	cv=none; b=bSJZUdMSWprRh9NOd66UFGclKKsayj8CiVgG1z4pv7PKK6AZ4WjSrGhR0XQikXj6ed/wntvqhdvpbagWqvZaB81ZwGAGYovLJNsGtHIVrUmA87T0BAKHMFNl8WM/4nGWUZju17QVMK4WLe7THCds5Itqo5fY9tlNYxoPCIzEMBQ4T2NeFV1wwTvDsJILFX6bq5v9V2bWpnGHgh2OJqyqC9cizIBFugFzFnjqHSnMi63139q8ryWixulyk1rsL7tsfvuCvcd51cepiQGhPbUAfdetGkgbRNuU6n7iuD7zqlxmJTHmGDrhriWKmVLZVhfe5y5cUU0psrEPykIhycAXsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069921; c=relaxed/relaxed;
	bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZZbKJFazXvSTiI8OYvBV2xgH1itzgWtvpm0cBUavBEyFvlRnUB2mk48LL9ylaMUupND4z34klWlth1Uu8XeQBAL3C4s2LoS+XKWXlPnNePRoUm/mYEmB1+zLxhoofgxBuE0SUREVINceBJDRrzN8yrG480tTb+d6pF/wEoQPoxu3LEW7CssyT4ydrMfRCoXfMW8jm+NqGk6geIZFiVYOCGNWb2s8thsOuJz4cACWPgJx78KcLDsA3C6goPZLjH89ggxD99BYnS09x7R1CT7k5d168vq1Si4DXFPCznj2yMAVLhVWcnTxAhhwajGRXeQxZgqpSAYZqgt9J/EQ8MTCvQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gA70tEJx; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::7; helo=mail-dy2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gA70tEJx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::7; helo=mail-dy2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x07.google.com (mail-dy2-x07.google.com [IPv6:2607:f8b0:4864:36::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhrx2whwz3c4v
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:05:21 +1100 (AEDT)
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-382afece6d8so578221eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069919; x=1797674719; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
        b=gA70tEJx/gbYN7J9gxcpMpUNJRVRuAJ+oRlGs1FE9Ratj1P1LlcKKyyjUaCLT89Qer
         CsIokAU0oVsH+7sCuNBgPEdDE9bcr2oridfB83JedJ0RSi243MDkyUx38YLphuoI5AB+
         BNDn8CYZgrH/YIEtsThL0kyFAlFG9DAOGzfTX5za4r1RL0GwoZ6bBT2Iognw3fCMzkWs
         rsZ+AjLbALbmJua+NJiOuWDuNdlylkzuialL/3jzQcxofGwkpWgmHPjdnxTfYAO40La0
         fMufWMAYLYsaqHWsrWKPZo6ChauINnzjRVIMUtAzIT1+gjUELGTZeD/ddzWUIWA1Mgvp
         wrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069919; x=1797674719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
        b=qf/u60vKsZ8Rkrp1JuYx98S5phLTgI2n+l6nb9XIEsm5zt3oARuRO/GOAD8/nvFBui
         txt/54mve1hd9hLjOKaEHLGixmgOUDQCzEAYKc3WEfQtsPtXPNzpjs/dGxT2mND0ACSY
         f+YPR1uagJqTjms/eELgeSICWvPmcIsl6/9/9A2gNeadF7MoYyWvNMY/WxZZQFdlSsnB
         B+x8Uu+/zIy03FHc9xPXwfCsl89cSZ7ynALmQyCmMMi700nFnG7EBkrfBjZQHtE3DKpd
         s28BD3XKskc+BndgBYq7OtygSbYyFDv3juzUpyvkkqPOvHSWtgNbGTgqtZAA33fOO+rV
         76Gw==
X-Forwarded-Encrypted: i=1; AL+hErH10ZhC8+Oda51JLI3+L9AbBZ5VhCeSeN4eqvjwIV063oFF/3UdWFrqSGme94D1T5+PMttzrCmNW0Ud4PY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z88F70hGnJqSJKw055yzUVHL7Xll+49oIHknfOreCefPdyKH6NB
	/YGhQcpK/XGbsNC/bicyxi2suS1yIf1NyOguIc/jZeMeH8912aBvnNMo
X-Gm-Gg: AZFdTZe/vrGpNV1WKUC9F+s0rZXGjow5DPYAd6nSNRkKoYnW3O/eFxBtWB4yK0DIw0T
	gWjGTCcmjClqLa52v3aU/bXo4/uX07EcLJjD4RJiLiS+w9G8ZslAHhIFx2xv/4aAne9ZEuIJnVD
	nCF+SvgUHGMZnbxuNTw08OGZij0F1fn+gB+ArdbDQippXAII8xA3+M3uyPyofvTXWxdsCGGfD42
	IOWZrZ3pNuYCQwPIFKijdOMkoFKo6LVtQRZIrFqdeVUS5/dgaOZy5wfZrj1Bv49nk5ZPhMD0QgC
	+GuKdO7sJaN/076SLovLlD08teCv4jI5+/ULSo/qoFcqmYN/hr0FWN3ED9cxV40x2CAWgQw/Ldr
	R6tV8TiDktj/lvlA5QVai5iOwVEv/0hjpC2HObgoFxDxcHysQL/lTd9+PUk18qcCCEm30ESNN8/
	xQp7eac3VLIm/TX1ZZHMiiVi+5tLisAhiLqwN2LxqvT5MabK8hlXkej4PlRMaGLRWehPJ4A36FD
	7dzGkj6Erz0qcj/Tl9g6LtZtlxgV90mW7lSKwzwc006FdplMxjWqYeQLb+DWosOohVL/Zhxzhy6
	/0kbtAyjrLdCZumyLn5s9lY2q2dbmcaMFFuXEIGJYU2ZfocH9WBp5GgE3/RhmV003Y2gt5Knxd5
	w6rkCYv4h7UTFe1HK+omMHcymec2vsMFGH8zO+F+XEJAbZ6qlMLHQBp05lLERiIvN6S7P/mBrQv
	6/mowECRW4REVxzzmiaeU=
X-Received: by 2002:a05:7022:b15e:10b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b621b86ebcmr917565c88.17.1797069919154;
        Sat, 12 Dec 2026 02:05:19 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:17 -0800 (PST)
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
Subject: [PATCH 14/30] ALSA: es1938: remove gameport support
Date: Sat, 12 Dec 2026 02:02:19 -0800
Message-ID: <20261212100235.42454-15-enelsonmoore@gmail.com>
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
it from the es1938 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/es1938.c | 52 ++--------------------------------------------
 1 file changed, 2 insertions(+), 50 deletions(-)

diff --git a/sound/pci/es1938.c b/sound/pci/es1938.c
index a612368fd0b1..ec6af45102f5 100644
--- a/sound/pci/es1938.c
+++ b/sound/pci/es1938.c
@@ -36,7 +36,6 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/delay.h>
 #include <linux/dma-mapping.h>
@@ -53,10 +52,6 @@ MODULE_AUTHOR("Jaromir Koutek <miri@punknet.cz>");
 MODULE_DESCRIPTION("ESS Solo-1");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
@@ -181,7 +176,6 @@ struct es1938 {
 	unsigned long sb_port;
 	unsigned long vc_port;
 	unsigned long mpu_port;
-	unsigned long game_port;
 	unsigned long ddma_port;
 
 	unsigned char irqmask;
@@ -213,9 +207,6 @@ struct es1938 {
 	spinlock_t mixer_lock;
         struct snd_info_entry *proc_entry;
 
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 	unsigned char saved_regs[SAVED_REG_SIZE];
 };
 
@@ -1452,40 +1443,6 @@ static int es1938_resume(struct device *dev)
 
 static DEFINE_SIMPLE_DEV_PM_OPS(es1938_pm, es1938_suspend, es1938_resume);
 
-#ifdef SUPPORT_JOYSTICK
-static int snd_es1938_create_gameport(struct es1938 *chip)
-{
-	struct gameport *gp;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "ES1938");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = chip->game_port;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void snd_es1938_free_gameport(struct es1938 *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_es1938_create_gameport(struct es1938 *chip) { return -ENOSYS; }
-static inline void snd_es1938_free_gameport(struct es1938 *chip) { }
-#endif /* SUPPORT_JOYSTICK */
-
 static void snd_es1938_free(struct snd_card *card)
 {
 	struct es1938 *chip = card->private_data;
@@ -1495,8 +1452,6 @@ static void snd_es1938_free(struct snd_card *card)
 	if (chip->rmidi)
 		snd_es1938_mixer_bits(chip, ESSSB_IREG_MPU401CONTROL, 0x40, 0);
 
-	snd_es1938_free_gameport(chip);
-
 	if (chip->irq >= 0)
 		free_irq(chip->irq, chip);
 }
@@ -1530,7 +1485,6 @@ static int snd_es1938_create(struct snd_card *card,
 	chip->sb_port = pci_resource_start(pci, 1);
 	chip->vc_port = pci_resource_start(pci, 2);
 	chip->mpu_port = pci_resource_start(pci, 3);
-	chip->game_port = pci_resource_start(pci, 4);
 	/* still use non-managed irq handler as it's re-acquired at PM resume */
 	if (request_irq(pci->irq, snd_es1938_interrupt, IRQF_SHARED,
 			KBUILD_MODNAME, chip)) {
@@ -1541,8 +1495,8 @@ static int snd_es1938_create(struct snd_card *card,
 	card->sync_irq = chip->irq;
 	card->private_free = snd_es1938_free;
 	dev_dbg(card->dev,
-		"create: io: 0x%lx, sb: 0x%lx, vc: 0x%lx, mpu: 0x%lx, game: 0x%lx\n",
-		   chip->io_port, chip->sb_port, chip->vc_port, chip->mpu_port, chip->game_port);
+		"create: io: 0x%lx, sb: 0x%lx, vc: 0x%lx, mpu: 0x%lx\n",
+		   chip->io_port, chip->sb_port, chip->vc_port, chip->mpu_port);
 
 	chip->ddma_port = chip->vc_port + 0x00;		/* fix from Thomas Sailer */
 
@@ -1752,8 +1706,6 @@ static int snd_es1938_probe(struct pci_dev *pci,
 		snd_es1938_mixer_bits(chip, ESSSB_IREG_MPU401CONTROL, 0x40, 0x40);
 	}
 
-	snd_es1938_create_gameport(chip);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
-- 
2.43.0


