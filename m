Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF42606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSrYtsK6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhsp03znz3c71;
	Sat, 12 Dec 2026 21:06:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::9"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069965;
	cv=none; b=SQz3YtEFGojYxcCgH6japuy3oF2x4X1RQt1vNaidvUrWqGzuU82amY7v729fchjxpAnvynmaDhRB49iBKs1Mh4QudYuvJAQzdQmvH+/3m+dqKoluRGnzurvwdrGl1tzN5GuCPnGnmXNMl612MZYwKJojiTCmAXceiqfswXW/8Fx8FlG0F6L/kacnEPv6z6vae/yxgISZlFCRYvlDe4R0AFcA8DeqhCg9pzJPlr6ZFK1TEP0szp5HKh4ic07/hT/EwYtPt8zEn0ziUirHol8KuGA2S0GAmuKf6YcYkKos3YY/KdHemHVNPKpl5KZew9B9WTwhqFzO5Yl3/zRgx/kp2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069965; c=relaxed/relaxed;
	bh=jI9Mg4ntAjmF8JkAIJSiOU8m3ni+nwRTn/kejIQO2OA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WJ3MkI70e/k1uAw+T5nuYtac2KhwhF69WUuz/tgEChyF/J0v0QFFlY4eUXTXiobnerUlPfHkuH/ekDRYgW27nTXnPXjmO5uIBSESYPZwFMZf2eHMCCZj2c+8ybMDeZXmp9StYSXSpoLV8E60rF1wjhIF9Yf6aqt/UHP/ZutRPBhTIAXPlcuQcpEkSs8KCyD/WXyW8i+tpLurdjpI+d5e4RT2Y4cERIs6r7r+rWeoRE1wKzO73FzwSeqO2UArxd3x17WLR30Nbym5aiGUpuF7rqccsu1bFWhm7sRvBR7URmlsdzHZ0VGlR7KmLJ4JBj3X26CuxmyaEc4R+7DftC9uow==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSrYtsK6; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::9; helo=mail-dy2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSrYtsK6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::9; helo=mail-dy2-x09.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x09.google.com (mail-dy2-x09.google.com [IPv6:2607:f8b0:4864:36::9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhsn1zSCz3c6q
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:06:05 +1100 (AEDT)
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-38741546de9so615924eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069963; x=1797674763; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jI9Mg4ntAjmF8JkAIJSiOU8m3ni+nwRTn/kejIQO2OA=;
        b=xSrYtsK6Jbe909ph5vGpjMceVYqRUhF1bM8q1y0WzZblWu3QUfgT0aE4xtP2o/efnE
         w0qel8plJB8IGjf71uhYoXfToY4e29gCfgxj9m/Iobqsoowj24xVz6+C43ZeKlfRFeLb
         1Fq0EIpnGIuCDtKGlh3wg4TEj2kWGAD3vKTuZn8B6AtcV4V0hnpQk3bcPEjLXTvhXiQN
         +ZX2ERxLIqmJGJsQsqJtPXZ/6+ptIIEHa5ZKeiC8Tw80M+Zz4uI8P0+bZe6B27pwZ6KW
         qGjoz8KM0xeKlgAagR8ATEMP+n1VvPVtVO2rzCtZSjOKnJ1S5+uvUaJZGVMcpcDiz/Mh
         GGNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069963; x=1797674763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jI9Mg4ntAjmF8JkAIJSiOU8m3ni+nwRTn/kejIQO2OA=;
        b=hH7ZHt51Fnn/pR2tvnjpF/qGMpHFxYUW+etLQCchQlVW/NfE62hML43ArMSfnnWQmw
         30428GB2NbI+hQHPLnicxhLFVEZSOPfPZ31yV9dXQbMIUOdrG+EsQ7yD/DJdVOtBunuK
         Mlqc9SdW8c3DVNk78+4a7EbYnLFzflbtn52YYGaFdtfMMCFZR9zrE+ixmE1OiHEiKSXk
         8lhj+RINtQnHFyKcn5Uvubr5CYCyxmTdRpL04u/Ve2d26c0kwUQPCqPrFL/dsMFALMYY
         xjJAbPOC1Uqtt6SlYWDySSFC1nxQACPyIpPTcAqehgNPFwQSaGwAlJHTVStGyntjTN1E
         v07Q==
X-Forwarded-Encrypted: i=1; AL+hErFh9wHwZJyBh3kvg6qar+aZME6yXmm4GI99eyfb7V7AQk85ZXwy9hibGZk84VthqXPjnEpFg48FcAuah4A=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHrSE7HlweU7hzp67SfrEMmvq24kuglXl9o3tADb0qRnnHUGXT5
	VEf4GC0jrz6S0LVLdnY9By1kKoFlE4PDQeREP3e9kmzT3ATIXde+Iw1u
X-Gm-Gg: AZFdTZcwhqATAVS1wEteVLHawuvJ4zMNKl9A2Ib3P4XFlHyxM7BbIQ4zs63dpKrGtSN
	vgW9m7wuosGwBxHY1zvJuCmem2vCU8O5Clg9djKhGyNz8QsmJcxkhd97/3X5GR2y9L2mDWd6Qry
	ctWT06kXGWcv5odGfCtBqsqs48rJqEjCedi6z6RsgLpOaYRLq13G6X2BnV7geKTYulULAHO4EOw
	XT0hCtoP2jIhp5i4k1xk+2fGP9WId9f4/griQdQ5bM7FQ6l9jwIIwoPsMHfTSqqeezO8VvUG1yr
	lZ0M9lwko5WKVghW8vzOGB/1ZF/Ul/xVDzn9pl+TJFyWTck0L9DFWvf+sRc5/Qz7kuODgDzFuCQ
	xum+FUYN148EUX7daVtzbQYGz0XQb7/GEYc4fcOw//x1ZjJnsZGrKuxxMk+cxaDxipkPCh6daK4
	Z4lGSRh0QeMtoBkfgJliFmMzR+lMO+FWx6Tla7zogMnpKlcmudvPrUdCw2Fu1NpAEqPE7PCareA
	IfYNPDqG5TctOU1rWz/Y60BZxffntfjwSXvA5S6874PpzC2LgC95L+03XI1YCJiErYT4VTaOElD
	MmR7wbp+y04ssPfKdmDkV6HWsSG4z8FdCHEmfTMcjXQsHgEAscYYciUC/Z8M1HVaN2zDykgpt8L
	8eTMTkXIqF7lLBmcX1CB+OYFWaL+izT07nD3tP34Fz3oM2H48p1LowXrU0A6zBZ8Hft0kzqiGn7
	KRVHVmgvRK6QicZYS5ags=
X-Received: by 2002:a05:7300:2d07:b0:369:5583:bf4c with SMTP id 5a478bee46e88-389fc953678mr519072eec.28.1797069963200;
        Sat, 12 Dec 2026 02:06:03 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:02 -0800 (PST)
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
Subject: [PATCH 19/30] ALSA: msnd-classic: remove gameport support
Date: Sat, 12 Dec 2026 02:02:24 -0800
Message-ID: <20261212100235.42454-20-enelsonmoore@gmail.com>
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
it from the msnd-classic sound driver. (The msnd-classic driver uses
the same source file as msnd-pinnacle, with a macro used to
differentiate them.)

Also remove a stale reference to manual configuration of the Linux
MPU-401 driver, which is no longer necessary.

Code related to gameport configuration remains inside the shell archive
Documentation/sound/cards/multisound.sh because removing it would
require regenerating the archive, and that is not worth the effort for
such old hardware.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 Documentation/sound/cards/multisound.sh    | 28 +++++-----------------
 sound/isa/msnd/msnd_pinnacle.c             | 16 -------------
 3 files changed, 6 insertions(+), 40 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 1c075b89c208..44f98d1abd72 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1568,8 +1568,6 @@ ide_io1
     IDE port #1
 ide_irq
     IDE irq#
-joystick_io
-    Joystick I/O port
 
 The driver requires firmware files ``turtlebeach/msndinit.bin`` and
 ``turtlebeach/msndperm.bin`` in the proper firmware directory.
diff --git a/Documentation/sound/cards/multisound.sh b/Documentation/sound/cards/multisound.sh
index a915a1affcde..e6afcb16bc3d 100755
--- a/Documentation/sound/cards/multisound.sh
+++ b/Documentation/sound/cards/multisound.sh
@@ -76,10 +76,10 @@
 #  The Pinnacle and Fiji cards have an extra config port, either
 #  0x250, 0x260 or 0x270.  This port can be disabled to have the card
 #  configured strictly through PnP, however you lose the ability to
-#  access the IDE controller and joystick devices on this card when
-#  using PnP.  The included pinnaclecfg program in this shell archive
-#  can be used to configure the card in non-PnP mode, and in PnP mode
-#  you can use isapnptools.  These are described briefly here.
+#  access the IDE controller on this card when using PnP.  The included
+#  pinnaclecfg program in this shell archive can be used to configure
+#  the card in non-PnP mode, and in PnP mode you can use isapnptools.
+#  These are described briefly here.
 #
 #  pinnaclecfg is not required; you can use the snd-msnd-pinnacle module
 #  to fully configure the card as well.  However, pinnaclecfg can be
@@ -128,7 +128,7 @@
 #
 #  The second way is by running the card in non-PnP mode.  This
 #  actually has some advantages in that you can access some other
-#  devices on the card, such as the joystick and IDE controller.  To
+#  devices on the card, such as the IDE controller.  To
 #  configure the card, unpack this shell archive and build the
 #  pinnaclecfg program.  Using this program, you can assign the
 #  resource values to the card's devices, or disable the devices.  As
@@ -197,18 +197,6 @@
 #  insmod snd
 #  insmod mpu401 io=0x330 irq=9
 #
-# * To setup the joystick port on the Pinnacle in non-PnP mode (though
-#   you have to find the actual Linux joystick driver elsewhere), you
-#   can use pinnaclecfg:
-#
-#   pinnaclecfg 0x250 joystick 0x200
-#
-#  -- OR you can configure this using snd-msnd-pinnacle with the following:
-#
-#  modprobe snd
-#  insmod snd-msnd-lib
-#  insmod snd-msnd-pinnacle cfg=0x250 io=0x290 irq=5 mem=0xd0000 joystick_io=0x200
-#
 #
 #  snd-msnd-classic, snd-msnd-pinnacle Required Options
 #  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@@ -267,17 +255,13 @@
 #
 #  When the Pinnacle is in non-PnP mode, you can use the following
 #  options to configure particular devices.  If a full specification
-#  for a device is not given, then the device is not configured.  Note
-#  that you still must use a Linux driver for any of these devices
-#  once their resources are setup (such as the Linux joystick driver,
-#  or the MPU401 driver from OSS for the Kurzweil synth).
+#  for a device is not given, then the device is not configured.
 #
 #  mpu_io               I/O port of MPU (on-board Kurzweil synth)
 #  mpu_irq              IRQ of MPU (on-board Kurzweil synth)
 #  ide_io0		First I/O port of IDE controller
 #  ide_io1		Second I/O port of IDE controller
 #  ide_irq		IRQ IDE controller
-#  joystick_io          I/O port of joystick
 #
 #
 #  Obtaining and Creating Firmware Files
diff --git a/sound/isa/msnd/msnd_pinnacle.c b/sound/isa/msnd/msnd_pinnacle.c
index eac6e22362cc..55840ebe44a8 100644
--- a/sound/isa/msnd/msnd_pinnacle.c
+++ b/sound/isa/msnd/msnd_pinnacle.c
@@ -732,7 +732,6 @@ static long ide_io0[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 static long ide_io1[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 static int ide_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 
-static long joystick_io[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 /* If we have the digital daugherboard... */
 static int digital[SNDRV_CARDS];
 
@@ -774,7 +773,6 @@ module_param_hw_array(mpu_irq, int, irq, NULL, 0444);
 module_param_hw_array(ide_io0, long, ioport, NULL, 0444);
 module_param_hw_array(ide_io1, long, ioport, NULL, 0444);
 module_param_hw_array(ide_irq, int, irq, NULL, 0444);
-module_param_hw_array(joystick_io, long, ioport, NULL, 0444);
 #endif
 
 
@@ -953,20 +951,6 @@ static int snd_msnd_isa_probe(struct device *pdev, unsigned int idx)
 		if (err)
 			return err;
 	}
-
-	/* Joystick */
-	if (joystick_io[idx] != SNDRV_AUTO_PORT) {
-		dev_info(pdev, LOGNAME
-		       ": Configuring joystick to I/O 0x%lx\n",
-		       joystick_io[idx]);
-		err = snd_msnd_write_cfg_logical(chip, cfg[idx], 3,
-						 joystick_io[idx], 0,
-						 0, 0);
-
-		if (err)
-			return err;
-	}
-
 #endif /* MSND_CLASSIC */
 
 	set_default_audio_parameters(chip);
-- 
2.43.0


