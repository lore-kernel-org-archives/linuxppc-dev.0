Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334F8606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7MuYnnt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhsQ4zQ9z3c5h;
	Sat, 12 Dec 2026 21:05:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::7"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069946;
	cv=none; b=HBN90C1Z2Xz72PbDzNwIqxmgC+dStsA9ZduDoirTaWWVxZWpVHtNUShp+wwFf0CSztWfwCDSEBhxkW4Zxq0HvDl3jBa01yLY687groy5jY8cmYUaliojIRMjdbUgu49i/kqhz+1ze8qux0uwCOj4p0hio83krtWEWhLp647qxkySpTtD3dV/19YtmlKZRcAndsG2QycCDWYb+ZQL8dYHVbFmsuyQGBH34HbQo1wuqJC+rR9hIcR3IiSrl2NQnk5+ooh9oPti9K7Cn76cTpYdqm/LkgOrb9FDASpHn//AAneUMFgBe4uuzhPiNmZUUY594JngkdQb7M9IBmdgShvVRA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069946; c=relaxed/relaxed;
	bh=2nBYz4sDOzt8eQjsgMp+SLOeuTrxJD3gOmHuiLSXWWs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Zy99qm/AiGNKHO7gk8N2odrV3s6UrcAuHnza1EOvnLnnYiaANYY2kXUPb1M0rx47us1uWgjE1cwgMLlQAfhKWucqMZ3brCqn2FgBGfrAcKBkA2ZqPv7HtoPRg2vRmtxKPKI2paHm7fIuR1PL8oB8YzWZ0PEWditI1JYYUajw9Pc6iZcsLIb3jyFGmfasNH78dLeRTwzbnLJZMJMqUTk9MU6wO1fv6WBvVCYvRlpv8aIls/XpFq3zJBxkGs+WAZEv/VDtPSl5HWPZgyN3R02jnW7LtNX9ag8ENlHNDB3s0ftmkIqIJsWud1wdgTzM7c8dtFtRd6Eh4kMFD3BOrsQ/1w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7MuYnnt; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::7; helo=mail-dl2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7MuYnnt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::7; helo=mail-dl2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x07.google.com (mail-dl2-x07.google.com [IPv6:2607:f8b0:4864:38::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhsP5C1Bz3c5f
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:05:45 +1100 (AEDT)
Received: by mail-dl2-x07.google.com with SMTP id a92af1059eb24-1b5e3f5d364so268087c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069944; x=1797674744; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2nBYz4sDOzt8eQjsgMp+SLOeuTrxJD3gOmHuiLSXWWs=;
        b=x7MuYnntq/qsY526tzOxWdYVoSO9TLCIeJBQ3fYOTxeBBz7fUDkR73BYs6pOssRHlh
         47jQgxyc9D1CXlGEF70FjjeEJJ79niYBPZC33UTcfm4zcYcKoF7ZCQfAcbxE0kYmu0YF
         hgacpLMqa63ONxsnWvKlKZEc3xUahgbBb6AE4IAyQJYr98aAn/v+3p8WdySLid5WMAIS
         My/Q/Y9kMV43NoWM+c+TEi0DCgy9EvYmest9uliwxBSIVKvz9umcB3SqP9aGs8oklhSe
         dqwAxJw7lcBu6gbfXwZuxntaMXR9iy9XH8j+e4Ytq4npHxlCXbIEfAvHMNn9/39pwEXY
         yo0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069944; x=1797674744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2nBYz4sDOzt8eQjsgMp+SLOeuTrxJD3gOmHuiLSXWWs=;
        b=P977vHhy0OHMCscvQVSKX4ffYiLLx+Krt3ceGZQVMWN3zIZkIxA0xmCG5+9KzV/zHT
         iWZvTNzY7nqUH3F9MGKwFe3Gt33BrgAzv3+XfH8Lo+5VVfotMaQNb/C9UAcf2jVF71Tf
         EE33heUvbgV8zUslLsH7YSNcbbulqx9xU68fpxfA1g68aAJ7rUTr6ajE2e4dMo1kZ5JU
         9XjeDqhMEsQQ6e+LnZglQJzwAj2bkdT6s/uwfTnULIpJ0i0F9WK+doFYzeP9FuPRw4zl
         ePUMN2xF1aT178nbtiNEXK3dGRUW9IlZarQEmc4HJmQgVnLR2+wOtqQ7P88HgS0YsEfC
         xnBg==
X-Forwarded-Encrypted: i=1; AL+hErE+rb3jgWK/hFLavVBjBc5PooHrt9rASuWfiFLbRQDV4mS0mS3qwWTLgObkEnq0GfVp7omLllHU4+j2FzM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/z6paxnNPhw3QF08bg/n4AR5mOvEZt1XXprYgIMbqZWAtloX8J
	lAUNgwK8CkI1ADlWSVFz+Jjkc8ZBxuy5rp/JT+rZdcTqGzzZPRb+R334
X-Gm-Gg: AZFdTZcNCTVczwm6VPzLNZkYfIqZOw8/cHSVwGfLmWT5NpbjbPrxvMg4u4Y7fN719oD
	3XoAMVPGtJVocqk7TmDEu6VjriELpxD3t/6Jqf0DHsJFiy1rbt3/NSaQOUuC6JbWGB1tFQz7/Uh
	b18aydSCwcB6MweYvQY6r8mrpikorqPFOK+4lLFJSqIW9dZltOm5aN3tKZXeLNOuYBVXeJTtL5j
	394C9YpTJN+l0L5C1PHd1YeHpkI5SN0zhXyb6l6hR1nGkMrc8JEwkkPxGEt5zLJKbFWO1P4FkH9
	Lm3jK/8OroNFayKyR33224UlC2zSBw4xfdsYJ0Vzk3MsCuBA+azfKqtSZTzwGQb8KR/+5B1rW8f
	VpLftGaYRoJZ7qHNi8LwbFE0XMpgxZp/WJH20ybxVc5PVavgGGFi9X1WvVk6JYIwcsyHxqq1MMN
	rfwNNWceql5DBn7mZHRVX58UMMcG9c/yOnFj8GyfwkBIbYn79GrGekY82Vy7ENibOoXlZrZwl6F
	MJAdCX0fAR7FOrOXodlJ3ILag3QhJtqxV+xAzfFCjeaHidYZSF5qhv4PHuSvCtzwvvmHwk9esZz
	MN5DraHxgRavLFFUIaYrHCMfpxirEnpkzDHdtMrPH5GaLHYltlmmPGkQEwEHXlbydcTkO/C2AmL
	fYnx4epUI72Mr5hej56kjg5Yz1x+1QruaoCeP3tX9a5soZ9kITNE4fpuNVx9mRzXCZtPDQBhkJ9
	8qCumWWkKqEjNN5DCh3OaGk5cPTI9ME4QZjXSgBj02
X-Received: by 2002:a05:7023:a47:10b0:1b2:43ac:d3a3 with SMTP id a92af1059eb24-1b6252bbb72mr263044c88.24.1797069943813;
        Sat, 12 Dec 2026 02:05:43 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:43 -0800 (PST)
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
Subject: [PATCH 17/30] ALSA: gus: remove gameport support
Date: Sat, 12 Dec 2026 02:02:22 -0800
Message-ID: <20261212100235.42454-18-enelsonmoore@gmail.com>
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
it from the gus sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst | 10 -----
 include/sound/gus.h                        |  1 -
 sound/isa/gus/gus_main.c                   | 50 ----------------------
 sound/isa/gus/gus_reset.c                  | 10 ++++-
 sound/isa/gus/gusclassic.c                 |  6 ---
 sound/isa/gus/gusextreme.c                 |  6 ---
 sound/isa/gus/gusmax.c                     |  5 ---
 sound/isa/gus/interwave.c                  |  5 ---
 8 files changed, 9 insertions(+), 84 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index b651f3c7318f..b4636e5199f4 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -927,8 +927,6 @@ dma1
     DMA # for GF1 chip (1,3,5,6,7)
 dma2
     DMA # for GF1 chip (1,3,5,6,7,-1=disable)
-joystick_dac
-    0 to 31, (0.59V-4.52V or 0.389V-2.98V)
 voices
     GF1 voices limit (14-32)
 pcm_voices
@@ -957,8 +955,6 @@ dma8
     DMA # for ES-1688 chip (0,1,3)
 dma1
     DMA # for GF1 chip (1,3,5,6,7)
-joystick_dac
-    0 to 31, (0.59V-4.52V or 0.389V-2.98V)
 voices
     GF1 voices limit (14-32)
 pcm_voices
@@ -979,8 +975,6 @@ dma1
     DMA # for GF1 chip (1,3,5,6,7)
 dma2
     DMA # for GF1 chip (1,3,5,6,7,-1=disable)
-joystick_dac
-    0 to 31, (0.59V-4.52V or 0.389V-2.98V)
 voices
     GF1 voices limit (14-32)
 pcm_voices
@@ -1339,8 +1333,6 @@ Module snd-interwave
 Module for Gravis UltraSound PnP, Dynasonic 3-D/Pro, STB Sound Rage 32
 and other sound cards based on AMD InterWave (tm) chip.
 
-joystick_dac
-    0 to 31, (0.59V-4.52V or 0.389V-2.98V)
 midi
     1 = MIDI UART enable, 0 = MIDI UART disable (default)
 pcm_voices
@@ -1370,8 +1362,6 @@ Module for UltraSound 32-Pro (sound card from STB used by Compaq)
 and other sound cards based on AMD InterWave (tm) chip with TEA6330T
 circuit for extended control of bass, treble and master volume.
 
-joystick_dac
-    0 to 31, (0.59V-4.52V or 0.389V-2.98V)
 midi
     1 = MIDI UART enable, 0 = MIDI UART disable (default)
 pcm_voices
diff --git a/include/sound/gus.h b/include/sound/gus.h
index 3feb42627de1..11a3732f04e4 100644
--- a/include/sound/gus.h
+++ b/include/sound/gus.h
@@ -406,7 +406,6 @@ struct snd_gus_card {
 	unsigned short revision;	/* revision of chip */
 	unsigned short max_cntrl_val;	/* GUS MAX control value */
 	unsigned short mix_cntrl_reg;	/* mixer control register */
-	unsigned short joystick_dac;	/* joystick DAC level */
 	int timer_dev;			/* timer device */
 
 	struct snd_gf1 gf1;	/* gf1 specific variables */
diff --git a/sound/isa/gus/gus_main.c b/sound/isa/gus/gus_main.c
index 6adf8b698e2b..b8b98f72c7bb 100644
--- a/sound/isa/gus/gus_main.c
+++ b/sound/isa/gus/gus_main.c
@@ -22,55 +22,6 @@ MODULE_LICENSE("GPL");
 
 static int snd_gus_init_dma_irq(struct snd_gus_card * gus, int latches);
 
-static int snd_gus_joystick_info(struct snd_kcontrol *kcontrol, struct snd_ctl_elem_info *uinfo)
-{
-	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
-	uinfo->count = 1;
-	uinfo->value.integer.min = 0;
-	uinfo->value.integer.max = 31;
-	return 0;
-}
-
-static int snd_gus_joystick_get(struct snd_kcontrol *kcontrol, struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_gus_card *gus = snd_kcontrol_chip(kcontrol);
-	
-	ucontrol->value.integer.value[0] = gus->joystick_dac & 31;
-	return 0;
-}
-
-static int snd_gus_joystick_put(struct snd_kcontrol *kcontrol, struct snd_ctl_elem_value *ucontrol)
-{
-	struct snd_gus_card *gus = snd_kcontrol_chip(kcontrol);
-	int change;
-	unsigned char nval;
-	
-	nval = ucontrol->value.integer.value[0] & 31;
-	guard(spinlock_irqsave)(&gus->reg_lock);
-	change = gus->joystick_dac != nval;
-	gus->joystick_dac = nval;
-	snd_gf1_write8(gus, SNDRV_GF1_GB_JOYSTICK_DAC_LEVEL, gus->joystick_dac);
-	return change;
-}
-
-static const struct snd_kcontrol_new snd_gus_joystick_control = {
-	.iface = SNDRV_CTL_ELEM_IFACE_CARD,
-	.name = "Joystick Speed",
-	.info = snd_gus_joystick_info,
-	.get = snd_gus_joystick_get,
-	.put = snd_gus_joystick_put
-};
-
-static void snd_gus_init_control(struct snd_gus_card *gus)
-{
-	if (!gus->ace_flag)
-		snd_ctl_add(gus->card, snd_ctl_new1(&snd_gus_joystick_control, gus));
-}
-
-/*
- *
- */
-
 static int snd_gus_free(struct snd_gus_card *gus)
 {
 	if (gus->gf1.res_port2 == NULL)
@@ -378,7 +329,6 @@ static int snd_gus_check_version(struct snd_gus_card * gus)
 	}
 	strscpy(card->shortname, card->longname, sizeof(card->shortname));
 	gus->uart_enable = 1;	/* standard GUSes doesn't have midi uart trouble */
-	snd_gus_init_control(gus);
 	return 0;
 }
 
diff --git a/sound/isa/gus/gus_reset.c b/sound/isa/gus/gus_reset.c
index 998fa245708c..3948f4955ac0 100644
--- a/sound/isa/gus/gus_reset.c
+++ b/sound/isa/gus/gus_reset.c
@@ -283,7 +283,15 @@ static void snd_gf1_hw_start(struct snd_gus_card *gus, bool initial)
 	udelay(160);
 	snd_gf1_i_write8(gus, SNDRV_GF1_GB_RESET, 1);	/* disable IRQ & DAC */
 	udelay(160);
-	snd_gf1_i_write8(gus, SNDRV_GF1_GB_JOYSTICK_DAC_LEVEL, gus->joystick_dac);
+
+	/*
+	 * This is a remnant of gameport support. All GUS drivers set this
+	 * value to 29 by default and provided a module parameter to change it.
+	 * Removing it would probably work, but since it could possibly also
+	 * affect other functionality, keeping it is the safer option without
+	 * access to this hardware to test the change.
+	 */
+	snd_gf1_i_write8(gus, SNDRV_GF1_GB_JOYSTICK_DAC_LEVEL, 29);
 
 	if (initial) {
 		snd_gf1_init_software_state(gus);
diff --git a/sound/isa/gus/gusclassic.c b/sound/isa/gus/gusclassic.c
index 363c819ced89..7b555ac87429 100644
--- a/sound/isa/gus/gusclassic.c
+++ b/sound/isa/gus/gusclassic.c
@@ -31,8 +31,6 @@ static long port[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;	/* 0x220,0x230,0x240,0x250,0
 static int irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;	/* 3,5,9,11,12,15 */
 static int dma1[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 1,3,5,6,7 */
 static int dma2[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 1,3,5,6,7 */
-static int joystick_dac[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 29};
-				/* 0 to 31, (0.59V-4.52V or 0.389V-2.98V) */
 static int channels[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 24};
 static int pcm_channels[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 2};
 
@@ -50,8 +48,6 @@ module_param_hw_array(dma1, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma1, "DMA1 # for " CRD_NAME " driver.");
 module_param_hw_array(dma2, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma2, "DMA2 # for " CRD_NAME " driver.");
-module_param_array(joystick_dac, int, NULL, 0444);
-MODULE_PARM_DESC(joystick_dac, "Joystick DAC level 0.59V-4.52V or 0.389V-2.98V for " CRD_NAME " driver.");
 module_param_array(channels, int, NULL, 0444);
 MODULE_PARM_DESC(channels, "GF1 channels for " CRD_NAME " driver.");
 module_param_array(pcm_channels, int, NULL, 0444);
@@ -151,8 +147,6 @@ static int snd_gusclassic_probe(struct device *dev, unsigned int n)
 	if (error < 0)
 		return error;
 
-	gus->joystick_dac = joystick_dac[n];
-
 	error = snd_gus_initialize(gus);
 	if (error < 0)
 		return error;
diff --git a/sound/isa/gus/gusextreme.c b/sound/isa/gus/gusextreme.c
index 0984731740c4..299554840cf1 100644
--- a/sound/isa/gus/gusextreme.c
+++ b/sound/isa/gus/gusextreme.c
@@ -39,8 +39,6 @@ static int mpu_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;	/* 5,7,9,10 */
 static int gf1_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;	/* 2,3,5,9,11,12,15 */
 static int dma8[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 0,1,3 */
 static int dma1[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
-static int joystick_dac[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 29};
-				/* 0 to 31, (0.59V-4.52V or 0.389V-2.98V) */
 static int channels[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 24};
 static int pcm_channels[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 2};
 
@@ -71,8 +69,6 @@ module_param_hw_array(dma8, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma8, "8-bit DMA # for " CRD_NAME " driver.");
 module_param_hw_array(dma1, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma1, "GF1 DMA # for " CRD_NAME " driver.");
-module_param_array(joystick_dac, int, NULL, 0444);
-MODULE_PARM_DESC(joystick_dac, "Joystick DAC level 0.59V-4.52V or 0.389V-2.98V for " CRD_NAME " driver.");
 module_param_array(channels, int, NULL, 0444);
 MODULE_PARM_DESC(channels, "GF1 channels for " CRD_NAME " driver.");
 module_param_array(pcm_channels, int, NULL, 0444);
@@ -268,8 +264,6 @@ static int snd_gusextreme_probe(struct device *dev, unsigned int n)
 	if (error < 0)
 		return error;
 
-	gus->joystick_dac = joystick_dac[n];
-
 	error = snd_gus_initialize(gus);
 	if (error < 0)
 		return error;
diff --git a/sound/isa/gus/gusmax.c b/sound/isa/gus/gusmax.c
index f1fd7ff2121d..c006a84cb4d2 100644
--- a/sound/isa/gus/gusmax.c
+++ b/sound/isa/gus/gusmax.c
@@ -29,8 +29,6 @@ static long port[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;	/* 0x220,0x230,0x240,0x250,0
 static int irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;	/* 2,3,5,9,11,12,15 */
 static int dma1[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 1,3,5,6,7 */
 static int dma2[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 1,3,5,6,7 */
-static int joystick_dac[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 29};
-				/* 0 to 31, (0.59V-4.52V or 0.389V-2.98V) */
 static int channels[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 24};
 static int pcm_channels[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 2};
 
@@ -48,8 +46,6 @@ module_param_hw_array(dma1, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma1, "DMA1 # for GUS MAX driver.");
 module_param_hw_array(dma2, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma2, "DMA2 # for GUS MAX driver.");
-module_param_array(joystick_dac, int, NULL, 0444);
-MODULE_PARM_DESC(joystick_dac, "Joystick DAC level 0.59V-4.52V or 0.389V-2.98V for GUS MAX driver.");
 module_param_array(channels, int, NULL, 0444);
 MODULE_PARM_DESC(channels, "Used GF1 channels for GUS MAX driver.");
 module_param_array(pcm_channels, int, NULL, 0444);
@@ -113,7 +109,6 @@ static void snd_gusmax_init(int dev, struct snd_card *card,
 {
 	gus->equal_irq = 1;
 	gus->codec_flag = 1;
-	gus->joystick_dac = joystick_dac[dev];
 	/* init control register */
 	gus->max_cntrl_val = (gus->gf1.port >> 4) & 0x0f;
 	if (gus->gf1.dma1 > 3)
diff --git a/sound/isa/gus/interwave.c b/sound/isa/gus/interwave.c
index 115f900fa063..69fb3b1208fc 100644
--- a/sound/isa/gus/interwave.c
+++ b/sound/isa/gus/interwave.c
@@ -45,8 +45,6 @@ static long port_tc[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;	/* 0x350,0x360,0x370,0x38
 static int irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;	/* 2,3,5,9,11,12,15 */
 static int dma1[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 0,1,3,5,6,7 */
 static int dma2[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 0,1,3,5,6,7 */
-static int joystick_dac[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 29};
-				/* 0 to 31, (0.59V-4.52V or 0.389V-2.98V) */
 static int midi[SNDRV_CARDS];
 static int pcm_channels[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 2};
 static int effect[SNDRV_CARDS];
@@ -81,8 +79,6 @@ module_param_hw_array(dma1, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma1, "DMA1 # for InterWave driver.");
 module_param_hw_array(dma2, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma2, "DMA2 # for InterWave driver.");
-module_param_array(joystick_dac, int, NULL, 0444);
-MODULE_PARM_DESC(joystick_dac, "Joystick DAC level 0.59V-4.52V or 0.389V-2.98V for InterWave driver.");
 module_param_array(midi, int, NULL, 0444);
 MODULE_PARM_DESC(midi, "MIDI UART enable for InterWave driver.");
 module_param_array(pcm_channels, int, NULL, 0444);
@@ -491,7 +487,6 @@ static void snd_interwave_init(int dev, struct snd_gus_card *gus)
 	gus->codec_flag = 1;
 	gus->interwave = 1;
 	gus->max_flag = 1;
-	gus->joystick_dac = joystick_dac[dev];
 }
 
 static const struct snd_kcontrol_new snd_interwave_controls[] = {
-- 
2.43.0


