Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D85606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmPJGXY+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhpj4Zp4z3c3x;
	Sat, 12 Dec 2026 21:03:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::9"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069805;
	cv=none; b=YpXRV5Ig5z1jXbSQR/y5UQsQOK0P9rZYplxWEBaluPwz9Ceyp1ghBx3H4rXHiT5HbDoG2jmKhPJCwyZ+bozeTCcfmih9o4xX3xXEMEyGla83XBQ3JKO/+rBNQIjY9qK6TdwB2KdDQY80oq9EQnW+fcxpYmpvyQJHxrAMZEPYdfnv1k2qawTc9RiHNXQC/VAvUBFsdYpTiDheLonvy8xYSfIJS+biadT6uM9/3ksdt+436qHgfnpP0OtuIo9/dGQQ3HH6IaAp6sm/Biw0xh/F19ArPbp/142m+lpC0W0w3Qcwy520mAwaSvVm0EOQ92rSZk9u+NdwK1Rv2q348Bq7tA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069805; c=relaxed/relaxed;
	bh=eS+N1GPkBNxL1vxFwEFhEcyjzXvsgltwwB8wwvA5ISE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=k6a4A5U4jTF2eU+EfYpuAAEm/kiwTE1SvAjOVYuld7TkkQqkDEMfl6Qe7GZ0S8tP37ns+p96WvflHn1g8y6H5tzP7bcwE0F8xD6vKroSYngHZprRvCwO28ZfsoImna5CFbD/McJR6Tcv40hy1hQgEzkvV5Q1lbi8N/xGYj1FPfyPRiS+F4vFEryDcyyODv8ijxB3i1Ze9/DuLJyts+P8ciNmJnIaaJwCo2U2sqXGhOcfin2FKJ0w1EI9zpsVLk7hzmjjDrBfXENHlODTT6eV2OeMQyaPwLbgsEYzTCUmtgPn9wiMpOv+izahuuqp0BV7XcB+ybrwHyQ17s8vAZmgng==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmPJGXY+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::9; helo=mail-dl2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmPJGXY+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::9; helo=mail-dl2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x09.google.com (mail-dl2-x09.google.com [IPv6:2607:f8b0:4864:38::9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhph5YLgz3blr
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:03:24 +1100 (AEDT)
Received: by mail-dl2-x09.google.com with SMTP id a92af1059eb24-1397ad3d891so782117c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069802; x=1797674602; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eS+N1GPkBNxL1vxFwEFhEcyjzXvsgltwwB8wwvA5ISE=;
        b=lmPJGXY+SBLJrajyuop8dPJF0u/hlrKbTNuM1K3xPW1DEmMJLSFsMD52fgqK0VbBN3
         oGvCr0OKfBO4VtDqFKeIR8B7xqzYA3Go/3BPH8rs9zQD7qXS+OKBN5PS5Zposx2h6Tcm
         B3Mjr+6s++Nq/abk2Ggs+9wL6uXu9Sh6QQORE7ikll0EvBkM4RyBbnmMKT4Xa71oByuw
         MQwL9IG+YNQEErA32RfvPWq4uQCb6D2aFHXrCiiixZdnaJQF/H4lSwke1ycqn/oIOpOy
         mzCm+TKP6e6oPgbPFgg9Agi/lnHCg2yLF0myr2I4RM8IvwZ2FdqV9AZ1uqDmI5ptFKN2
         hFcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069802; x=1797674602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eS+N1GPkBNxL1vxFwEFhEcyjzXvsgltwwB8wwvA5ISE=;
        b=ywgevvtJrTC5Ag2KGyxTcvwu6Lsb3p313EuqwrFxaHsLSW64uXUI/c1T+a+0+gHIOY
         8t0OHAapHeefJTRaFndTKEJX/AU5Ptq7B5bsVMtOkYP4DFwyyMjxj5satFAdIhygf3wc
         vSp3S02X5rvr6o2oi6RdYHagReTvXq7NjF7OiH6PVL9doOceu0OJPYaOPN8VCqysNKsd
         cRxoa8OXzFW2D3955pzPlZ8SeJVeNL905ucIq4dbKZbGClqEdA5vNKETC6WyBDIKEiNv
         CVLQLWgmfRzWBACJGFQdN23727VieDgUKWUsrYvYrJ9pQrK9zwEsZNIp/NeI40RzO3cs
         EXNw==
X-Forwarded-Encrypted: i=1; AL+hErGk+kOQQFuNKph2Fj28rQjYmWiAB8Rc0JS/lp5n/2mST5epDacV3qxazafAgpoR51cmM1TvZJq1eGIoJ9o=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+duf2hALhchoLFhuYX5c6pYezlkHOXALHml9tbLmtZJV9qwOyF
	NdQApOnXz/CaahS59BgQOqi6xckfNW/3a4VYRSeA2kEIBOm1QmzqyiTP
X-Gm-Gg: AZFdTZcwpA4yt+siFr0hhHoISfZQ3LK0duvtpWLmdVqROWCaVr8BYeXAqqVvkgCVrFi
	WaXYUoqkkcfhqZdFtLJvGk95MZYcDni1oFv//mSDPBoWsWdROxcj0KuD5tNmTKGU/J/fDotdmmT
	/In1Skthfk/o15i7qE/2wlEd21SU2MwKUcyyg9YaFLXUxg2w2iXICiwet/QPPUpk3kwxokjtYL3
	1SZ4kZjXhseRfU18gBCFPH7HHCK3Q/XI8qKiZckt9g4VVy0dtDVymvOHEIWgFpccuMf41szUOMS
	NvQqONI9DpjERYBDo8RX22AFmlw8Ils4V9Omg6aoueTwjr6/57CkItSd6CjB550XrKvaNwYUMbE
	pz+FV3G1vELQtG6FQi3KFramDD/Ka6Kx0/mAPOqlz7QIclkUc/huEJGjLAqrzoVtQwQZlQKDDeN
	pYBn4QH3Lo2fPKJXTVB17t3P5IH5+CqZb+xu2zbP7Ys4cqacZRdm508Py6hWybYjCmzRpVbFSZW
	Oy0tvVSGa1efrihiedARWEtqo7Vs+EUwXz/Zosh09ncOReiuSzl/bu3MDbokCXvuJ0hTYvjq2hP
	4M7gm5cMtJLtqJKCgdpoOHe0N/8Ai4XtoufT78rkIzhRqHU8OMlrfbfux2dLz4aLnDVmUjDHoO2
	4gSMQ719a6Bvi3SOuNLlgLPtpb9rrW0B9ev2SUyc9daSnwI7C4z1JZoEezLpeJx6MZo6ecWjozR
	bXW2nJ+WyUBuGjvZ6F0zUzVAxsbUQ0J5Jn+Ingexlx
X-Received: by 2002:a05:7022:b15f:20b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1b621a3958bmr886286c88.1.1797069802298;
        Sat, 12 Dec 2026 02:03:22 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:21 -0800 (PST)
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
Subject: [PATCH 03/30] ALSA: als4000: remove gameport support
Date: Sat, 12 Dec 2026 02:02:08 -0800
Message-ID: <20261212100235.42454-4-enelsonmoore@gmail.com>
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
it from the als4000 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  4 -
 sound/pci/als4000.c                        | 93 +---------------------
 2 files changed, 2 insertions(+), 95 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 6a0af5423e40..bcc93e77c696 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -256,10 +256,6 @@ Module snd-als4000
 
 Module for sound cards based on Avance Logic ALS4000 PCI chip.
 
-joystick_port
-    port # for legacy joystick support;
-    0 = disabled (default), 1 = auto-detect
-    
 This module supports multiple cards, autoprobe and PnP.
 
 The power-management is supported.
diff --git a/sound/pci/als4000.c b/sound/pci/als4000.c
index 12bb868fb9ce..6d3c5d75fe70 100644
--- a/sound/pci/als4000.c
+++ b/sound/pci/als4000.c
@@ -47,14 +47,12 @@
  * - value -> some port 0x0c0d
  *
  * ToDo:
- * - by default, don't enable legacy game and use PCI game I/O
  * - power management? (card can do voice wakeup according to datasheet!!)
  */
 
 #include <linux/io.h>
 #include <linux/init.h>
 #include <linux/pci.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/dma-mapping.h>
 #include <sound/core.h>
@@ -69,16 +67,9 @@ MODULE_AUTHOR("Bart Hartgers <bart@etpmod.phys.tue.nl>, Andreas Mohr");
 MODULE_DESCRIPTION("Avance Logic ALS4000");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
-#ifdef SUPPORT_JOYSTICK
-static int joystick_port[SNDRV_CARDS];
-#endif
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index value for ALS4000 soundcard.");
@@ -86,19 +77,12 @@ module_param_array(id, charp, NULL, 0444);
 MODULE_PARM_DESC(id, "ID string for ALS4000 soundcard.");
 module_param_array(enable, bool, NULL, 0444);
 MODULE_PARM_DESC(enable, "Enable ALS4000 soundcard.");
-#ifdef SUPPORT_JOYSTICK
-module_param_hw_array(joystick_port, int, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port address for ALS4000 soundcard. (0 = disabled)");
-#endif
 
 struct snd_card_als4000 {
 	/* most frequent access first */
 	unsigned long iobase;
 	struct pci_dev *pci;
 	struct snd_sb *chip;
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static const struct pci_device_id snd_als4000_ids[] = {
@@ -678,8 +662,7 @@ static int snd_als4000_pcm(struct snd_sb *chip, int device)
 static void snd_als4000_set_addr(unsigned long iobase,
 					unsigned int sb_io,
 					unsigned int mpu_io,
-					unsigned int opl_io,
-					unsigned int game_io)
+					unsigned int opl_io)
 {
 	u32 cfg1 = 0;
 	u32 cfg2 = 0;
@@ -688,8 +671,6 @@ static void snd_als4000_set_addr(unsigned long iobase,
 		cfg2 |= (mpu_io | 1) << 16;
 	if (sb_io > 0)
 		cfg2 |= (sb_io | 1);
-	if (game_io > 0)
-		cfg1 |= (game_io | 1) << 16;
 	if (opl_io > 0)
 		cfg1 |= (opl_io | 1);
 	snd_als4k_gcr_write_addr(iobase, ALS4K_GCRA8_LEGACY_CFG1, cfg1);
@@ -726,67 +707,6 @@ static void snd_als4000_configure(struct snd_sb *chip)
 		(snd_als4k_gcr_read(chip, ALS4K_GCR99_DMA_EMULATION_CTRL) & ~0x07) | 0x04);
 }
 
-#ifdef SUPPORT_JOYSTICK
-static int snd_als4000_create_gameport(struct snd_card_als4000 *acard, int dev)
-{
-	struct gameport *gp;
-	struct resource *r;
-	int io_port;
-
-	if (joystick_port[dev] == 0)
-		return -ENODEV;
-
-	if (joystick_port[dev] == 1) { /* auto-detect */
-		for (io_port = 0x200; io_port <= 0x218; io_port += 8) {
-			r = devm_request_region(&acard->pci->dev, io_port, 8,
-						"ALS4000 gameport");
-			if (r)
-				break;
-		}
-	} else {
-		io_port = joystick_port[dev];
-		r = devm_request_region(&acard->pci->dev, io_port, 8,
-					"ALS4000 gameport");
-	}
-
-	if (!r) {
-		dev_warn(&acard->pci->dev, "cannot reserve joystick ports\n");
-		return -EBUSY;
-	}
-
-	acard->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(&acard->pci->dev, "cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "ALS4000 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(acard->pci));
-	gameport_set_dev_parent(gp, &acard->pci->dev);
-	gp->io = io_port;
-
-	/* Enable legacy joystick port */
-	snd_als4000_set_addr(acard->iobase, 0, 0, 0, 1);
-
-	gameport_register_port(acard->gameport);
-
-	return 0;
-}
-
-static void snd_als4000_free_gameport(struct snd_card_als4000 *acard)
-{
-	if (acard->gameport) {
-		gameport_unregister_port(acard->gameport);
-		acard->gameport = NULL;
-
-		/* disable joystick */
-		snd_als4000_set_addr(acard->iobase, 0, 0, 0, 0);
-	}
-}
-#else
-static inline int snd_als4000_create_gameport(struct snd_card_als4000 *acard, int dev) { return -ENOSYS; }
-static inline void snd_als4000_free_gameport(struct snd_card_als4000 *acard) { }
-#endif
 
 static void snd_card_als4000_free( struct snd_card *card )
 {
@@ -794,8 +714,6 @@ static void snd_card_als4000_free( struct snd_card *card )
 
 	/* make sure that interrupts are disabled */
 	snd_als4k_gcr_write_addr(acard->iobase, ALS4K_GCR8C_MISC_CTRL, 0);
-	/* free resources */
-	snd_als4000_free_gameport(acard);
 }
 
 static int snd_card_als4000_probe(struct pci_dev *pci,
@@ -849,7 +767,7 @@ static int snd_card_als4000_probe(struct pci_dev *pci,
 	card->private_free = snd_card_als4000_free;
 
 	/* disable all legacy ISA stuff */
-	snd_als4000_set_addr(acard->iobase, 0, 0, 0, 0);
+	snd_als4000_set_addr(acard->iobase, 0, 0, 0);
 
 	err = snd_sbdsp_create(card,
 			       iobase + ALS4K_IOB_10_ADLIB_ADDR0,
@@ -911,8 +829,6 @@ static int snd_card_als4000_probe(struct pci_dev *pci,
 			return err;
 	}
 
-	snd_als4000_create_gameport(acard, dev);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
@@ -945,11 +861,6 @@ static int snd_als4000_resume(struct device *dev)
 	snd_sbdsp_reset(chip);
 	snd_sbmixer_resume(chip);
 
-#ifdef SUPPORT_JOYSTICK
-	if (acard->gameport)
-		snd_als4000_set_addr(acard->iobase, 0, 0, 0, 1);
-#endif
-
 	snd_power_change_state(card, SNDRV_CTL_POWER_D0);
 	return 0;
 }
-- 
2.43.0


