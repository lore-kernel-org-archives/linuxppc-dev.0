Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2CC606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SED6KXg3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgFQ2hpMz3bfF;
	Mon, 07 Dec 2026 22:42:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643754;
	cv=none; b=VI9lYvSENcDdZSozhLXT9feuKAglvXh13bm9cqCB5Hv1MMS0nQL6PXjtaG7hi4sS85+aAm0xPJJjx92rxgAwMLYDlIWvUu55lXaOM3nagNF57llp+Y8WWfA1ejfzPT9vPCQLRPpJrdnXCy3vA4FKtjjmhwhVttbHTcuVVx1mWs1UQoi49eKmRlMT7CxTI66z5SqjB3Xl0Z9Q+r0ZZ8VaT4y22Y7yzxSGLSNF3yNrWvRMhEFVAB7OBeqq3/3jHx0u0Pqg1yUYgiSCtcinE/zyts6HVyK3EzsOqV2QIrPihno/jTHthTyqLh32Zqwd5ed/axgyfmRt0XKg5nuB8TrNAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643754; c=relaxed/relaxed;
	bh=UvDGqo5MvA5D7X+Onny4KEd1gN0LNp1gli5AaiP7nSU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Vrq7sHbuaOlAiYuJvDxPto/oIupQDC7aJ/MU0vfhzmeyaxANTYqptmIjPI3R1N93KW977hz3sfKbRlY+RSt1R/bb9EBAKfo8vWS3bnxoBeH8CWSIjpjK+f2Qelqf3ohAoWKUgq8G+fASYorl8bY032h6IS0ul59GtDpzrD88/1Krk8r6KKQXfrSjtBPejKW/LD5rlWbBr8RuumiULaerurb9hweT8VpGMogo1gUNDR0S7KxhQsIEo2cZI4sFxlbyGtunJw5LdyqhuShaOoMS2PD3xzikf7mkvN9Kwk5x/dHKLizQjtu6VRpHbDDL+xh8RAcnrZpJngfN8oNSBiiyzA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SED6KXg3; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SED6KXg3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com [IPv6:2607:f8b0:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgFP56ttz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:42:33 +1100 (AEDT)
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f0481b35c9so21706205ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643751; x=1797248551; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvDGqo5MvA5D7X+Onny4KEd1gN0LNp1gli5AaiP7nSU=;
        b=SED6KXg3I0aYfT8sSv49n/Mq5I3Kyiiq+onAfojMRC9uDapGX68XNk7Hpqfxr6WOGF
         0hbTyyDJJ5UTuVT1qJux19b/hkphCGRWA+qkKn8ueeRgUtLUyqQS/7PiNDyTA27MC2XM
         +GPw8M04WLWb3MXy9uEjV5lHBsdg9ErpcdLFzbDCpG/Z4au8ZAMD07rjBMwnJQSQBc07
         zgOQ9/ZI4cMafLu5J6v5PCDk3En+nzM0F7cMfsZpeb9J0YEELaqXhNDds7OVR8nSvqUd
         b/815BUNNdDdlw242zcVa819PG84pgOyJu5tT0MxmVLIQcQ2Bhat4Gm3iVp5C0TQP7Hz
         Do2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643751; x=1797248551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvDGqo5MvA5D7X+Onny4KEd1gN0LNp1gli5AaiP7nSU=;
        b=Clp+YQBBWw6xljOmUSSckNVPOYorlvpDEiurQGo4pVLaEJ/QDQXuaySVQDFWPF5xLA
         99yHp2nCsak1QEAVsYADYDkNnoFPhvUuaGLkAnBJaoxzoY/aU3Ikw5EKfUVWTVt+pMDk
         NZVZauU/oCDkTrZFZjAgLRvKmhSb2b6X0lCx+xGkGVw2IVBBxFF17IrmI0q3EW7l5rqq
         TcBYE2DYRCwTcEbRlPSyoR7FPcjJtYH4sGZH3amJ9PCXK5r0pgkmQhPBmlGudWQy07qU
         XlWpuJbjzBkojolgztUpQRHceZqSngJiUmqjELhqnRrjOFRytPHIIfJ8TLVjOFftUnCS
         0a/g==
X-Forwarded-Encrypted: i=1; AL+hErGza28T+ow4ZaLlh4B/s9brUzx8r8Ho6xvcTsqTQfHrK3J3FCgq3tgyaZra+NqvIIA0iicj5GPEVXSVTvM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFN0vY49C9O/MIZOU+D3k6Cygm50tgV8fR0QCkBm3pGqj+bsvE3
	ImYATsAejVieW6msdAU+yKae0/j/Ee24o6RA+WvYzou9a91fp8leUOpk
X-Gm-Gg: AZFdTZdJIl7+XC3/OPHDpM6Rlrc1PuOTkUPtg7ofknIoNOKWTNjWNKg2qLbjRAcxEu7
	gmSPneQjyut2Yr6hUOge4eBmgnufsxHNDZXiFgOW7j9CRaTTtaZ3dx1TGkkysejajJzCrh1MKyE
	tsoN/ge+EaOMbRnpkF2q0sgN21MD+MS+UUmRCoH14r6qb2/V8MguPMgk86M/EeEHOMnkIt2L75/
	M35SqgxRnfwuELrA4di2y7pHEp7p3tgbYRhiGuMObbJr/8ZBSHk6aL4BMznsF9BVo7FtqXcbWFe
	hhGczdVPKOv8LyEM6j6QH/02lDEdcqKxNGXMIacnooLCWdsTDAg5MKoCvQBZWQ3J0E96nvAvciy
	FuSH8HPhmTuSj8nmjnHU8zmVZkE+v+Ws/7zorgEhKITABDyHuI+Ha/KaXnCHJ8TVGIr9aZY1hkB
	YURUfdV5KrOsqlHcUrQ2XN1a6P4a1n9/AIRBsuKwQweUxpS2qB1CuIONcjxYd5Tco0uy4YTZ66N
	IVvElyYmh2azmxvbnRWPejAP5KBVWkCQDbFshejJYPBIkBF1gGDyNdCGdDw39XoqmOSFLJVns0c
	AvYCQ0K2LyQM6rUH7oF19gOwmOqGQu324QPVqW83IM+3c9eW5t9U2SNo3V51e+Dohs9NhB37hlA
	XVtPIeiEXWP7nR1aWrnCaFtrk7XEEelaRjm0keQ5jl8qAdA==
X-Received: by 2002:a17:903:3887:b0:2f0:8c3f:b59d with SMTP id d9443c01a7336-2f1ba19ef96mr89018595ad.62.1796643751524;
        Mon, 07 Dec 2026 03:42:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:31 -0800 (PST)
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
Subject: [PATCH 6/6] ASoC: fsl_micfil: Check regmap_read() return value in IRQ handlers
Date: Mon,  7 Dec 2026 18:41:43 +0700
Message-ID: <20261207114143.491580-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114143.491580-1-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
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

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 972ddf3a81a6..d1e7906df882 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1365,7 +1365,8 @@ static irqreturn_t micfil_isr(int irq, void *devid)
 	bool dma_enabled;
 	int i;
 
-	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg))
+		return IRQ_NONE;
 	regmap_read(micfil->regmap, REG_MICFIL_CTRL1, &ctrl1_reg);
 	regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg);
 
@@ -1409,7 +1410,8 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
 	u32 out_stat_reg;
 	u32 stat_reg;
 
-	regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_STAT, &stat_reg))
+		return IRQ_NONE;
 
 	if (stat_reg & MICFIL_STAT_BSY_FIL)
 		dev_dbg(&pdev->dev, "isr: Decimation Filter is running\n");
@@ -1461,7 +1463,8 @@ static irqreturn_t hwvad_isr(int irq, void *devid)
 	u32 vad0_reg;
 	int ret;
 
-	regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg);
+	if (regmap_read(micfil->regmap, REG_MICFIL_VAD0_STAT, &vad0_reg))
+		return IRQ_NONE;
 
 	/*
 	 * The only difference between MICFIL_VAD0_STAT_EF and
-- 
2.43.0


