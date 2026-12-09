Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49B0606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 13:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNqaAEQJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkxlh0vp9z30C9;
	Thu, 10 Dec 2026 00:39:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796823584;
	cv=none; b=bv50GlqTpCzONPFIaAPYNSIC+dGDho4Tvax2GrbKjh+zzviNBDLje6pH9xlHNLIDsrN7j09u8V0o+dISpCZnDqF2oTOm75bMCmnoUafaWgtDDDMqsprfwgT8Dfzx5hvlp7mdd0j6hV7yVNbBKNAKlTXLzsCO1LDmk2geEUSWr38aoXgUuE6bWczJ1GokTUkNpzEmFFZG6CcmaslXGjvVezxPjNkoizn3zgijKdexLqn1hwUCw4rsb/6kjFuwBygpEXfX7rD5sL5gDQlSzztsND8aQncpyb4Dba++vydfJ2uplCKg0YZRnaq6zDyCcHaUx/u4KClZEciOvcduc9M+Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796823584; c=relaxed/relaxed;
	bh=qBKsVvIvuddL3oejXFi1mgoQaC3HyTUvw8sjk5Dq1G0=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=h9e8rlEUlJgJNMYRGKoq/Dsm0nSjL7HWKgvJuuK43/EHIg8t/sIRBGGH/B4tLqNr26wPB5LbjrIhAhB2EBFMmYErU5OV1Y13dCLdSbMW3jclQrxYzguFQX91P4upl2SBIZDeQv8cMQaHKxvXywQRL2KHIvcp4vv1U9uOzQcLNmqFttYdOkyBV3Bi10aQu2iecwlVRNoIvEhXRP7X2Ywh+Fg+MCNf54bFRwdL0/pA1layxWWfmSok+Dq8TxHyn5iRL2Vph66GyMCcoernCnqWolysquv8YswGCduz3LP1ckER22wf2+xA7T/BdFHrir5iEYg0gw0ZSpxuKaskoURMqg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNqaAEQJ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNqaAEQJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com [IPv6:2607:f8b0:4864:20::132c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkxlg3FDhz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 00:39:43 +1100 (AEDT)
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-3874cf36e63so1420930eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 05:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823582; x=1797428382; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBKsVvIvuddL3oejXFi1mgoQaC3HyTUvw8sjk5Dq1G0=;
        b=BNqaAEQJ2oBmNG63ZSPpDj2/mFTkLsTN/G5X0X/zicoXFrUD3xj/TnpwB0DA54kZlf
         J95pz2AEd/3sjcuWpqeV470GEazMrURJaIRt1VW63wZdKRL+55bSiFtMGIFwnDUqNs7f
         tqwRmVvOVweRTIX9gGXzSUH/G1nrBbzUiN10p3aKfxaISvWhac6/1VTJP0G7pTWwdelz
         pcYX/21bQRbfbTqggkTm1AlDHpTqVu94zIaqX8v1wfFPWH55ACqeiocYUXogD1W+3oNU
         v2ygsZns7K7rL7we5fe4SNHCZZxU6/P+Y9cUhqIPrrYoTC/dXKagginR0DAtMabOHKUQ
         dpgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823582; x=1797428382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qBKsVvIvuddL3oejXFi1mgoQaC3HyTUvw8sjk5Dq1G0=;
        b=J+PpI80oDLD471QkhhRrdfkXkmQSCEmdqxZGORPdFTC0IAcGe0j8NNxs1iuWF3gZ5B
         KT5hIg3EQ8rWIUulI6PexsP562j3/Arprpb50Wqr5gIdnKspioAoVEdx6+uPS3zbEkK2
         f+Oz31wDNWaMySL+DQbS88JDu2mKGN+FtZAr9wwqaI6N0VWNOZZydpnhRdYGlgY+yIuI
         z9hapvjRJf9PCtZ0fUY+nsE/6f4Orqy1nxLFJcc26H6Q52h6SfDIT8kqDfXd6HW9CWC2
         NF9hA5VH0/BOvrBQZ/OxvfXv4DrJC2J7zSWWipmrOqpcAAh5HVsLHSoB8O3fuok5dUrU
         WMmw==
X-Forwarded-Encrypted: i=1; AL+hErFSjXa+QAI7wegY22DSJdpLFd6ECs2nBxQgDZRyqh6LRUfpoqq3DolRBFFut2WLsGyAk6P3FcCPqiYfnDI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHlEyw76As+/pGI6g5ESa9nahoku8242cFEEY8gtPy86gM0C6jp
	JCQft80YuNGTB7Q9qIEfrHgllX7GOd5kACVv4SstTobzU9ntO7iDKXVH
X-Gm-Gg: AZFdTZfsxJiF75dE4yNlAmr7j3NyfGG9/zD2kUnhRG5s1S1U1gK6OixTkL144KFZQ2/
	WipUgWRjKweu0uLFWodzVh1+mXjOe0PuZ4sEbWvjLNwfiRxhtiX8l5q6cwIZZiEBfMbdklgCBOC
	Z2HY4/jO3sgsNDb6D2vwzZqO9gFF2z3rf3ECyRrUCSwJ34pwP5A5APGKrsMn6tgFMG9b1MxscnR
	N1HZE6CE//GQYX2plttwMRPBCYCEHVzZOBB9BnEw3k9V1uNBm7kUTNEIK87YJd7gWXshZnhfJRe
	ruc4a16UA6ZFsY8crxx6/Sf+DI2GNaT7pjlwj7z6nqG7AdHIMHwyr5BTfK1rf7Xkl2KSkGBbED5
	HOOo+3nbbr16XntugF6MezkxqnSn4fxE9gf0q/7NzWNYfWLUVYeC+o5hApMrhZzZ8H1kJTk32KX
	U9bnOl3q43Xsr+wSQuf+4yB6HrIQh0oru0ehpQ71Jd0QGatPzp2vguZUuj1ic2J1giLH0x27ksK
	Kgbndl+Qg2pCTzxw1mjO3eLAEsQBkh3QK7Ydlc5Vo2On7zW/B3IW5PfY0JlmWV2niyQXzJqJcWX
	m16GnvBw529xEBDBBI6TIJz4q1ndLDptL9rCbhNJaUtFda3c/BxnHWaH82wOET7BrSmP8s5QDbL
	tPTYt/YZrX4+4NVaB+mX2551/e/1I7dnueAtrlx+KOPu24ENjMVW/J4A7bUuCh2iBjcyBGqPZvR
	+Y
X-Received: by 2002:a05:693c:8801:20b0:386:a01f:a36b with SMTP id 5a478bee46e88-389bc3e079bmr2505317eec.35.1796823581341;
        Wed, 09 Dec 2026 05:39:41 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:41 -0800 (PST)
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
Subject: [PATCH v3 6/6] ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers
Date: Wed,  9 Dec 2026 20:38:51 +0700
Message-Id: <20261209133851.1244-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133851.1244-1-phucduc.bui@gmail.com>
References: <20261209133851.1244-1-phucduc.bui@gmail.com>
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

The MICFIL IRQs are shared, so the handlers may run while the device
is runtime suspended, when the regmap is cache-only.

Take a runtime PM reference with pm_runtime_get_if_active() in each
handler and return IRQ_NONE if the device is not active. This also
prevents the device from suspending while a handler is running.

Fixes: 47a70e6fc9a8 ("ASoC: Add MICFIL SoC Digital Audio Interface driver.")
Fixes: cc3ae21f360b ("ASoC: fsl_micfil: Enable micfil error interrupt")
Fixes: 29dbfeecab85 ("ASoC: fsl_micfil: Add Hardware Voice Activity Detector support")
Suggested-by: Mark Brown <broonie@kernel.org>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
Changes since v2:
 - Hold a runtime PM reference in the IRQ handlers instead of checking
   regmap_read() return values, as suggested by Mark Brown.
 - Updated the Fixes tags based on Sashiko's review.
Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

 sound/soc/fsl/fsl_micfil.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 972ddf3a81a6..653aaa1c3be0 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1364,6 +1364,11 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 	u32 ctrl1_reg;
 	bool dma_enabled;
 	int i;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(&pdev->dev);
+	if (!pm_ret)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
 	regmap_read(micfil->regmap, REG_MICFIL_CTRL1, &ctrl1_reg);
@@ -1398,6 +1403,9 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 				i);
 	}
 
