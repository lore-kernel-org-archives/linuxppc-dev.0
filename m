Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C758606A335
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVRKoLoF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhqV2z5Qz3c2F;
	Sat, 12 Dec 2026 21:04:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::5"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069846;
	cv=none; b=MkvR5xwjmTlWgj9E7G0VBTx+RK8YvPJr/vJk4SRcBlE8cIjNxvn16wiByLrCpg7ln5TBXv/dzM4yeNsm0fNk0tawv1kzhR7yG+U/pxw70HByDS9u1tQYRtpSYP9gKyNcXyAtI2LCfNZay6XyPgszV76EFeQ4ong6bEJOrT3pI5Tzu0eibzXhJqdzGt+Y6SykQ32u1bWUmtlq9Ci9xmKlk3iIegOJ5byAoJSDqXvlBA56bwnjnw9s4OUZF8LcxjQkNcHe6fWM/Z1h870+KrT7U99qzfv6r+Y2DKgpYOfW6ktSb1Wy8mbdsexAN1Vq8pBpxlpmydgkTKRC4ifHJQON1g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069846; c=relaxed/relaxed;
	bh=d9Vxq2RWWYwMaz2HhB2OzTP0ocBYmKHG/h79GQurIvM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hNarUiPLAo7zWwFfWa3/J9MIbAjfmhD/uKPl6FUOFf/04TFAP2sHlPvKxEaHJC9WVm8NqHhPVuPY8vc+XB5IZUsoz2lLMxKTV+n3E+Io+vOQknzzaCJU0NAnj521EQst7nEm2KHdd6BuKd8AOxHsDfP6qkZmoYTwwIoqkH/mZK2FA+xz07MsfadnDsHGx+HgbVGBAhg7gIJd9QNTd1XQpTHVWgmctQeQpeqsVSP5qISzSDmSq4koqa/2GcuGKLSp8gG60P9fkMmFn2wYKCl37Lj+5zI5THU53DvlIJ/uyWgxGbl9RykqEeAMr2jH+XN0szb2hN5buAP+MC3ZnxRe8A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVRKoLoF; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::5; helo=mail-dl2-x05.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVRKoLoF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::5; helo=mail-dl2-x05.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x05.google.com (mail-dl2-x05.google.com [IPv6:2607:f8b0:4864:38::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhqT5TRyz3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:04:05 +1100 (AEDT)
Received: by mail-dl2-x05.google.com with SMTP id a92af1059eb24-15901d262aeso19860c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069844; x=1797674644; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9Vxq2RWWYwMaz2HhB2OzTP0ocBYmKHG/h79GQurIvM=;
        b=YVRKoLoFZ3sum6hGfmuJHl9WYpd3Yxc1cUbT7uCLiM+JberlRg2WzNjkCS8KB/9Nfc
         r0UUnR44KORwk71hZuaul0l5eusc3LLO37zO1klGnY9Dp1qxiiBMMHr4iKkwYW8fF1CQ
         oo2BAZUQwNYrDmdGstiWcim+okERQ8O9+b+uP64s9h9gCbKN2Tl0UDdFH/QRvFgxq0tg
         b0tTKrVwoB30uJ/qOAK9dQLxpJZ1QUpV9OrCquJnOejvV8Phn5HcIVGggpZV/EQAMqy8
         yBAkIxjIY5HKgKRRSmBB7B5o3mwvFm55L5hjlhPzWUspKq8vUGcTsCe/Ix+4//J2RQEF
         7GGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069844; x=1797674644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9Vxq2RWWYwMaz2HhB2OzTP0ocBYmKHG/h79GQurIvM=;
        b=0ohbLkupDSWqe94GFCGYmxJPTwFdWXZ3tRiJffVAyiDVA3AmF0oEgDfAHtYLVEc40L
         9ijYdwQBJkq5VHtCylngxdb/+bv/ZVVNMi4XBjB8NTv5RckR1Yo+RUnbXeVSPlN5bohR
         A0zpT9jQhLkabwdfpjpYH8JTl9iinAa4a0ZCVbPHxCGyMLRjvWPwDcH7mk3yzc44BN+r
         OMK1XqVPKvxkiPDr9e/ZNrF9OfGK/MQWfCCpSuRcZkDDtu4ZjDYzqqZfSBKEsei3+baw
         CtpWT9g19hXyqq+r0+69D2ojTesWXCEgArni6PdMR96yT8fkJBzAZeusH3+D7jg9ow8v
         tS0A==
X-Forwarded-Encrypted: i=1; AL+hErHykqwGQhQ62bobsDIBeyHcLcRzAsBWY23NYZ1YfHphI4FoQ4O5mSO7N7wie98z3+MnQ8zTtC0QNAai6u0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/2bfCcclOmay/Fz0hzb96yqUg3nWmkixnaO0NsHjdvk7BFkyhc
	0IKYmKBNz5sq7ahImrPZNpF2EDj5ycfllsd5KlTe35l+eu5A4OMoUMto
X-Gm-Gg: AZFdTZcA8kgwahJ2+Edks4H+jh357LQWGh+SbKJOgZEPQ1kAojT5yqp+M4qIHYMokX3
	Gj/QYsS5TW60elQVWX1gk8iAsGFr6PFqQKb+B9D5gvDIl+za7dyzXzSVj82FTb9ElakH2zsfiCS
	72+T2hfY9tExDW5VyxmzP2zTLrnYVCSo9StHtmvq0X9Y6dja4w+CM1xFZ3wmemA4TpcahBiZzQs
	bkTgOtEYexUJbbk134OPqTFxsWiOaPfLA2pBFsHsVt1e4bSkApZ4dEbAeuoJyjzdklNBeB4S3bk
	E3WZ5ksQrD7s0TgxsPY6FmnniNiyA3dFC9FufpSfwbrn/7pGOXpShsGxgG/nqfVr5UO6KJp4e4t
	bCWeJ9CUIIifU+QfNRTpOVVZk38ePSex1CFmCdWxwVLer72N0Y+sOc77hn+2tspa2Dw4qI3KIBY
	s8MgxSkIxgtXMzlvMFcHt7ec6lnA2A51pApQM/7BOQJFGOVvwxP6Q1L08h09mK426aSZP/UPBWN
	eiWusoQqU2O/PBtwpFdbJGNHUb80Y0oZckcFvvLynXrrJFezW0oFo+OyYUMC980NRgEG1yB/X10
	ITsokWPWYtVrtnwUrwsP9WBxnyrdAw/jLagsNDytQrkn29aUkf4yUb/h0KQO+zIqZAnvoA90J6o
	mMFJ6ruWHy9Ubl9gLvsx0DpnJfEopa3aon0aDcUbS1IjwhgNy0jZHX+T4GFc7A9pojlYdSUR2UD
	Z5Q8amgFj4Z/g16PnGvIo=
X-Received: by 2002:a05:701b:2041:10b0:1b6:1917:4c98 with SMTP id a92af1059eb24-1b62167cbefmr1171955c88.11.1797069843515;
        Sat, 12 Dec 2026 02:04:03 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:03 -0800 (PST)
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
Subject: [PATCH 08/30] ALSA: cs4281: remove gameport support
Date: Sat, 12 Dec 2026 02:02:13 -0800
Message-ID: <20261212100235.42454-9-enelsonmoore@gmail.com>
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
it from the cs4281 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/cs4281.c | 114 ---------------------------------------------
 1 file changed, 114 deletions(-)

diff --git a/sound/pci/cs4281.c b/sound/pci/cs4281.c
index b831f1d50750..d0fc38c169ed 100644
--- a/sound/pci/cs4281.c
+++ b/sound/pci/cs4281.c
@@ -10,7 +10,6 @@
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <sound/core.h>
 #include <sound/control.h>
@@ -468,8 +467,6 @@ struct cs4281 {
 	unsigned int midcr;
 	unsigned int uartm;
 
-	struct gameport *gameport;
-
 	u32 suspend_regs[SUSPEND_REGISTERS];
 };
 
@@ -1153,120 +1150,10 @@ static void snd_cs4281_proc_init(struct cs4281 *chip)
 	}
 }
 
