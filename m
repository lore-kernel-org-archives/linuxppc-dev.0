Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B14606A33C
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKolZNV2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpZ4G4dYQz3c52;
	Tue, 15 Dec 2026 22:06:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797332393;
	cv=none; b=VReYo2BsLUEDayk/XQyt9McYyqnvk+SSJSbPl4wmKbdFYeOSQj1iVm2kf2mrD5+8eDyI9EdNTNq/MrhUzXAN6qx/Ox+AIu7PrlI39cUaSce/WuNpVR8BdPeI5PhrfxJUlo/jcMLQy8lAPU9CF1vYQzKW8FvRPjEEQeMTnOC4QQLISI+RB6GSDtUECY5+6djXO7sncze3LPYY5kq+3JZLLdxBrjovbVCU7e0zGyWy2NGSPBaMjBNlpLFBjafmQOPcTm8x2yjJccBtW/I0UCABjdKWrc0T6wQQIths94GR/6E974JXbCi/lPx7tAJXG2vXr8cEuVhwgHMGp9Ycc73H/w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797332393; c=relaxed/relaxed;
	bh=akHbtq8MpnW/BViCi03udCmapEbNddsvHWqbrak+ybE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Ys8B64b0/VWF11cFV6Cs/SLRJy76S8246tcmqh912gcDYgMkDOahKpB3uBXgIJYSniFsonPtNguHN3RCVQuow40zunhR6uvLxTVx+uQAQv95Y1EVk7X5LYXgthafgh8zRkLhLG6ixJeP706SJ7nNLFn9Opwfhnr37eAoYnsnFxwWfk2BIrH6uwksJzsLcJEeheqU5zL8MCJLG/c2CRquPQuGm2cNwt4+kMWZQbFDXzn6CV3md78XEd26VDukDqlvtCJFuUJGCSkABYmMkQZvsCg5ppU6oHwadQnkL9SzSF/VyIdUBjUhRH5ah26O6mBG8R/d0R/8GPL/7lU+E6wliQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKolZNV2; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=laurentiumihalcea111@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKolZNV2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=laurentiumihalcea111@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com [IPv6:2607:f8b0:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpYwS4937z3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:59:52 +1100 (AEDT)
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f03920c477so5025585ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 02:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332390; x=1797937190; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akHbtq8MpnW/BViCi03udCmapEbNddsvHWqbrak+ybE=;
        b=qKolZNV20uay5SOoLvGEinnrfdiyNPjp3zFGMuhM5wYFtoHHkDXdSQcYjD/cdTHNZG
         snQOoFHCtpuDAyGHG/A/5d3g3XX5ZVUscaU9tokEhux41VJAZ9MFNFfrvrakjwZy+M4V
         UhJEfFInQ+wtkURapynocRRd8hyO4LrvC5glIGfFbE+CQANGHiA1lJ/nSNcY5YJpsgL6
         oIxLlCxJncw9bMLpBLlK2gnLlWnGLVrgXycALwGtIuPXFsA8yKY6d1qp6WccXkFOh/0v
         d4SJc4UP2O3Pa2GdpKxG2+bt2O8gsGgf94Af9RkNqH7wwMR46HmyZqcid2pF9DQgIGXV
         0Lfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332390; x=1797937190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=akHbtq8MpnW/BViCi03udCmapEbNddsvHWqbrak+ybE=;
        b=cUwXR/+XxcznFo99iN4rlanSi0sZ2opNB1ypwwqE6lU/IhQUlYZnFeRbRPrBjmMU59
         alduSuECD4NIvVNRuksfL4OytMFsVwFTgipUL5SHqmSkQJ+t9qFYuRjMc5gfZtSQCLPE
         E3dq6sgrazk/cc+nvujPOp4nwds6D9hqdd0XX4osJTOvv3lwOMkVxgY1OqxVuDijZUxw
         UzXrvQYFLhMfEP4Uvb03LalOOKlchdtQGN+g8E5kBTyFHr+dqXfWnNFLx96cNIDdfgMo
         InyLOPAo+QbbYB0vPNJPpSdKf8BMkNn4bXZNNUQn5o71nqKb1eMG8sqylnjEz7k5ipCw
         vCiQ==
X-Forwarded-Encrypted: i=1; AL+hErEfUyPu8qZmQvkvU0Lw7ojtnz31uTWXqyntlRlB8lcv+mN1z2+kx79q9jN4JXbCQiT77c79zsR3yA072fA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEDxaL0+qwbHiO3ISbY1P0q+gFugMichBT8tl59Flw1IhDcnIAt
	TAi0SH7Rnleq0SH9lZmYUrtnUgxqrGZHlll278W9FaLafhl3Vfh4+SdI
X-Gm-Gg: AZFdTZelsapjAeh27Z8jgDchqpyohO+L4VPJ2JJsx2yP88LsYvfldPecs6/sAGFca6l
	9O+OTgkvwm/LQb5feDFfA70F9kPTtxhyennOrdb2qlH9qtni/eQeVly87Ln3J3/c2Yv33JBIABE
	ZtailMJtEJg8/boTk9WT/tLfIFpgCLdyOeEHWBOLWDSB1gjbn9dWRjovM8Vdf8dhh3YspYisJco
	AIBFqs0s1xJb+8OYuVaV3oETISbW8yGPRos4bKUyAhzUnQjs+NtDIynNkGGf34O4Cy2Q9YKoNeC
	e75F4Ev75HpwLh3aabdZGcmxsZ9hhNXKuKYgILISPF8H3VVtnmt1V1uZ77HGtkyrdwthnom8oWl
	f0yCeCxdY7Hpe6dLtPSxVjpAe6ivl3xnZbjvVOzb+deZAi9XJ/2FDn5H427Hmko5PnVa9dzHVY0
	X2szYZV+wd4OlIm7y3GhNRKvJUl0z5rt838uZq6yMRn0wHoSm+jC8lYRSqmvK7oMFRt4UZKEjBL
	9O4P6Ph1naF1SS/b0S2JwEZVV/RXsTvnQtT1P/V4umTmbDyKWi8/AtWPgrYQUQyLKYMipUngTQS
	aHZIgmqX+Yp+0kjHIhMkpuFCAiXmM5Il9+M2TeM4QVA2+mcpJuVI3FN8jQ==
X-Received: by 2002:a17:903:1b0c:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f4a92d0b59mr76615785ad.40.1797332390292;
        Tue, 15 Dec 2026 02:59:50 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.218.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm15338875ad.54.2026.12.15.02.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:50 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>
Cc: linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 2/2] ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk
Date: Tue, 15 Dec 2026 12:58:11 +0200
Message-ID: <20261215105811.704-3-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