+	if (pm_ret > 0)
+		pm_runtime_put(&pdev->dev);
+
 	return IRQ_HANDLED;
 }
 
@@ -1408,6 +1416,11 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 	u32 fifo_stat_reg;
 	u32 out_stat_reg;
 	u32 stat_reg;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(&pdev->dev);
+	if (!pm_ret)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
 
@@ -1431,6 +1444,9 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 	regmap_write_bits(micfil->regmap, REG_MICFIL_OUT_STAT,
 			  out_stat_reg, out_stat_reg);
 
+	if (pm_ret > 0)
+		pm_runtime_put(&pdev->dev);
+
 	return IRQ_HANDLED;
 }
 
@@ -1460,6 +1476,11 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
 	struct device *dev = &micfil->pdev->dev;
 	u32 vad0_reg;
 	int ret;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(dev);
+	if (!pm_ret)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
 
@@ -1482,6 +1503,9 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
 	if (ret)
 		dev_err(dev, "Failed to disable hwvad\n");
 
+	if (pm_ret > 0)
+		pm_runtime_put(dev);
+
 	return IRQ_WAKE_THREAD;
 }
 
@@ -1490,12 +1514,20 @@ static irqreturn_t hwvad_err_isr(int irq, void *devid)
 	struct fsl_micfil *micfil = (struct fsl_micfil *)devid;
 	struct device *dev = &micfil->pdev->dev;
 	u32 vad0_reg;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(dev);
+	if (!pm_ret)
+		return IRQ_NONE;
 
 	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
 
 	if (vad0_reg & MICFIL_VAD0_STAT_INSATF)
 		dev_dbg(dev, "voice activity input overflow/underflow detected\n");
 
+	if (pm_ret > 0)
+		pm_runtime_put(dev);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.43.0


