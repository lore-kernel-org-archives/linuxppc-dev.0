Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63470606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4mXySjZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhq61zzhz3byl;
	Sat, 12 Dec 2026 21:03:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1242"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069826;
	cv=none; b=EzWrfI6Q9B2Wz/6JwTV1x0cX9iEDOrG/T7YZSWcYCIJq51g9phXz95QIOM3T2+TpOO7SOZSIBqIyA7OvtH5+tYV5LE2IItIfognkZy/Q1RMLBntwgjXEQs+TQRS7GNHze1KkSONdLygonNE3DjXjIf2AkODigO2KTfCvH+FS7Q2YhJOIcZLCK7LulUfliyRv67rZKM3ep8KoBrXfTurbAT4YCY6Zg3oqrJJmBX3p6oj61A0R4/GuCRO6dmpHuBeFYJoUqommqWIeYe3OWG1YMjG8nUI3PKz0Z5TyMnFMTim73/rmysW/uWPehUqCpj5MjDY3cn24zp+/59RfWM/cXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069826; c=relaxed/relaxed;
	bh=IaRgIAkfq2hoxnX+KJG0eXAB3YErflWOi2o9nJjNnYs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NfVt04Uy5Y7wf/43OD3lO5m2OYZObR82eRZKXWUUoqEDXXT9aQ/xq6s3HCHKxP+6/RUxZrXX2IfMXKiRl+8W/2osGKXi44kgb0RaTB17XgQ+ANRL4ArVAaCwahn42BJZXSOb8xvdWzET1nvPp9XdOn8ZFSrEqaaiK3Y1+TXJ9uQSzV20ZQbhe+YsfL9ebHPoptZbEE3wTD2rzpi/zWN/UMuG09G6DZ0Tm9JgLVzkHUNiaxVuTd5Q4FtQZ2ZY38zo4WKB2CL4crXl3sQg+NAucKI/yKkbHaGNbkPm62cIrXrEeIz8Wz+mhDFJ2P8MRkQWBG7qX9mFvZYHAZ3UG2PR9Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4mXySjZ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1242; helo=mail-dl1-x1242.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4mXySjZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1242; helo=mail-dl1-x1242.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1242.google.com (mail-dl1-x1242.google.com [IPv6:2607:f8b0:4864:20::1242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhq54cswz3by2
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:03:45 +1100 (AEDT)
Received: by mail-dl1-x1242.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1079688c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069823; x=1797674623; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IaRgIAkfq2hoxnX+KJG0eXAB3YErflWOi2o9nJjNnYs=;
        b=D4mXySjZcfV+LRZezoQSNfaff77q6r5h4Hcrg6ZAcpLrNF/pZdYtgjlGwsDhoAL5+Y
         WdrYesf6K/soLsEVoP2TdFoRPSWEXmClWNfq4YSnudQ9jvbL3e8hmtvxSxvx0n7GEwvD
         brA/PaBjVZNofWtFjXllg2SVUonHMlMxoQQveVzteMR0Ou8J7jMh+bGLgKS31wzrhZ/f
         h11Vn95dM5L903KQBkk/2/Pt7EGyaBNbFcXCEFqWyF+eVBbz+kD3h4vXlEA0zDjaYJ2G
         wxT7oo75UbNBwbCMuDb4B3xRJL3zE5UzVnnO9otPOTMnELJZUf6Cwakd37How06nOVlx
         9MWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069823; x=1797674623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IaRgIAkfq2hoxnX+KJG0eXAB3YErflWOi2o9nJjNnYs=;
        b=YL7R3lcHEItpfev3LYpwjkswr5k028CgW62GfemHBcVSWoAP882ocxfFYpWWU3IbLF
         GGzzwkD6T7JOVPxyIxF1ihyw/hUN6K3/K5YRsDyGRNizLQrIxKIN0wIVuyW8N2K7GRZC
         gDad2J4abSFhpcweWcN5xfMm5Lzhfi/DowWOr3lsZ5hr7vT7sE1nlQMOKXK6iYmAbAPF
         eb9Q9FV8uhGZ9siqD2okCfaRRX4gKmAn/RdPhyROSkcuAhjiif/zSMkNF9Aj6B3j01va
         ejytNWyVY9I2dnpokF43yLoN3Ck2YXoollOHhE8Xrw7YZBMkFJsT8guxMQm3RJOcAfrB
         OUsA==
X-Forwarded-Encrypted: i=1; AL+hErH6fP+ck2hHndXoMZfGAuH5c/1QqtSAABZKJNflrDQCrB5r+U5z8ZGqCDqhpF9OMbIzSbQ37wOtC2xI1og=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z95pHa0Dlzk1oV7AsDcc0lVLKucag++j5RrVmybBlzCWuH10E73
	YDeJiM4C066afMzaD4XyASKCjO/sCgtW71Pk18C6fa+nROraI4jGYsPk
X-Gm-Gg: AZFdTZeoLd7Zkss8iHMoazQwKbE8GzBnmPQcyX54M/SqMGidrBYciSrDGK7jU6nWZi0
	7HIdpTA3eHLj+F7BPbuPPOqcxEok0zr3XDvMw2pcp/HqgRVDh9yn2y6vRGIbRnC0/+HGFTQKHzt
	CqKvsR836e/EbuRk9Qm7UDuhClQLzAOmb9rk8x+ioS4jRm8Og9ut8g4fJJ1aIdbOGVnd+H+M2dw
	J9cpqRGVzHxMHOKIqDD+P6CKVHmQcKQYcw8e5j03q1vl7jpHj4/3V2l7uB1G7vt7LbIa0ixQ3Kt
	ki8hqHx4q8BF8vvjU7mNj6pZLsZPKOkEGtwDXKhDIdn1In13F9VbXTKE6VHHeiv0N17xgTid7Su
	BWcVt1VBqkRYHXn2VxDpY15nkY8v3jk6TUHx7ByHRfCE4Vueyt52/h1w45BWimoTo3Wxz+6+49X
	Z1v2L9ndUaxGYhjZXbUhXUXh0xbpwpXfnicDp2C73GF04LaWt7cEhx6eD668XB4HQx6jlOKVA8X
	mL/UL3TIDJTJcGBeSoHZgUJnAJOOOkJP5685HEwoFbgbMlAMJNMYZOnwdUTmeS4NKBIBNDVDl7J
	XwNK0uxnqTOpIUq02b9y+ojMHy4CQnuxrXUk4pPmKkd7ut8ttsVEUOJgLOqVP+OyP0IhY2d0fEb
	Q0S5KqYWnEVcYGg6c1bkX8qHiS/dD4lsFJFjDh5+9HMeP0eWmBTCwZ92Yz6B85uThKa5QaPCKXC
	03kIqBXHkOAH4/ojhdxtE=
X-Received: by 2002:a05:701b:450e:10b0:1b2:459d:331f with SMTP id a92af1059eb24-1b62115a45cmr1094629c88.16.1797069823362;
        Sat, 12 Dec 2026 02:03:43 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:42 -0800 (PST)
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
Subject: [PATCH 06/30] ALSA: cmi8328: remove gameport support
Date: Sat, 12 Dec 2026 02:02:11 -0800
Message-ID: <20261212100235.42454-7-enelsonmoore@gmail.com>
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
it from the cmi8328 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/cmi8328.c | 48 +--------------------------------------------
 1 file changed, 1 insertion(+), 47 deletions(-)

diff --git a/sound/isa/cmi8328.c b/sound/isa/cmi8328.c
index 4e6d823af103..fa569bdd4d27 100644
--- a/sound/isa/cmi8328.c
+++ b/sound/isa/cmi8328.c
@@ -12,7 +12,6 @@
 #include <linux/init.h>
 #include <linux/isa.h>
 #include <linux/module.h>
-#include <linux/gameport.h>
 #include <asm/dma.h>
 #include <sound/core.h>
 #include <sound/wss.h>
@@ -27,10 +26,6 @@ MODULE_AUTHOR("Ondrej Zary <linux@rainbow-software.org>");
 MODULE_DESCRIPTION("C-Media CMI8328");
 MODULE_LICENSE("GPL");
 
-#if IS_ENABLED(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 /* I/O port is configured by jumpers on the card to one of these */
 static const int cmi8328_ports[] = { 0x530, 0xe80, 0xf40, 0x604 };
 #define CMI8328_MAX	ARRAY_SIZE(cmi8328_ports)
@@ -43,9 +38,6 @@ static int dma1[CMI8328_MAX] =      {[0 ... (CMI8328_MAX-1)] = SNDRV_AUTO_DMA};
 static int dma2[CMI8328_MAX] =      {[0 ... (CMI8328_MAX-1)] = SNDRV_AUTO_DMA};
 static long mpuport[CMI8328_MAX] =  {[0 ... (CMI8328_MAX-1)] = SNDRV_AUTO_PORT};
 static int mpuirq[CMI8328_MAX] =    {[0 ... (CMI8328_MAX-1)] = SNDRV_AUTO_IRQ};
-#ifdef SUPPORT_JOYSTICK
-static bool gameport[CMI8328_MAX] = {[0 ... (CMI8328_MAX-1)] = true};
-#endif
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index value for CMI8328 soundcard.");
@@ -65,10 +57,6 @@ module_param_hw_array(mpuport, long, ioport, NULL, 0444);
 MODULE_PARM_DESC(mpuport, "MPU-401 port # for CMI8328 driver.");
 module_param_hw_array(mpuirq, int, irq, NULL, 0444);
 MODULE_PARM_DESC(mpuirq, "IRQ # for CMI8328 MPU-401 port.");
-#ifdef SUPPORT_JOYSTICK
-module_param_array(gameport, bool, NULL, 0444);
-MODULE_PARM_DESC(gameport, "Enable gameport.");
-#endif
 
 struct snd_cmi8328 {
 	u16 port;
@@ -76,9 +64,6 @@ struct snd_cmi8328 {
 	u8 wss_cfg;
 	struct snd_card *card;
 	struct snd_wss *wss;
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 /* CMI8328 configuration registers */
@@ -220,9 +205,6 @@ static int snd_cmi8328_probe(struct device *pdev, unsigned int ndev)
 	struct snd_card *card;
 	struct snd_opl3 *opl3;
 	struct snd_cmi8328 *cmi;
-#ifdef SUPPORT_JOYSTICK
-	struct resource *res;
-#endif
 	int err, pos;
 	static const long mpu_ports[] = { 0x330, 0x300, 0x310, 0x320, 0x332, 0x334,
 				   0x336, -1 };
@@ -369,31 +351,7 @@ static int snd_cmi8328_probe(struct device *pdev, unsigned int ndev)
 		(dma2[ndev] >= 0) ? dma2[ndev] : dma1[ndev]);
 
 	dev_set_drvdata(pdev, card);
-	err = snd_card_register(card);
-	if (err < 0)
-		return err;
-#ifdef SUPPORT_JOYSTICK
-	if (!gameport[ndev])
-		return 0;
-	/* gameport is hardwired to 0x200 */
-	res = devm_request_region(pdev, 0x200, 8, "CMI8328 gameport");
-	if (!res)
-		dev_warn(pdev, "unable to allocate gameport I/O port\n");
-	else {
-		struct gameport *gp = cmi->gameport = gameport_allocate_port();
-		if (cmi->gameport) {
-			gameport_set_name(gp, "CMI8328 Gameport");
-			gameport_set_phys(gp, "%s/gameport0", dev_name(pdev));
-			gameport_set_dev_parent(gp, pdev);
-			gp->io = 0x200;
-			/* Enable gameport */
-			snd_cmi8328_cfg_write(port, CFG1,
-					CFG1_SB_DISABLE | CFG1_GAMEPORT);
-			gameport_register_port(gp);
-		}
-	}
-#endif
-	return 0;
+	return snd_card_register(card);
 }
 
 static void snd_cmi8328_remove(struct device *pdev, unsigned int dev)
@@ -401,10 +359,6 @@ static void snd_cmi8328_remove(struct device *pdev, unsigned int dev)
 	struct snd_card *card = dev_get_drvdata(pdev);
 	struct snd_cmi8328 *cmi = card->private_data;
 
-#ifdef SUPPORT_JOYSTICK
-	if (cmi->gameport)
-		gameport_unregister_port(cmi->gameport);
-#endif
 	/* disable everything */
 	snd_cmi8328_cfg_write(cmi->port, CFG1, CFG1_SB_DISABLE);
 	snd_cmi8328_cfg_write(cmi->port, CFG2, 0);
-- 
2.43.0


