Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5F7606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 13:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkfwUASs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkxlJ6Xqtz30C0;
	Thu, 10 Dec 2026 00:39:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1335"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796823564;
	cv=none; b=FjggQvrlZPWkPrxBZdHNZXGSCCkSfXsfRakQsyqOxVU2/PdvuRWGQe/zF7kuPE25PzMTXdidwIHSflM6c35S35K5N3yIm+4idPcrlJhQPs1JXcySZB+P+gBkiA7lbEuP4t5GhQnytVQ4QN6JJQjvyyCSIjxoFBeHaUvoQ6hHpYb1xb9V+Dy4fREGtOLHrgotq+g2nNMtivkXwwqWaLIEw74/9QbRG7hby4p715o38hhu8EwZpwmRwH0MLJKdrkX1oyHrJMEJQZQh0K+hqeV21LBX2vpcjL148IWg2b69m4XnDdDO8WU4NaT/CfSTQ9FMjrrk5T0gohrDQV8N4mF4iw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796823564; c=relaxed/relaxed;
	bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=mxpkpCEtdk+NrxNEWgISH7bHFWIAJxpgsfeA77XepPeXyO89PN+WLBay+jWNn1iLztTsay+cPtYJFh69bmSOTQj6NHWNEsm+Z3JiaeCN2cMA1Rd1ANtmOA6WClNLLd/A2OSCKbUsMcUuqZeS+GATHJAEDnb66/3UhMQ+5U0oRN6xE97BVG2GiadXG+gJr5aB4biUXHwCTbSgeVOh5SXW+0oVqf0zP4u8N2ofbAE1WkHFD9JM7RJhK5OKJI/K01Lyb6zLnbNzlbyTjOVhAZAr845OuKIzMNPznjMOymt+ovF0u2HFQkjECXEvntHXUbXL6smuF+8qN2JBFmx8VaOALA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkfwUASs; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NkfwUASs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1335.google.com (mail-dy1-x1335.google.com [IPv6:2607:f8b0:4864:20::1335])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkxlJ2867z2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 00:39:24 +1100 (AEDT)
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-389b2887035so1041951eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 05:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823562; x=1797428362; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=NkfwUASs5dNMKYf9PINx09FWmKx+IXY5lMrj07eg+rrkf65an7vgknox28Mp5FXYGB
         qkWnFOGS+jd1UQZUBsmbVcgy7P1vZdG69+3zsDrQ0Wotp8JZZo0Goc9wUHMxAF3vdoHl
         +dCuDaRe08RSsFnuHy/q2A9E/9PQFJXqATE6wPNrf2cIpUVfiXgdH94ScXGt/vj9Th4B
         A3xHmZcKxkd779TrxXi/eS83u0uvQqX1HAWmTSQX8WVJQActmha00kRcGMdPbkCg2BRv
         oyTH8DlpuVN3cRnXOA0Mc/Ip1IaxRwJ4HBwT4smks5fEUzRZxqc2d6YxWQxOj+TrUm0q
         f5Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823562; x=1797428362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=aENQzyoAQPlxBJR9xVa7qOINUn0bMotDLZfNhOoupBKQ+4jraaBkaeopVw+x4B6VFt
         Bspdy3fPFF2SxrKey/4Egxxyq/o9MYdOq4GQovm/cf40IO8tnUrE0pB9XI/WdnP9udZm
         JQVf1Sk1V26O3ljS3Je2YHzIElUP3vPQ7FngyyyTcl+eAwFC6ioJHxUpWnU/aVn/9ehG
         kJjAogFkmzCq5SIohwYtPMwrdSENa/ovbU0dpDBHz4ULYTCCNE2e08mSCX9Yd18WtN+A
         P6ntXf5GzWQ1uz8T2Faew4nhpbLL/xPo8cKOtmoDcHBCpFvNZOZa4qZxQXm/jFcoT8ex
         64cw==
X-Forwarded-Encrypted: i=1; AL+hErEgrgbQv61gylpRY9FDXpvWz4ZKLsK0Gnx4KNeel778AIhbAdLoBqVclzCVeGJ/7sHI0pBz9DPTxMLo3GQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG/8BB5x5HFusjPaC/m2eQFkn/T9qmps7+xR/6AJrnTemvNvmiF
	n5/SVkLeK5EGvEw1qrk/MlvEuh4S41slFub2hrTDGvE6kweSuMXCZZ61
X-Gm-Gg: AZFdTZeHWcHVkGL3cGkQM0rzpl1Do9NwnjJpSSoxh2ch+XKVeWTtOtgrsbV/UT/s+DP
	TXv5vE0/tsoe0SJKKGR6nMdbWbwLTFQevEw0NCZEzWMLoshus9qWjegWcS7JvEzrSeieaPt8j07
	95Jk5BhUrbOCryJgVNi8VXx3jsOq1Js3QmBdAYLOih+fv2v4cokv9IW6lNaYol7QuJ870JmYnxL
	WEGJ3/JiiJ1Pd/DETGfAxYJsUC6MCFMANSCuwerXfE8AyfvbOie/sgV9O4FppolGAxT+u3lYw9g
	laDFZA/AKFLlaEGTWKOShkiv2n/+BTCMNfgRmDl5AWL17cXJf49mN9AQGKEAAmJT7TkIuvuzYJP
	a4hzUGcVGTGXWs+Xq0cIVzg4CjEICUWQPLUxxPgCAo8issiZPX1qKhBtlFmiFbINBUQ5f7f6JVo
	vYCZzHFR/HRJne7kj0zBzmSxKL3nGOfjITdabc5YzUhr5ScAMNRzXDmo7RTlguziNtB2/W9MDu1
	Q19weLpzodJuvYGBHdZIE0PVUKYXw/iLqDQFnEKgsx/6LCXblmEINuyrrxTEE2qO+JsaBaDj/xU
	KiCToHAma5VBVQMWcmiPVbQs/OBOPQlk8O2OUOXX2G9CMlvQT/bUKTRNuZEDaquE8I1DB2Yn9mG
	sn7XGcPuwC/FjZtFFJfcjyg4JoaNpIE2V7aKgtw/Wqllw11a8H3pAg8akGi2WO7xtXrXeuVK1nV
	Fn
X-Received: by 2002:a05:7300:c9a:b0:389:c2f3:b1c1 with SMTP id 5a478bee46e88-389c2f3b45cmr2212700eec.7.1796823562018;
        Wed, 09 Dec 2026 05:39:22 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm19051573eec.3.2026.12.09.05.39.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:39:21 -0800 (PST)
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
Subject: [PATCH v3 3/6] ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
Date: Wed,  9 Dec 2026 20:38:48 +0700
Message-Id: <20261209133851.1244-4-phucduc.bui@gmail.com>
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

With CONFIG_PM=n, the clocks enabled by the manual call to
fsl_micfil_runtime_resume() in probe are never disabled, because
fsl_micfil_remove() only calls pm_runtime_disable().

Call fsl_micfil_runtime_suspend() on remove if the device is not
already suspended.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 976cac4ba383..e5eec68d0d91 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1692,6 +1692,8 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 static void fsl_micfil_remove(struct platform_device *pdev)
 {
 	pm_runtime_disable(&pdev->dev);
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		fsl_micfil_runtime_suspend(&pdev->dev);
 }
 
 static int fsl_micfil_runtime_suspend(struct device *dev)
-- 
2.43.0