As opposed to other NXP WM8962-based boards, the WM8962 codec on the
MR-NAVQ95 board has an external XTAL tied to the XTI/MCLK pin. As such,
the PLL ID should be that of the XTAL and not the MCLK.

Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
 sound/soc/fsl/fsl-asoc-card.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.c
index c21bd0da145a..e0153dbc0b17 100644
--- a/sound/soc/fsl/fsl-asoc-card.c
+++ b/sound/soc/fsl/fsl-asoc-card.c
@@ -744,6 +744,22 @@ static const struct fsl_asoc_card_pdata fsl_asoc_wm8962_pdata = {
 	.num_dapm_routes     = ARRAY_SIZE(audio_map),
 };
 
+/*
+ * MR-NAVQ95 quirk: codec uses external XTAL for clock generation.
+ * Otherwise, same configuration as the generic "fsl,imx-audio-wm8962".
+ */
+static const struct fsl_asoc_card_pdata fsl_asoc_navq95_wm8962_pdata = {
+	.codec_dai_name      = "wm8962",
+	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
+	.codec_mclk_id       = WM8962_SYSCLK_MCLK,
+	.has_pll             = true,
+	.codec_fll_id        = WM8962_SYSCLK_FLL,
+	.codec_pll_id        = WM8962_FLL_OSC,
+	.exclude_format      = SNDRV_PCM_FMTBIT_S20_3LE,
+	.dapm_routes         = audio_map,
+	.num_dapm_routes     = ARRAY_SIZE(audio_map),
+};
+
 static const struct fsl_asoc_card_pdata fsl_asoc_wm8960_pdata = {
 	.codec_dai_name      = "wm8960-hifi",
 	.dai_fmt             = DAI_FMT_BASE | SND_SOC_DAIFMT_CBP_CFP,
@@ -1405,6 +1421,7 @@ static const struct of_device_id fsl_asoc_card_dt_ids[] = {
 	{ .compatible = "fsl,imx-audio-nau8822",        .data = &fsl_asoc_nau8822_pdata },
 	{ .compatible = "fsl,imx-audio-wm8904",         .data = &fsl_asoc_wm8904_pdata },
 	{ .compatible = "fsl,imx-audio-spdif",          .data = &fsl_asoc_spdif_pdata },
+	{ .compatible = "fsl,imx95-navq-wm8962",        .data = &fsl_asoc_navq95_wm8962_pdata },
 	{}
 };
 MODULE_DEVICE_TABLE(of, fsl_asoc_card_dt_ids);
-- 
2.53.0


