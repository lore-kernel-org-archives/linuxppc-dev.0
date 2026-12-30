Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C91606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 21:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/vCjh3x
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k02bR2FqCz2y2T;
	Thu, 31 Dec 2026 08:02:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798646517;
	cv=none; b=D3YqIAYBft3i91iZZI6KD72cnFPpvUju2C9UkyHHayUMKeIFr6buBrpPykz439uP7dtc6w3A7QJxeYL3onfWuLhMxwX4R4C9fVa9K9mOWtkYv3h356K0VLEydiJsJLjpmRtZcAx4wuB08YUpi/RG4tHKATm2WnmAI+/qHe395QvkxS9ZcnZCugr168oBEHmNaxUCVbYNUfMq9fl/KXSADW5AX437u344up6cYTZ2uvxRAnU+eg8ca/cZ6PTDiGYzSLx/jVFWpVvF/bTLXyNtuFl/Q7Crme+lDtHBk360qOqRNI5vvDv6+ocuifClc0Q3kn06qUXAvQvMeFI7mD96Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798646517; c=relaxed/relaxed;
	bh=vvjDBPbwDWXlXyDSOfkUCfPWeLPMCLbBCuP3erIOFhE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=k1PxfV/qIDVZaDfoqvz50jC/VXhMc3ZHo8V4q81V0A6xH8b1n7EJBMClRliQQiH0/v0PT+Xt33/mE2M7rTi1Z/fKxwjTDTkVM7V+owDBmqegPYgypyZ1tUcWa09Wjw5ZD+qt8kqYtH1l46taiwKDksCZOIhCyGUcGt02GUGDgv6t/BiGGoZK3u9+ql2JfLJDN3OoSKcJfof5GvmARsal74l2btbrGPjVE9PyLbypTjjpxTtJlJ6VCuRu6l755hMv6fHdtmzIAuK/elYuISR2P0jt2xFOUVafM+f0pWSL1ig9dk7kDc1ISUVCGsdPyz+50URHIZEMtWUiMUgrOuHfDQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/vCjh3x; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=michele.dionisio@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/vCjh3x;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=michele.dionisio@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com [IPv6:2a00:1450:4864:20::32a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzvw41Z62z30VM
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 03:01:55 +1100 (AEDT)
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso63619095e9.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 08:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646512; x=1799251312; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vvjDBPbwDWXlXyDSOfkUCfPWeLPMCLbBCuP3erIOFhE=;
        b=M/vCjh3xH3vgPldsmgzIJHNMhVEP7sGYAXYIbWqAolYxJtLTxT81SbKnGr5DF4RpXP
         XT2j9Y0PbpefhngfgP1ykhoBd7l69hZLfJ8kaosLRImGB9++2MKhQwYDOnkNzdtelHtk
         TB5RyCHD8UQYcKPrQUgL7AwMGKoktCWapJIZIs1JW2AGQLBcyTy1grxC6pUJBXYVC+4b
         WPAi+36bSI9Y/r4qtM/Q1zthYbNCidwtE2toq8sKXLqlMcEN7l1dIDzIkHpwmywhieH2
         aSAHccVSyjUFKRGfchRIQpMG3Fqx2WIC7CjnZSY20cb76Vn70Y/ZNgc4ZL6AjK0JqCAO
         4L/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646512; x=1799251312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vvjDBPbwDWXlXyDSOfkUCfPWeLPMCLbBCuP3erIOFhE=;
        b=ImUWriY1FphICuqY37dFkDV8dV7CLEk7gVNv7IGvPcjpuEUqPMECNoBhZHMxHnnZwp
         +KD4LWfR/78kotZ1eco5Em4hLSJ3gEjtrLD8hqYmSH+rDfdetnDueDmn8B2WOLr0huGI
         Jl2q6xPDkvHnkhHQB+VZNv4EOv/oICaHQGgoMMTy4fs2IZEDh0Hs5M2je3s0w9S1wljZ
         xLqIGYjXc/NelwXpW58FmbD9KYXJf1nYMiPXjtDo3c8+Y84MnYHhv5tVcngB7ifa+BfX
         iuitPKHfWV25FuvNfFJP5in7jQHiJyLlFChVx3SWWxw2eCRhmylF90xc97yzYnuGUEG1
         Y0zQ==
X-Forwarded-Encrypted: i=1; AL+hErH2u/QGtTKuh2reRzhE7a0jpXGm0XzBQQmh0njhHZhX+lYuGODBf8zc1Wt+ERqpic+gkQKj5FUZ527Iypg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFEVlbnbRdTeeZkv81o4T6ar+rf1U35PHTYFPmsu3PH/EXmHD+I
	g6A4fGmK2KZ/xppAv6znk63eWlVMzFLmi3KUEUpD3x0+idT6u81HwZLk
X-Gm-Gg: AZFdTZf1j06VvsfbBoTLZG7dJ9HQo7vnEGETiKxP2Q1rSxjPFqe1wEAhtRWMXQIUnWi
	Yap4y6zU8m9np3pdp7L+CtQlecI9KRglAHTA71eZScTqoNwEYhRwiGLOMrLSg6wUNJAiBwqoypK
	P4/jp79RjiI+T30vDxf71ax5kFcVVIyGOY3+LsUM4iB04chDEe8c5j6/ckFV2LUqnQPsaBQQPze
	D6UzFSEGkCYK6B8zN7p/YHiOFelnPycgi5NeDvj3mLrFUhgxUAcQXnewFMI3cXFU2v/NIcQfied
	oVjaeIk2TvETFzx2Gabbqp4+Ybkqz8dYGPWxw5VbiaD5EiT6MwZfRxYUqHy+9RKKS6qIdVD821E
	TEamnSahcjnhgdH8kAPggFt+jsNZitpqzrzwMWAy+Xnb2aqXRko7Uoa72OvjlbtOdtoqqoDhCb6
	OsB5w6s+l+PX3+CwtPP2R5A19yYvbDRO/MPtelfEHuTwnRsG9BVaz89X5o0RBufon1E6RgCUO7e
	bJwkyWBsKg/wWUeACOU/+TvgTYhtnLCvM40VnPjq7ssx1zNXaax6wlp8TiGwW/6u/T+F77xofLr
	27rTB9+VTpwQcKxnEY/DBOnbTBvMsmFORhYAPh10ZabwkzYu+lYSZZgKTCMEM4HCGOW8Y5HeBOo
	XaeQ=
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr406842505e9.24.1798646512294;
        Wed, 30 Dec 2026 08:01:52 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.41.87.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm19034545e9.1.2026.12.30.08.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:01:51 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: michael@amarulasolutions.com,
	Michele Dionisio <michele.dionisio@gmail.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] ASoC: fsl_sai: start linked streams on the same frame
