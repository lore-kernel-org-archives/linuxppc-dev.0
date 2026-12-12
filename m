Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E41E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b71PuPww
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhvm0jzMz3c9d;
	Sat, 12 Dec 2026 21:07:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1241"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797070068;
	cv=none; b=j9F8NCxnLyi6hytS0TF1cbaazxo8GZOaPULkRY3rVEV5ChdLvhQvRXln1Ao8tM1QiCqER7SEFvVd7bp7ilJyPN+oDm8HquJ28DCtcHKLUDbY5nlOQ2YJSfuESecoDW+hExDiM8zuXcXZ45/JFX25myJ6Y3b72FkVJmxavJxBgYv3ElpurLE0bYlqhSPy0d0C/jug58NPFapW36XeDjUvAJyv69pMGRvnVVqkhvTIlzymjVRx3cCSnfET83/8iCQKw0VcY99ILdz4XWnsxS6/AsPsBk8PriP9HJkscd2tW0olEBIqzvqAu6NHFjdDFCSaGE4z3lRMObpnu0bG2hz9Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797070068; c=relaxed/relaxed;
	bh=BKxm4SclRIp4wBmOgqGirr/EEaL9eIxYGh3rNP1iFmo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=g7bIM0RYISLy49KfAIxV8eGsdFlFNgQq2Ii6QhH/au+jXZvctjidjyg4KkOUalHgNVyDHe57AYHmAvg4xYxkT0V4devnxxOB7GzI3hWd8XBFdv1n/IQRJJ4jbOGeZVhZuELbCRgggfxuTgiObKKZ+jdmVSUBvSuK5wIYpDcu2X8e2h4LQoIy2PA5R8hDEY8FwR9AgraF/3g1EMDcyqC5eX2v6oojj0Fo1/6n/X8W4C3qjPSvimZROnPVRk91sAmQAoAsb3eZJt5B76lBJAkqSXMPMFuLVO/cFTrqwiptfZI4S1cop+v7JV44DDlJzo1e5IeVAxlaxHsv9D4eeVUpkg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b71PuPww; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1241; helo=mail-dl1-x1241.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b71PuPww;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1241; helo=mail-dl1-x1241.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1241.google.com (mail-dl1-x1241.google.com [IPv6:2607:f8b0:4864:20::1241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhvk5rPgz3c2L
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:07:46 +1100 (AEDT)
Received: by mail-dl1-x1241.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1081622c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070065; x=1797674865; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BKxm4SclRIp4wBmOgqGirr/EEaL9eIxYGh3rNP1iFmo=;
        b=b71PuPwwhNUa4nTnsmrGj8Cj2sxOc0YQu0vwM9doBz0jPzLDU7Ii5JIpxNmdHKpsfo
         tX0lz4wLi0z6/3bKue0VL1FgfKx5XZ3CkaJ+UQnD5Oo8VfJqB1c/L4wBcSTF6vfNzBAg
         ABMAuggsseSC0+4d68cM/UO9MAbHXr2FaCBg7U8Ms6Km49p3fXixRZhuGfjNUnSNUH/3
         cebNIPdokftPzDUP9wn9NQEQlBr5HYMof4KV4hK1edfRrPhuNYyeFpUSEG20O7llyhg2
         wnJKasu1zj6s5Joe6ei3M3mtGkQmQHIqb/V9xDLHcHWvfxYa/Gx1B7bQVluAfodhVi8V
         7WIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070065; x=1797674865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BKxm4SclRIp4wBmOgqGirr/EEaL9eIxYGh3rNP1iFmo=;
        b=U5Nd8KQTAJyJeukdFvsw6J3s/uB+YHcOxl1Lto93TQ7V7gJP27R25863zhOBUgsMrq
         MLjM0nu5f7TPz1Jv1kAUXiURCJLGrWg3HtFQdV71J1hyjN/xFifb9IVxM+VUr79ygYTU
         9nbF5dVKJBhhOhJVgTdvSFRq7+m8RKMZoxfTVkf9OT1xn9kGt47N3aSaK1oNLfJktLOw
         Mn4Srp3V7Mes2AlDxLCGjYzf/6jk8kjckUyzGTw9oIYCQIoU7165Pyb7VCmWp+uBd7zu
         SpkbfsCLOsL6nFRGnR0OihRc9OcllfFbhyEPGB6jxcbJxd0dWoBwivoZ91PpUiB4vhiy
         BG3g==
X-Forwarded-Encrypted: i=1; AL+hErG94YBsSRSrTd0iONvDqtKZAmOLI3B699GqlNuBXDhx102Vbz+vPPWBz+kVmEoroGP8P241KtMUU3PwWXg=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+3Oej3mI8iOZd9VA3SjXQ6n8kizlDB8sHJgfs3X544j8WKx3K/
	cpStLN6QgAkHFsV3mSCd/8yiCrAc0qgA1YsaQotCH8zbWKZiHMqZkHwW
X-Gm-Gg: AZFdTZd3qeRSdqa0hJnA0HL+uA0nrlGsovI6sejcyec41Mv8OXRieKrr/JtnJMVCpiW
	75T+78dLpWq7cFXmBOXfzMdnI43kneqLakceK0DZ1/Y+BXoUm3zCRlD8AcauJ+DgEVK9pXS6/N9
	9HmrdqtDiIHM49fF9kAjC63JhOfGq8QXgX6wn3K8nk+HOESTzP/8Ix+qm1gClKY6o+l54xtuQIU
	FIN58N3qPJI+cgIPuKY161qs3MrRua/ORG07iy/H1FY+XvbfPgDMs7mjUI0zWr/oWFS38HGYrG5
	EhgloAb8Af81RevUw63nkW2QeG38qk/H71xMZ1aILG7hteSdS2id35WJ+V5llvfsE+XqQELYj2J
	6C9Bmu20QY+hkMkBq1zkNIb173OvZbFXyDYkGc2Xo+X/VzljvnECYcKx8jfGPTbnTh4o6RzaZDr
	tAkJxNIHg7MxHR055hyrp0VTH3HUgNGBp/r8P+CpV/wOHFs9+REEoQ6xkIkh5qPBcR3AH69EH2S
	Y971gGZPDjbPWvp+GNiZ0OdpeqaDV+ylnXDxCBEHOn/S9MmRvuFg39g1VN9nv6kW1Dua2f71f2p
	ZVabaGGDL2vb4nr2kgxXCq4r7dxNzYuQ5XsiD7kL2t3LdRQqmnHuLeWzfrmCBr6f+sc1quLQBlg
	R2daPqGnVTo2GHW/84eq1DMSxUJ5bMau9rPfbi/e/NjEHABIKIoPz160vCiHz8YONHR4kGUV0XS
	T1eaiAqyQHXi5My0VA7OZcIAt2B5R2p/wSHI2m0W+i
X-Received: by 2002:a05:701b:4651:20b0:1ae:d447:6c84 with SMTP id a92af1059eb24-1b62145804fmr1066571c88.19.1797070064381;
        Sat, 12 Dec 2026 02:07:44 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:07:43 -0800 (PST)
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
Subject: [PATCH 29/30] Input: remove all standalone gameport drivers
Date: Sat, 12 Dec 2026 02:02:34 -0800
Message-ID: <20261212100235.42454-30-enelsonmoore@gmail.com>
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
all standalone gameport drivers (i.e., those not coupled to a sound
driver).

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/mips/configs/mtx1_defconfig      |   4 -
 arch/powerpc/configs/ppc6xx_defconfig |   3 -
 drivers/input/gameport/Kconfig        |  35 ---
 drivers/input/gameport/Makefile       |   3 -
 drivers/input/gameport/fm801-gp.c     | 144 ------------
 drivers/input/gameport/lightning.c    | 322 --------------------------
 drivers/input/gameport/ns558.c        | 267 ---------------------
 7 files changed, 778 deletions(-)
 delete mode 100644 drivers/input/gameport/fm801-gp.c
 delete mode 100644 drivers/input/gameport/lightning.c
 delete mode 100644 drivers/input/gameport/ns558.c

diff --git a/arch/mips/configs/mtx1_defconfig b/arch/mips/configs/mtx1_defconfig
index 4866786baf91..1db83cf38e7b 100644
--- a/arch/mips/configs/mtx1_defconfig
+++ b/arch/mips/configs/mtx1_defconfig
@@ -318,10 +318,6 @@ CONFIG_SERIO_SERPORT=m
 CONFIG_SERIO_PCIPS2=m
 CONFIG_SERIO_LIBPS2=y
 CONFIG_SERIO_RAW=m
-CONFIG_GAMEPORT=m
-CONFIG_GAMEPORT_NS558=m
-CONFIG_GAMEPORT_L4=m
-CONFIG_GAMEPORT_FM801=m
 CONFIG_VT_HW_CONSOLE_BINDING=y
 CONFIG_SERIAL_8250=m
 CONFIG_SERIAL_8250_CS=m
diff --git a/arch/powerpc/configs/ppc6xx_defconfig b/arch/powerpc/configs/ppc6xx_defconfig
index a5997562cee1..3fc6bd93b1b7 100644
--- a/arch/powerpc/configs/ppc6xx_defconfig
+++ b/arch/powerpc/configs/ppc6xx_defconfig
@@ -541,9 +541,6 @@ CONFIG_INPUT_YEALINK=m
 CONFIG_INPUT_CM109=m
 CONFIG_INPUT_UINPUT=m
 CONFIG_SERIO_RAW=m
-CONFIG_GAMEPORT_NS558=m
-CONFIG_GAMEPORT_L4=m
-CONFIG_GAMEPORT_FM801=m
 # CONFIG_LEGACY_PTYS is not set
 CONFIG_SERIAL_NONSTANDARD=y
 CONFIG_NOZOMI=m
diff --git a/drivers/input/gameport/Kconfig b/drivers/input/gameport/Kconfig
index 009a168485f4..2c2a6da8ee5b 100644
--- a/drivers/input/gameport/Kconfig
+++ b/drivers/input/gameport/Kconfig
@@ -20,38 +20,3 @@ config GAMEPORT
 
 	  To compile this driver as a module, choose M here: the
 	  module will be called gameport.
-
-if GAMEPORT
-
-config GAMEPORT_NS558
-	tristate "Classic ISA and PnP gameport support"
-	depends on ISA
-	help
-	  Say Y here if you have an ISA or PnP gameport.
-
-	  If unsure, say Y.
-
-	  To compile this driver as a module, choose M here: the
-	  module will be called ns558.
-
-config GAMEPORT_L4
-	tristate "PDPI Lightning 4 gamecard support"
-	depends on ISA
-	help
-	  Say Y here if you have a PDPI Lightning 4 gamecard.
-
-	  To compile this driver as a module, choose M here: the
-	  module will be called lightning.
-
-config GAMEPORT_FM801
-	tristate "ForteMedia FM801 gameport support"
-	depends on PCI && HAS_IOPORT
-	help
-	  Say Y here if you have ForteMedia FM801 PCI audio controller
-	  (Abit AU10, Genius Sound Maker, HP Workstation zx2000,
-	  and others), and want to use its gameport.
-
-	  To compile this driver as a module, choose M here: the
-	  module will be called fm801-gp.
-
-endif
diff --git a/drivers/input/gameport/Makefile b/drivers/input/gameport/Makefile
index 475f59c79e08..1b3222b104b5 100644
--- a/drivers/input/gameport/Makefile
+++ b/drivers/input/gameport/Makefile
@@ -6,6 +6,3 @@
 # Each configuration option enables a list of files.
 
 obj-$(CONFIG_GAMEPORT)		+= gameport.o
-obj-$(CONFIG_GAMEPORT_FM801)	+= fm801-gp.o
-obj-$(CONFIG_GAMEPORT_L4)	+= lightning.o
-obj-$(CONFIG_GAMEPORT_NS558)	+= ns558.o
diff --git a/drivers/input/gameport/fm801-gp.c b/drivers/input/gameport/fm801-gp.c
deleted file mode 100644
index 1e8c6c044844..000000000000
--- a/drivers/input/gameport/fm801-gp.c
+++ /dev/null
@@ -1,144 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- *  FM801 gameport driver for Linux
- *
- *  Copyright (c) by Takashi Iwai <tiwai@suse.de>
- */
-
-#include <asm/io.h>
-#include <linux/delay.h>
-#include <linux/errno.h>
-#include <linux/ioport.h>
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/pci.h>
-#include <linux/slab.h>
-#include <linux/gameport.h>
-
-#define PCI_VENDOR_ID_FORTEMEDIA	0x1319
-#define PCI_DEVICE_ID_FM801_GP	0x0802
-
-#define HAVE_COOKED
-
-struct fm801_gp {
-	struct gameport *gameport;
-	struct resource *res_port;
-};
-
-#ifdef HAVE_COOKED
-static int fm801_gp_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	unsigned short w;
-
-	w = inw(gameport->io + 2);
-	*buttons = (~w >> 14) & 0x03;
-	axes[0] = (w == 0xffff) ? -1 : ((w & 0x1fff) << 5);
-	w = inw(gameport->io + 4);
-	axes[1] = (w == 0xffff) ? -1 : ((w & 0x1fff) << 5);
-	w = inw(gameport->io + 6);
-	*buttons |= ((~w >> 14) & 0x03) << 2;
-	axes[2] = (w == 0xffff) ? -1 : ((w & 0x1fff) << 5);
-	w = inw(gameport->io + 8);
-	axes[3] = (w == 0xffff) ? -1 : ((w & 0x1fff) << 5);
-	outw(0xff, gameport->io); /* reset */
-
-        return 0;
-}
-#endif
-
-static int fm801_gp_open(struct gameport *gameport, int mode)
-{
-	switch (mode) {
-#ifdef HAVE_COOKED
-	case GAMEPORT_MODE_COOKED:
-		return 0;
-#endif
-	case GAMEPORT_MODE_RAW:
-		return 0;
-	default:
-		return -1;
-	}
-
-	return 0;
-}
-
-static int fm801_gp_probe(struct pci_dev *pci, const struct pci_device_id *id)
-{
-	struct fm801_gp *gp;
-	struct gameport *port;
-	int error;
-
-	gp = kzalloc_obj(*gp);
-	port = gameport_allocate_port();
-	if (!gp || !port) {
-		printk(KERN_ERR "fm801-gp: Memory allocation failed\n");
-		error = -ENOMEM;
-		goto err_out_free;
-	}
-
-	error = pci_enable_device(pci);
-	if (error)
-		goto err_out_free;
-
-	port->open = fm801_gp_open;
-#ifdef HAVE_COOKED
-	port->cooked_read = fm801_gp_cooked_read;
-#endif
-	gameport_set_name(port, "FM801");
-	gameport_set_phys(port, "pci%s/gameport0", pci_name(pci));
-	port->dev.parent = &pci->dev;
-	port->io = pci_resource_start(pci, 0);
-
-	gp->gameport = port;
-	gp->res_port = request_region(port->io, 0x10, "FM801 GP");
-	if (!gp->res_port) {
-		printk(KERN_DEBUG "fm801-gp: unable to grab region 0x%x-0x%x\n",
-			port->io, port->io + 0x0f);
-		error = -EBUSY;
-		goto err_out_disable_dev;
-	}
-
-	pci_set_drvdata(pci, gp);
-
-	outb(0x60, port->io + 0x0d); /* enable joystick 1 and 2 */
-	gameport_register_port(port);
-
-	return 0;
-
- err_out_disable_dev:
-	pci_disable_device(pci);
- err_out_free:
-	gameport_free_port(port);
-	kfree(gp);
-	return error;
-}
-
-static void fm801_gp_remove(struct pci_dev *pci)
-{
-	struct fm801_gp *gp = pci_get_drvdata(pci);
-
-	gameport_unregister_port(gp->gameport);
-	release_resource(gp->res_port);
-	kfree(gp);
-
-	pci_disable_device(pci);
-}
-
-static const struct pci_device_id fm801_gp_id_table[] = {
-	{ PCI_VDEVICE(FORTEMEDIA, PCI_DEVICE_ID_FM801_GP) },
-	{ }
-};
-MODULE_DEVICE_TABLE(pci, fm801_gp_id_table);
-
-static struct pci_driver fm801_gp_driver = {
-	.name =		"FM801_gameport",
-	.id_table =	fm801_gp_id_table,
-	.probe =	fm801_gp_probe,
-	.remove =	fm801_gp_remove,
-};
-
-module_pci_driver(fm801_gp_driver);
-
-MODULE_DESCRIPTION("FM801 gameport driver");
-MODULE_AUTHOR("Takashi Iwai <tiwai@suse.de>");
-MODULE_LICENSE("GPL");
diff --git a/drivers/input/gameport/lightning.c b/drivers/input/gameport/lightning.c
deleted file mode 100644
index 2ce717b25a84..000000000000
--- a/drivers/input/gameport/lightning.c
+++ /dev/null
@@ -1,322 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- *  Copyright (c) 1998-2001 Vojtech Pavlik
- */
-
-/*
- * PDPI Lightning 4 gamecard driver for Linux.
- */
-
-#include <asm/io.h>
-#include <linux/delay.h>
-#include <linux/errno.h>
-#include <linux/ioport.h>
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/init.h>
-#include <linux/gameport.h>
-
-#define L4_PORT			0x201
-#define L4_SELECT_ANALOG	0xa4
-#define L4_SELECT_DIGITAL	0xa5
-#define L4_SELECT_SECONDARY	0xa6
-#define L4_CMD_ID		0x80
-#define L4_CMD_GETCAL		0x92
-#define L4_CMD_SETCAL		0x93
-#define L4_ID			0x04
-#define L4_BUSY			0x01
-#define L4_TIMEOUT		80	/* 80 us */
-
-MODULE_AUTHOR("Vojtech Pavlik <vojtech@ucw.cz>");
-MODULE_DESCRIPTION("PDPI Lightning 4 gamecard driver");
-MODULE_LICENSE("GPL");
-
-struct l4 {
-	struct gameport *gameport;
-	unsigned char port;
-};
-
-static struct l4 l4_ports[8];
-
-/*
- * l4_wait_ready() waits for the L4 to become ready.
- */
-
-static int l4_wait_ready(void)
-{
-	unsigned int t = L4_TIMEOUT;
-
-	while ((inb(L4_PORT) & L4_BUSY) && t > 0) t--;
-	return -(t <= 0);
-}
-
-/*
- * l4_cooked_read() reads data from the Lightning 4.
- */
-
-static int l4_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	struct l4 *l4 = gameport->port_data;
-	unsigned char status;
-	int i, result = -1;
-
-	outb(L4_SELECT_ANALOG, L4_PORT);
-	outb(L4_SELECT_DIGITAL + (l4->port >> 2), L4_PORT);
-
-	if (inb(L4_PORT) & L4_BUSY) goto fail;
-	outb(l4->port & 3, L4_PORT);
-
-	if (l4_wait_ready()) goto fail;
-	status = inb(L4_PORT);
-
-	for (i = 0; i < 4; i++)
-		if (status & (1 << i)) {
-			if (l4_wait_ready()) goto fail;
-			axes[i] = inb(L4_PORT);
-			if (axes[i] > 252) axes[i] = -1;
-		}
-
-	if (status & 0x10) {
-		if (l4_wait_ready()) goto fail;
-		*buttons = inb(L4_PORT) & 0x0f;
-	}
-
-	result = 0;
-
-fail:	outb(L4_SELECT_ANALOG, L4_PORT);
-	return result;
-}
-
-static int l4_open(struct gameport *gameport, int mode)
-{
-	struct l4 *l4 = gameport->port_data;
-
-        if (l4->port != 0 && mode != GAMEPORT_MODE_COOKED)
-		return -1;
-	outb(L4_SELECT_ANALOG, L4_PORT);
-	return 0;
-}
-
-/*
- * l4_getcal() reads the L4 with calibration values.
- */
-
-static int l4_getcal(int port, int *cal)
-{
-	int i, result = -1;
-
-	outb(L4_SELECT_ANALOG, L4_PORT);
-	outb(L4_SELECT_DIGITAL + (port >> 2), L4_PORT);
-	if (inb(L4_PORT) & L4_BUSY)
-		goto out;
-
-	outb(L4_CMD_GETCAL, L4_PORT);
-	if (l4_wait_ready())
-		goto out;
-
-	if (inb(L4_PORT) != L4_SELECT_DIGITAL + (port >> 2))
-		goto out;
-
-	if (l4_wait_ready())
-		goto out;
-        outb(port & 3, L4_PORT);
-
-	for (i = 0; i < 4; i++) {
-		if (l4_wait_ready())
-			goto out;
-		cal[i] = inb(L4_PORT);
-	}
-
-	result = 0;
-
-out:	outb(L4_SELECT_ANALOG, L4_PORT);
-	return result;
-}
-
-/*
- * l4_setcal() programs the L4 with calibration values.
- */
-
-static int l4_setcal(int port, int *cal)
-{
-	int i, result = -1;
-
-	outb(L4_SELECT_ANALOG, L4_PORT);
-	outb(L4_SELECT_DIGITAL + (port >> 2), L4_PORT);
-	if (inb(L4_PORT) & L4_BUSY)
-		goto out;
-
-	outb(L4_CMD_SETCAL, L4_PORT);
-	if (l4_wait_ready())
-		goto out;
-
-	if (inb(L4_PORT) != L4_SELECT_DIGITAL + (port >> 2))
-		goto out;
-
-	if (l4_wait_ready())
-		goto out;
-        outb(port & 3, L4_PORT);
-
-	for (i = 0; i < 4; i++) {
-		if (l4_wait_ready())
-			goto out;
-		outb(cal[i], L4_PORT);
-	}
-
-	result = 0;
-
-out:	outb(L4_SELECT_ANALOG, L4_PORT);
-	return result;
-}
-
-/*
- * l4_calibrate() calibrates the L4 for the attached device, so
- * that the device's resistance fits into the L4's 8-bit range.
- */
-
-static int l4_calibrate(struct gameport *gameport, int *axes, int *max)
-{
-	int i, t;
-	int cal[4];
-	struct l4 *l4 = gameport->port_data;
-
-	if (l4_getcal(l4->port, cal))
-		return -1;
-
-	for (i = 0; i < 4; i++) {
-		t = (max[i] * cal[i]) / 200;
-		t = (t < 1) ? 1 : ((t > 255) ? 255 : t);
-		axes[i] = (axes[i] < 0) ? -1 : (axes[i] * cal[i]) / t;
-		axes[i] = (axes[i] > 252) ? 252 : axes[i];
-		cal[i] = t;
-	}
-
-	if (l4_setcal(l4->port, cal))
-		return -1;
-
-	return 0;
-}
-
-static int __init l4_create_ports(int card_no)
-{
-	struct l4 *l4;
-	struct gameport *port;
-	int i, idx;
-
-	for (i = 0; i < 4; i++) {
-
-		idx = card_no * 4 + i;
-		l4 = &l4_ports[idx];
-
-		if (!(l4->gameport = port = gameport_allocate_port())) {
-			printk(KERN_ERR "lightning: Memory allocation failed\n");
-			while (--i >= 0) {
-				gameport_free_port(l4->gameport);
-				l4->gameport = NULL;
-			}
-			return -ENOMEM;
-		}
-		l4->port = idx;
-
-		port->port_data = l4;
-		port->open = l4_open;
-		port->cooked_read = l4_cooked_read;
-		port->calibrate = l4_calibrate;
-
-		gameport_set_name(port, "PDPI Lightning 4");
-		gameport_set_phys(port, "isa%04x/gameport%d", L4_PORT, idx);
-
-		if (idx == 0)
-			port->io = L4_PORT;
-	}
-
-	return 0;
-}
-
-static int __init l4_add_card(int card_no)
-{
-	int cal[4] = { 255, 255, 255, 255 };
-	int i, rev, result;
-	struct l4 *l4;
-
-	outb(L4_SELECT_ANALOG, L4_PORT);
-	outb(L4_SELECT_DIGITAL + card_no, L4_PORT);
-
-	if (inb(L4_PORT) & L4_BUSY)
-		return -1;
-	outb(L4_CMD_ID, L4_PORT);
-
-	if (l4_wait_ready())
-		return -1;
-
-	if (inb(L4_PORT) != L4_SELECT_DIGITAL + card_no)
-		return -1;
-
-	if (l4_wait_ready())
-		return -1;
-	if (inb(L4_PORT) != L4_ID)
-		return -1;
-
-	if (l4_wait_ready())
-		return -1;
-	rev = inb(L4_PORT);
-
-	if (!rev)
-		return -1;
-
-	result = l4_create_ports(card_no);
-	if (result)
-		return result;
-
-	printk(KERN_INFO "gameport: PDPI Lightning 4 %s card v%d.%d at %#x\n",
-		card_no ? "secondary" : "primary", rev >> 4, rev, L4_PORT);
-
-	for (i = 0; i < 4; i++) {
-		l4 = &l4_ports[card_no * 4 + i];
-
-		if (rev > 0x28)		/* on 2.9+ the setcal command works correctly */
-			l4_setcal(l4->port, cal);
-		gameport_register_port(l4->gameport);
-	}
-
-	return 0;
-}
-
-static int __init l4_init(void)
-{
-	int i, cards = 0;
-
-	if (!request_region(L4_PORT, 1, "lightning"))
-		return -EBUSY;
-
-	for (i = 0; i < 2; i++)
-		if (l4_add_card(i) == 0)
-			cards++;
-
-	outb(L4_SELECT_ANALOG, L4_PORT);
-
-	if (!cards) {
-		release_region(L4_PORT, 1);
-		return -ENODEV;
-	}
-
-	return 0;
-}
-
-static void __exit l4_exit(void)
-{
-	int i;
-	int cal[4] = { 59, 59, 59, 59 };
-
-	for (i = 0; i < 8; i++)
-		if (l4_ports[i].gameport) {
-			l4_setcal(l4_ports[i].port, cal);
-			gameport_unregister_port(l4_ports[i].gameport);
-		}
-
-	outb(L4_SELECT_ANALOG, L4_PORT);
-	release_region(L4_PORT, 1);
-}
-
-module_init(l4_init);
-module_exit(l4_exit);
diff --git a/drivers/input/gameport/ns558.c b/drivers/input/gameport/ns558.c
deleted file mode 100644
index f70a96c4f1fd..000000000000
--- a/drivers/input/gameport/ns558.c
+++ /dev/null
@@ -1,267 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- *  Copyright (c) 1999-2001 Vojtech Pavlik
- *  Copyright (c) 1999 Brian Gerst
- */
-
-/*
- * NS558 based standard IBM game port driver for Linux
- */
-
-#include <asm/io.h>
-
-#include <linux/module.h>
-#include <linux/ioport.h>
-#include <linux/init.h>
-#include <linux/delay.h>
-#include <linux/gameport.h>
-#include <linux/slab.h>
-#include <linux/pnp.h>
-
-MODULE_AUTHOR("Vojtech Pavlik <vojtech@ucw.cz>");
-MODULE_DESCRIPTION("Classic gameport (ISA/PnP) driver");
-MODULE_LICENSE("GPL");
-
-static int ns558_isa_portlist[] = { 0x201, 0x200, 0x202, 0x203, 0x204, 0x205, 0x207, 0x209,
-				    0x20b, 0x20c, 0x20e, 0x20f, 0x211, 0x219, 0x101, 0 };
-
-struct ns558 {
-	int type;
-	int io;
-	int size;
-	struct pnp_dev *dev;
-	struct gameport *gameport;
-	struct list_head node;
-};
-
-static LIST_HEAD(ns558_list);
-
-/*
- * ns558_isa_probe() tries to find an isa gameport at the
- * specified address, and also checks for mirrors.
- * A joystick must be attached for this to work.
- */
-
-static int ns558_isa_probe(int io)
-{
-	int i, j, b;
-	unsigned char c, u, v;
-	struct ns558 *ns558;
-	struct gameport *port;
-
-/*
- * No one should be using this address.
- */
-
-	if (!request_region(io, 1, "ns558-isa"))
-		return -EBUSY;
-
-/*
- * We must not be able to write arbitrary values to the port.
- * The lower two axis bits must be 1 after a write.
- */
-
-	c = inb(io);
-	outb(~c & ~3, io);
-	if (~(u = v = inb(io)) & 3) {
-		outb(c, io);
-		release_region(io, 1);
-		return -ENODEV;
-	}
-/*
- * After a trigger, there must be at least some bits changing.
- */
-
-	for (i = 0; i < 1000; i++) v &= inb(io);
-
-	if (u == v) {
-		outb(c, io);
-		release_region(io, 1);
-		return -ENODEV;
-	}
-	msleep(3);
-/*
- * After some time (4ms) the axes shouldn't change anymore.
- */
-
-	u = inb(io);
-	for (i = 0; i < 1000; i++)
-		if ((u ^ inb(io)) & 0xf) {
-			outb(c, io);
-			release_region(io, 1);
-			return -ENODEV;
-		}
-/*
- * And now find the number of mirrors of the port.
- */
-
-	for (i = 1; i < 5; i++) {
-
-		release_region(io & (-1 << (i - 1)), (1 << (i - 1)));
-
-		if (!request_region(io & (-1 << i), (1 << i), "ns558-isa"))
-			break;				/* Don't disturb anyone */
-
-		outb(0xff, io & (-1 << i));
-		for (j = b = 0; j < 1000; j++)
-			if (inb(io & (-1 << i)) != inb((io & (-1 << i)) + (1 << i) - 1)) b++;
-		msleep(3);
-
-		if (b > 300) {				/* We allow 30% difference */
-			release_region(io & (-1 << i), (1 << i));
-			break;
-		}
-	}
-
-	i--;
-
-	if (i != 4) {
-		if (!request_region(io & (-1 << i), (1 << i), "ns558-isa"))
-			return -EBUSY;
-	}
-
-	ns558 = kzalloc_obj(*ns558);
-	port = gameport_allocate_port();
-	if (!ns558 || !port) {
-		printk(KERN_ERR "ns558: Memory allocation failed.\n");
-		release_region(io & (-1 << i), (1 << i));
-		kfree(ns558);
-		gameport_free_port(port);
-		return -ENOMEM;
-	}
-
-	ns558->io = io;
-	ns558->size = 1 << i;
-	ns558->gameport = port;
-
-	port->io = io;
-	gameport_set_name(port, "NS558 ISA Gameport");
-	gameport_set_phys(port, "isa%04x/gameport0", io & (-1 << i));
-
-	gameport_register_port(port);
-
-	list_add(&ns558->node, &ns558_list);
-
-	return 0;
-}
-
-#ifdef CONFIG_PNP
-
-static const struct pnp_device_id pnp_devids[] = {
-	{ .id = "@P@0001" }, /* ALS 100 */
-	{ .id = "@P@0020" }, /* ALS 200 */
-	{ .id = "@P@1001" }, /* ALS 100+ */
-	{ .id = "@P@2001" }, /* ALS 120 */
-	{ .id = "ASB16fd" }, /* AdLib NSC16 */
-	{ .id = "AZT3001" }, /* AZT1008 */
-	{ .id = "CDC0001" }, /* Opl3-SAx */
-	{ .id = "CSC0001" }, /* CS4232 */
-	{ .id = "CSC000f" }, /* CS4236 */
-	{ .id = "CSC0101" }, /* CS4327 */
-	{ .id = "CTL7001" }, /* SB16 */
-	{ .id = "CTL7002" }, /* AWE64 */
-	{ .id = "CTL7005" }, /* Vibra16 */
-	{ .id = "ENS2020" }, /* SoundscapeVIVO */
-	{ .id = "ESS0001" }, /* ES1869 */
-	{ .id = "ESS0005" }, /* ES1878 */
-	{ .id = "ESS6880" }, /* ES688 */
-	{ .id = "IBM0012" }, /* CS4232 */
-	{ .id = "OPT0001" }, /* OPTi Audio16 */
-	{ .id = "YMH0006" }, /* Opl3-SA */
-	{ .id = "YMH0022" }, /* Opl3-SAx */
-	{ .id = "PNPb02f" }, /* Generic */
-	{ }
-};
-
-MODULE_DEVICE_TABLE(pnp, pnp_devids);
-
-static int ns558_pnp_probe(struct pnp_dev *dev, const struct pnp_device_id *did)
-{
-	int ioport, iolen;
-	struct ns558 *ns558;
-	struct gameport *port;
-
-	if (!pnp_port_valid(dev, 0)) {
-		printk(KERN_WARNING "ns558: No i/o ports on a gameport? Weird\n");
-		return -ENODEV;
-	}
-
-	ioport = pnp_port_start(dev, 0);
-	iolen = pnp_port_len(dev, 0);
-
-	if (!request_region(ioport, iolen, "ns558-pnp"))
-		return -EBUSY;
-
-	ns558 = kzalloc_obj(*ns558);
-	port = gameport_allocate_port();
-	if (!ns558 || !port) {
-		printk(KERN_ERR "ns558: Memory allocation failed\n");
-		kfree(ns558);
-		gameport_free_port(port);
-		return -ENOMEM;
-	}
-
-	ns558->io = ioport;
-	ns558->size = iolen;
-	ns558->dev = dev;
-	ns558->gameport = port;
-
-	gameport_set_name(port, "NS558 PnP Gameport");
-	gameport_set_phys(port, "pnp%s/gameport0", dev_name(&dev->dev));
-	port->dev.parent = &dev->dev;
-	port->io = ioport;
-
-	gameport_register_port(port);
-
-	list_add_tail(&ns558->node, &ns558_list);
-	return 0;
-}
-
-static struct pnp_driver ns558_pnp_driver = {
-	.name		= "ns558",
-	.id_table	= pnp_devids,
-	.probe		= ns558_pnp_probe,
-};
-
-#else
-
-static struct pnp_driver ns558_pnp_driver;
-
-#endif
-
-static int __init ns558_init(void)
-{
-	int i = 0;
-	int error;
-
-	error = pnp_register_driver(&ns558_pnp_driver);
-	if (error && error != -ENODEV)	/* should be ENOSYS really */
-		return error;
-
-/*
- * Probe ISA ports after PnP, so that PnP ports that are already
- * enabled get detected as PnP. This may be suboptimal in multi-device
- * configurations, but saves hassle with simple setups.
- */
-
-	while (ns558_isa_portlist[i])
-		ns558_isa_probe(ns558_isa_portlist[i++]);
-
-	return list_empty(&ns558_list) && error ? -ENODEV : 0;
-}
-
-static void __exit ns558_exit(void)
-{
-	struct ns558 *ns558, *safe;
-
-	list_for_each_entry_safe(ns558, safe, &ns558_list, node) {
-		gameport_unregister_port(ns558->gameport);
-		release_region(ns558->io & ~(ns558->size - 1), ns558->size);
-		kfree(ns558);
-	}
-
-	pnp_unregister_driver(&ns558_pnp_driver);
-}
-
-module_init(ns558_init);
-module_exit(ns558_exit);
-- 
2.43.0


