Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CD7606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLy8eXXY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgGv08vGz30gC;
	Mon, 07 Dec 2026 22:43:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643830;
	cv=none; b=SYwmEdl2so2MzxBGA/52Xk0e5ZwE3UNOlLZEi0B3cAPB13Qv2itA7RiA5nCRtwZeGaXLECOjYZ7w/O+gtt4gvKW54NyZvKjrMo+cp8eizPUPhvSAtIsqoNktzSmUxBFwDM+fbJsdIqwUQrMkYQle/6YHckNdRJeyVGDiBZh+V0FOUgaU3xrORVFNHJ9ApTdO4wNMJ/ZAJKYa2WKCwpjgP2pyNulUaV/rb7uv+q1wAOyx6hhYxnwLWJ0cUQpRAKdLYCQapsumSFCtBxLweRTg6vasx8rttk8OofoXRxmXu9WtDdoraUwZivIiGGeBiFEoep3A2P8GQbxTrIxb3hbVbg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643830; c=relaxed/relaxed;
	bh=HQUH2ADgi/87a6iLSxpW2IEH8HUX0RaSl7ARadXesgo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bbJfCgafSW+t7WU3rYVwe2I2jCnGYnRKbr7730HPP8J8mCSY3Lpu8NKtbzbCbAIOuuu8tx37IhpaJIwiNAUqpJ7kTuUCtBU1oLtSrgUbeywWD8iFDBwEsCHlUUnZ+cl4/Q0tUqu0v0ZC3kZgOby0SHkmmpFQoGUMZQiHiv3/1A+6+JoDrvtFVg24f61iByw7gcpq2H8A56S4vAnDqbKgl1dyaUd7RlheVcvuUyNiHF60YrZsZDPWiJAgqReGterQ35vWCRfekSfzEZly4BimZX57KMDxseNgwu4Dtfmrq7+75rxs9MaeYtc8XeVwKu9O71R65NaBYBSEVo9XJTz3JQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLy8eXXY; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLy8eXXY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com [IPv6:2607:f8b0:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgGt2nHLz2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:43:50 +1100 (AEDT)
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1366216b3a.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643828; x=1797248628; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQUH2ADgi/87a6iLSxpW2IEH8HUX0RaSl7ARadXesgo=;
        b=SLy8eXXYEGdvSpRtsNG0R87ycJca6Px/oXY/z/BLhMR+8XjMrqfPYCzpr5XAgFNzf/
         AM7TNQUw/TAF9tr0DwsrcO5xS6FaTbJS1Kf5t9cuylVBak/+j1eltTHW6wgViUoTCfWK
         24Q+n8Dg0KYINJp3cULTwlk0PGaTQvUKjbd5Z2qWCTKZl1vhnG6LeBNZsnLjHVX0Ci9h
         BtldfYqr0IIv7Dz/Gzs15UarxzuQSfGj2p0inAskftpvlQwFzjvJVm+1dN7t6vupUZCp
         BN3y1TPz4xVI4WlFjNRihZYFhTF26pVkJiPJYdze2qYPoPnaKpMYAp3V4eDNU6l4lKEp
         MuaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643828; x=1797248628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HQUH2ADgi/87a6iLSxpW2IEH8HUX0RaSl7ARadXesgo=;
        b=G0V5V31Bos0TI8LTw45spcVlqwaMuVCy0VrxhS1LmJY90CehSpkusSKzOq64GANbCk
         3HaRazlaUjUi6O0ZGKBfQBzMCBIG0m5m2WZ4DL/5uZyZn8pFrcHZx8MbHxAk+PA7SVKr
         Y0lCjtncg6Jn0WsAdAttSIiYkiFsBMKkcMidzk2CSHW+m9K9hjPqA1c7wCYjZ2VTPhcK
         0IL5Uo9pWks4mfOXjFPN6MKMcUjbnRd3po9YQAkZJ1luVrii4fw78l18eVem6Ijk1Xu9
         vQf78O/1OOzH9tnz6gBwlOLzED6Le/1B2t9SJQ5W1Mg4UvfA8GCdSXuEg5Bkj+03jMbM
         FlAw==
X-Forwarded-Encrypted: i=1; AL+hErH+xpww9A+7os+CB37ffxhPhNOMgyL3f07spxT3nLJxm9IRdbbXkWpJx5Ac7XnbujRMWCdi0GvQcdL6rEU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFJT6HKRg4Zq6cbLXHSSLc7PQR4++WrqsKMRutImDLvneNJjbMw
	7Obrssq7ieFea7KVDTeagsp8gwkYZPOyNLEKS1y7C6K0deKbN9HzUAgB
X-Gm-Gg: AZFdTZcUfK4OqXlNbnTTgl+WNBDwCOuqsi5404I7st5FCjF2g/X5Pn+RACp2K6s3ITh
	TI930l3IOTU6OKE8ncC7YVoDB+VDMrWlcgOUsuOjtUJxW8IjWU65d9DmcKex7bPDKgDo6FhBAI2
	iyUy7f8qkr2Mmk6E6vnDNoCbhCATQlRPXHBY8Emcex/uPosaELfRigXY3DMS3pbon+IEX1qdrve
	MFDwcdSjgNA6w93PZhC4fXWYxBpaCayrWyXMnWWhXz1uXXY3B3tmMQqxb8bX9nh/j3hYiDcI8eX
	Z3fsNVDFIF1yteZ7aN/0x50p2DuExrCWhwMqTEEJJ3/SrfgS4VHMQypkte0608to52gEQEkby5k
	xTC/jsvCG4OrF6Yj3a+zLbksqryWyiL4BEjCnZVPDvLe0sDyi+z6OLeRtTeWHZD1FvoyGvz+2lI
	N1dKP3g42EumJGyWgjDJU3N8qyBF2FvoqZPGk0UOylxkhE3m5YN3z/paHktM7bbpJGBqBjmG3dw
	7avtyf7NjLMWOq0fEzclmgTsSxhXKl2l6i1CJEujeUU6RNPfIfxVArl+a0cjLYO+RqsoHVtMhs3
	XXl6UaI6l/VrQDH4JKN/JZLeX1vC+4HDaPA4Rx+EAbBIWelAVTjP/LXBaqMaILtXmwveK8I7/vV
	JxiSAdMmQv9awtRyxRVBrVfFnACXdUiKuyY5yjwKkvmGb
X-Received: by 2002:a17:90b:4c4f:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b5e064ebbcmr9615432a91.42.1796643828111;
        Mon, 07 Dec 2026 03:43:48 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm7574903a91.3.2026.12.07.03.43.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:43:47 -0800 (PST)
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
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 2/2] ASoC: fsl: aud2htx: Simplify probe error handling
Date: Mon,  7 Dec 2026 18:43:22 +0700
Message-ID: <20261207114322.491638-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114322.491638-1-phucduc.bui@gmail.com>
References: <20261207114322.491638-1-phucduc.bui@gmail.com>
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

