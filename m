Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B922A606A333
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qTIEoYVh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgDw5pVYz2xjN;
	Mon, 07 Dec 2026 22:42:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643728;
	cv=none; b=fSbnzj8MKoE9ast1wId3lh+z1KlKSJzn2oWPlBo6R+CGJSpCX3/eRFTK5J2oACuFZhjS4JgGQIBkrhguR8SkxaB9aQcn7Uszfaox+EqUVOhjNFoj06jxtN/QHyP4pGhYVz77zKykp9fX+rFcxuUGi4TArtGk69+G0TVqN5AUO+3m+SokwkwNvO5OjoBxnC1N3KgBAsWTcl0h+Ag3c/2TQUPL7aCMupIvbLw4ksGoGwth8TTlubGLuWjqjpbYljP6FQQrG8gEwzIpLQZEajmk+HnszEFP4fNhypno38jaVyrgoRtCZrY8nB9JSIokksokoC0MPqaPcGhNSVJ5Xa6dqA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643728; c=relaxed/relaxed;
	bh=shVNx1KtN8rMJqOepZNz1O1WQ9fmfTA+CXjjrSFDBy4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=DKQ7YeatkZofd9tLQaRyzJVwgYvrs7ype7PSVILK6X8dskM1HHqZxVhK1sDfqdK3aTRGLLX9t2Zy2ZwTtjGAe9Zi7PWSik5/tIcizNwe4nB/VER2lSoedMxC4bIylaGVa1mycrZMNA87vrslmFDXGxukUdPeIGKPe2VWu6eV0aJxzcucWO74kw80ss2Cwi+XLUZNG/RuFCytTLGyYjvVZGr+Z0HdfGOUUAEmLQqv5NtScGV1lJnv04m2ZxOJC93R+Ea6EdnBX9D/GntAW6e1mzzKRRNHRophiWdSuV2SmAW0pVVDyY/FdPsXwoACS9vq63Au1MKPLCIuGV8DpIAW8g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qTIEoYVh; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qTIEoYVh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62b.google.com (mail-pl1-x62b.google.com [IPv6:2607:f8b0:4864:20::62b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgDv45d5z2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:42:06 +1100 (AEDT)
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f02ee04378so28915145ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643724; x=1797248524; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=shVNx1KtN8rMJqOepZNz1O1WQ9fmfTA+CXjjrSFDBy4=;
        b=qTIEoYVhOCao40lqrc7pT8TN/vsEObnkx0GAgQht1fx3hzHWZ/483pXUUzls8VZwwh
         FlqlGLsaUrXN1PCEHpcHSjX39FH/Le59NesJ966Cg3Z30teADUvifLri+eZEPbK0OY8b
         ky/3LWb3wegn96IBWWW+E3FMfuobP0zjTvUOyCEH1L0vdiYWEfTOFOX735HzjkRw4oV3
         p/Ps6OBREvTzU+xAJluqM0kNLzSJfnbG5iuAXaVs3k5pkfaX/2uHzDHSVjOqY+us50Yc
         YUCcsVmeRvgfcrjHsjJ6R88WKQOuF+Q/PJKuo/CiY1aprv0niDLam9aPIFzsxZuRko2P
         cHDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643724; x=1797248524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shVNx1KtN8rMJqOepZNz1O1WQ9fmfTA+CXjjrSFDBy4=;
        b=cz1ID2KOBMjFTJQPFgiW8oWgb5HhwD9XGYTHasfArzXcs66bGf66EAjGqBVLg5Ebnh
         PBlmAescBOtClzP3Bltisl4rzp8pC7s9bC/AhhthbJYnsBe9fhQqTN2Q2ShZO9gLO7Eh
         ykwq/XZgb1kM7ZvsTHPlW+0IvJbtPZkAhjMBiS5JhFHrCunV/OTr73DgHTdwWE+lHiGV
         k8+YZwmdnqhew2VAVkMRJ422fXSfl5IpBonbDoXCLpyhCBicZ2fT6iIIkPaMUFlsIG6X
         IutVzX/LJ3dLsg/kxEE147s6XoEc/XNOscH9MHWbSeFqSnR4I92h0+aymDMTVX7/RWEI
         UOJQ==
X-Forwarded-Encrypted: i=1; AL+hErG5SbqoylnmeLyRCaGBYH9Fdol/X1g5wus2OElnhK9SwFPoEXaAvouUVyi0Dw1cVGpSamOweOcvyBTEfl8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGHjGN3UYQN1iCAMD/2hPGBACwRDyN2ZFP+8Iqq7OHYmiC5EP1J
	5eY43S0A0ewN13ZApwuVmCV4yL28SAj9mn1qvUOi4jeMCQVxHnOwKdOB
X-Gm-Gg: AZFdTZf8s1tayC7Z5+uHduchyia3GZW8dO2W9G6ZXbVQKLPbP8xYd3E6MMKqtoBomlg
	uz+2fU8KVlmxB8RQDdQS428e/jtC/WXduPizsmfzgjwehaJj6TOuY0QvnxQ2lY75HPTEGHf6jtQ
	Xl/Gk2wngE3Io0izglNwmFcOhHeaGp8OnRXTfw23LB8U9V9NrT6eZXMkJJWstoImUdgA2dq70/p
	dCe8Go/CQ+5SZ8bhek0KEX8oYzWlmTiD5pSniiacYhdzo0we49fZsgt/61T4qDKkxnsWArO+AN/
	9b8Lntc3Zq6CCsWo/h52ct+F/Mk9caak7oNewltq30w4LMDVUSjeM9OXQMpTydeC8Dr8/0owNns
	aQRvBifAnGsNnByK9LjRWzUZmA7RKJfbkVCS9fZZOZyCam8GfFVYC1lbLq0EBZAeioF84bfaJSa
	J7xapKhkc0Vlqaup6GMIELhDsDszA6IjOsJJvy/zSoi6ey75ipofERF+zxNAG2rzlwb6lVtnkW6
	fsmmbl5mfJBzjeJ0xKYp7GQlI12kT/Lvcn7tU+nlZDTYlts4EdB+gRQvGWpBwBgonntlzWPAdvz
	R4u+VOHR598VVw5DlsdwX3llpArx6g8T6QhstGA282jy/Pd94gEXSCUYdzsX5y2Rh7xSw9my/YR
	3AOT04aTseIb+cqFSnpMx4mb+nkxt+pFeTpxQ7+WmRq7v8w==
X-Received: by 2002:a17:903:40d1:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f1ba22990amr103662595ad.56.1796643724048;
        Mon, 07 Dec 2026 03:42:04 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:03 -0800 (PST)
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
Subject: [PATCH 0/6] ASoC: fsl_micfil: Fix runtime PM and resource handling
Date: Mon,  7 Dec 2026 18:41:37 +0700
Message-ID: <20261207114143.491580-1-phucduc.bui@gmail.com>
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
MICFIL driver, simplify probe error handling, and improve
error handling in IRQ handlers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (6):
  ASoC: fsl_micfil: Fix regmap stuck in cache-only mode without runtime
    PM
  ASoC: fsl_micfil: Fix clock leak on probe error path
  ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
  ASoC: fsl_micfil: Simplify probe error handling
  ASoC: fsl_micfil: Use devm_pm_runtime_enable()
  ASoC: fsl_micfil: Check regmap_read() return value in IRQ handlers

 sound/soc/fsl/fsl_micfil.c | 96 +++++++++++++++++---------------------
 1 file changed, 43 insertions(+), 53 deletions(-)

-- 
2.43.0


