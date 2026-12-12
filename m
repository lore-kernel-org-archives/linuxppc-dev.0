Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC367606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1RjBU5r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhqb6Z3wz3c2L;
	Sat, 12 Dec 2026 21:04:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1242"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069851;
	cv=none; b=iW2OlNNtF11HPuTFEa6KY8jzPmx59XaqOYDfBkbIleWf3bCzNmuTPGQsFbYnR6XOjdX7D7kTpgHgLkV9RhNPWPngBILp3SE3WAZC7uQ0Yx+fYmOM5qRqRvyO5phHiJm7JsgulrFKpOj3Y+Thjb6+7Cr7kIrstt7DBnapg+Lal4582VFZxl1i1CzYu34G+q4Ef9q4BnNTqaAorHmWW9K+vG/hIUMk+k6UB6cJa+nXNtV6JPxLxsM1ciE+Y8XX24uo9ebL72doKLgdkgrYiAuKHgUw5dW7UUzkBmayRtel1JUCImXyPgZAAK7V1bAATkFZQe7pC678b+okqh4KbESkcA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069851; c=relaxed/relaxed;
	bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CmWAvROAzFax2yuPQdqQPHeVzeXj50i4aVieu/r+TuM/jxnd7pRrdwiTjOAbmgYs5kOBe/UUihg5oxrLaZa3NajKmgEYZgX8JhN7yC2jwFljEjCFxWFTrt50/1MQeTjwKXxWBmaXoIUtP6pLPsHESks804pSnxXcqi2dx9ZQTy3Onu26WcvvYm8/Q1ZNAGxgzJmF6gMfwqH04B4Z9f+lnz547ab93s4rlVSDTEmJN/2ohdE0mIqR80Rv1P0SpIx2Vo/gXA05LNn/RslnMr/wwju5HaqJ0zP0JTzSRbS1ofbvteE0aS9okn5/gyAvmTfG5/0zy2qWRwdizSLGvcucvA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1RjBU5r; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1242; helo=mail-dl1-x1242.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O1RjBU5r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1242; helo=mail-dl1-x1242.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1242.google.com (mail-dl1-x1242.google.com [IPv6:2607:f8b0:4864:20::1242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhqb279bz3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:04:11 +1100 (AEDT)
Received: by mail-dl1-x1242.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1079918c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069849; x=1797674649; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
        b=O1RjBU5rXhWC4lG8R5uAy95h2gOEJJJf8vZkSIuWQbz+16mHunj8eAAXHxyl2VvFgO
         Fp3QjXPVCE4j3kumKXHu2pIvr2UheXTdvdAWT+cppDv9sfqvrv8jlWe00e2R1i3K1Xgw
         l99Jo+6/SeizohLVsSijAOjMUQ3ODrLj2nXk2gJUZc2dl+fO6dV8a0GwDvqN0BZnb+Lw
         DrFSNXeACRGlJ972N8fjNInJF0Se7yYy7KrPIdrXjmBIi4GQl89rsMulz3imCzCko9wT
         Sctsu850otInm5F3VWa3mfa8wd+5w3jn8jA4YUj4W1uFNF3ZqtWqs1nSGeGPoPb5NaSn
         0FyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069849; x=1797674649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
        b=1GdEeueuiemb+GZPsr0dlUBfJ0E3VculfJOMQJvEb6GfLxxpVZ2E+gIpjpVneSG6cw
         X14muuLyizBxZSHIFDsBSvIoZ0EptDuVs0Q4X7flYrdSSIlrfmmHT3YwBrYqPA9j/XQP
         KnOk9wH30Vl2t3BIg6c60DH1a7kWOBiU5g923v1bYtwDJqr/yya6k1NW6NpRQ/fXumLV
         bpcMdaDKiFr0QffY7fZLi0cz5hC+313aZPzTuSeqSK59cVrcaZHJeJ0/PjD3+NuraM0m
         vueihV7MtrY+n+DAiu9+vFF5MEBKCLLzBpE7/dCi4FVpsrS5irorYHzwqkqV+qzAQkY2
         NefQ==
X-Forwarded-Encrypted: i=1; AL+hErHStcjpgG4XOjUFaCsXfdo1lzfX5XpTo67MkXKTkwCgIm16/FrfECg2UpjUcblk4sbdo4FcvzQWOBFzNtg=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8wo/AYXGFgVeM2dDEbbMAN8lP1RLjQRMGRG2pREimtXWbhPawp
	ZongEyS7EdfhTNcf/u2e0vhJBKAQffUvPY8Bk0lHvDxRa/fDB1C6RYLe
X-Gm-Gg: AZFdTZenZq3LLMuoBooeHKw0B+KHATX6jj5xxq0R5dt3ayu86RbOEMipKhqJzBQjqpv
	BEJzjM6pWYO04fJAMNfVcXwl5Juusqljk7nJN2swWqq/IpqGDAsMDZFXqwCEOsP0WBn+n4Bc2DI
	vFVD3RB7inh7dPJw/4YU42gNlCe1eU+UpiuH3FJlhFJNHmlq8JLnsVDhk+fm1uWUNImABDDjyj8
	DeTOvG8D1hjHjaFzEeQ+I1DAj8D03BJTuCL9ngf8Jbtx8L0h2g1fynn1VYfaUXd8OgxTPCJ9lDr
	wUZgZWqV1XYCFX+aiegENEoG9q9So72lAyNr1GdsaKmQS9QJB+M9qqV8+UYVv72E+946nijTBTj
	SplMWxFMvmLmfCzd2eb5rJu2KNOgk0tzaDIKKsi4Hgc0zYU7MUn7j5wPWrprcB630BCaUGnNpy6
	xDJf/rCxoxrk99ni2Go3ODuUS84wBBG5LWgiKdqjr7amZ5oSyXGbjqVatTXDUmjnLdC+C6uLuHt
	NybkaNBj45pmsaqbQgEqlNTec6IK+YFcaI/ABTYcLC91ypMrVOJ/72QkxTtOskm4Yp1dEg5JVkB
	4ksJcNUCP5eGCFKCTSQzlnIqr1ItaiJhXuDxTeYeofqeJpHcuhQ5X1aJ2ymXHPhXlZqBqBisHiT
	MC1AXL9l0oV4/bSfYQAeoUhEjMJeqkh/MQqpS1eJWPrkMVOdeYoUpY8H+Oz6ZqxUgt0Rtdua1g+
	SXD90xjrMrb4sQd69ceV4=
X-Received: by 2002:a05:701b:4651:20b0:1ae:d447:6c84 with SMTP id a92af1059eb24-1b62145804fmr1061777c88.19.1797069848959;
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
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
Subject: [PATCH 09/30] ALSA: cs46xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:14 -0800
Message-ID: <20261212100235.42454-10-enelsonmoore@gmail.com>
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
it from the cs46xx sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/cs46xx/cs46xx.c     |   2 -
 sound/pci/cs46xx/cs46xx.h     |   3 -
 sound/pci/cs46xx/cs46xx_lib.c | 106 ----------------------------------
 3 files changed, 111 deletions(-)

diff --git a/sound/pci/cs46xx/cs46xx.c b/sound/pci/cs46xx/cs46xx.c
index a4a0b36290d9..c22becac4c18 100644
--- a/sound/pci/cs46xx/cs46xx.c
+++ b/sound/pci/cs46xx/cs46xx.c
@@ -105,8 +105,6 @@ static int snd_card_cs46xx_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	snd_cs46xx_gameport(chip);
-
 	strscpy(card->driver, "CS46xx");
 	strscpy(card->shortname, "Sound Fusion CS46xx");
 	sprintf(card->longname, "%s at 0x%lx/0x%lx, irq %i",
diff --git a/sound/pci/cs46xx/cs46xx.h b/sound/pci/cs46xx/cs46xx.h
index c4f0a0b94270..fafce27e1205 100644
--- a/sound/pci/cs46xx/cs46xx.h
+++ b/sound/pci/cs46xx/cs46xx.h
@@ -1690,8 +1690,6 @@ struct snd_cs46xx {
 	int accept_valid;	/* accept mmap valid (for OSS) */
 	int in_suspend;
 
-	struct gameport *gameport;
-
 #ifdef CONFIG_SND_CS46XX_NEW_DSP
 	struct mutex spos_mutex;
 
@@ -1727,6 +1725,5 @@ int snd_cs46xx_pcm_center_lfe(struct snd_cs46xx *chip, int device);
 int snd_cs46xx_mixer(struct snd_cs46xx *chip, int spdif_device);
 int snd_cs46xx_midi(struct snd_cs46xx *chip, int device);
 int snd_cs46xx_start_dsp(struct snd_cs46xx *chip);
-int snd_cs46xx_gameport(struct snd_cs46xx *chip);
 
 #endif /* __SOUND_CS46XX_H */
diff --git a/sound/pci/cs46xx/cs46xx_lib.c b/sound/pci/cs46xx/cs46xx_lib.c
index 8f7e1716f2ea..1800050fde2d 100644
--- a/sound/pci/cs46xx/cs46xx_lib.c
+++ b/sound/pci/cs46xx/cs46xx_lib.c
@@ -37,7 +37,6 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/mutex.h>
 #include <linux/export.h>
 #include <linux/module.h>
@@ -2631,109 +2630,6 @@ int snd_cs46xx_midi(struct snd_cs46xx *chip, int device)
 	return 0;
 }
 
-
-/*
- * gameport interface
- */
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-static void snd_cs46xx_gameport_trigger(struct gameport *gameport)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return;
-	snd_cs46xx_pokeBA0(chip, BA0_JSPT, 0xFF);  //outb(gameport->io, 0xFF);
-}
-
-static unsigned char snd_cs46xx_gameport_read(struct gameport *gameport)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-	return snd_cs46xx_peekBA0(chip, BA0_JSPT); //inb(gameport->io);
-}
-
-static int snd_cs46xx_gameport_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-	unsigned js1, js2, jst;
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	js1 = snd_cs46xx_peekBA0(chip, BA0_JSC1);
-	js2 = snd_cs46xx_peekBA0(chip, BA0_JSC2);
-	jst = snd_cs46xx_peekBA0(chip, BA0_JSPT);
-	
-	*buttons = (~jst >> 4) & 0x0F; 
-	
-	axes[0] = ((js1 & JSC1_Y1V_MASK) >> JSC1_Y1V_SHIFT) & 0xFFFF;
-	axes[1] = ((js1 & JSC1_X1V_MASK) >> JSC1_X1V_SHIFT) & 0xFFFF;
-	axes[2] = ((js2 & JSC2_Y2V_MASK) >> JSC2_Y2V_SHIFT) & 0xFFFF;
-	axes[3] = ((js2 & JSC2_X2V_MASK) >> JSC2_X2V_SHIFT) & 0xFFFF;
-
-	for(jst=0;jst<4;++jst)
-		if(axes[jst]==0xFFFF) axes[jst] = -1;
-	return 0;
-}
-
-static int snd_cs46xx_gameport_open(struct gameport *gameport, int mode)
-{
-	switch (mode) {
-	case GAMEPORT_MODE_COOKED:
-		return 0;
-	case GAMEPORT_MODE_RAW:
-		return 0;
-	default:
-		return -1;
-	}
-	return 0;
-}
-
-int snd_cs46xx_gameport(struct snd_cs46xx *chip)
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
-	gameport_set_name(gp, "CS46xx Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gameport_set_port_data(gp, chip);
-
-	gp->open = snd_cs46xx_gameport_open;
-	gp->read = snd_cs46xx_gameport_read;
-	gp->trigger = snd_cs46xx_gameport_trigger;
-	gp->cooked_read = snd_cs46xx_gameport_cooked_read;
-
-	snd_cs46xx_pokeBA0(chip, BA0_JSIO, 0xFF); // ?
-	snd_cs46xx_pokeBA0(chip, BA0_JSCTL, JSCTL_SP_MEDIUM_SLOW);
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static inline void snd_cs46xx_remove_gameport(struct snd_cs46xx *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-int snd_cs46xx_gameport(struct snd_cs46xx *chip) { return -ENOSYS; }
-static inline void snd_cs46xx_remove_gameport(struct snd_cs46xx *chip) { }
-#endif /* CONFIG_GAMEPORT */
-
 #ifdef CONFIG_SND_PROC_FS
 /*
  *  proc interface
@@ -2848,8 +2744,6 @@ static void snd_cs46xx_free(struct snd_card *card)
 	if (chip->active_ctrl)
 		chip->active_ctrl(chip, 1);
 
-	snd_cs46xx_remove_gameport(chip);
-
 	if (chip->amplifier_ctrl)
 		chip->amplifier_ctrl(chip, -chip->amplifier); /* force to off */
 	
-- 
2.43.0


