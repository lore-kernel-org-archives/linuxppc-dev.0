Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D94606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 00:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMLyKBRl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqWR25gN6z3bWX;
	Thu, 17 Dec 2026 11:11:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797466270;
	cv=none; b=mRgA7OLxEFPLWjtxhNgkC1bhH8E3BdegJ7Is21eiHeuwURgqUgowLq49SDY/p2f9lPHYVK2V31Tt5ccn2IoUBeVLcpa+MshAgE+c9AM6qR4GbFHxulSIFDxRXfopar3jOktehmkJljUuZmmSz5f+GQfFxm9Mc5qAKLpdFHtShVpcgUbjuanEPzpntm2LIm1Qqx5gFUpknpNESKJUyCpQIgU63T1piX3noEA5akFJiG+prXiRZijfUPqm+3dzL0CttR4ELMc/vaG6+bUYLQXQ3zYepeIfUZSdSWqWpclXX5mVNsCHFywGAry4Nd3WI70NVpjz2zIRJ9F0qDJXVCreJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797466270; c=relaxed/relaxed;
	bh=7P+TQ8ekwd44qpCOqkz8Qg1vHSw3HHmZWCp+7m6Qzpo=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=nMADEYCKKf4Kd9v4moRK4YuBuQ+EaEFRopn5AoTyEBheR4A+9n9rEY0s1Yyz5ruzXQRk0PZFWBprN8ZoZR333CULBRZu1VK7yXy2gsmL9p35d5Hj1HGz4COCgtW1qng7a/RbK7LbmSF6CDCEYDUD4RD/bPa80XOTCrixJt7I8E2VgivJ/MNClwWG0MLtTuseU+wPOcK1gQJE7KIt7/Ta0eNv33dLpWQFMftDBuqjy5Q5OxcTF19QoqId8afxv3PsDXN9AhFDTGI0jxoCH8HkfV4rRZeJXomNy1XtzbOxY2+NYJxghkLl/qxElqXHjz6hIAYboo041fC8MvNxVHx/hQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMLyKBRl; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMLyKBRl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com [IPv6:2607:f8b0:4864:20::62a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqWR10zqfz3bV5
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 11:11:08 +1100 (AEDT)
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f53ed6a424so1125325ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466265; x=1798071065; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7P+TQ8ekwd44qpCOqkz8Qg1vHSw3HHmZWCp+7m6Qzpo=;
        b=NMLyKBRlDu+0QZ+oviYr/2ogUTZWY7FKeKpqKqI4rk4tRu5WshL9VnWji5z14xjLZ/
         g5P4opu71t8FtCg3GqJJJjFrWkO8zCI173qBsxq1MuEmlNHIwhIKm93Mg7DN0SDGdq6u
         O0FxxcHJS1vAtZxYpKtHRBgg2E8WfMZQ47N2zsDsRYhqj2scfeo07kI2oEF1EJOomSt2
         Qmm43+89sHuQMlKLZUF8X8kIgeKgliqv9MAcJIQbUQlCE6L4OInAn9LeBYPWBJR53cIQ
         /mtq5rSPUNdNXPPa6r6ig0gQQ0Ro/eRqScHIwUQhlFYq+D0sb92hjb6ujChdVT99Ss2y
         bmvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466265; x=1798071065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7P+TQ8ekwd44qpCOqkz8Qg1vHSw3HHmZWCp+7m6Qzpo=;
        b=Afv2Cr5O2pCK45FH4/ndbIRQnXxxe8BF1fHhWd3U7XtCIVdiqI7JhX4ixQkX9zLCQo
         b3otK0pTlp5Z1ELm9BOEiuDiTV0MxkRVRBBldp++gPOn0ymqJzdaUAEq8LCp64SkpiT8
         Ky79u5Inetq9xDxk8GK4eKVQln+tKnBD6IyjhLo51z9TopEGUgPe6/f69fFDbo6JWo2S
         dYdId5SNBlUjsSmfo9WD81PXhBnhxNAGR5ZaOQAW6b2ShfjgWLdbR4e1/89pe2t7wlK+
         0KYrk3jRKxrM/7EE8nEIEB3RwriTzwXjjUlKA+3jiVNRtvTIUlKNHBmXV22dIoBxTA+b
         jcBA==
X-Forwarded-Encrypted: i=1; AL+hErGkNYdPAN3xGRDWK9eIbloPvoAh6ZjMsp+jeApUf1S5ToAso2NjEtYZOJwhFzhW05NYf+EdqBgi+GTHFUc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH2PvwerFQq7kcSI8ztPPaqy72fBBgs/EwOw4mNbQB/KtehAKPy
	gPtjo41lbiRMnXxVpj3o+HIq0U8gNlAZ91pShGG5Y9Jby7nX9WmjVsRh
X-Gm-Gg: AZFdTZezPhGYbzigJsp8+hdWNS5ddEMraaPhXSEwKTMkqzL00iA9yhLzXAK4+41Yfil
	84OqpHSUaeGOK9W5A4wpOGLMi0cBmYRkTA5hnGrQAHuE416GywmoF55KeOjidob8Ldy1eI84RRe
	WvN0z3WKzhwnT7bXbJxrncsU/dyrRVAb/kUcM1GxSAsaXfvxV1WXNxRpgHt4pnNaFqH/RBt6MQ5
	7LdpHKs05PejkVjLUu5tp9HGZ+CPgC/WQLBW46zj3yB41iLL2jKLMmjxyzwyVJdQhHSvT5Rd9qc
	ipgT6+8Y6/prUZP+c1Ipl7jeFWOKzun7HDzq1UADq4oOCIuEB6hjO40IK82UwxjVGvk7LU27c/P
	oxWZ6EeG7eMZgGSHESVgvU9+FHZiTDgvwlG8w372zeZqKV5ntXqDyEDIxO0+CgNcN0yv3bYj4vz
	ir4+WJzOBTlHuBzWmcS/RXFfGasPJ4CI6dx1yeZWFv/amoo6WpO/vgQiJCUPoJLs/LL8eNocZWo
	+e0xqHJ4GPaK853Gkx5ziXKdLF8Bj2O3RnTsRFbitNEd5kehvLpPg88JQwSNa8AeWs6TvU9i2s0
	xRCxRYbWE0trOQ0NBoMt+ObVngP05jjsOQXhpC++BqcOmTxKErT+yUl8ll6A78XDUH+31mjfIWJ
	XR8ZFkE/49JSnmlQeMpGRoqvYEWJ/3RgoBZmG/BAdw28P2fYKVHqgKgAqiIYXE2zPpZFWCdZzl6
	8MnuQrvQTQ+Mgw5Cwxkc2CflDPwRE=
X-Received: by 2002:a17:902:d549:b0:2e3:1bb4:6121 with SMTP id d9443c01a7336-2f548ca4fadmr1039685ad.49.1797466265373;
        Wed, 16 Dec 2026 16:11:05 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54078ff43sm4516735ad.18.2026.12.16.16.11.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 16:11:04 -0800 (PST)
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
Subject: [PATCH v5 0/4] ASoC: fsl_micfil: Fix runtime PM and resource handling
Date: Thu, 17 Dec 2026 07:10:45 +0700
Message-Id: <20261217001049.1309-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Fix several runtime PM and clock handling issues in the
MICFIL driver, simplify probe error handling.

Link v4:
https://lore.kernel.org/all/20261211114602.787526-1-phucduc.bui@gmail.com/
Changes since v4:
 - Drop "ASoC: fsl_micfil: Hold a runtime PM reference in IRQ handlers":
   the MICFIL interrupts do not appear to be shared with other devices on 
   any supported SoC (i.MX8MM/8MN/8MP/91/93/943/94/95/952), according to
   the SoC device trees and, for i.MX8MP, the Reference Manual (Table 7-1).

Link v3:
https://lore.kernel.org/all/20261209133851.1244-1-phucduc.bui@gmail.com/
Changes since v3:
 - Merge patch 3 into patch 5.
 - Move IRQ registration after enabling runtime PM.
 - Fix the condition used to check the return value of 
   pm_runtime_get_if_active().

Link v2:
https://lore.kernel.org/all/20261208111208.58926-1-phucduc.bui@gmail.com/
Changes since v2:
 - Hold a runtime PM reference in the IRQ handlers instead of checking
   regmap_read() return values, as suggested by Mark Brown.
 - Updated the Fixes tags based on Sashiko's review.

Link v1: 
https://lore.kernel.org/all/20261207114143.491580-1-phucduc.bui@gmail.com/
Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.
 - Checked all volatile register reads in interrupt handlers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (4):
  ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime
    PM
  ASoC: fsl_micfil: Fix clock leak on probe error path
  ASoC: fsl_micfil: Simplify probe error handling
  ASoC: fsl_micfil: Use devm_pm_runtime_enable()

 sound/soc/fsl/fsl_micfil.c | 129 +++++++++++++++++--------------------
 1 file changed, 58 insertions(+), 71 deletions(-)

-- 
2.43.0


