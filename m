Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBF0606A333
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 18:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJWnhUJi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv41S4lDHz3bb6;
	Wed, 23 Dec 2026 05:49:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797965388;
	cv=none; b=oPu/8ydOQCXdtfL+lD2l6zyR+4z75IWVED636dVXSGLfy/USfDuC4vX8v30OrEi/X2TF+siPxFpjuhjFAH/6EQo+0ipCyHljZfju8A2D4NzCEtMSIlNuinVnpT055yrt/LEsmogLlb0lL0jYK3uQAiD7NMBiwO5nwXwM9nz1z94sBeDYjCRDikiZZph/whzysb4rH2s5Yz+sL/i8NJ5ojDVYeSpPId8pA7xZd9BkM+rasF1rXbRFbhQ5a2GOptsnit2Yzo/M9I2OpbcT4+JjX9KCbVAIedZk1DeXsElFzgLtCQDVfXqC9Js1wILc/Skp9y1EhMSxMfiprMuMAMgrYw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797965388; c=relaxed/relaxed;
	bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=VIDFh+o1G5gW5cJGt18SUSGklYoTAOwwWdzIBsKvOwF2pDIjaXKgXS6pEhazZbw6RWhG2C8ZJLPWt+AJlj2/+opJDZE5kUc+xdMQ63S9xVmbXku3pZfGZ2fEZ/6s6bQuI2Uu2FUeH6ERDwgp5lMEw6HazB75UBIY7z50oazOz1m4w2/9Rp21sYOTMv3s/QBlgRQQyxw7mTKxfsLb6Bef0IiHgetGsc/NRR2dVd4iBXC9mmXAHFHt/YFxNgcdSLcJzROPsmvx6nfRwhiE3LrwoEURp4aDh32bwBuw+2Vsvr40H9on4gVPEFsup5Rrq+uiXWb0rV0tjYntOra5MWCNtw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJWnhUJi; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com; envelope-from=lefteris.koutrakis@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJWnhUJi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com; envelope-from=lefteris.koutrakis@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com [IPv6:2a00:1450:4864:20::330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv41R3kv5z3bTf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 05:49:47 +1100 (AEDT)
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so10525595e9.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 10:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965383; x=1798570183; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
        b=EJWnhUJiNGwzLqqKxsHag7zQ+UUnhsRPGvI9Si1E7liICp+wlkTelBmyCPuE3DVIun
         ESEOBHEKUuLM6D1V0xKPngbXerPBeFFKVV+pjpAY3O2S5kOfF2ad4RY2R3YMqZMjAWFZ
         9l/zVbwOgWX5ZYca9ZpPlH1U5s0M4nahXOmaUBOxEIda75RwlhIerdOT890CsYRDjz7P
         9tZR4HjcwLLxG4mqxnu4G9q5fItycveSv1Yexg2BSEq9t/JvmhBI4cZa8jgAyndlwcpy
         HUms/llTX/QVOQqauh6KEK692ab/NFdjub3bXy4YVPH9RV7fTetNu+0GKu3enwQARLYj
         vV3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965383; x=1798570183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/aLRHH1sbDw1Z7YEAhtlXLhPO8/9x5Nv+Es7YQPyUy0=;
        b=pEi//IqKmUM2d88CDBtbaWNv7daM+F2Rmse3VU33R79uKqshlC1eLkp2IoiyuQg3Ui
         QCePhPZlV41n0kmUBitDzuO8Ry2BMWnh6T2VhR8GxN/pILhMkD+yTk36sSqdjvU2S/9P
         23ine0Az4vjDjxQpCQMe8vKF8iA6zuPOTcqwlEWOMryObskMP1oCi9WI2/qKI+sA8QcN
         ji6JTlmZOw/EG0iybCMr0W4NAegkHtR9uQ4NwL/JvG5VXQJH4nzcRd8JhXiBd0TmxyPX
         GXrgIL2Se84VZBwvfQUOZfS07efEP04Os7I3UruCdgKdn+zKwdKbB68Ktj02QMpQMU3B
         YTsg==
X-Forwarded-Encrypted: i=1; AL+hErFtl8PdFqp+SvJ9fEZZZrzJ/3cIIAQpknx/tDDJ/tPqfmW7YbItLPMoczoGDhdV3Qg4311tu3v18yegbnk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFT1qlc1/MXUMGQqA0vED4UzBiKmtpbbv2/JwzQZZbRKqvPuxqE
	x8Q+pY0CPNsuHQl4mHJUpx95rjDVEguk+AduySB4MLo5yjT4o7bQNxiw
X-Gm-Gg: AZFdTZe8shXiheNDvjaG6JqPXAxhO6vT59ZNlGzpOjD2bEUlJ0yk1DUut+wXDleCmOj
	AR4F1Kjq6LZ0fZAVw5vzsKFEy+wdE0UFyWH9aBC76HvSMV2jaVZ89XAdyg2aRD+s8dg3oFuZmSP
	FdJ6cV74EZ5PVLZ8YPDQ42geYyyQHKQmzs3TStuZS/nhDhUi/S1jU5S0wbJYPv2EwAp/Esh1Sgq
	RGxPRXIw3bGGA09YlepZbuVSzPIFp9sJaqsHjw3hI/90v43Gs98PFJIoui3phQqNXH67ddOjB1L
	cJOcTpJbqjUsfa3yHQoBuvsTZsdYrQtZACX8ykjEeP/dSgOJ6auFZ0jQ4z1tgvpC06OerN+PxHB
	fiDOFBpz6t8wU1M95SOZQAOn2uMYlR8d8zcIy14fcXts12NK7ZywLMQUJ7R7dSzQ5F6yHwzqOmE
	F2MALsXkL3Ukrq93CxnGzy/iGcLNBMPCPXz1bAVVujLI0fCo86NeFmLjUDsbMz5zxve7ztm1LA4
	gx9iZ9DhaKwxdKGJ3/CfXWn3x/JaUjCP8c1qp0acv5ynzY218N9bFEMlFtYLgf65c3US5YLtJlH
	YjETgwhbRxpeERV6agz4OvsZbLTOJQvhFdZCm8hWoALr0UBuq1Q804NkGuZCTksQ3fRNOuRSpi6
	lveki70eu53TxjA3evfnSka7/sww//KHP7M3KTCFHbpLl22QM7o977ipYciDLRxS46r24ZB7q6S
	TH0fU78qCpo+HfoytkHHZgQA3UAIEs1Vs9Hw==
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bdcf8976abmr46995605e9.13.1797965383184;
        Tue, 22 Dec 2026 10:49:43 -0800 (PST)
Received: from kali (adsl-218.176.58.241.tellas.gr. [176.58.241.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm236573835e9.8.2026.12.22.10.49.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Subject: [PATCH] usb: fsl-mph-dr-of: don't fail probe without a vbus-supply
Date: Tue, 22 Dec 2026 13:49:37 -0500
Message-ID: <20261222184937.70785-1-lefteris.koutrakis@gmail.com>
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

Use devm_regulator_get_enable() instead. Without a vbus-supply it just
gets a dummy regulator and the probe carries on as before. Boards that
do have one still get it enabled.

I ran into this on a WatchGuard Firebox T30 running OpenWrt, which
carries the same regulator patch on 6.18. This change fixed USB there.

Fixes: babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
Cc: stable@vger.kernel.org
Suggested-by: Rosen Penev <rosenp@gmail.com>
Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
---
 drivers/usb/host/fsl-mph-dr-of.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/fsl-mph-dr-of.c b/drivers/usb/host/fsl-mph-dr-of.c
index 7d46586e2e21..f2bfbcde1881 100644
--- a/drivers/usb/host/fsl-mph-dr-of.c
+++ b/drivers/usb/host/fsl-mph-dr-of.c
@@ -247,7 +247,7 @@ static int fsl_usb2_mph_dr_of_probe(struct platform_device *ofdev)
 		}
 	}
 
-	err = devm_regulator_get_enable_optional(&ofdev->dev, "vbus");
+	err = devm_regulator_get_enable(&ofdev->dev, "vbus");
 	if (err)
 		return dev_err_probe(&ofdev->dev, err, "failed to get vbus regulator\n");
 
-- 
2.53.0


