Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E730E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkMNu5Fj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhtQ4kNmz3c7d;
	Sat, 12 Dec 2026 21:06:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069998;
	cv=none; b=Y7MbJ+8jsowoKqo7sHtIzcAyZmr1surqBxiQX6xDcn0KzCUUAvgdoBc6SuDRHKWPp7ue44Y2PVR78pZ52LqXSodFu6eMt/hG0sa/Uf4uf7vrLJAJQs8Of5KwKoo/riWFUomqcROMqjzn34lrBXpXsHNTIWlCXJuNWhx8CIJyPAkbmdLcGHwIutR/ZPZT/2vfoGBBPXu8S/jfvqNz91VLO4BVoIDcfXn5JaG/Pi8njn/Fc0FOQRkVt+luJOi9KadBd9YxsPALYSQxzOYg43wakvxHz2yRsBxWBtTttHiQ6aXuoQ0QGLrczf0IvM8xd3pQBEb3NcrQo55EqCaUV2a+0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069998; c=relaxed/relaxed;
	bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=aY+uQw3fjjZoYW6BE3tPGMnrRkwDljU5wxeeY+CxWeD4bc60pzgCd8JLlR7Wa81F7hYLgm2KXip2krI7kzkTasUsunUbxrvrOKIJaVrtyPuOpsu73PUFOlUE5wBXA0aKlb3BOoJjIcF4ibyOA7THPIxtRLBT6QBusvNm7PxvMJZc3WaR5NE5TP8yLLGvNEiX0n3dIdk5L8MyL4mZIzr1Wwmdnrjw8t1TBXD8VJT6O+abGesN/ltR3yAh1tqPp/JIBw4V216Z//gIsw2dC4uSJMf7mBhHApe/Jb1aKxcWIhDDW+XQogL1KaM6tFBDoQa5rsU91Wu5K+nDIQU/rvaGaw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkMNu5Fj; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::a; helo=mail-dy2-x0a.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkMNu5Fj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::a; helo=mail-dy2-x0a.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x0a.google.com (mail-dy2-x0a.google.com [IPv6:2607:f8b0:4864:36::a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhtQ0CDnz3c7R
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:06:37 +1100 (AEDT)
Received: by mail-dy2-x0a.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso133732eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069996; x=1797674796; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
        b=WkMNu5FjOQSzUYVNYfuF0NVlnSWR7lZ9wV/7F08+LQLExjTbAicjlvCgDDRp7+AYlm
         M9pemRDsGywhaONnQgo2As1S8pHV8+fyKph10dJIgjkGlB4C1Qa9C1suH/TdFrjWU0wt
         ls7GOJfP05iyMEu18XEoAHsJj/nFI/VWckt0gQej1/wIGRaYwYsZxcvHDIkPRLoqsQi9
         O2Ya63aqMANB0TYCObjAhGayQyBGbxAoxUFSlz3czDY1AB81OYvT5YHodrQruzSattKx
         8LOY6xwnSun0vv+AujSuzYq89cz1ze3x+htzlUa3mjyeDOxH4NGKKXBgyr3nzS0uQebu
         NVHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069996; x=1797674796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
        b=xgg/NxyeGp+iwjhqY0JCh8mzUaeptdqmSXO6ozEL+m6yQausQztbrZuab7usYuw0dV
         P7My0sMfzxoSEW8eafPnZX5BIzTf9wKVECDUyE/8HRXs6mYafRL2ZYYIxc4KCJBUbQcG
         K+xnMJ9NSa8ecNY6TwmL/19ugO4siKbE8v++Kgz0c3Dy4kp+XOXzDmUNG8IRg03f8Mjb
         F3YaitcXVX2JX6GYAQQLqtziwXR7sGInirjVaK7EB5KJ3Kmm2jn3iVwKO/glyha4qqyK
         MeV47RNyCYRCWzi7zceQ6ijemLHvMjR5Mup51c3i1wayYzU/jaQ2nZSpI8msaj4wYgOW
         YFAw==
X-Forwarded-Encrypted: i=1; AL+hErFxSgXLG/Atf6tSCZCa78VUQ5yPzcBcGdxeWa179HMO+8qFD7/Z48VnjLFeMJMSJ0jAlL589uPK/JIwXH0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHqdJY4M8HLsLZ6tAjRzBJ6fDR9BDZFl+a/D+o3rTp+0VWK+ihF
	WEKodENqrKAG2MAPE5NhInxpMRx/4rLQj1sFPLm2d+FwusIdzlFr3S0T
