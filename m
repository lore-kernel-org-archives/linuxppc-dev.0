Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833D3606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pel0h+tf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhpr4ZgPz3bsT;
	Sat, 12 Dec 2026 21:03:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069812;
	cv=none; b=K0+/l0ATxyJ9bmeN6J2kORuO2nETn8N+oGT/3MjTUvKNpQRAv8FI8c3rDtMiSrkTv6OH5yYvSDCpNMCHR2gLqcEwKCHfdMqPSiY5HPc9BqFyJFtDrEDhzC2Wsu66ferOldLZCV5dFs4//EHTu/TNKNTDmCaPzVfz7q8IBa4UV6iqjSckvXLUm4NyjXyOftV46x/2eVU6pkJAmmvDMdMGlByS4e4dL//807W4kuK4e51i9PkJ2SaL+UWk1UnpPfqnMDHRdpkzF50eJ3XwkLOvFr71YzGMAuOJtiMxRU/xjAuxKa2foMtAjG0xOtBHdF2yivDh5cRc/OaGxX2J7EWD5g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069812; c=relaxed/relaxed;
	bh=4MpyOyD70p0DUT5NEc1LBWcVMN8VBe9zQhH1rtt62lg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WUk0ne1VaLbPB12P3chKxK+edmvTB4msOzKA4GWvWK8S863XHt6CVLUXcWYWNt4N2seQvprPlfk7zD92ain1nCnAC6gXcvMhlxCGL1jsxdhWSmZu/49ZsUGfr0uTUNeAujr56AZD62a78RBklSQBB2k1oWHF3vbKvj6PVqV3wietfwNpQl8CgssI3loH5nRZ7KQ+IxzbRHJhp7t1PHm80Wo+TwlWA+OnOLgBFeAc/8QhG86nkag1FTg7bdeBDnKb5/6wwEuFRVbvlGfP+ClbEYDyTyNFuQxnRNNOGVeCDgkqOonOh6Ybww+usscTmCQMe087BQfrWkSiELo0Fo/iiw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pel0h+tf; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::a; helo=mail-dy2-x0a.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pel0h+tf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::a; helo=mail-dy2-x0a.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x0a.google.com (mail-dy2-x0a.google.com [IPv6:2607:f8b0:4864:36::a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhpq2wSbz3bp7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:03:31 +1100 (AEDT)
Received: by mail-dy2-x0a.google.com with SMTP id 5a478bee46e88-389ac2a1c91so457463eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069809; x=1797674609; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4MpyOyD70p0DUT5NEc1LBWcVMN8VBe9zQhH1rtt62lg=;
        b=pel0h+tf1xB1XguUS3r3o4bFq+YLWGWtLc3xFyWU/lLnaO2jPviqx+O/xY+nVcQej3
         /6tCYzE1ER/ubpRSHJIk9o/XY1k5ZPzeY7z/UyR6IKhv3su9f8ZrfCHcygBU5IwGO1KD
         gdfNK8zznDAQZ7tzRL0DnWCVZOcT/9b7ZcEpTpQmXKHaC/K82MFI3To4rQszuhYQaI96
         jfunV6t28uZLDBzEIjh+vZzA9uzvLU1e9n7VXO+kgaPmdhaKkZCbbe6FBl88LpiDM+zr
         jlQRuJes0O0MMCgfdo5XXuk41lzJnnBv3ngMkALaQUbp2EfTtOE0tqO0D6yTvzxHDSAa
         mvSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069809; x=1797674609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4MpyOyD70p0DUT5NEc1LBWcVMN8VBe9zQhH1rtt62lg=;
        b=azsiPIQSNlzsPqc+Y+xRklFg2g5yxjDIR0B9ioZNHTZYKW83nDX+K8THobos6aa5xb
         ml5nIOx9H6Y55FUyCr9TLnlZPvyE9eDSGTZC2f4wxE/GyKyx5I8fj2xf27k7dF3J+M/m
         U2yBQ2+Yjfe60DGJARF/G/Xa3HSr1nRx5zX4ZCxQAn25eonGxVy07EVpenX9iFifcWYJ
         IzFG9DoNMfFRtnYnDAN9vWFbH3acKUfJxOIOQoEb/9B7gXuYgq39s8qFuVKnAY0GVv0a
         AGZzER1clCN04ZuXp4up9IPCAW6qjKxhNV+Gsp1YrfMbsUam/J74OpJWp+96T8HiaEP/
         N2jA==
X-Forwarded-Encrypted: i=1; AL+hErEYzYyGW37uQNcEeLwRfy3t8OskzSSl5Eurka7jl90A7cKKEqcPvnwQAlqQbE5D5tLH727bExFW63vO6ko=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9Jlj4Yvbo63nSraWbxSJoeOfvcN+1gHFGvz7UgmvHFyaEGRKME
	9Hl7D1kq3fveKhCDCYZKEZIoSvGxd+LRRreVpyt6OX8HTvj7keUI9ChG
X-Gm-Gg: AZFdTZe8IOJ3G5rQmfihJelP+IIFkvsO0l4d0mtlxG1YsX8Ss+bCrBgbqfce2pmkHNl
	CCmOPIZjbBgZCUV4+chYRgRK7mhj6nGb5Df4srKEmTnDSxQBQVd15z9Ke9uh5ryMR26gEd3nY51
	w+/uLmQVDYM2wvD9piPjjHHs4REycDcr4IQvGCTkwXmL+sWqO/DMV3mGhyvmx1t/fSNtx6KcoxB
	lOoTPVUXuMPUyaV1cCuleyn3lI66TuBZ2uGFXmZwFolDjqXokM8tZDB4OWDBArb419fpBayPG7n
	bxlacZYrKgCifODQWzo3jbgoiU/RMlNbn7d3uoD26X7K1sNjSycap8DtZaceRIq5VVnIVUDlB5Z
	VNtATJFf0IW1vqX2Ap6vGuRyiXtWReQm5k83QeNecBpJu4y6ci9wPwGvrYayV93oKXtjMlL+V6h
	6m/0WF2mkB8KldNi9TaS5A3URMQlvVdjtQODA0OoW/ND8ZCHntiTsK2ks4uLDlBaA6VRFxK76aj
	IBIVkznONJQgYOfikB0dEZBm8pSIWIM5/PqSpxV+eHVaIw0CIJHwwfS0hqwXSMFtFF4Slh2FbGh
	mYgB9bTEiFn/i4DtfUXUT03f06iyuhQ7gB5nLlMg7mUlLr/XUTblyTzZSz9cTDFka7BYvFYswZu
	jG2G3LeVpkFGAOWAWENAclDWrr5QQkHKEtTtFEbZmACD9q5KNYNoxO+2IzuPU5hZVoVPHHdsIwx
	zqaDpZyllHOMitjQwZ/9g=
X-Received: by 2002:a05:701b:2213:b0:1b6:2200:ad4a with SMTP id a92af1059eb24-1b62200b5f9mr834283c88.33.1797069809101;
        Sat, 12 Dec 2026 02:03:29 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:28 -0800 (PST)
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
Subject: [PATCH 04/30] ALSA: au88x0: remove gameport support
Date: Sat, 12 Dec 2026 02:02:09 -0800
Message-ID: <20261212100235.42454-5-enelsonmoore@gmail.com>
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
it from the au88x0 sound drivers.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   2 +-
 sound/pci/au88x0/au8810.c                  |   1 -
 sound/pci/au88x0/au8820.c                  |   1 -
 sound/pci/au88x0/au8830.c                  |   1 -
 sound/pci/au88x0/au88x0.c                  |   3 -
 sound/pci/au88x0/au88x0.h                  |   5 -
 sound/pci/au88x0/au88x0_game.c             | 121 ---------------------
 7 files changed, 1 insertion(+), 133 deletions(-)
 delete mode 100644 sound/pci/au88x0/au88x0_game.c

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index bcc93e77c696..0e00458cff38 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -325,7 +325,7 @@ pcifix
     255 = Autodetect what is required (default)
 
 This module supports all ADB PCM channels, ac97 mixer, SPDIF, hardware
-EQ, mpu401, gameport. A3D and wavetable support are still in development.
+EQ, and mpu401. A3D and wavetable support are still in development.
 Development and reverse engineering work is being coordinated at
 https://savannah.nongnu.org/projects/openvortex/
 SPDIF output has a copy of the AC97 codec output, unless you use the
diff --git a/sound/pci/au88x0/au8810.c b/sound/pci/au88x0/au8810.c
index f712e32d3370..61f3f74e3414 100644
--- a/sound/pci/au88x0/au8810.c
+++ b/sound/pci/au88x0/au8810.c
@@ -10,7 +10,6 @@ static const struct pci_device_id snd_vortex_ids[] = {
 #include "au88x0_pcm.c"
 #include "au88x0_mixer.c"
 #include "au88x0_mpu401.c"
-#include "au88x0_game.c"
 #include "au88x0_eq.c"
 #include "au88x0_a3d.c"
 #include "au88x0_xtalk.c"
diff --git a/sound/pci/au88x0/au8820.c b/sound/pci/au88x0/au8820.c
index aa841b615182..603cf4bbf518 100644
--- a/sound/pci/au88x0/au8820.c
+++ b/sound/pci/au88x0/au8820.c
@@ -10,6 +10,5 @@ static const struct pci_device_id snd_vortex_ids[] = {
 #include "au88x0_core.c"
 #include "au88x0_pcm.c"
 #include "au88x0_mpu401.c"
-#include "au88x0_game.c"
 #include "au88x0_mixer.c"
 #include "au88x0.c"
diff --git a/sound/pci/au88x0/au8830.c b/sound/pci/au88x0/au8830.c
index aeb8d458c629..f7ea83bb3b1b 100644
--- a/sound/pci/au88x0/au8830.c
+++ b/sound/pci/au88x0/au8830.c
@@ -11,7 +11,6 @@ static const struct pci_device_id snd_vortex_ids[] = {
 #include "au88x0_pcm.c"
 #include "au88x0_mixer.c"
 #include "au88x0_mpu401.c"
-#include "au88x0_game.c"
 #include "au88x0_eq.c"
 #include "au88x0_a3d.c"
 #include "au88x0_xtalk.c"
diff --git a/sound/pci/au88x0/au88x0.c b/sound/pci/au88x0/au88x0.c
index 87a24f0c86e7..3321ea7ae43f 100644
--- a/sound/pci/au88x0/au88x0.c
+++ b/sound/pci/au88x0/au88x0.c
@@ -127,7 +127,6 @@ static void snd_vortex_free(struct snd_card *card)
 {
 	vortex_t *vortex = card->private_data;
 
-	vortex_gameport_unregister(vortex);
 	vortex_core_shutdown(vortex);
 }
 
@@ -259,8 +258,6 @@ snd_vortex_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 	if (err < 0)
 		return err;
 
-	vortex_gameport_register(chip);
-
 #if 0
 	if (snd_seq_device_new(card, 1, SNDRV_SEQ_DEV_ID_VORTEX_SYNTH,
 			       sizeof(snd_vortex_synth_arg_t), &wave) < 0
diff --git a/sound/pci/au88x0/au88x0.h b/sound/pci/au88x0/au88x0.h
index f97a0303da3e..8ff72540b1de 100644
--- a/sound/pci/au88x0/au88x0.h
+++ b/sound/pci/au88x0/au88x0.h
@@ -166,9 +166,6 @@ struct snd_vortex {
 
 	int isquad;		/* cache of extended ID codec flag. */
 
-	/* Gameport stuff. */
-	struct gameport *gameport;
-
 	/* PCI hardware resources */
 	unsigned long io;
 	void __iomem *mmio;
@@ -268,8 +265,6 @@ static void vortex_Vort3D_InitializeSource(a3dsrc_t *a, int en, vortex_t *v);
 #endif
 
 /* Driver stuff. */
-static int vortex_gameport_register(vortex_t * card);
-static void vortex_gameport_unregister(vortex_t * card);
 #ifndef CHIP_AU8820
 static int vortex_eq_init(vortex_t * vortex);
 static int vortex_eq_free(vortex_t * vortex);
diff --git a/sound/pci/au88x0/au88x0_game.c b/sound/pci/au88x0/au88x0_game.c
deleted file mode 100644
index 51c154e34026..000000000000
--- a/sound/pci/au88x0/au88x0_game.c
+++ /dev/null
@@ -1,121 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- *  Manuel Jander.
- *
- *  Based on the work of:
- *  Vojtech Pavlik
- *  Raymond Ingles
- *
- * Should you need to contact me, the author, you can do so either by
- * e-mail - mail your message to <vojtech@suse.cz>, or by paper mail:
- * Vojtech Pavlik, Ucitelska 1576, Prague 8, 182 00 Czech Republic
- *
- * Based 90% on Vojtech Pavlik pcigame driver.
- * Merged and modified by Manuel Jander, for the OpenVortex
- * driver. (email: mjander@embedded.cl).
- */
-
-#include <linux/time.h>
-#include <linux/delay.h>
-#include <linux/init.h>
-#include <sound/core.h>
-#include "au88x0.h"
-#include <linux/gameport.h>
-#include <linux/export.h>
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-#define VORTEX_GAME_DWAIT	20	/* 20 ms */
-
-static unsigned char vortex_game_read(struct gameport *gameport)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-	return hwread(vortex->mmio, VORTEX_GAME_LEGACY);
-}
-
-static void vortex_game_trigger(struct gameport *gameport)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-	hwwrite(vortex->mmio, VORTEX_GAME_LEGACY, 0xff);
-}
-
-static int
-vortex_game_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-	int i;
-
-	*buttons = (~hwread(vortex->mmio, VORTEX_GAME_LEGACY) >> 4) & 0xf;
-
-	for (i = 0; i < 4; i++) {
-		axes[i] =
-		    hwread(vortex->mmio, VORTEX_GAME_AXIS + (i * AXIS_SIZE));
-		if (axes[i] == AXIS_RANGE)
-			axes[i] = -1;
-	}
-	return 0;
-}
-
-static int vortex_game_open(struct gameport *gameport, int mode)
-{
-	vortex_t *vortex = gameport_get_port_data(gameport);
-
-	switch (mode) {
-	case GAMEPORT_MODE_COOKED:
-		hwwrite(vortex->mmio, VORTEX_CTRL2,
-			hwread(vortex->mmio,
-			       VORTEX_CTRL2) | CTRL2_GAME_ADCMODE);
-		msleep(VORTEX_GAME_DWAIT);
-		return 0;
-	case GAMEPORT_MODE_RAW:
-		hwwrite(vortex->mmio, VORTEX_CTRL2,
-			hwread(vortex->mmio,
-			       VORTEX_CTRL2) & ~CTRL2_GAME_ADCMODE);
-		return 0;
-	default:
-		return -1;
-	}
-
-	return 0;
-}
-
-static int vortex_gameport_register(vortex_t *vortex)
-{
-	struct gameport *gp;
-
-	vortex->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(vortex->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "AU88x0 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(vortex->pci_dev));
-	gameport_set_dev_parent(gp, &vortex->pci_dev->dev);
-
-	gp->read = vortex_game_read;
-	gp->trigger = vortex_game_trigger;
-	gp->cooked_read = vortex_game_cooked_read;
-	gp->open = vortex_game_open;
-
-	gameport_set_port_data(gp, vortex);
-	gp->fuzz = 64;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void vortex_gameport_unregister(vortex_t * vortex)
-{
-	if (vortex->gameport) {
-		gameport_unregister_port(vortex->gameport);
-		vortex->gameport = NULL;
-	}
-}
-
-#else
-static inline int vortex_gameport_register(vortex_t * vortex) { return -ENOSYS; }
-static inline void vortex_gameport_unregister(vortex_t * vortex) { }
-#endif
-- 
2.43.0