Remove redundant error logging for devm_request_irq()
and use dev_err_probe() for devm_clk_get() to avoid
unnecessary messages on -EPROBE_DEFER.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_aud2htx.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/sound/soc/fsl/fsl_aud2htx.c b/sound/soc/fsl/fsl_aud2htx.c
index fee8da3f3582..b12bebf2f105 100644
--- a/sound/soc/fsl/fsl_aud2htx.c
+++ b/sound/soc/fsl/fsl_aud2htx.c
@@ -212,16 +212,13 @@ static int fsl_aud2htx_probe(struct platform_device *pdev)
 
 	ret = devm_request_irq(&pdev->dev, irq, fsl_aud2htx_isr, 0,
 			       dev_name(&pdev->dev), aud2htx);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim irq %u: %d\n", irq, ret);
+	if (ret)
 		return ret;
-	}
 
 	aud2htx->bus_clk = devm_clk_get(&pdev->dev, "bus");
-	if (IS_ERR(aud2htx->bus_clk)) {
-		dev_err(&pdev->dev, "failed to get mem clock\n");
-		return PTR_ERR(aud2htx->bus_clk);
-	}
+	if (IS_ERR(aud2htx->bus_clk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(aud2htx->bus_clk),
+				     "failed to get bus clock\n");
 
 	aud2htx->dma_params_tx.chan_name = "tx";
 	aud2htx->dma_params_tx.maxburst = AUD2HTX_MAXBURST;
-- 
2.43.0


