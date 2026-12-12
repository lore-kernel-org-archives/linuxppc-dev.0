Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F15606A327
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnrlyCZD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhqj5Jd9z3c2W;
	Sat, 12 Dec 2026 21:04:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::9"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069857;
	cv=none; b=Cy6qat41B0dYMkxe7t+tPIO2kSGysxdfUO2xf3piEsbelDkDZ3ThZ/9axUi6hoaZ7V5umlOcjnZX7icVSoQHimE8Pa8IvoOTz8+ajOENeJLHZLQWQOX3F02hi31mvxGrCTZM7Sl5RbgrXMJnq/jizfXWUlbAMwXZtIPNf/6KoqdszQtJO0I86SSgb0LUi0vwQT8PF8oHw3btcnJdl8qGBulChlN3holnWKvw1Ga60jcpO/q5xMRwqO0iQUACbu/EvAgRamhqD34xL6EvIN5a8Fib0KL5DvuTlLyb9LHqAlhwpZVOnAfhVO/FbIPi2Er2qDQA8hMuVNMJJoj9FpnOxg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069857; c=relaxed/relaxed;
	bh=qIbCgKg9ZUMkVbunY6YQZLrp3znsIGU9sVgHTbX9IFk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NJCZdWFRSOEhtLdEkrN/oIyqrrKIydgrSDtoTZRC3xY32+fVyhm3D95Jwphi4OmywfSKksS1bktpSJfvz9ScrjSjFC+1jilzzzPaHTJzzxWzduvTWb+swiSPod3El2rlI8PXC8J2NFTpwmA/NAqg6CDZiJOY/9i8hT6lSjGyk6y69fE4H4g5tCaOR3Ix83UHVCk7cDu+4FQFmuES7A800ST53vprShNvXIfNogvheDgfSkfog7C+ED3CAap5wngJq3eAP+WbQLrFuzWfwP88Az5smCubQH0TRX8ZdOyciRUbkF6+Q74+ex7Bb6Uv4xTlXNEHo1RcxPxwp5qGRgjaZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnrlyCZD; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::9; helo=mail-dl2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnrlyCZD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::9; helo=mail-dl2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x09.google.com (mail-dl2-x09.google.com [IPv6:2607:f8b0:4864:38::9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhqh72swz3bfY
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:04:16 +1100 (AEDT)
Received: by mail-dl2-x09.google.com with SMTP id a92af1059eb24-1397ad3d891so782370c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069855; x=1797674655; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIbCgKg9ZUMkVbunY6YQZLrp3znsIGU9sVgHTbX9IFk=;
        b=WnrlyCZDPGRLGKIHnNXCy9qaPK/h77epnQCRO+psT8Xc9oAMykWBUjmUXwusrsuVQY
         NX1igqqIItPMmJWsLvn4hX6qcOCGZm6CH+b6wm3fuOpBta0DrB1O7behJIWJ9/tInfQl
         26vXJtsFeTeYmX3xJEEkNgFGq8r+x7fEcbwegrdkXZSNIPoYtCCEFO94apxYbO2c3Hzz
         kxe244TbGu7KfpsOGGm9KEwIJU+S8M6Yn/T36f+xVQBM37WezBiQv9xPUX7oVkcXJSJj
         xnaaJTdBCnrcEMzoyE54txV1S1EcPZipyWHUA3sNAdgF0BG03vCHCqX+oh55e99ewnCo
         NDgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069855; x=1797674655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qIbCgKg9ZUMkVbunY6YQZLrp3znsIGU9sVgHTbX9IFk=;
        b=n7kMXLLOXXHpYHTV0jxX2E0RfU+aDOKCyCQ+aBjA1JDOn0dl54u2y36qvJLjYFOttQ
         l8epOSBOQcKzS3B9inn6Kf/h1qE8fPyTzuIuIIRhk5alJlZEqiZiPNrK7Sp+eyfVgXGo
         OoXyDFbv8vVlVAKcoHTvdaERkkHq7G4cHEsqcB9DhQY1tqTSrV0Oje1QTdryE5CDv37t
         UwDDBDDtWFwGY6TMncV6zyu55E1XrRQM928eeGv5YAO8a5FkGUaHNRymDfufFLwFuVpd
         u4kBAWvd0dT73dDa2B8pq/qHEuKmofOiGPbAydYKPckcQFwFzW73cdo/ERZkKe0ioqVJ
         5Vig==
X-Forwarded-Encrypted: i=1; AL+hErGmmmZUYwPwK1gNJB+f188gYkKJYawZAGd6A6OMTpzpjAAe0E5sWlDkzgf6XAv/mZCTC8XlGSRTFq91cVE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+czmpT6hQ5FPyoX8m4Dr4nfP9yDeyJV9EuhBiGFkI6R7pa5Rpb
	uUR5lJbS8jW1eHrMpn2bVWm4wxXtKAxHBrBgJ69BhOEKBgWkn48dOKq6
X-Gm-Gg: AZFdTZe/izAN7E7OJYWVvOFV01F1XHobNxgphheAb3B5GNYJpk68azGczSz6dtn5LcJ
	u1KR58c86e11uge6qIZGpg4p43zoTimDIOxwMQP1RvAWJ0mB7/JBbXX3HyNeYzbrw6amgQIO009
	pCe+NFgTnXnJdCiV4hl9xrP60TxO4MdzXBGFTGT9YjS7f2Dv2PnwQgQDiw5rHkKDYphmT8Nl5CS
	dvPEuIgSSNXuW7fRYGVTTlTSDVtoX/RVxnsA5BQpSleuGVeN4RMPpNWHkdOGXepu5mZ8hEtWAze
	CCr58Ax3AqG6ExUlaHi5TePWez5KqSJFvy17puKBXFTRiTJkFkGeUawLYAh9fyUGmuGMJICtBW3
	gCzQta85IAznl7kA24nqbAKnBCaWfZfr/XN35JQMqjp+WZjwDqkyfZz00u21LAtSPg5vmbYtU9y
	SEbxldrL2Y54T2ZhtNVFJMIax+HGMxtfrU3dxiTouDODM4Fp2lVUqYNQSCHfN3uXFxwgRopFrZK
	3peqdzeP8ZNSQshtqKfd9aa6L4DjubUGnAUkmxJLTHNlIiGrnjIOuRBYJIdpwCBjQD7EikWVfB6
	3oVHegZ+NmZPdXpRHa1l0Fh/Go7zzV2PUeLQ/43LtQguFRmtSwVt6jsf/+SYoacCG6N2G2AVzDs
	WcSCy10dyLrfRZvnb1c3hv0Lk4MVAxjfIgwq/44GR0Budeh8TPgAWdL7mXa9Fol894rpijpU8V0
	APqG7x3hG8ZFcOHxum0vw=
X-Received: by 2002:a05:701a:cc46:20b0:168:3243:c937 with SMTP id a92af1059eb24-1b621b2a0bdmr883119c88.16.1797069854949;
        Sat, 12 Dec 2026 02:04:14 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:14 -0800 (PST)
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
Subject: [PATCH 10/30] ALSA: emu10k1: remove gameport support
Date: Sat, 12 Dec 2026 02:02:15 -0800
Message-ID: <20261212100235.42454-11-enelsonmoore@gmail.com>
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
it from the emu10k1 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/mips/configs/mtx1_defconfig      |   1 -
 arch/powerpc/configs/ppc6xx_defconfig |   1 -
 drivers/input/gameport/Kconfig        |  10 ---
 drivers/input/gameport/Makefile       |   1 -
 drivers/input/gameport/emu10k1-gp.c   | 108 --------------------------
 sound/pci/emu10k1/emu10k1_main.c      |  14 +---
 6 files changed, 4 insertions(+), 131 deletions(-)
 delete mode 100644 drivers/input/gameport/emu10k1-gp.c

diff --git a/arch/mips/configs/mtx1_defconfig b/arch/mips/configs/mtx1_defconfig
index 095176c3dbee..4866786baf91 100644
--- a/arch/mips/configs/mtx1_defconfig
+++ b/arch/mips/configs/mtx1_defconfig
@@ -321,7 +321,6 @@ CONFIG_SERIO_RAW=m
 CONFIG_GAMEPORT=m
 CONFIG_GAMEPORT_NS558=m
 CONFIG_GAMEPORT_L4=m
-CONFIG_GAMEPORT_EMU10K1=m
 CONFIG_GAMEPORT_FM801=m
 CONFIG_VT_HW_CONSOLE_BINDING=y
 CONFIG_SERIAL_8250=m
diff --git a/arch/powerpc/configs/ppc6xx_defconfig b/arch/powerpc/configs/ppc6xx_defconfig
index 8aab229fb909..a5997562cee1 100644
--- a/arch/powerpc/configs/ppc6xx_defconfig
+++ b/arch/powerpc/configs/ppc6xx_defconfig
@@ -543,7 +543,6 @@ CONFIG_INPUT_UINPUT=m
 CONFIG_SERIO_RAW=m
 CONFIG_GAMEPORT_NS558=m
 CONFIG_GAMEPORT_L4=m
-CONFIG_GAMEPORT_EMU10K1=m
 CONFIG_GAMEPORT_FM801=m
 # CONFIG_LEGACY_PTYS is not set
 CONFIG_SERIAL_NONSTANDARD=y
diff --git a/drivers/input/gameport/Kconfig b/drivers/input/gameport/Kconfig
index fe73b26e647a..009a168485f4 100644
--- a/drivers/input/gameport/Kconfig
+++ b/drivers/input/gameport/Kconfig
@@ -43,16 +43,6 @@ config GAMEPORT_L4
 	  To compile this driver as a module, choose M here: the
 	  module will be called lightning.
 
-config GAMEPORT_EMU10K1
-	tristate "SB Live and Audigy gameport support"
-	depends on PCI
-	help
-	  Say Y here if you have a SoundBlaster Live! or SoundBlaster
-	  Audigy card and want to use its gameport.
-
-	  To compile this driver as a module, choose M here: the
-	  module will be called emu10k1-gp.
-
 config GAMEPORT_FM801
 	tristate "ForteMedia FM801 gameport support"
 	depends on PCI && HAS_IOPORT
diff --git a/drivers/input/gameport/Makefile b/drivers/input/gameport/Makefile
index 73ad8fe4db79..475f59c79e08 100644
--- a/drivers/input/gameport/Makefile
+++ b/drivers/input/gameport/Makefile
@@ -6,7 +6,6 @@
 # Each configuration option enables a list of files.
 
 obj-$(CONFIG_GAMEPORT)		+= gameport.o
-obj-$(CONFIG_GAMEPORT_EMU10K1)	+= emu10k1-gp.o
 obj-$(CONFIG_GAMEPORT_FM801)	+= fm801-gp.o
 obj-$(CONFIG_GAMEPORT_L4)	+= lightning.o
 obj-$(CONFIG_GAMEPORT_NS558)	+= ns558.o
diff --git a/drivers/input/gameport/emu10k1-gp.c b/drivers/input/gameport/emu10k1-gp.c
deleted file mode 100644
index ee97621df59d..000000000000
--- a/drivers/input/gameport/emu10k1-gp.c
+++ /dev/null
@@ -1,108 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- *  Copyright (c) 2001 Vojtech Pavlik
- */
-
-/*
- * EMU10k1 - SB Live / Audigy - gameport driver for Linux
- */
-
-#include <asm/io.h>
-
-#include <linux/module.h>
-#include <linux/ioport.h>
-#include <linux/gameport.h>
-#include <linux/slab.h>
-#include <linux/pci.h>
-
-MODULE_AUTHOR("Vojtech Pavlik <vojtech@ucw.cz>");
-MODULE_DESCRIPTION("EMU10k1 gameport driver");
-MODULE_LICENSE("GPL");
-
-struct emu {
-	struct pci_dev *dev;
-	struct gameport *gameport;
-	int io;
-	int size;
-};
-
-static const struct pci_device_id emu_tbl[] = {
-
-	{ 0x1102, 0x7002, PCI_ANY_ID, PCI_ANY_ID }, /* SB Live gameport */
-	{ 0x1102, 0x7003, PCI_ANY_ID, PCI_ANY_ID }, /* Audigy gameport */
-	{ 0x1102, 0x7004, PCI_ANY_ID, PCI_ANY_ID }, /* Dell SB Live */
-	{ 0x1102, 0x7005, PCI_ANY_ID, PCI_ANY_ID }, /* Audigy LS gameport */
-	{ 0, }
-};
-
-MODULE_DEVICE_TABLE(pci, emu_tbl);
-
-static int emu_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
-{
-	struct emu *emu;
-	struct gameport *port;
-	int error;
-
-	emu = kzalloc_obj(*emu);
-	port = gameport_allocate_port();
-	if (!emu || !port) {
-		printk(KERN_ERR "emu10k1-gp: Memory allocation failed\n");
-		error = -ENOMEM;
-		goto err_out_free;
-	}
-
-	error = pci_enable_device(pdev);
-	if (error)
-		goto err_out_free;
-
-	emu->io = pci_resource_start(pdev, 0);
-	emu->size = pci_resource_len(pdev, 0);
-
-	emu->dev = pdev;
-	emu->gameport = port;
-
-	gameport_set_name(port, "EMU10K1");
-	gameport_set_phys(port, "pci%s/gameport0", pci_name(pdev));
-	port->dev.parent = &pdev->dev;
-	port->io = emu->io;
-
-	if (!request_region(emu->io, emu->size, "emu10k1-gp")) {
-		printk(KERN_ERR "emu10k1-gp: unable to grab region 0x%x-0x%x\n",
-			emu->io, emu->io + emu->size - 1);
-		error = -EBUSY;
-		goto err_out_disable_dev;
-	}
-
-	pci_set_drvdata(pdev, emu);
-
-	gameport_register_port(port);
-
-	return 0;
-
- err_out_disable_dev:
-	pci_disable_device(pdev);
- err_out_free:
-	gameport_free_port(port);
-	kfree(emu);
-	return error;
-}
-
-static void emu_remove(struct pci_dev *pdev)
-{
-	struct emu *emu = pci_get_drvdata(pdev);
-
-	gameport_unregister_port(emu->gameport);
-	release_region(emu->io, emu->size);
-	kfree(emu);
-
-	pci_disable_device(pdev);
-}
-
-static struct pci_driver emu_driver = {
-        .name =         "Emu10k1_gameport",
-        .id_table =     emu_tbl,
-        .probe =        emu_probe,
-	.remove =	emu_remove,
-};
-
-module_pci_driver(emu_driver);
diff --git a/sound/pci/emu10k1/emu10k1_main.c b/sound/pci/emu10k1/emu10k1_main.c
index b2fe2d164ba8..5c05ec16ffb1 100644
--- a/sound/pci/emu10k1/emu10k1_main.c
+++ b/sound/pci/emu10k1/emu10k1_main.c
@@ -284,18 +284,12 @@ static int snd_emu10k1_init(struct snd_emu10k1 *emu, int enable_ir)
 			outl(HCFG_AUDIOENABLE |
 			     HCFG_AC3ENABLE_CDSPDIF |
 			     HCFG_AC3ENABLE_GPSPDIF |
-			     HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
+			     HCFG_AUTOMUTE, emu->port + HCFG);
 		else
-			outl(HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
-	/* FIXME: Remove all these emu->model and replace it with a card recognition parameter,
-	 * e.g. card_capabilities->joystick */
-	} else if (emu->model == 0x20 ||
-	    emu->model == 0xc400 ||
-	    (emu->model == 0x21 && emu->revision < 6))
+			outl(HCFG_AUTOMUTE, emu->port + HCFG);
+	} else {
 		outl(HCFG_LOCKTANKCACHE_MASK | HCFG_AUTOMUTE, emu->port + HCFG);
-	else
-		/* With on-chip joystick */
-		outl(HCFG_LOCKTANKCACHE_MASK | HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
+	}
 
 	if (enable_ir) {	/* enable IR for SB Live */
 		if (emu->card_capabilities->emu_model) {
-- 
2.43.0


