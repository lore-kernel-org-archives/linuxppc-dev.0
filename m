Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C350606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRJ4lhKQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhtH09Djz3dJ5;
	Sat, 12 Dec 2026 21:06:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::6"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069990;
	cv=none; b=eR0vUHRHkl7299BHbLy+Zo230G+T1NCVpCRZ0mtCocXnxOWnFo7sQJAmDKw5gRF8zcVzsdhA1aE4sX7ySDfkmNTHHPdRZUjOKdAmJCuoyVT03TKH4zdhFwV5IX4f7mGN9tYFVsp6G6oZfHtmHs0X2YOrS0R2YVu8kR0xTxRNv+6fXcifoYVkYBwQrODT0RDrxd2p6QEzkyyt+GxpgU4G1v3Uloo+sjKjfneVLTwbW/qS5vazGIshlArXyZRm/JBpJCLqcUgJUUT6VHAne18Dpb80osF3kKOj6pGGHq9ordnTDrov4f47YVU6p0OH3w81AHuJquYdPmeRrHlb4Vj5Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069990; c=relaxed/relaxed;
	bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=aRqdAVf7/cStX2RD4ShFzPIXhqJZgHx5gMwHbu8SF8LD5XASG99W0AzO7MZYMRgzAauDmzyUAC+rN+Q5AU6aOEzvSN8sgoasD+t4Grv7Rv3N0gG4XKCqclJlKHk+i+PfJmZuKwnmTtzzzhiuW3FFciECht0+UGckgePrZbOKpYRy8A6/KiRR8NTVFQFrWVdGZARP2yiFXdxV9GycMNyi/qd3VoIT6gA/X69zvWU801LWFo4KxmECCCJeqRUEfvPmtL2XMo1dn9oyeMZsq4XFznV4XwuVykJgxQ3Eig60de1KMOM6Kco+woxn1l5O5XowB1CNkxpB/E2VGZke65vN9g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRJ4lhKQ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::6; helo=mail-dl2-x06.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRJ4lhKQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::6; helo=mail-dl2-x06.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x06.google.com (mail-dl2-x06.google.com [IPv6:2607:f8b0:4864:38::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhtG2y9Xz3c7R
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:06:30 +1100 (AEDT)
Received: by mail-dl2-x06.google.com with SMTP id a92af1059eb24-1b56ef9fef7so149799c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069988; x=1797674788; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
        b=jRJ4lhKQ10e3S2qF084OFm4vYsucNco3+WViDrDSxpazSKIo2bdKl/VQmC7IDKrB5P
         L8xVNxY7KU6zFq2nJvHzzf9p8Gh/Is66LLOBZds431NEndhBl2Jam+eshY7A4Ux+7uuJ
         z8hKh4vyYFXIwux1yLmwVTzwLOiM6ntGzzfjdG+172wC+ol3WR6mILW08ZM2zU8towlC
         TU/ey155T0BhhKzP2Dp+D/dDwRWrBSA0gP3I3w7cgeEyANkg9KcqPmtsXWUSI2Fae7Ny
         BR4IBseifSr87iiGxIO7QtPYVpYhFk70letIdOzJKE5zdSdFMcKLHBsmOszaIkV6cKbR
         BaLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069988; x=1797674788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
        b=XNbO47IQ0VbzhGqmSJuhemxYyGWkPEEM7cjTpCDSrhkE6S7gV3bBG1EI0zRhgyKtgP
         +iKCgni1gVOnxEcNWoD8sDR+9M8MZmqPgBMocFectOFlmEkzs2tSUFVpYkbS9W9Zjn8U
         MbnCxpHXCAtvnh6nX3ejC5U/Y7wrQHQMfNZ+BanuuOFBzsuLT80DolHy3okHvqDoyjfQ
         6grYshOu3JjY+z3UFaWfph23S8aqoKa7IhOJprzDv7pOTBp0qArOivcieWNYwW9lTMgo
         F7eEyC0AskrUe80z1Sh4VQwuU4ugCN9MrRtir31IJLHqDCjVkjVg3cvXKPj7TGBt9wi0
         e3/A==
X-Forwarded-Encrypted: i=1; AL+hErHWRdj3rpDzAzmco2yhnalXXeJAmk12OLL30raTbDMkhoCphaktvlxc+dg/Yv6KOIs2sqH12DOzlyy7IbE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8yhbkoD/EClyxfwCRuXfSPHypRJwEw/Daahy6MrtWy1gm6qK42
	IuuHsGdp6j57WBAZG5Xmb0O76YjoTcza7I5TGFrkdd37omFL3H1jbapT
X-Gm-Gg: AZFdTZevjdPEaPMk92EP0CTOL2dYOIJa/a2/JnOEL18PNz7Qk90jBrsbhUsqwIQoel1
	rfn6qmmW0S12MjZn79MbXUvFqa7x75d5k2VxEb67z9lZcjmpmIEApazDkjXhK1O4QPxO+OIB9qo
	sIQwR5Ba1HgWTe8rTCRke1dX7yF8c1EXnscXy/nKyph/tbPaFJ7juNChIqDvlsWaov7aMr6fS8T
	ACki0RfLQyvBgZWOTjvtsRP9rwjvlrI1qW8Ok6DXydjiGgZ/pz404KGSQL50VXU92hEFveSaxaq
	emYT2eZ5evJHO09FcZL+ah8fKWDhfqcvMpb1c35BgVI1nx5hY2axmf9fkay9wCk5DG8O93AjoN5
	Hzp1seYN9qHg1Tl4HYQDfA38mse/DyaaXk8uw4P5NMjGZh7Km4+gsyRmP026wIL1zpQyDBTzQ4l
	kyKvYhOnDcXe5zHI5oj3ddnkekUzXX1LZq+DXgI06SIfDdlWJ1P4giUT5QWiKJYCwSu3bf//Q4i
	OKv4DkC35LHbqktzJezymHlOzGjLk6phjp95M/hy/zl3FERY//JUbUKImjn2to+A+LyuWhWGFYh
	q52G69ah9xH9LE2BPcS4ve194WtANs89J+1U8yipzobPaaBag0hcqSOJHydMl5ttmrKFN7GP0fw
	DELoGv9U+D/f66RK3FWxVDOgd3WNOdaCbWluEl9MDd8jmqxIlzM2V6CIZyBDGutAQu16s+FSXnW
	IVW+7/AcZXwRIELpQay9nRM7dHULKcNXB838ZDzPe/
X-Received: by 2002:a05:701b:2041:10b0:1b6:1917:4c98 with SMTP id a92af1059eb24-1b62167cbefmr1175344c88.11.1797069988210;
        Sat, 12 Dec 2026 02:06:28 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:27 -0800 (PST)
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
Subject: [PATCH 22/30] ALSA: sonicvibes: remove gameport support
Date: Sat, 12 Dec 2026 02:02:27 -0800
Message-ID: <20261212100235.42454-23-enelsonmoore@gmail.com>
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
it from the sonicvibes sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/sonicvibes.c | 58 ------------------------------------------
 1 file changed, 58 deletions(-)

diff --git a/sound/pci/sonicvibes.c b/sound/pci/sonicvibes.c
index b5bb20440c6e..0af96dd242ea 100644
--- a/sound/pci/sonicvibes.c
+++ b/sound/pci/sonicvibes.c
@@ -13,7 +13,6 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/dma-mapping.h>
 #include <linux/io.h>
@@ -30,10 +29,6 @@ MODULE_AUTHOR("Jaroslav Kysela <perex@perex.cz>");
 MODULE_DESCRIPTION("S3 SonicVibes PCI");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
@@ -188,7 +183,6 @@ struct sonicvibes {
 	unsigned long enh_port;
 	unsigned long synth_port;
 	unsigned long midi_port;
-	unsigned long game_port;
 	unsigned int dmaa_port;
 	struct resource *res_dmaa;
 	unsigned int dmac_port;
@@ -220,10 +214,6 @@ struct sonicvibes {
 
 	struct snd_kcontrol *master_mute;
 	struct snd_kcontrol *master_volume;
-
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static const struct pci_device_id snd_sonic_ids[] = {
@@ -1125,54 +1115,11 @@ static void snd_sonicvibes_proc_init(struct sonicvibes *sonic)
 
  */
 
-#ifdef SUPPORT_JOYSTICK
-static const struct snd_kcontrol_new snd_sonicvibes_game_control =
-SONICVIBES_SINGLE("Joystick Speed", 0, SV_IREG_GAME_PORT, 1, 15, 0);
-
-static int snd_sonicvibes_create_gameport(struct sonicvibes *sonic)
-{
-	struct gameport *gp;
-	int err;
-
-	sonic->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(sonic->card->dev,
-			"sonicvibes: cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "SonicVibes Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(sonic->pci));
-	gameport_set_dev_parent(gp, &sonic->pci->dev);
-	gp->io = sonic->game_port;
-
-	gameport_register_port(gp);
-
-	err = snd_ctl_add(sonic->card,
-		snd_ctl_new1(&snd_sonicvibes_game_control, sonic));
-	if (err < 0)
-		return err;
-
-	return 0;
-}
-
-static void snd_sonicvibes_free_gameport(struct sonicvibes *sonic)
-{
-	if (sonic->gameport) {
-		gameport_unregister_port(sonic->gameport);
-		sonic->gameport = NULL;
-	}
-}
-#else
-static inline int snd_sonicvibes_create_gameport(struct sonicvibes *sonic) { return -ENOSYS; }
-static inline void snd_sonicvibes_free_gameport(struct sonicvibes *sonic) { }
-#endif
 
 static void snd_sonicvibes_free(struct snd_card *card)
 {
 	struct sonicvibes *sonic = card->private_data;
 
-	snd_sonicvibes_free_gameport(sonic);
 	pci_write_config_dword(sonic->pci, 0x40, sonic->dmaa_port);
 	pci_write_config_dword(sonic->pci, 0x48, sonic->dmac_port);
 }
@@ -1210,7 +1157,6 @@ static int snd_sonicvibes_create(struct snd_card *card,
 	sonic->enh_port = pci_resource_start(pci, 1);
 	sonic->synth_port = pci_resource_start(pci, 2);
 	sonic->midi_port = pci_resource_start(pci, 3);
-	sonic->game_port = pci_resource_start(pci, 4);
 
 	if (devm_request_irq(&pci->dev, pci->irq, snd_sonicvibes_interrupt,
 			     IRQF_SHARED, KBUILD_MODNAME, sonic)) {
@@ -1421,10 +1367,6 @@ static int snd_sonic_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	err = snd_sonicvibes_create_gameport(sonic);
-	if (err < 0)
-		return err;
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
-- 
2.43.0


