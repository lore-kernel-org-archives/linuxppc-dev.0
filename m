Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97144606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvR9f7MX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm78b5Q9Tz2ygm;
	Fri, 11 Dec 2026 22:46:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::532"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796989615;
	cv=none; b=hoqzqMh4VEnfJZQIGbkCwqGdXSaZHoIXgJvKAI5E4A215mhYTJYy/gy2eTIWrnK+gRrK6ZBAGzggUS/WOpqUH/kD4AS3HaV+K9ZqaRtGm1JdGl6nEsfQRnCBpbJqxAUgWH4bKyomiX1NsOlSzg5jb5ccs1wKk5ZvRtMCmqc9XvsJy2qxoaN2qEA43MODc7x9P7xQygBq2dYTyh3WEfQN79xXTPdkJwDkf7reUtVhlJT1OOG8NZXXixoybHZViDge6EIH1s5t6SzEF4KDl39bWuutPHvEEe+e6pXQFAOix9UCAZkSOPizwWXrIFMWSOtqFE9FRS2gonCU73sV2E7w1A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796989615; c=relaxed/relaxed;
	bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=O1YhxB4FWMCTLhwxex/FdlJ0GPueqsxYvBmsHRk+dw5I8Qn1t3Kn0S5+/7yqu3gLvAi4SdIGz/1BZ+gAAsuqMkqitCy78b8sRrhvT5gsuza0DjUrRmUxowSAcOfyCMw4Mped6CL/7uimCYxhOMNx6OYgeijRmPRt8YrICqDx7pV4kWqAp+6ELJkXGuEkT+CzNsixwHCM3ZEBLY6Ev0SgW5HFLWpWLKxQ5Y9LrElSJdS5mw4Mfqi7qC3Bue0GcQzeItuoTnoEEzhRcKipSnPlLo7sgxjuCzKrRALM0HDd7TDK2MvBi6jF9RQd0a4Xp79+uPRbpz07OLa0vNHeXIW8mQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvR9f7MX; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::532; helo=mail-pg1-x532.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvR9f7MX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::532; helo=mail-pg1-x532.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x532.google.com (mail-pg1-x532.google.com [IPv6:2607:f8b0:4864:20::532])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm78b0z7mz2yYY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 22:46:55 +1100 (AEDT)
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so449392a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 03:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989613; x=1797594413; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
        b=pvR9f7MXpYg4i2m28K6xN/iurq+2x5t2DN6vFlGYc9fEsr45nVs4H2JHCNfWJbUYAC
         8N/zXHNbySe7jn7vKYIpVT3+mBG98LdZ7CozUIk3Yi36YunRl0WP7GmfvwLZEng6zkV3
         Ul3EeVb1yTNWPkn2YdptCY1VvSRbezdqrja+/WkE26bVLZjLWZPviEcvaCg4lsQmU7g9
         zIugn3OaFV6/24mnDksXkqjM2zd70iNGcApvPwYPgeVkLWBJAeBnOh3Ic2xx1LGuIMaH
         sKt9DPtJAEywdc5Sl0f6BEWZIPvhuAXpBVg/TcJf6qN0VF+XbIofnvHkuiyeCbhMUWr9
         FhUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989613; x=1797594413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uW+c3jkfV508JrKQEvSrkdoXge6Yhq9JBj4Q/m+IGYc=;
        b=W+2W5W/E/52LcFvc1uESNCRv0CwrpgoWm0G3s5l8FZTQcnErak6hCWbV1DwjmQGOPy
         VZNRr3M1vwdku9QhSg1yDGd9iZyZiCEmN+aFmk22y3OYJt42EIAFZiVwvZtc04b/CZpH
         OyFHoz5P/N/dLzLdd4S0T6nMSKPI8sUutD37RPD5F+k1+e+RcJxE5JeSEX/1Y8tTU1wV
         Y9gVhaXUndCTzvAIzsgGEdXT4FZb4w6fwg6Btgo6rnHGQwz2gWHW5jW2g6Ha70IA+0L/
         rcWQhAlJO9wsnZfKIhtzgi8G5o8vqJIhh0I2nNvI/t7d+JT4mxIidyKMJq4ql43gAxi2
         3x3g==
X-Forwarded-Encrypted: i=1; AL+hErGeLLA8PXWP/2/Tia/wFYTXhUmRHBmvcX5MyGwOXXO0wD1UqVqe8pTjPgyLo1LKNj9n1P47N7LJ9r3XD84=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGr4FT7gNrgKcohW77WkqP0h9BnKj8RL8VDDIL2AFtqV97EELoO
	jApH6XF+Q4IbPVJKyIkad3zIUMJoeOTkMWd2y9cRO6RN8ur0Smz++gfL