Date: Wed, 30 Dec 2026 17:01:21 +0100
Message-ID: <20261230160122.2992183-1-michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When Tx and Rx are synchronous, the stream that uses the clocks of the
opposite direction enables both directions, the stream that provides
them enables only its own. If playback and capture are linked
(snd_pcm_link()) and started together, the result depends on the order
used by ALSA, that is the reverse of the link order:

- the direction that provides the clocks is triggered first: it starts
  alone and the other one joins it on a later frame, so the delay
  between Tx and Rx changes at every start;
- the direction that uses the clocks is triggered first: it enables the
  opposite direction before its FIFO and DMA are ready, so a transmitter
  can start with an empty FIFO.

This matters when the SAI is clock consumer and the application needs a
constant delay between Tx and Rx, for example to compensate it.

Keep track of the substreams of both directions and, when the opposite
one is in the same group and in the same state (so it is going to be
triggered by the same action), let the first trigger only enable FIFO
requests and DMA. The second trigger enables the direction that uses
the clocks and then the one that provides them, as RM recommends, so
both start on the same frame. The interrupts of both directions are
enabled after them.

The state check leaves out the actions that trigger only one stream of
the group: e.g. snd_pcm_drain() stops a running capture before it starts
a prepared playback, and that playback starts as before. The drain of a
playback that never started, linked with a capture that is prepared but
was not started, still waits for a trigger that does not come, until the
drain timeout.

