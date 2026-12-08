Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532D9606A338
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GES7j0JZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGXh1TSTz2ygn;
	Tue, 08 Dec 2026 22:12:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728372;
	cv=none; b=H81CJ5jbewe5e5x6QywoTSakrF2urwGD/FuREiLmjYWxgFbI+xghqPjV6D0FPDG1lZ3SlO5U+e5P0ATJTMpZYXqCjHOVAQJJp8BJlCmO6jpTZk+gFi38IR5DpoMs/fwgswAHzvufY6wRNof2jAehuDc62HpyPXbvItltE63tgDJLwDK7HqI4oYuWn0diR3ou855QkASYHOlFKXYTi2mPIsgtpTYimZSOc05MoevOi+HLGvG3qy+wAvNinPCgD6FgbWY0FY+5voYo0SR9pKC98oBJzN40SZQ9WhfpWkLkTozriseJ0M1G1nGJdcEZN1sp+/MOZ0iU6uYjDwWGMbC00Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728372; c=relaxed/relaxed;
	bh=QtKLP8VYddJXCfXccwb17la0I3gYhBtp7cvEeQy9X8E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kselKLWevbIwOoxS/NO+KQhxM6HmCcAiqFyRyUdUD9x5iKFmN2WlrjIlGHR5WkdoxgYGVyWgTp/UxXxiufAgDMcWec6noA5CGAWbfQEt+ahfI/mcLZSlp7O/4QLLJ95kVtRrPhs4sWNuuokZF+425JJznW4KwKpc4xmEJ0bs/XBhvytiEQufk0a1rDgIKWB4/dQHAmfWC1oY3ExI9/c0pJUyNAx6oyxRDdLRK/nRXGaQP7/RGdic70DSThOwl8Lv4YzOolGpET0EgqjPXaBEUXtF9mHbvSjW5+Ess9nByPquqUhxCsFWQ4w7wX1eXgC6wwEmxxUDVcPFRMHivTF7qw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GES7j0JZ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GES7j0JZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102f.google.com (mail-pj1-x102f.google.com [IPv6:2607:f8b0:4864:20::102f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGXg3W0Mz2yR1
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:12:51 +1100 (AEDT)
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1991760a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728369; x=1797333169; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QtKLP8VYddJXCfXccwb17la0I3gYhBtp7cvEeQy9X8E=;
        b=GES7j0JZJftjFy6Qmfs+fKsuuyvDSqHwfiQ+Rz1xwgJ+v4qHKvXJkP813IjcCmD5kU
         WhkXd4g2UVgVyJP/E5WIjsGLxuyZ3HtMudxy566v8ee0CjJke7KGrrTq+Vp5TlVgU2Gk
         GIjyuaH8jsLAZbGa4VAJzNj2X0J1rHoRLmEDFFYk1L2H9lLPdxooIRC9GRkK3j6N6Lzs
         4S0qFAJkmK63XRgbeAGJ4oyTCcUZ0/FxdbYRNZkyCPCCFGHrdJyJJ8plS16i6lzHcfC3
         HaGaftQt3fdGDK8+SjHdlP322EjHmq60Z2RTED7xlD4YjVF67eUsz9K0UuYOJ59nN4qA
         vuOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728369; x=1797333169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QtKLP8VYddJXCfXccwb17la0I3gYhBtp7cvEeQy9X8E=;
        b=RECbACTegnx17OxA4Ab0hf6+VNapxu0CiXMo3eRBtqFuVs4OA+0Z4PtcXcuCSVOPoJ
         e9XbLIhovD0cJiljq7KmhR2pg4h6TxKQ7tpD9xUVm8pyHp4aZWv9SvVSTdAzdUqTS43X
         /6g0idJF1M0YkkG5KL9uFHwrbPrmRcAAFyHvK2kIUXg6RH39+aEUvUfaLTkmYXxzIsf1
         140qIM1tnYHyv4a2Z8kWlEy9k/Bm3RD0UPu29gEXu3yp4ZXXOuPEwieTNFgfvXeXk0fo
         jycocHQpmPMjzaI+N9fVCxzzprsYF6bYlpiYuI7OqIDRuk+fhKIKrzgRaeW+O8WnJMUP
         od9A==
X-Forwarded-Encrypted: i=1; AL+hErHRFElvL/tVokA/uY575dbWHhX/veViF7+kOIgUAtUny2HXC67U03RlG5jW7aYzQ4LXWufrCrA2y5oD6SQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGOl4BfGqTby/x59qZ0IbFcM5vHlgfQ9ev0dKc5gyNwnJ2VDPtf
	c/8fzYMZ3aqhVjZ3XL2kSB9Qx1zOzi1q/EO807LAVxJlOE9pVtau93EU
X-Gm-Gg: AZFdTZfUI7qdoby75oieZnPnu+rBUjjDbxiMvMdcgYSBMCWeKR0QgC7annHZv0DeD9+
	9wbo/bNbH82xd31SmNBO34TC0m5QxBfm6aXB/1dS+l+1Qo2YfqXfj6npAqb3+GEJ+0NrGOik35w
	5aYuKY1MbdP/MusNSYmVgTL306XJhpsS9T95/Atv68uuTfgBXh+TQYEorGt14Nd1Sh4guDvb8di
	38QlqVqzEet+IhF4zacz6JHiEgV5X0z6lw2E9pW0VDbgfKzlJ5jurJvL3dNWbCCZGY0AOyUDl78
	dqJBzKa/1mH+RQxLqV2/xsLcO+EyhtoZeUrLA+UANHvH5GoeqGRg7hl53nFwZ4eBVr4B8qo40xy
	pQFbnua7hT1coUAf4ChmZh9d40H2NIaixJO53tWfVC0o9/YrqMMKZrPGZgpka6EbKg6dmjvSSbn
	C7b0sUVldD6cLM/0XPtTMPEfbyPndPRegB2mR4M3EhNq9gUe5HSS3WMm02/mdyfX2einYfdcSv5
	jAGoETIUQ7CtjA8jJPDD0HzcfgxNmXGxOhy1H9vssVKnbx9HEN61DHjuV+rHzGEPgVRbF02y39k
	YXp2jX5htPVoHs/ih3YCSWBN+UeI4tCLlgO2x/lK5edhKIzCZJm7VN5BRI5X6i89mC60fFVlCNJ
	AyEgbWrOseRxpkp1G/F6fpMhhgsmPW3fPcU45QE5fBG6X
X-Received: by 2002:a17:90b:57e5:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b5e061c0d8mr11803434a91.19.1796728369521;
        Tue, 08 Dec 2026 03:12:49 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:49 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 6/6] ASoC: fsl_micfil: Check regmap_read() return value in IRQ handlers
Date: Tue,  8 Dec 2026 18:12:08 +0700
Message-ID: <20261208111208.58926-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111208.58926-1-phucduc.bui@gmail.com>
References: <20261208111208.58926-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

The IRQs are shared, so the MICFIL interrupt handlers may run
while the device is runtime suspended. The regmap is then in
cache-only mode, so regmap_read() may fail and the status
register values are used uninitialized.

Check the return value of regmap_read() and return IRQ_NONE
on failure.

Fixes: 29dbfeecab85 ("ASoC: fsl_micfil: Add Hardware Voice Activity Detector support")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

 sound/soc/fsl/fsl_micfil.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 972ddf3a81a6..6fc3e537e361 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1365,9 +1365,11 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 	bool dma_enabled;
 	int i;
 
-	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg))
+		return IRQ_NONE;
 	regmap_read(micfil->regmap, REG_MICFIL_CTRL1, &ctrl1_reg);
