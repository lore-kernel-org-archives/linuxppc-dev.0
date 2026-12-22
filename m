Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7445F606A334
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 19:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFIqcyHm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv4Xy5qSNz3bV5;
	Wed, 23 Dec 2026 06:13:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797966818;
	cv=none; b=IxJVIUt+HN4be7ureU50aP1h6GKJ0M2IRy9y5fKNgiTxwR/ODTMtGDpnhSWNA0nQOM9HsAFwuQJQ/Npo+GNVFm9wo8WJNC3pKPP+NaWHJTI9bNA2T5qraokjIu04DTtqqII5jLxcdB2L8+GWQwAIDyz++XAkvreFCm8tyyi1ra5jNUVpp3KBBWNgil50eHiP6QgDmIy4VpzFK0bddvMMwTBVdmHl1EOayqj64VdWaVsusYiFP6qXAs6w9snaDaEKQ8F3MWWPl/er7JZ9sP967UG3cN/8F/Y2lDUKbWUyiM061IdDaESJI3LnjkqmVP0e5Ult0eou87MF4ntlhGlEpA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797966818; c=relaxed/relaxed;
	bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Df9T39E4nn2NKh7ARkvGJtqPwYKwpbLndxSG7bLywOkUfObwt/NvI8K449UJMD+GLjyETvj+tAQvsx/OUp5Cd3o9eN+bJEP2up5Yug28DAs98sfsmfdh52tu3vdEYZv1Y6wEVkEZmKJpCLt+W2Icqi09CjPBTkK2Wv0FPWfQ9pZD6yv138RwMfYMyvIqwtvE+tJIdM9lgHeUOFSj3cia7bgc4Pm4LF6H5FnCZOBUIQuBplkXSBWMvG1CoQqWGZ+eMsVzwBVtId5ir7eowldWAFtT3+T/u9FLyCjdzUz4LayV6ifg2wSoBLAET0/CambUkegj/9PZLIRsLTGIncDayA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFIqcyHm; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=lefteris.koutrakis@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFIqcyHm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=lefteris.koutrakis@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com [IPv6:2a00:1450:4864:20::42f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv4Xx2jsgz30C6
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 06:13:36 +1100 (AEDT)
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so677496f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 11:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966813; x=1798571613; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
        b=ZFIqcyHmHm/9eCdBIZwDzI60FA1V7u+sdFG5BK+nkNfJpXKptpPgKUmhzV2T/b2fDf
         /L2hzAhJTFvsRk9QmImG7uB+MA12ntUXSY8/wHCf/jvaJPgYlGEs/YwZmD0hh9GXXpRp
         7GAT1lmwIzoQOIPlF6fcCSTBHrQufDnSR1DSEZJ+TFvejhYSQhGVDpKn0CTB4sGOeX9B
         pt7KOcilG2Ac2T3Mzlu15mc/5uXjP116AI13waGxt0mQCZ7p6HQqIe++1Yxc9Lyan98m
         ZTQcPvLVjJU7C2tGG2i2c2sLujtPhz2fZ1/BCGgu2ZmLfVEG+DTFYUJK9nUGXQ2+ng1g
         jRIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966813; x=1798571613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
        b=PITqnNFKgJVHqLILoqW2FYur1tZZR7B1+PpSwKdx67laLK46C/OX/IQJInKBBXIXTY
         XOt6FlN6jHHew9JcKPvnW3Yn17PUa+uvLvZu2JjsriF245p5ZKODWoM+rXRw6a3TbPro
         LLxBtY3DtlLsUX4eej89ojRD29PhEIW91EWG6p/7bnPiAjJ8iPiiIkRMfIpqOjisIfq+
         jBCfkLXN8/W9fRyFktqqciaiXtrSrHwcRpuqtay6IS8fLHFSQ2vfH4PUrnQMyPuNebzc
         MErYUohbIcz6bK54v0JFDB7/FCGbiu/DEzVFoPZqsmVB18lLmuXP/carIHkAsNsOS9TL
         SraA==
X-Forwarded-Encrypted: i=1; AL+hErHr140Q21U8CE5Lw0eGK2M7MMSdPUcqffEoL07TKb5EfEXvAwhnka/fBOxiRV8QYFb/9SsMRdpY9zfrK9Q=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFVPSBCcp4D8Af7I2/WOQFq808LxZsTgyNQpr7MJxoDJ+1msa+K
	gtN1aTVbE5mccBh1m1Pp4p/ziiY8jaNJOnY5lGYBq+dllg1YnFcgfod/
X-Gm-Gg: AZFdTZf60LJEg567KBgW6wbO2tGYFj+hXcxEZps44TZShWZwc9jLm+CjoIg7Pkc4XiW
	74GOJaQ/57KPy5QVSdt7nvFdLYtBsKv8iIpego0fpZarAe0QLk+GbC2XlYExfUwNa05hH+xQy2i
	xTAircOKNsh8OhA2QQCdmO+9EWeI5U+zjXTm76m6WLIydSZdT7nLIbWoDOK34D1liJ+2dr8zTKS
	tWNYVF9lhZo7URXC/kREjgvgit6FM0rpINa9n4x7GQcx5q6vEJAUmtxqKD3aHajHC9Ie9STC1Ps
	i4vYaY88dT79E9AlgoW86Ec4/NBiV0ve1mAtYs+gUEgCLWWU6j1O1fG39OpHvH0LBz7L0nYSYKZ
	Au3VT4YMKIgOtCI5DzOu8Q8vKGGpOj12Vpj8AdNcrOUMF2G4bOyJIaJNP1v12nkk2JH7EWW0590
	osevQQGGIPQFsO7hgd6GMJzmgbLqYm0p6aYmtZ2VafQPOX70GoIi7BNX7nI3cwHn/4A0+x965FB
	SxbqadKzZAX/iJI1IapkPPxx9meNNk1/cTbs/2vN/YMm8DHyxUXHPEX0AteztZ1vm7WB6orV2lq
	p3vBJMekK3r2Dm+FKI3VYnv069MTzQlPHIaAY5Y6yxePX87OeKhMxI3trvaus1BBN8pv72Pzr8B
	uXRduzygZjVN23FMpVrnqRImEJ+RZII2G60gyIIJe7nvg0i0NEy46+YTKyfTXQohzT35yTkWmQh
	4LtJbVuPKSU4PilWIjIwU0m7yF8pYv/xMgRQ==
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr58696265e9.13.1797966813201;
        Tue, 22 Dec 2026 11:13:33 -0800 (PST)
Received: from kali (adsl-218.176.58.241.tellas.gr. [176.58.241.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm148840555e9.4.2026.12.22.11.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:13:32 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Subject: [PATCH v2] usb: fsl-mph-dr-of: don't fail probe without a vbus-supply
Date: Tue, 22 Dec 2026 14:13:22 -0500
Message-ID: <20261222191322.89219-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since commit babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
the probe calls devm_regulator_get_enable_optional() and gives up on any
error. That function returns -ENODEV when the device tree has no
vbus-supply, and none of the PowerPC device trees in the kernel have
one. So with CONFIG_REGULATOR=y, USB stops working on these boards:

  fsl-usb2-mph-dr ffe22000.usb: error -ENODEV: failed to get vbus regulator

The supply is optional, so just ignore -ENODEV and carry on, the same
way dwc3-generic-plat handles its vbus.

I ran into this on a WatchGuard Firebox T30 running OpenWrt, which
carries the same regulator patch on 6.18.

Fixes: babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
Cc: stable@vger.kernel.org
Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
---

Notes:
    Sorry for the quick v2, the Sashiko review pointed out a cleaner way
    to do this.
    
    Changes in v2:
    - Keep devm_regulator_get_enable_optional() and ignore -ENODEV instead
      of switching to devm_regulator_get_enable(). The latter falls back to
      a dummy regulator and warns on every board without a vbus-supply
      (Sashiko review).
    - Dropped Suggested-by, since the fix is now done differently.
    
    v1 used devm_regulator_get_enable() and was tested on the T30. v2 is
    build-tested only, I don't have the board in use anymore.
    
    v1: https://lore.kernel.org/r/20261222184937.70785-1-lefteris.koutrakis@gmail.com

 drivers/usb/host/fsl-mph-dr-of.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/fsl-mph-dr-of.c b/drivers/usb/host/fsl-mph-dr-of.c
index 7d46586e2e21..f8d44a011ba2 100644
--- a/drivers/usb/host/fsl-mph-dr-of.c
+++ b/drivers/usb/host/fsl-mph-dr-of.c
@@ -248,7 +248,7 @@ static int fsl_usb2_mph_dr_of_probe(struct platform_device *ofdev)
 	}
 
 	err = devm_regulator_get_enable_optional(&ofdev->dev, "vbus");
-	if (err)
+	if (err && err != -ENODEV)
 		return dev_err_probe(&ofdev->dev, err, "failed to get vbus regulator\n");
 
 	for (i = 0; i < ARRAY_SIZE(dev_data->drivers); i++) {
-- 
2.53.0