Streams of different SAIs in the same group are not aligned with each
other: each SAI only looks at its own two directions.

Not linked streams, asynchronous mode and DPCM back ends (their
substreams are never linked) keep the current behaviour.

Co-developed-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---

Build-tested only, with W=1: arm64 defconfig and x86_64 allmodconfig.
Not tested on hardware on this tree yet.

The code and the commit message were written with the help of an AI
assistant (Claude, Anthropic).

 sound/soc/fsl/fsl_sai.c | 85 +++++++++++++++++++++++++++++++++++++++--
 sound/soc/fsl/fsl_sai.h |  2 +
 2 files changed, 84 insertions(+), 3 deletions(-)

diff --git a/sound/soc/fsl/fsl_sai.c b/sound/soc/fsl/fsl_sai.c
index ae4e860a06543..f4a9f0f0c38d7 100644
--- a/sound/soc/fsl/fsl_sai.c
+++ b/sound/soc/fsl/fsl_sai.c
@@ -900,6 +900,43 @@ static void fsl_sai_config_disable(struct fsl_sai *sai, int dir)
 	regmap_update_bits(sai->regmap, FSL_SAI_xCSR(tx, ofs), FSL_SAI_CSR_SR, 0);
 }
 
+static void fsl_sai_config_enable(struct fsl_sai *sai, int dir)
+{
+	unsigned int ofs = sai->soc_data->reg_offset;
+	bool tx = dir == TX;
+
+	regmap_update_bits(sai->regmap, FSL_SAI_xCSR(tx, ofs),
+			   FSL_SAI_CSR_TERE, FSL_SAI_CSR_TERE);
+}
+
+/**
+ * fsl_sai_is_started_together - Check if both streams are going to start
+ * @sai: SAI context
+ * @substream: substream being triggered
+ *
+ * When playback and capture are linked (snd_pcm_link()), ALSA checks that
+ * all the streams of the group can do the action and then triggers them one
+ * after the other, so the first one can wait for the second one. The state
+ * check leaves out the actions that trigger only one stream of the group,
+ * such as the drain of a playback that never started.
+ *
+ * Return: true if the opposite stream of this SAI is triggered as well.
+ */
+static bool fsl_sai_is_started_together(struct fsl_sai *sai,
+					struct snd_pcm_substream *substream)
+{
+	bool tx = substream->stream == SNDRV_PCM_STREAM_PLAYBACK;
+	struct snd_pcm_substream *opposite = READ_ONCE(sai->substream[!tx]);
+
+	/* nobody provides the clocks to the other one in asynchronous mode */
+	if (sai->synchronous[TX] == sai->synchronous[RX])
+		return false;
+
+	return opposite && opposite->group == substream->group &&
+	       opposite->runtime &&
+	       opposite->runtime->state == substream->runtime->state;
+}
+
 static int fsl_sai_trigger(struct snd_pcm_substream *substream, int cmd,
 		struct snd_soc_dai *cpu_dai)
 {
@@ -932,8 +969,33 @@ static int fsl_sai_trigger(struct snd_pcm_substream *substream, int cmd,
 		regmap_update_bits(sai->regmap, FSL_SAI_xCSR(tx, ofs),
 				   FSL_SAI_CSR_FRDE, FSL_SAI_CSR_FRDE);
 
-		regmap_update_bits(sai->regmap, FSL_SAI_xCSR(tx, ofs),
-				   FSL_SAI_CSR_TERE, FSL_SAI_CSR_TERE);
+		if (fsl_sai_is_started_together(sai, substream)) {
+			/* The direction that provides the clocks to both */
+			int clk_dir = sai->synchronous[TX] ? RX : TX;
+
+			/*
+			 * Enable both directions at the second trigger, so the
+			 * order does not depend on how the streams are linked:
+			 * the first stream only prepares its FIFO and DMA. The
+			 * direction that provides the clocks is the last one,
+			 * as RM recommends: the other one waits for it and both
+			 * start on the same frame.
+			 */
+			regmap_read(sai->regmap, FSL_SAI_xCSR(!tx, ofs), &xcsr);
+			if (!(xcsr & FSL_SAI_CSR_FRDE))
+				break;
+
+			fsl_sai_config_enable(sai, clk_dir == TX ? RX : TX);
+			fsl_sai_config_enable(sai, clk_dir);
+
+			regmap_update_bits(sai->regmap, FSL_SAI_TCSR(ofs),
+					   FSL_SAI_CSR_xIE_MASK, FSL_SAI_FLAGS);
+			regmap_update_bits(sai->regmap, FSL_SAI_RCSR(ofs),
+					   FSL_SAI_CSR_xIE_MASK, FSL_SAI_FLAGS);
+			break;
+		}
+
+		fsl_sai_config_enable(sai, dir);
 		/*
 		 * Enable the opposite direction for synchronous mode
 		 * 1. Tx sync with Rx: only set RE for Rx; set TE & RE for Tx
@@ -1012,8 +1074,22 @@ static int fsl_sai_startup(struct snd_pcm_substream *substream,
 		ret = snd_pcm_hw_constraint_list(substream->runtime, 0,
 						 SNDRV_PCM_HW_PARAM_RATE,
 						 &sai->constraint_rates);
+	if (ret)
+		return ret;
 
-	return ret;
+	WRITE_ONCE(sai->substream[tx], substream);
+
+	return 0;
+}
+
+static void fsl_sai_shutdown(struct snd_pcm_substream *substream,
+			     struct snd_soc_dai *cpu_dai)
+{
+	struct fsl_sai *sai = snd_soc_dai_get_drvdata(cpu_dai);
+	bool tx = substream->stream == SNDRV_PCM_STREAM_PLAYBACK;
+
+	if (sai->substream[tx] == substream)
+		WRITE_ONCE(sai->substream[tx], NULL);
 }
 
 static int fsl_sai_dai_probe(struct snd_soc_dai *cpu_dai)
@@ -1051,6 +1127,7 @@ static const struct snd_soc_dai_ops fsl_sai_pcm_dai_ops = {
 	.hw_free	= fsl_sai_hw_free,
 	.trigger	= fsl_sai_trigger,
 	.startup	= fsl_sai_startup,
+	.shutdown	= fsl_sai_shutdown,
 };
 
 static const struct snd_soc_dai_ops fsl_sai_pcm_dai_tx_ops = {
@@ -1064,6 +1141,7 @@ static const struct snd_soc_dai_ops fsl_sai_pcm_dai_tx_ops = {
 	.hw_free	= fsl_sai_hw_free,
 	.trigger	= fsl_sai_trigger,
 	.startup	= fsl_sai_startup,
+	.shutdown	= fsl_sai_shutdown,
 };
 
 static const struct snd_soc_dai_ops fsl_sai_pcm_dai_rx_ops = {
@@ -1077,6 +1155,7 @@ static const struct snd_soc_dai_ops fsl_sai_pcm_dai_rx_ops = {
 	.hw_free	= fsl_sai_hw_free,
 	.trigger	= fsl_sai_trigger,
 	.startup	= fsl_sai_startup,
+	.shutdown	= fsl_sai_shutdown,
 };
 
 static int fsl_sai_dai_resume(struct snd_soc_component *component)
diff --git a/sound/soc/fsl/fsl_sai.h b/sound/soc/fsl/fsl_sai.h
index 6d84e5ff2258e..243b41d6609b3 100644
--- a/sound/soc/fsl/fsl_sai.h
+++ b/sound/soc/fsl/fsl_sai.h
@@ -322,6 +322,8 @@ struct fsl_sai {
 	struct sdma_peripheral_config audio_config[2];
 	struct snd_pcm_hw_constraint_list constraint_rates;
 	unsigned int constraint_rates_list[FAL_SAI_NUM_RATES];
+	/* open substreams of this SAI only, indexed by TX/RX */
+	struct snd_pcm_substream *substream[2];
 };
 
 #define TX 1

base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4