-	regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg))
+		return IRQ_NONE;
 
 	dma_enabled = FIELD_GET(MICFIL_CTRL1_DISEL, ctrl1_reg) == MICFIL_CTRL1_DISEL_DMA;
 
@@ -1409,7 +1411,8 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 	u32 out_stat_reg;
 	u32 stat_reg;
 
-	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg))
+		return IRQ_NONE;
 
 	if (stat_reg & MICFIL_STAT_BSY_FIL)
 		dev_dbg(&pdev->dev, "isr: Decimation Filter is running\n");
@@ -1423,11 +1426,13 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 				  MICFIL_STAT_LOWFREQF, MICFIL_STAT_LOWFREQF);
 	}
 
-	regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg))
+		return IRQ_NONE;
 	regmap_write_bits(micfil->regmap, REG_MICFIL_FIFO_STAT,
 			  fifo_stat_reg, fifo_stat_reg);
 
-	regmap_read(micfil->regmap, REG_MICFIL_OUT_STAT, &out_stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_OUT_STAT, &out_stat_reg))
+		return IRQ_NONE;
 	regmap_write_bits(micfil->regmap, REG_MICFIL_OUT_STAT,
 			  out_stat_reg, out_stat_reg);
 
@@ -1461,7 +1466,8 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
 	u32 vad0_reg;
 	int ret;
 
-	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg))
+		return IRQ_NONE;
 
 	/*
 	 * The only difference between MICFIL_VAD0_STAT_EF and
@@ -1491,7 +1497,8 @@ static irqreturn_t hwvad_err_isr(int irq, void *devid)
 	struct device *dev = &micfil->pdev->dev;
 	u32 vad0_reg;
 
-	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg))
+		return IRQ_NONE;
 
 	if (vad0_reg & MICFIL_VAD0_STAT_INSATF)
 		dev_dbg(dev, "voice activity input overflow/underflow detected\n");
-- 
2.43.0


