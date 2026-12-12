Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13648606A325
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bo3DHvsz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhtY5c13z3c7q;
	Sat, 12 Dec 2026 21:06:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797070005;
	cv=none; b=IuEVxyx6EfU1xvPoyjTS5M69gx9yUg3OKv5zYgtxL0n8BQe7LtUAYbRrVLBH1cIcng3Q2R2gF62RIFneCVib4VjJjtWiBlRJ9F/BvR5ckin6mbGoEs9ymykc05eVWej3D5AikWEAi4KeuuZohYDkG7Gco53HEv8ZB/ng7vsm1dOeNCHWQWuecjkS+ck8SZf3on/KWl8Kh5F+3MH5H+b8j9clXE2XORGoq/iX/983IajMrKfqHI4PS3X7uG2Vqok/I4cMeIXJjxAjypDehgrhQQnG9M2aK3kGw4rjO9Bu0T6OaCx1BYEth1O2Tbprr6Q+lB5J0emnW1pcnJVk78f+Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797070005; c=relaxed/relaxed;
	bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Z6j65PiYDSPk8R7qdQoNkj/jZjFMv5E4tBWrx/E4XoV2J9HSAlJEvubZ+j4ha98at5WmuT+35dClWq6Cj7ZGFkVH8jWsw/PBglUVBr+DNRGEBv1YT6tSBh8A4eku90KvxB9FVuL2wLabpIg3S/Ixd3NOX0ryvP+yWKVXIsUlSKRkRWZDBnpnQaLuEu/QIBHvJdOgKYuMXBdyJ6SLOwlHUQr+cWX2YUESUBTdTOfrW4gLOMsvkuo/xaJ2jNx/fKW2hqXbsY+OksUsKXyX8dMhWe/01xtQIxD2qcVJoDYt2vmtlXdFzMkAw6TRvwemVOTBGLsIBqj0ORc2LmZ81ItLQg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bo3DHvsz; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::1; helo=mail-dy2-x01.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bo3DHvsz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::1; helo=mail-dy2-x01.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x01.google.com (mail-dy2-x01.google.com [IPv6:2607:f8b0:4864:36::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhtY1MN1z3c7p
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:06:45 +1100 (AEDT)
Received: by mail-dy2-x01.google.com with SMTP id 5a478bee46e88-38753d0732aso604956eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070003; x=1797674803; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
        b=Bo3DHvsz1WdHrsGPBGIBTelFaQH/MNTzJ7NddXAEr0SBx8j1IXsvo+WzTZfSj6zgZX
         maRvpEPAMA1N3Xtce7IgFZGQITC5qYFpHUbAtUKwTYj9Gd2S9umid1MixKh/caytRRXm
         MIeqhKHaKRTtJ2nhoTNR1pHwGPBFxz9BbtXc9Ytujj7f63MrSS89rDwjNjbYcPEpRjaQ
         OAB98cyP4ex4mYxkyQVFZARj+kvw7yYvHS0DX8HBrfS2LILhZe6HL9AN7V/Jo9e9jG6j
         WNWQj42QjFCnc2Yw1Q5mc4Lo7BEO7CRRDBgo2sKsGcuMlUmdker3UXPWs4UO+l4O2jHh
         4eMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070003; x=1797674803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
        b=xayARUvgy1dZ5QDIvqEMj6SSsUJArWXUsgqaDZKGd750s8C38G0GHfqIIu90FSZiCk
         ngkBwyohFzfslQ4ysEbUYxf9BdwWW2T+hSAR1qL1XdCh1u09aolUpSWEMMpmiEvZTRty
         iXCejpP78ChhQGa3GoK5cm6TO8uqT6DivnyLcAnJK3qDo8b3wT/ivgMXM4485zynfiEJ
         x2XbBfcpLHIRfSpPVCoFyuoq6ngf6sZtsQ/MCFQAMW5kVh8XZ0O2AVXMjVpHUKqp7rq5
         /RoKprZFiiuK4alJtG662KUDvLje1cpg/wiGuVb6bJ/EoPYSWL81RiuJ9qvO3+b0Oq5r
         zU8g==
X-Forwarded-Encrypted: i=1; AL+hErF43x7gnKOqQbVHwFkPT5Y5vUeSb3SkGRBHzcxxu3dsmKllCjg+jYhcYUbDvxh3CHY2WAso5cne/gMmrnI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/5aBovS7IpexJd6hUIsVVk+dSQcCbxm6pgy0ygrCH6UDMh53LA
	yRVfWsx/JyM9BA3IeJoir6Lq3tnFUGWGdQEdiqbyAZxnmOQY2Gb2JCHi
X-Gm-Gg: AZFdTZeaeNMq/vQuyjpu0GlFtRNzlUpXMSC0mKhTNBqtMiQ8/uC4K6mJYTc2Ej4YYV2
	wzXLjS6epZE/3CQrzwqMRsLM5MG89KtLuMRFS9nRAzVFLQXec6wUr/DEC3SVhJOUmLEKbTG2eUr
	YdZzLYtYJA4HMm26OdMcLskIUTAj256AIblktnZg2yOC8Aozv29B3z6oLuBG540fQSgRi4eadlN
	zbuDhqPm9VldSNa9skHNVpN7InK88zXGeVt5TCcF0nQgvTcnO6hMVDYnE9chmfmN0poEMCJdkt4
	MIXdSXfPCfJSsRurHkDbA7M9HcnKhFXRmEsWKmP6f/BzcKKYfpacSThT34p0h4i4CsHg8278Np6
	dqa3BfdZa1DKeUcgha5aJVmln+n5cbqDdBbv1hUhuysA3emcuJRj81ro3tUtgzCCCZM3I2JmC0t
	p2Q0283zYia0fkMTwupzFs2MPalvrUOSAwSmepov8CwsX4XSlXBNgmVCcbbeyv4R9PCrhr8Ujvk
	37UQvzqzZ7KtcDonRE7P3RVDoeQcqDM2xEJ0tkJmcJhc+jL3xdvyTwWXe3PJLmIPKrhOkJDK8qg
	UM+yAAaTuTVgAD3D2VDQC7ZH/f9yCuGTekfoBnHYHC0PuulstshvRaFKruY7CM/EfYH/WXwbnxy
	OMNSFtPadH8H+YUI/q3YxGW7IgiS7PQX8aP3ZaR6lA2yO8z33UigFO/ljiGh74tuOFGKuymdwBY
	Q6Bn6D+G2W12jPrrqFOTw=
X-Received: by 2002:a05:701a:6985:10b0:188:e51:e86a with SMTP id a92af1059eb24-1b6251617a1mr289187c88.2.1797070003036;
        Sat, 12 Dec 2026 02:06:43 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:42 -0800 (PST)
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
Subject: [PATCH 24/30] ALSA: trident: remove gameport support
Date: Sat, 12 Dec 2026 02:02:29 -0800
Message-ID: <20261212100235.42454-25-enelsonmoore@gmail.com>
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
it from the trident sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/trident/trident.c      |   2 -
 sound/pci/trident/trident.h      |   3 -
 sound/pci/trident/trident_main.c | 103 -------------------------------
 3 files changed, 108 deletions(-)

diff --git a/sound/pci/trident/trident.c b/sound/pci/trident/trident.c
index 8dcbd022ca1f..e6611eeb06ff 100644
--- a/sound/pci/trident/trident.c
+++ b/sound/pci/trident/trident.c
@@ -128,8 +128,6 @@ static int snd_trident_probe(struct pci_dev *pci,
 			return err;
 	}
 
-	snd_trident_create_gameport(trident);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
diff --git a/sound/pci/trident/trident.h b/sound/pci/trident/trident.h
index ed2d4eecc704..da91f8e2a6d0 100644
--- a/sound/pci/trident/trident.h
+++ b/sound/pci/trident/trident.h
@@ -392,8 +392,6 @@ struct snd_trident {
 	struct snd_kcontrol *ctl_cvol;	/* center volume */
 
 	spinlock_t reg_lock;
-
-	struct gameport *gameport;
 };
 
 int snd_trident_create(struct snd_card *card,
@@ -401,7 +399,6 @@ int snd_trident_create(struct snd_card *card,
 		       int pcm_streams,
 		       int pcm_spdif_device,
 		       int max_wavetable_size);
-int snd_trident_create_gameport(struct snd_trident *trident);
 
 int snd_trident_pcm(struct snd_trident *trident, int device);
 int snd_trident_foldback_pcm(struct snd_trident *trident, int device);
diff --git a/sound/pci/trident/trident_main.c b/sound/pci/trident/trident_main.c
index fa8d7f271eaf..eaf2d5427dd5 100644
--- a/sound/pci/trident/trident_main.c
+++ b/sound/pci/trident/trident_main.c
@@ -19,7 +19,6 @@
 #include <linux/pci.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
-#include <linux/gameport.h>
 #include <linux/dma-mapping.h>
 #include <linux/export.h>
 #include <linux/io.h>
@@ -3056,107 +3055,6 @@ static int snd_trident_mixer(struct snd_trident *trident, int pcm_spdif_device)
 	return err;
 }
 
-/*
- * gameport interface
- */
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-static unsigned char snd_trident_gameport_read(struct gameport *gameport)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-	return inb(TRID_REG(chip, GAMEPORT_LEGACY));
-}
-
-static void snd_trident_gameport_trigger(struct gameport *gameport)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return;
-	outb(0xff, TRID_REG(chip, GAMEPORT_LEGACY));
-}
-
-static int snd_trident_gameport_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-	int i;
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	*buttons = (~inb(TRID_REG(chip, GAMEPORT_LEGACY)) >> 4) & 0xf;
-
-	for (i = 0; i < 4; i++) {
-		axes[i] = inw(TRID_REG(chip, GAMEPORT_AXES + i * 2));
-		if (axes[i] == 0xffff) axes[i] = -1;
-	}
-        
-        return 0;
-}
-
-static int snd_trident_gameport_open(struct gameport *gameport, int mode)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	switch (mode) {
-		case GAMEPORT_MODE_COOKED:
-			outb(GAMEPORT_MODE_ADC, TRID_REG(chip, GAMEPORT_GCR));
-			msleep(20);
-			return 0;
-		case GAMEPORT_MODE_RAW:
-			outb(0, TRID_REG(chip, GAMEPORT_GCR));
-			return 0;
-		default:
-			return -1;
-	}
-}
-
-int snd_trident_create_gameport(struct snd_trident *chip)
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
-	gameport_set_name(gp, "Trident 4DWave");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-
-	gameport_set_port_data(gp, chip);
-	gp->fuzz = 64;
-	gp->read = snd_trident_gameport_read;
-	gp->trigger = snd_trident_gameport_trigger;
-	gp->cooked_read = snd_trident_gameport_cooked_read;
-	gp->open = snd_trident_gameport_open;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static inline void snd_trident_free_gameport(struct snd_trident *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-int snd_trident_create_gameport(struct snd_trident *chip) { return -ENOSYS; }
-static inline void snd_trident_free_gameport(struct snd_trident *chip) { }
-#endif /* CONFIG_GAMEPORT */
-
 /*
  * delay for 1 tick
  */
@@ -3583,7 +3481,6 @@ static void snd_trident_free(struct snd_card *card)
 {
 	struct snd_trident *trident = card->private_data;
 
-	snd_trident_free_gameport(trident);
 	snd_trident_disable_eso(trident);
 	// Disable S/PDIF out
 	if (trident->device == TRIDENT_DEVICE_ID_NX)
-- 
2.43.0