X-Gm-Gg: AZFdTZeNEUXOc53XHvwHmFu0pTeVmr7CwyuumUFP4zJbCjajQOWI4yEjwFFc+x757Ra
	y6qrPUJWcJ+iZrijI8QwtyiKRlUr6x5eBdPz3nnI3rlaPLFYgopJFgjBcM1mGtbILGz2m1RbNtH
	ng0NHlhJseWTIg1qbgawdP69jc6brMkgqVvncEKPz6zDEQ2The9SiYtWzWtYBEIGdA1ItIpDypx
	8qVyxFrND+n+maaDiAYuxOJ5jimHYp6faxI93q6nuEMtIaHdhMjniqgF7FFeTPfjCpP+RRIoXHJ
	YUZXLE6BfE4hjx4FutT7tbnUKE1I9GNE2ij5Jnsd4ZudV8HNCo28AcBvQ8ccfm1FxiA8CPO8zPR
	PNCFUm7UFDDqMsKA6jOoQsEHswG/mOF0mQrA8cvwZhMM6nRhCDHFglWf2luR1MGXr1ScpGLdtpX
	UxUh/urlNPIVvY4b/aABaETU2GyhBpN4ZQCUROwNsuScsjJrjdVihrQUZZ6VOnlDO2KqOyRFgP9
	2LYov6tHWwkx+6qG0a1iicOaBCADDwQFQHlGmcKIas52jIFnrDwb/DytYTDvhdmw8GHaI+a75yo
	4GW0ZK0TQ44gFRm5OLKBdFKsrXWH28SbBMiVQhWMPyYVTlHDZqB1OX2hV1MPMk5tJXBecXHIu55
	aIbOjiDE3ojcvQ8QaHbFAj8H6JJk9GvXHU+CmiFUnGdv3
X-Received: by 2002:a17:903:251:b0:2ef:ee3d:895a with SMTP id d9443c01a7336-2f47bb2215amr24855945ad.59.1796989612912;
        Fri, 11 Dec 2026 03:46:52 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d97710fsm16234885ad.20.2026.12.11.03.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:46:52 -0800 (PST)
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
Subject: [PATCH v4 3/5] ASoC: fsl_micfil: Simplify probe error handling
Date: Fri, 11 Dec 2026 18:46:00 +0700
Message-ID: <20261211114602.787526-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211114602.787526-1-phucduc.bui@gmail.com>
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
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

Use dev_err_probe() for clock errors and remove redundant
error messages when requesting IRQs. The existing IRQ error
messages also report incorrect IRQ numbers.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 36 ++++++++++--------------------------
 1 file changed, 10 insertions(+), 26 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 976cac4ba383..0ed6f3152754 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1523,18 +1523,14 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	 * ipg_clk_app is used to operate the filter
 	 */
 	micfil->mclk = devm_clk_get(&pdev->dev, "ipg_clk_app");
-	if (IS_ERR(micfil->mclk)) {
-		dev_err(&pdev->dev, "failed to get core clock: %ld\n",
-			PTR_ERR(micfil->mclk));
-		return PTR_ERR(micfil->mclk);
-	}
+	if (IS_ERR(micfil->mclk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(micfil->mclk),
+				     "failed to get core clock\n");
 
 	micfil->busclk = devm_clk_get(&pdev->dev, "ipg_clk");
-	if (IS_ERR(micfil->busclk)) {
-		dev_err(&pdev->dev, "failed to get ipg clock: %ld\n",
-			PTR_ERR(micfil->busclk));
-		return PTR_ERR(micfil->busclk);
-	}
+	if (IS_ERR(micfil->busclk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(micfil->busclk),
+				     "failed to get ipg clock\n");
 
 	fsl_asoc_get_pll_clocks(&pdev->dev, &micfil->pll8k_clk,
 				&micfil->pll11k_clk);
@@ -1596,41 +1592,29 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_request_irq(&pdev->dev, micfil->irq[0],
 			       micfil_isr, IRQF_SHARED,
 			       micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim mic interface irq %u\n",
-			micfil->irq[0]);
+	if (ret)
 		return ret;
-	}
 
 	/* Digital Microphone interface error interrupt */
 	ret = devm_request_irq(&pdev->dev, micfil->irq[1],
 			       micfil_err_isr, IRQF_SHARED,
 			       micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim mic interface error irq %u\n",
-			micfil->irq[1]);
+	if (ret)
 		return ret;
-	}
 
 	/* Digital Microphone interface voice activity detector event */
 	ret = devm_request_threaded_irq(&pdev->dev, micfil->irq[2],
 					hwvad_isr, voice_detected_fn,
 					IRQF_SHARED, micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim hwvad event irq %u\n",
-			micfil->irq[0]);
+	if (ret)
 		return ret;
-	}
 
 	/* Digital Microphone interface voice activity detector error */
 	ret = devm_request_irq(&pdev->dev, micfil->irq[3],
 			       hwvad_err_isr, IRQF_SHARED,
 			       micfil->name, micfil);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to claim hwvad error irq %u\n",
-			micfil->irq[1]);
+	if (ret)
 		return ret;
-	}
 
 	micfil->dma_params_rx.chan_name = "rx";
 	micfil->dma_params_rx.addr = res->start + REG_MICFIL_DATACH0 + micfil->soc->fifo_offset;
-- 
2.43.0