X-Gm-Gg: AZFdTZdxxc5W5JzHBtxxyAkfnBREeEnNH/X2skQn3Y21834Pp/A7POkD4i1JnVQ/KkQ
	v418dst7BnU3TqspRSyGR3tKhjk0vcEy5bjaa2mG7sz+L+h91zvqrZPx4sw4R3l9n2g8nDsswYF
	i4VYwbs5fe7DJ5x5IGEvN/8geCZ4TzLpJ5vqy0RlQlMCwKJEAoL1bjD7XDL/3O/kXXIXB+F90eR
	E6X2+ZOdrUGvC2rBV++2LyzDfiGhl6lQ0n8cc+QiZKg5CrvSytHNaN+tA3hSswu5Do/MV62YQda
	gc48t5xDmT5Afz9l8S7Jj9RAO249jxqzZEv/26T+7Shxf9q+oje8Xb4vYV9uui90l3fBV5mMRh6
	oBj6JIhyuuL1UNljv/dtEFfiC61OKttqlzS7hRiLkrYUCfv/Pn8VK+4V6Tak9Sdmwpidf8UZ8iB
	QqjHfW538DAKSAlMWyHac3ecOWxS5rYYzxORozb7FDP5FPvRcOoxeMl2ULzlAU32rhYyGTy7iYr
	bvIgTmZ18uBSo/YdLqMuJx7MVQuOj42FE7eV2kzuCbltxDUfMzZ+qgJr3Gks2yZIK1Gvly4m1TH
	PRm40WaRwGYf/kid455FZo2cQC0wIIdA7otiFKudLJCFSaAFFeo6QkipivZmMNedHPvRzodSndO
	0c/zCe+xQwwPa/zryguSzxNmOdMGpEUG55GZUJmznZoDIBFKilMWUeAnx8vP09HLW0ZICmZ7xjx
	Jwb/d1xehxW8iKES8ym9Y=
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr1525547eec.16.1797069995806;
        Sat, 12 Dec 2026 02:06:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:35 -0800 (PST)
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
Subject: [PATCH 23/30] ALSA: sscape: remove gameport support
Date: Sat, 12 Dec 2026 02:02:28 -0800
Message-ID: <20261212100235.42454-24-enelsonmoore@gmail.com>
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
it from the sscape sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 sound/isa/sscape.c                         | 10 +---------
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index a18f496a782f..920443d1cf2b 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2020,8 +2020,6 @@ dma
     DMA # (PnP setup)
 dma2
     2nd DMA # (PnP setup, -1 to disable)
-joystick
-    Enable gameport - 0 = disable (default), 1 = enable
 
 This module supports multiple cards.
 
diff --git a/sound/isa/sscape.c b/sound/isa/sscape.c
index 9b615b588cdf..500e1eecf9fb 100644
--- a/sound/isa/sscape.c
+++ b/sound/isa/sscape.c
@@ -41,7 +41,6 @@ static int irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 static int mpu_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 static int dma[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
 static int dma2[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
-static bool joystick[SNDRV_CARDS];
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index number for SoundScape soundcard");
@@ -67,9 +66,6 @@ MODULE_PARM_DESC(dma, "DMA # for SoundScape driver.");
 module_param_hw_array(dma2, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma2, "DMA2 # for SoundScape driver.");
 
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable gameport.");
-
 #ifdef CONFIG_PNP
 static int isa_registered __ro_after_init;
 static int pnp_registered __ro_after_init;
@@ -143,7 +139,6 @@ struct soundscape {
 	struct snd_wss *chip;
 
 	unsigned char midi_vol;
-	bool joystick;
 	bool midi_enabled;
 	struct device *dev;
 };
@@ -168,7 +163,6 @@ static void sscape_store_settings(struct soundscape *sscape, int dev)
 	sscape->mpu_irq = mpu_irq[dev];
 	sscape->dma1 = dma[dev];
 	sscape->dma2 = dma2[dev];
-	sscape->joystick = joystick[dev];
 }
 
 /*
@@ -706,7 +700,7 @@ static unsigned get_irq_config(int sscape_type, int irq)
 
 /*
  * Program the SoundScape's board-specific routing and enable the
- * codec path using the resolved IRQ, DMA and joystick settings.
+ * codec path using the resolved IRQ and DMA settings.
  */
 static int sscape_configure_board(struct soundscape *sscape)
 {
@@ -740,8 +734,6 @@ static int sscape_configure_board(struct soundscape *sscape)
 
 		mpu_irq_cfg |= mpu_irq_cfg << 2;
 		val = sscape_read_unsafe(sscape->io_base, GA_HMCTL_REG) & 0xf7;
-		if (sscape->joystick)
-			val |= 0x08;
 		sscape_write_unsafe(sscape->io_base, GA_HMCTL_REG, val | 0xd0);
 		sscape_write_unsafe(sscape->io_base, GA_INTCFG_REG,
 				    0xf0 | mpu_irq_cfg);
-- 
2.43.0


