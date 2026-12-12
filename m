Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5950B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oq6zTV2w
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhq052L9z3byT;
	Sat, 12 Dec 2026 21:03:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::4"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069820;
	cv=none; b=NzGl9ESw6JbqKXHWzPtLmlRMupshVGcCWZiZpOXg73iRRyVPhC4qjXtuLPK+xo3ppuFXctFfe8OAlR8PuLP3NRuN0OeOzj9LC2KlOgUVOBhUr2ZvGHxbo26z7Jt0vF6OuXbMwyyEXdpYn+nFO4yclpSJ4QAy0W36VftUAFBqYw+zHVkCS1iJ1fsCLQPcafylB9Jj/7BWAxbYRa+4ZRk6UsTMADLVoLcl0t6TSu++XR/buRZ6Q2caPVEZQ7qqpiZlEgRW4tF8H5WTyRpYeHRJz2Gi0ijvyS1uSl/kKYYsiDUaOtzcCb7sQ8tZECClX6h+uE1YnxlrakACVxbv8mcIXA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069820; c=relaxed/relaxed;
	bh=uxzzEXMKUPFmgJoj2+J0dIQ6vUD/gADFW/mQVhf+o7Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=BHbnZ76o73KiHA50id5GoUNJbcRRDUsJskdE78x+K0PoPedjxZTixQoind+NdLsInLBpuNCEzbjgbQjwZtGT6EwcodPUIgO4sfvoLqBIxho/GHtyT32qb2SQGuDByUzNC35y39acdWEqigzgTT3Q0Q3P01j5rzN7T/UfUtCPRCqS6+IS8sWBFwBklTGV6k/MOzIQQbXV1YfCeWsgwXKMNebe1ZYT+7YcQZ5p8Eg6D5wn8RXzyoBbXKznaRr94WGXBuhaCTGzl19e7SzLAyzpH+2OS4oYOKolOtEP6eWiENJRrj2LsbVJBz8tOr4COKcfN6DqMURNE0mD/xDIiF5KTA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oq6zTV2w; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::4; helo=mail-dl2-x04.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oq6zTV2w;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::4; helo=mail-dl2-x04.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x04.google.com (mail-dl2-x04.google.com [IPv6:2607:f8b0:4864:38::4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhpy6rYWz3by8
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:03:38 +1100 (AEDT)
Received: by mail-dl2-x04.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso817516c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069817; x=1797674617; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxzzEXMKUPFmgJoj2+J0dIQ6vUD/gADFW/mQVhf+o7Q=;
        b=oq6zTV2wuGFqXg41y6U9RPOfRDVfd/PI3JpTjBMrIP/LCL9k+YsKo69GJRupPnYRtV
         qvJ8fHM6rgJ22SgDp6qF9u3HpcA5Y53ZGAUUrUVZ7svY0SB3jC6Tp1Tk+dqoSPAbSKRD
         N4Z3fAYcQ3QlULalkF0JcLOrSqqPu5bWB5ZRJXsI3EQusDxJsG1P4FWmw/8WngBCGUtV
         DXTUdJkkcKmrFfVMF1Lds/QJMEltE2BwW88QA5hl+JV3PGzIrAUlb8CGvSU/cs57o3Ux
         l2vDvL29V4Y9SjC1OyDIG1u6EzZmbFKFEXWR52IeLMr6z7eCKxJdx3andvERTBgfx4x/
         YFzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069817; x=1797674617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uxzzEXMKUPFmgJoj2+J0dIQ6vUD/gADFW/mQVhf+o7Q=;
        b=kpHuRpmPTGtOd3XbHqRKn3abFTa6h/9WCc/EJJaA/L3i29swMhnRWUmldQ8L+A3bD/
         Z6NBtqKYKWIMRk8o5AiqrY7ExFkW4OeyyJa5RDPjLp+jvYK99G3v5+ET5iPZMJOZk+y1
         1mgh+ffDxsKH1xl/LdfbwEQ98bf1kitoZECtDUDJ0fgrChYxX8dNtbgQSYh7HmQwREEz
         +cUlG/rgwwT0BKxkpj/htrem4GP0IM0cMXlx/n8wrBULcUYVwchSEcL89NeO595nHOj1
         1c4siGe9bpKcLgXJethPXBtmnJ7m2YY3od3zk/ep7a4xFJ26jYf3uDMuX+oVSUmOqa1w
         86nA==
X-Forwarded-Encrypted: i=1; AL+hErEYqVnw5Hn73xK64tAqIilDIYaoOT6Y2X3T2LnRPeeLOE+9K2c/c1OCOgMQ8/dXHbQ7WYTrW5/cJ3V4C+0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9T0FWD9wQD6hjsrz8aqNFX8yVvlhiperBAXYC5MfjAKbRn0DAk
	Z06DPNxNYGJCySVcn30FJw+71d6bBDXCCtM46+QiIJkwQZJp+BUIdq3O
X-Gm-Gg: AZFdTZfW59M2i/A2/VYsBqIormljvFDMur1vR4F0riHvuHNxbsIj71hdy28QY0DsiYH
	2Uddp38lYr7iEppcqCaDGFt6b7LHOCGbq4W8o+K+y7AJfTumecsRMhbQ/i0MYSiR3xaOoGxRmw9
	Fn8WeaZwFiUL/Dsab5ArkeHCpSWkrvYmeGBiEKZvAvmlMyx8x82lUE1aPbegkFXVFi3xG6L//Vo
	v7ABNajmIxjSA4BF8m2NWWrpYa3lRGzzzZsvUlAcB9eJb7mXX+17wZ//To3rKd/g7LBovUJA4Bn
	9kVTya/rfduIK8V87gp6cWaJkzKLIlKqISTpFsn/bZQstZayaFIw9s0AvjkD4qBO+H9ae9fVLi2
	bwCrEoyy4EpNShUtfnB4W+9JbycYZKBDZ+dZmn/qK+lwFPtn7AC+yxo9nJUi5sxxZBr8Gk5bSJb
	47wDQ6OO0M9dbsn2FvLixGvREAOuLcDQV3OAUM0FhzVpb/xO6f3bcXGGyI76CeF4W3R/DDP7F07
	7/hfmTVnYeuihhFE/KiZEYabmLtwTVkpPAiQOJuog0UcxY7rIfrkS0P4ZEZIutTWO36MnQW0GE4
	xeC6PqZwa4WXp2r+Ib4IGZL9kh5ryCUBFQiB4oTectZ5QFLjvSoWbWfNgDgb8NHHv23OREo8CdR
	U9b6BFYCRUP29URou+QHT/IIFmLAAWw4c+zDwHZAF5BU9ATtaoGbmJSWFCsa/TH01mb1Wudss5A
	aN6EcFzlao9B867d+OQeU=
X-Received: by 2002:a05:701b:4515:20b0:1ab:de8b:5f0f with SMTP id a92af1059eb24-1b621c147acmr889782c88.40.1797069816748;
        Sat, 12 Dec 2026 02:03:36 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:36 -0800 (PST)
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
Subject: [PATCH 05/30] ALSA: azt3328: remove gameport support
Date: Sat, 12 Dec 2026 02:02:10 -0800
Message-ID: <20261212100235.42454-6-enelsonmoore@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,WEIRD_QUOTING
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

As part of removing gameport support entirely from the kernel, remove
it from the azt3328 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   3 -
 sound/pci/Kconfig                          |   4 +-
 sound/pci/azt3328.c                        | 277 +--------------------
 3 files changed, 4 insertions(+), 280 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 0e00458cff38..e9b2c62157f9 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -442,9 +442,6 @@ Module snd-azt3328
 
 Module for sound cards based on Aztech AZF3328 PCI chip.
 
-joystick
-    Enable joystick (default off)
-
 This module supports multiple cards.
 
 Module snd-bt87x
diff --git a/sound/pci/Kconfig b/sound/pci/Kconfig
index 9c192d51ff44..45a7fdae583e 100644
--- a/sound/pci/Kconfig
+++ b/sound/pci/Kconfig
@@ -169,8 +169,8 @@ config SND_AZT3328
 
 	  Supported features: AC97-"conformant" mixer, MPU401/OPL3, analog I/O
 	  (16bit/8bit, many sample rates [<= 66.2kHz], NO hardware mixing),
-	  Digital Enhanced Game Port, 1.024MHz multimedia sequencer timer,
-	  ext. codec (I2S port), onboard amp (4W/4Ohms/ch), suspend/resume.
+	  1.024MHz multimedia sequencer timer, ext. codec (I2S port),
+	  onboard amp (4W/4Ohms/ch), suspend/resume.
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called snd-azt3328.
diff --git a/sound/pci/azt3328.c b/sound/pci/azt3328.c
index 8cf94c41a54c..9dfc7da7a21b 100644
--- a/sound/pci/azt3328.c
+++ b/sound/pci/azt3328.c
@@ -62,7 +62,6 @@
  *  - full duplex 16bit playback/record at independent sampling rate
  *  - MPU401 (+ legacy address support, claimed by one official spec sheet)
  *    FIXME: how to enable legacy addr??
- *  - game port (legacy address support)
  *  - builtin DirectInput support, helps reduce CPU overhead (interrupt-driven
  *    features supported). - See common term "Digital Enhanced Game Port"...
  *    (probably DirectInput 3.0 spec - confirm)
@@ -142,9 +141,6 @@
  *    (e.g. kmix, gamix) - unfortunately several are!!
  *  - locking is not entirely clean, especially the audio stream activity
  *    ints --> may be racy
- *  - an _unconnected_ secondary joystick at the gameport will be reported
- *    to be "active" (floating values, not precisely -1) due to the way we need
- *    to read the Digital Enhanced Game Port. Not sure whether it is fixable.
  *
  * TODO
  *  - use PCI_VDEVICE
@@ -162,7 +158,7 @@
  *  - figure out some cleverly evil scheme to possibly make ALSA AC97 code
  *    fully accept our quite incompatible ""AC97"" mixer and thus save some
  *    code (but I'm not too optimistic that doing this is possible at all)
- *  - use MMIO (memory-mapped I/O)? Slightly faster access, e.g. for gameport.
+ *  - use MMIO (memory-mapped I/O)? Slightly faster access.
  */
 
 #include <linux/io.h>
@@ -171,7 +167,6 @@
 #include <linux/pci.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/dma-mapping.h>
 #include <sound/core.h>
@@ -197,10 +192,6 @@ MODULE_AUTHOR("Andreas Mohr <andi AT lisas.de>");
 MODULE_DESCRIPTION("Aztech AZF3328 (PCI168)");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_GAMEPORT 1
-#endif
-
 /* === Debug settings ===
   Further diagnostic functionality than the settings below
   does not need to be provided, since one can easily write a POSIX shell script
@@ -281,11 +272,6 @@ struct snd_azf3328 {
 	struct snd_card *card;
 	struct snd_rawmidi *rmidi;
 
-#ifdef SUPPORT_GAMEPORT
-	struct gameport *gameport;
-	u16 axes[4];
-#endif
-
 	struct pci_dev *pci;
 	int irq;
 
@@ -412,30 +398,6 @@ snd_azf3328_ctrl_outl(const struct snd_azf3328 *chip, unsigned reg, u32 value)
 	outl(value, chip->ctrl_io + reg);
 }
 
-static inline void __maybe_unused
-snd_azf3328_game_outb(const struct snd_azf3328 *chip, unsigned reg, u8 value)
-{
-	outb(value, chip->game_io + reg);
-}
-
-static inline void __maybe_unused
-snd_azf3328_game_outw(const struct snd_azf3328 *chip, unsigned reg, u16 value)
-{
-	outw(value, chip->game_io + reg);
-}
-
-static inline u8 __maybe_unused
-snd_azf3328_game_inb(const struct snd_azf3328 *chip, unsigned reg)
-{
-	return inb(chip->game_io + reg);
-}
-
-static inline u16 __maybe_unused
-snd_azf3328_game_inw(const struct snd_azf3328 *chip, unsigned reg)
-{
-	return inw(chip->game_io + reg);
-}
-
 static inline void
 snd_azf3328_mixer_outw(const struct snd_azf3328 *chip, unsigned reg, u16 value)
 {
@@ -1611,224 +1573,6 @@ snd_azf3328_pcm_pointer(struct snd_pcm_substream *substream
 
 /******************************************************************/
 
-#ifdef SUPPORT_GAMEPORT
-static inline void
-snd_azf3328_gameport_irq_enable(struct snd_azf3328 *chip,
-				bool enable
-)
-{
-	snd_azf3328_io_reg_setb(
-		chip->game_io+IDX_GAME_HWCONFIG,
-		GAME_HWCFG_IRQ_ENABLE,
-		enable
-	);
-}
-
-static inline void
-snd_azf3328_gameport_legacy_address_enable(struct snd_azf3328 *chip,
-					   bool enable
-)
-{
-	snd_azf3328_io_reg_setb(
-		chip->game_io+IDX_GAME_HWCONFIG,
-		GAME_HWCFG_LEGACY_ADDRESS_ENABLE,
-		enable
-	);
-}
-
-static void
-snd_azf3328_gameport_set_counter_frequency(struct snd_azf3328 *chip,
-					   unsigned int freq_cfg
-)
-{
-	snd_azf3328_io_reg_setb(
-		chip->game_io+IDX_GAME_HWCONFIG,
-		0x02,
-		(freq_cfg & 1) != 0
-	);
-	snd_azf3328_io_reg_setb(
-		chip->game_io+IDX_GAME_HWCONFIG,
-		0x04,
-		(freq_cfg & 2) != 0
-	);
-}
-
-static inline void
-snd_azf3328_gameport_axis_circuit_enable(struct snd_azf3328 *chip, bool enable)
-{
-	snd_azf3328_ctrl_reg_6AH_update(
-		chip, IO_6A_SOMETHING2_GAMEPORT, enable
-	);
-}
-
-static inline void
-snd_azf3328_gameport_interrupt(struct snd_azf3328 *chip)
-{
-	/*
-	 * skeleton handler only
-	 * (we do not want axis reading in interrupt handler - too much load!)
-	 */
-	dev_dbg(chip->card->dev, "gameport irq\n");
-
-	 /* this should ACK the gameport IRQ properly, hopefully. */
-	snd_azf3328_game_inw(chip, IDX_GAME_AXIS_VALUE);
-}
-
-static int
-snd_azf3328_gameport_open(struct gameport *gameport, int mode)
-{
-	struct snd_azf3328 *chip = gameport_get_port_data(gameport);
-	int res;
-
-	dev_dbg(chip->card->dev, "gameport_open, mode %d\n", mode);
-	switch (mode) {
-	case GAMEPORT_MODE_COOKED:
-	case GAMEPORT_MODE_RAW:
-		res = 0;
-		break;
-	default:
-		res = -1;
-		break;
-	}
-
-	snd_azf3328_gameport_set_counter_frequency(chip,
-				GAME_HWCFG_ADC_COUNTER_FREQ_STD);
-	snd_azf3328_gameport_axis_circuit_enable(chip, (res == 0));
-
-	return res;
-}
-
-static void
-snd_azf3328_gameport_close(struct gameport *gameport)
-{
-	struct snd_azf3328 *chip = gameport_get_port_data(gameport);
-
-	dev_dbg(chip->card->dev, "gameport_close\n");
-	snd_azf3328_gameport_set_counter_frequency(chip,
-				GAME_HWCFG_ADC_COUNTER_FREQ_1_200);
-	snd_azf3328_gameport_axis_circuit_enable(chip, 0);
-}
-
-static int
-snd_azf3328_gameport_cooked_read(struct gameport *gameport,
-				 int *axes,
-				 int *buttons
-)
-{
-	struct snd_azf3328 *chip = gameport_get_port_data(gameport);
-	int i;
-	u8 val;
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	guard(spinlock_irqsave)(&chip->reg_lock);
-	val = snd_azf3328_game_inb(chip, IDX_GAME_LEGACY_COMPATIBLE);
-	*buttons = (~(val) >> 4) & 0xf;
-
-	/* ok, this one is a bit dirty: cooked_read is being polled by a timer,
-	 * thus we're atomic and cannot actively wait in here
-	 * (which would be useful for us since it probably would be better
-	 * to trigger a measurement in here, then wait a short amount of
-	 * time until it's finished, then read values of _this_ measurement).
-	 *
-	 * Thus we simply resort to reading values if they're available already
-	 * and trigger the next measurement.
-	 */
-
-	val = snd_azf3328_game_inb(chip, IDX_GAME_AXES_CONFIG);
-	if (val & GAME_AXES_SAMPLING_READY) {
-		for (i = 0; i < ARRAY_SIZE(chip->axes); ++i) {
-			/* configure the axis to read */
-			val = (i << 4) | 0x0f;
-			snd_azf3328_game_outb(chip, IDX_GAME_AXES_CONFIG, val);
-
-			chip->axes[i] = snd_azf3328_game_inw(
-						chip, IDX_GAME_AXIS_VALUE
-					);
-		}
-	}
-
-	/* trigger next sampling of axes, to be evaluated the next time we
-	 * enter this function */
-
-	/* for some very, very strange reason we cannot enable
-	 * Measurement Ready monitoring for all axes here,
-	 * at least not when only one joystick connected */
-	val = 0x03; /* we're able to monitor axes 1 and 2 only */
-	snd_azf3328_game_outb(chip, IDX_GAME_AXES_CONFIG, val);
-
-	snd_azf3328_game_outw(chip, IDX_GAME_AXIS_VALUE, 0xffff);
-
-	for (i = 0; i < ARRAY_SIZE(chip->axes); i++) {
-		axes[i] = chip->axes[i];
-		if (axes[i] == 0xffff)
-			axes[i] = -1;
-	}
-
-	dev_dbg(chip->card->dev, "cooked_read: axes %d %d %d %d buttons %d\n",
-		axes[0], axes[1], axes[2], axes[3], *buttons);
-
-	return 0;
-}
-
-static int
-snd_azf3328_gameport(struct snd_azf3328 *chip, int dev)
-{
-	struct gameport *gp;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev, "cannot alloc memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "AZF3328 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = chip->game_io;
-	gameport_set_port_data(gp, chip);
-
-	gp->open = snd_azf3328_gameport_open;
-	gp->close = snd_azf3328_gameport_close;
-	gp->fuzz = 16; /* seems ok */
-	gp->cooked_read = snd_azf3328_gameport_cooked_read;
-
-	/* DISABLE legacy address: we don't need it! */
-	snd_azf3328_gameport_legacy_address_enable(chip, 0);
-
-	snd_azf3328_gameport_set_counter_frequency(chip,
-				GAME_HWCFG_ADC_COUNTER_FREQ_1_200);
-	snd_azf3328_gameport_axis_circuit_enable(chip, 0);
-
-	gameport_register_port(chip->gameport);
-
-	return 0;
-}
-
-static void
-snd_azf3328_gameport_free(struct snd_azf3328 *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-	snd_azf3328_gameport_irq_enable(chip, 0);
-}
-#else
-static inline int
-snd_azf3328_gameport(struct snd_azf3328 *chip, int dev) { return -ENOSYS; }
-static inline void
-snd_azf3328_gameport_free(struct snd_azf3328 *chip) { }
-static inline void
-snd_azf3328_gameport_interrupt(struct snd_azf3328 *chip)
-{
-	dev_warn(chip->card->dev, "huh, game port IRQ occurred!?\n");
-}
-#endif /* SUPPORT_GAMEPORT */
-
-/******************************************************************/
-
 static inline void
 snd_azf3328_irq_log_unknown_type(struct snd_azf3328 *chip, u8 which)
 {
@@ -1914,7 +1658,7 @@ snd_azf3328_interrupt(int irq, void *dev_id)
 		snd_azf3328_pcm_interrupt(chip, chip->codecs, status);
 
 	if (status & IRQ_GAMEPORT)
-		snd_azf3328_gameport_interrupt(chip);
+		dev_warn(chip->card->dev, "huh, game port IRQ occurred!?\n");
 
 	/* MPU401 has less critical IRQ requirements
 	 * than timer and playback/recording, right? */
@@ -2229,7 +1973,6 @@ snd_azf3328_free(struct snd_card *card)
 	snd_azf3328_mixer_reset(chip);
 
 	snd_azf3328_timer_stop(chip->timer);
-	snd_azf3328_gameport_free(chip);
 }
 
 #if 0
@@ -2266,24 +2009,10 @@ snd_azf3328_debug_show_ports(const struct snd_azf3328 *chip)
 		chip->ctrl_io, chip->game_io, chip->mpu_io,
 		chip->opl3_io, chip->mixer_io, chip->irq);
 
-	dev_dbg(chip->card->dev,
-		"game %02x %02x %02x %02x %02x %02x\n",
-		snd_azf3328_game_inb(chip, 0),
-		snd_azf3328_game_inb(chip, 1),
-		snd_azf3328_game_inb(chip, 2),
-		snd_azf3328_game_inb(chip, 3),
-		snd_azf3328_game_inb(chip, 4),
-		snd_azf3328_game_inb(chip, 5));
-
 	for (tmp = 0; tmp < 0x07; tmp += 1)
 		dev_dbg(chip->card->dev,
 			"mpu_io 0x%04x\n", inb(chip->mpu_io + tmp));
 
-	for (tmp = 0; tmp <= 0x07; tmp += 1)
-		dev_dbg(chip->card->dev,
-			"0x%02x: game200 0x%04x, game208 0x%04x\n",
-			tmp, inb(0x200 + tmp), inb(0x208 + tmp));
-
 	for (tmp = 0; tmp <= 0x01; tmp += 1)
 		dev_dbg(chip->card->dev,
 			"0x%02x: mpu300 0x%04x, mpu310 0x%04x, mpu320 0x%04x, "
@@ -2489,8 +2218,6 @@ snd_azf3328_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 		 1024000 / seqtimer_scaling, seqtimer_scaling);
 #endif
 
-	snd_azf3328_gameport(chip, dev);
-
 	pci_set_drvdata(pci, card);
 	card = NULL; /* probe succeeded, don't release as error */
 	dev++;
-- 
2.43.0


