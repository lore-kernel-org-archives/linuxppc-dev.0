Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3112C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVBrlnu2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmht32kJnz3c7K;
	Sat, 12 Dec 2026 21:06:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::7"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069979;
	cv=none; b=a3Fqyy9f+fdr+p2C941LdcytrcjohDRmVK4jOe1beL/KtXVTS75arTWeSvhO+GgcLvg2h6WVk4pq4rzxbehX70AosxAJPiEy0d3e+IOcPmXxIPcj5dqqLTOwvQOh5HKpKSSmJMLEB1V9xXXsWyp04tf4C4mBLQto7XUuBVWPnFRBfnFzAiKefMPrr+4S4UVXSIooXlFlo4oeZe3Y21J/mP5QxGQhtRtT7cyJ/DzA1tCUFqh4ExqinnXUcKlUYCMZdkbL7Y9CepijAYFYUK8HlGRsMM1M5JDUsjdqEjwNVPLkwHv9pRH3QRGwrtHFUgFFnN0Bd5Oc7/rsR+jgVAirew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069979; c=relaxed/relaxed;
	bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=akS0WSpraiUQDQOmC3aTuCOE4E21Rbu6SSqswjfbU0mAK7V8LZyOqXrF78QA0ubPdW8Eoh6S5J9b0kF3KcltfEA4CpPJnQnlP4qslIeCPIKvSG+uerNLgYRQMYs1L0l36EqigK1OW6qLYkl4EIMljH28izCdW4S/eGI5G696y22Hl/a2vBivTcF1bRkY/eUut3kNa1764G8XpGQGqpSeT6TRYuDWvLNOOSAqBafY9pAPI+G2AG1AdZoi8B2GgAXqNmPLNUyxCqh5lKoJIFihItsoSLbZmqxw/9ggEj5BOmb2BUn8a4GxkQ/Ikz6Ef/bBRSJMe+UpSEpv1AbypWaj/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVBrlnu2; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::7; helo=mail-dy2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVBrlnu2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::7; helo=mail-dy2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x07.google.com (mail-dy2-x07.google.com [IPv6:2607:f8b0:4864:36::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmht24q5Fz3c78
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:06:18 +1100 (AEDT)
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-382afece6d8so578692eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069977; x=1797674777; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
        b=gVBrlnu2zaUVhLCJeydx/QFEmw4jxzejEybrzexMO1tkwuTMftxoch+fZE9ac45X7h
         V/IacjCt6n0POEZHp02dSr75/Cw/4Uzn4pgYqi4UsXR9BOG2C49AbDpLbe5k1bo+qJ/P
         bXAIdZ7rQV1//OpneYYFEImc7mx3zGE/4T4aHaVOxqxeQRNw5biikWxun9Cum6Zwxc1A
         f8R3zG82Lt1yycD3XflnAJcanH+qCwb8sFxJAcyc4QemxZ9NIUyYRbEAauIlP4rfwObA
         J5y0Z9LnXS6C12M+K7m2J0c8g98wiIXp3ds4rn+6pbJCXEiz9lUV0F/Hw/sSzvJdqYEd
         0c7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069977; x=1797674777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
        b=KQfKk7j9t74hp4/I/w89ULaAQ614k+DWn6MfKqrZQhh7zk9PvQCptOD/kZJMWAAqyF
         KP8Mnk/1qCPwIJ8Vih2EjNs7L6Vydz39BXeHnkkt7qNIfuDpgx9qjZHQhZeD5hYFLLw8
         zQI4plcxRf+UEAsQQBaJSw0mFv01X5BXzjxKqZnBkNA653cidAF3ygX32g8UdfdR6lxn
         4pcSgv/6p+hc9nufimLWYuqICdHv7gl+WVOLy2kqMRHl81o5ANgYV5sxKi+4oLpydKBd
         29E1gGpweyOg9dn1uBEbdZI/gRmGa+y8GimmGDx+JSF65IM0QKVW558s144zTE5QAoOq
         5Tmw==
X-Forwarded-Encrypted: i=1; AL+hErGelLWEt7+l0YPEjrA7OUTvc0X49FAZP9wxX/mAjVdeRCihFucI1O9Y/Bu4kS51iS1eL0m1elldWB5IwCM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z88GSQpUs/2B1QPOxWExGtRfiU9Pd90PImk8qMi65C7lHqR0VQj
	gzzvfY06LOi07eQ/3+HXL/hQum4dAtjq6mgUBaXaVJN+8CnQxVHCCxWh
X-Gm-Gg: AZFdTZfUpLVPuNzWs/bwxC+U+vG4QfTRgGVCBmedeFljYTPXZ2rFrKW4hVwlkccFAql
	uXLIYKhD8FIjhYH2hZavQRD0NH+lFVGkUMIbgzlFLXB9D38WaDmHxClyiHWh2xdvRaCGPk2XdIp
	5GPavpzVpXRGP9Y/gLDIytD+Abn4QgTcCU++Jn5IKqZ/GaOPotkDD8uA6Evp7N2LGPmrYbAEkCh
	+Bj8gsyowf0Whyaec+phUq/dZZtAWrox3bjeaW1+B95mVeTf8pXQuxs3lraNPgHoIE/JSAylEVS
	b9Du9zssJ9O4FQKwOUMlHO8Pro6k3otPsdJAvppplU277kcDNgN+yojtdMgBFYfJ8hxaJVM5Xp7
	bGCan1Jnt31w3GmO/oVLxfHzUP8eY7b77obG+rcNJc6YgNG0ZY99fJiYTPcY1WzrlWq+c8edKXD
	qTBRWR43+s77FwquFBUWNXik1hNzDqx93UYNVszDO2lbpx1P3is+u7TRSv5km7QPDIj6DhvCahA
	yEEPKGFTEmSk5ySbvo1QrrkUUc7wRS/ymGGV5+5F62TiLQkdxiCQpR9bnhagZ9DZSRtZM/R2/mz
	a6UNNZuwKctb6yJuAabN+yNO2sZXiKPnoy6sxShgoYJV/v/V0LjzqpxQ7myh0dzCPbGOBXRpsDG
	lhKbg39DE/iXoALsgzEvf4Fvl6AtTnjYSYJ1nzD0+REzdgChvUjhf7LOV90KAXHCgI4tRg+UQDl
	SyNhovNkEPuNtC/cNOIcmH
X-Received: by 2002:a05:701a:cc62:20b0:1b5:3819:f8f with SMTP id a92af1059eb24-1b621bdc3damr880395c88.36.1797069976574;
        Sat, 12 Dec 2026 02:06:16 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:16 -0800 (PST)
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
Subject: [PATCH 21/30] ALSA: sc6000: remove gameport support
Date: Sat, 12 Dec 2026 02:02:26 -0800
Message-ID: <20261212100235.42454-22-enelsonmoore@gmail.com>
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
it from the sc6000 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 sound/isa/sc6000.c                         | 10 +++-------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 9290b8c451fc..a18f496a782f 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1998,8 +1998,6 @@ mpu_irq
     MPU-401 IRQ # (5,7,9,10) ,0 - no MPU-401 irq
 dma
     DMA # (1,3,0)
-joystick
-    Enable gameport - 0 = disable (default), 1 = enable
 
 This module supports multiple cards.
 
diff --git a/sound/isa/sc6000.c b/sound/isa/sc6000.c
index f75533fe03a4..7075ac2aad41 100644
--- a/sound/isa/sc6000.c
+++ b/sound/isa/sc6000.c
@@ -40,7 +40,6 @@ static long mpu_port[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 						/* 0x300, 0x310, 0x320, 0x330 */
 static int mpu_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;	/* 5, 7, 9, 10, 0 */
 static int dma[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 0, 1, 3 */
-static bool joystick[SNDRV_CARDS] = { [0 ... (SNDRV_CARDS-1)] = false };
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index value for sc-6000 based soundcard.");
@@ -60,8 +59,6 @@ module_param_hw_array(mpu_irq, int, irq, NULL, 0444);
 MODULE_PARM_DESC(mpu_irq, "MPU-401 IRQ # for sc-6000 driver.");
 module_param_hw_array(dma, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma, "DMA # for sc-6000 driver.");
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable gameport.");
 
 /*
  * Commands of SC6000's DSP (SBPRO+special).
@@ -365,7 +362,7 @@ static int sc6000_init_mss(struct device *devptr,
 
 static void sc6000_hw_cfg_encode(struct device *devptr, u8 *cfg,
 				 long xport, long xmpu,
-				 long xmss_port, int joystick)
+				 long xmss_port)
 {
 	cfg[0] = 0;
 	cfg[1] = 0;
@@ -378,8 +375,7 @@ static void sc6000_hw_cfg_encode(struct device *devptr, u8 *cfg,
 	if (xmss_port == 0xe80)
 		cfg[0] |= 0x10;
 	cfg[0] |= 0x40;		/* always set */
-	if (!joystick)
-		cfg[0] |= 0x02;
+	cfg[0] |= 0x02;		/* disable gameport */
 	cfg[1] |= 0x80;		/* enable WSS system */
 	cfg[1] &= ~0x40;	/* disable IDE */
 	dev_dbg(devptr, "hw cfg %x, %x\n", cfg[0], cfg[1]);
@@ -394,7 +390,7 @@ static void sc6000_prepare_board(struct device *devptr,
 	sc6000->config = sc6000->mss_config |
 			 sc6000_mpu_irq_to_softcfg(mpu_irq[dev]);
 	sc6000_hw_cfg_encode(devptr, sc6000->hw_cfg, port[dev], mpu_port[dev],
-			     mss_port[dev], joystick[dev]);
+			     mss_port[dev]);
 }
 
 static void sc6000_detect_old_dsp(struct device *devptr,
-- 
2.43.0