-/*
- * joystick support
- */
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-static void snd_cs4281_gameport_trigger(struct gameport *gameport)
-{
-	struct cs4281 *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return;
-	snd_cs4281_pokeBA0(chip, BA0_JSPT, 0xff);
-}
-
-static unsigned char snd_cs4281_gameport_read(struct gameport *gameport)
-{
-	struct cs4281 *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-	return snd_cs4281_peekBA0(chip, BA0_JSPT);
-}
-
-#ifdef COOKED_MODE
-static int snd_cs4281_gameport_cooked_read(struct gameport *gameport,
-					   int *axes, int *buttons)
-{
-	struct cs4281 *chip = gameport_get_port_data(gameport);
-	unsigned js1, js2, jst;
-	
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	js1 = snd_cs4281_peekBA0(chip, BA0_JSC1);
-	js2 = snd_cs4281_peekBA0(chip, BA0_JSC2);
-	jst = snd_cs4281_peekBA0(chip, BA0_JSPT);
-	
-	*buttons = (~jst >> 4) & 0x0F; 
-	
-	axes[0] = ((js1 & JSC1_Y1V_MASK) >> JSC1_Y1V_SHIFT) & 0xFFFF;
-	axes[1] = ((js1 & JSC1_X1V_MASK) >> JSC1_X1V_SHIFT) & 0xFFFF;
-	axes[2] = ((js2 & JSC2_Y2V_MASK) >> JSC2_Y2V_SHIFT) & 0xFFFF;
-	axes[3] = ((js2 & JSC2_X2V_MASK) >> JSC2_X2V_SHIFT) & 0xFFFF;
-
-	for (jst = 0; jst < 4; ++jst)
-		if (axes[jst] == 0xFFFF) axes[jst] = -1;
-	return 0;
-}
-#else
-#define snd_cs4281_gameport_cooked_read	NULL
-#endif
-
-static int snd_cs4281_gameport_open(struct gameport *gameport, int mode)
-{
-	switch (mode) {
-#ifdef COOKED_MODE
-	case GAMEPORT_MODE_COOKED:
-		return 0;
-#endif
-	case GAMEPORT_MODE_RAW:
-		return 0;
-	default:
-		return -1;
-	}
-	return 0;
-}
-
-static int snd_cs4281_create_gameport(struct cs4281 *chip)
-{
-	struct gameport *gp;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "CS4281 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->open = snd_cs4281_gameport_open;
-	gp->read = snd_cs4281_gameport_read;
-	gp->trigger = snd_cs4281_gameport_trigger;
-	gp->cooked_read = snd_cs4281_gameport_cooked_read;
-	gameport_set_port_data(gp, chip);
-
-	snd_cs4281_pokeBA0(chip, BA0_JSIO, 0xFF); // ?
-	snd_cs4281_pokeBA0(chip, BA0_JSCTL, JSCTL_SP_MEDIUM_SLOW);
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void snd_cs4281_free_gameport(struct cs4281 *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_cs4281_create_gameport(struct cs4281 *chip) { return -ENOSYS; }
-static inline void snd_cs4281_free_gameport(struct cs4281 *chip) { }
-#endif /* IS_REACHABLE(CONFIG_GAMEPORT) */
-
 static void snd_cs4281_free(struct snd_card *card)
 {
 	struct cs4281 *chip = card->private_data;
 
-	snd_cs4281_free_gameport(chip);
-
 	/* Mask interrupts */
 	snd_cs4281_pokeBA0(chip, BA0_HIMR, 0x7fffffff);
 	/* Stop the DLL Clock logic. */
@@ -1855,7 +1742,6 @@ static int snd_cs4281_probe(struct pci_dev *pci,
 	err = snd_opl3_hwdep_new(opl3, 0, 1, NULL);
 	if (err < 0)
 		return err;
-	snd_cs4281_create_gameport(chip);
 	strscpy(card->driver, "CS4281");
 	strscpy(card->shortname, "Cirrus Logic CS4281");
 	sprintf(card->longname, "%s at 0x%lx, irq %d",
-- 
2.43.0


