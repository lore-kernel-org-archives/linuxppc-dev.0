Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02B5606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 00:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvbx1ccsz2yk6;
	Wed, 16 Dec 2026 11:16:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797380205;
	cv=none; b=eiHSzHyq9T+kyODSuB7ixjkrJu7O0s8yDldrvBPcf9LqIjVRTenhBqJ3Jvgs+NxKYjOS2tPklMx91z++VpDUOWSFuBn2W4FgR1GUoLpgnctwpp6K0JNwdFvd43EtzxP8zP+w0EiaIUdiePe+qsaOW+DAeV3g8vzxZ65lqp2zEcqKXFSvoVCQpu6c6JlTg7aLGyf4krUeKwdN+dP58uMeP+he3wqoDKEhWH/OgQ84gl7LyHcakjcNf9gyWSAIUraU/fKpWtp7YbAhwWbgNbRUDXBECOpWpEbUYpaZQHBta+X9DWIAck9y/dfx0tQ7YHBERwXqnP4azR4i6CJ6PsmvyA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797380205; c=relaxed/relaxed;
	bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
	h=From:Date:Subject:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:Content-Type; b=nx+bZJTZMmqjtU+DwZ5JwwZsVL37LOwcWOHmkXm9eL5bYMJuJnQjUZ5Km65gaYyRcYLrtVjnYavbrHTF13uGTu1IawUz9bRUz7Vw564bsQ/1XXWmKFeN1R3dXSz9EwOGkyvxusGO71zZdQwtyERz0nJ5TJnKIiBKJM2Z2L4GvjyIulMj7VFhSH75MN6IVmZzshLMer8UK6v7ETldI0rdyqOrNHys3p0nKnx/CPYA8KTljEIIG1GDcMWNlBp8X9WtuVJ1vjdV0q8YOZ2mXMtVA6ddPaaKXChf58R2Ht487aDDqAFAsH/dgy2q2vAmwm8p40Y65B/B/ci2MxSFKHtLrA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES; dkim-atps=neutral; spf=pass (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=bmasney@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cj94UuES;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=bmasney@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvbw24wsz3cd1
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 11:16:43 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
	b=cj94UuESpzIYXQtiNMWLmfMwEiSNQrtbss3XLdVbH8pw4Je5AkklBWHoKK3nSoiGNzBmii
	BQ+4ZYIZR7D//6FSSDXYc9+/pYKUBKAX0zjRLykSzIpwvydksdNWU9LXXV77Z2eLCwiqTB
	ovWsDH3cA973ynuuslG02J5WnVSaqsc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
	b=cj94UuESpzIYXQtiNMWLmfMwEiSNQrtbss3XLdVbH8pw4Je5AkklBWHoKK3nSoiGNzBmii
	BQ+4ZYIZR7D//6FSSDXYc9+/pYKUBKAX0zjRLykSzIpwvydksdNWU9LXXV77Z2eLCwiqTB
	ovWsDH3cA973ynuuslG02J5WnVSaqsc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
	b=cj94UuESpzIYXQtiNMWLmfMwEiSNQrtbss3XLdVbH8pw4Je5AkklBWHoKK3nSoiGNzBmii
	BQ+4ZYIZR7D//6FSSDXYc9+/pYKUBKAX0zjRLykSzIpwvydksdNWU9LXXV77Z2eLCwiqTB
	ovWsDH3cA973ynuuslG02J5WnVSaqsc=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-504-fboXgNacMN2ZqIFuw6tq0Q-1; Wed, 16 Dec 2026 00:16:39 +0000
X-MC-Unique: fboXgNacMN2ZqIFuw6tq0Q-1
X-Mimecast-MFC-AGG-ID: fboXgNacMN2ZqIFuw6tq0Q_1797380198
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so1705598eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 16:16:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380198; x=1797984998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgORKOu3stJUB5O9+Kr1DbJL/FKTbt23O6j7hO/gEa4=;
        b=cSzPLLryTF8bNqxMUUmGP8KGUDo1sE0at+pDnSmZ2Y/2AWpeyySzDh6MNe+SOXkvrZ
         NFDHsPobSkR+raHArIcwqz527oJkUANYPiPrkLB9fMZbBg4otj0bKKeXPluUptTtw/i4
         0Lxl2fR6jso3PtVEqF8gGSNMUotW6DNXdP5J8ck0ct9YfHKVY3PzNHPzhHXiNzED5WCH
         RipieggNvaWS9P9Fa3Rxt2zXu/5lXKEen3BNqKByXlpENT1XEQ5/VNYb7lLelR3PVj7p
         vv8FO3AnchWjJHszVX5XxATnA31hQEECEaZ/2dLPx9q3GvlqEC1ZWfhDBmUt6CcI4KtG
         EnKg==
X-Forwarded-Encrypted: i=1; AL+hErFXn3K+Nc5ndMJ7FMEkMi7uv2XbIoTjlUwBUp1cKMBrfz9A1/v+MaE9zIXMH1ZVlwwU//EiL141nbsL0BA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE0KKn7Bz8EPK8bSI8G1Zx+dZ9sj3y35jj7SL2USmWumuga8bB3
	0KTpFa4eqYwc0KJ4pPOU6PKXQ+Ax0BX8bnyn4OiFZ7R+7JxnfW5hZFojWimZXf+DyPd94bx1la8
	Wf0N9/6HdyLqjSrs1DHWD3SNH7zTO6Gc84ZGs+SsTnb7SThc6aarnk4GIpFxQpTnqvho=
X-Gm-Gg: AZFdTZeVe4MVGE+fdh50iUIIotKCrpJMokQerQeElEkBBqrZnjzODtJ58N8g+F/9Ejg
	JASzvH/8gT6MjQzvI0uETL/nrtEVyv+znK1zmYAciYoaPlnFgdMAOS585Mn3qvNvq6mGvkFdYQ/
	AfQT5tzEtxCapvk21nLqIEYNa/l3W1HhXyrWTU/cL3IBo+OLOKWG/PBiRCJjVYpyBOuo3P/jC3c
	u28+hJNRzq9yPakWZ8WOAmTx9z+sZ6PVqdRbxs+3ddVTxoeeetwmVTagHH3e9+ZTgBAw0+a838j
	5tXtZezLusGWfMsdqkwYPfA2tnc5cQoRVEoespx+OkGAxhRSUYxEO6wS1dogASKoFZmMB+k2bOz
	airY46iJklBsb+TURPJnISzh9gBv8rOonO/ajFYKMXHjonhg/DIN13Yi7dq6YA6EhNNbYBxc9Fc
	SvRhTNYdjYSS7VK/O9eMJb3fP0KAI=
X-Received: by 2002:a05:7300:730e:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a577b9953mr454204eec.22.1797380197874;
        Tue, 15 Dec 2026 16:16:37 -0800 (PST)
X-Received: by 2002:a05:7300:730e:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a577b9953mr454156eec.22.1797380197253;
        Tue, 15 Dec 2026 16:16:37 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:36 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:58 -0500
Subject: [PATCH v2 2/3] dmaengine: convert to
 subsys_platform_driver_probe()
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
Message-Id: <20261215-dmaengine-subsys-v2-2-3b1313a6c2cd@redhat.com>
References: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
In-Reply-To: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
To: Ludovic Desroches <ludovic.desroches@microchip.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Paul Cercueil <paul@crapouillou.net>, Viresh Kumar <vireshk@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Zhang Wei <zw@zh-kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 imx@lists.linux.dev, linux-actions@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
 Brian Masney <bmasney@redhat.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1446; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=glb1tefg6tnOrey05WgYD/KGe8MNed3/UOoj5APyEcw=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVbwRPk/YrvNO0fANbaMPFsw9vvPjpPCnUZvW/tjdr5
 I8YXJJw6ihlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAiG5kZ/ulum3//9f5ixfLF
 /Q01n96z3D/8ovPmmtCIV69M9uvt9Whj+F8ixjB3jm9y150ZUZ/F9iw2/eF/ueFgkN+j3K1mr3u
 THjMAAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: YGBLAve5iVq00MB4YExDNByUJCGiE2t03Mj0SW2l4h4_1797380198
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reduce boilerplate code in these drivers and convert them over to use
the macro subsys_platform_driver_probe().

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/imx-dma.c   | 6 +-----
 drivers/dma/ste_dma40.c | 6 +-----
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index ca1d08e90a06..edec09a8b4d1 100644
--- a/drivers/dma/imx-dma.c
+++ b/drivers/dma/imx-dma.c
@@ -1238,11 +1238,7 @@ static struct platform_driver imxdma_driver = {
 	.remove		= imxdma_remove,
 };
 
-static int __init imxdma_module_init(void)
-{
-	return platform_driver_probe(&imxdma_driver, imxdma_probe);
-}
-subsys_initcall(imxdma_module_init);
+subsys_platform_driver_probe(imxdma_driver, imxdma_probe);
 
 MODULE_AUTHOR("Sascha Hauer, Pengutronix <s.hauer@pengutronix.de>");
 MODULE_DESCRIPTION("i.MX dma driver");
diff --git a/drivers/dma/ste_dma40.c b/drivers/dma/ste_dma40.c
index 531d1066f6d1..0991f910cfcd 100644
--- a/drivers/dma/ste_dma40.c
+++ b/drivers/dma/ste_dma40.c
@@ -3982,8 +3982,4 @@ static struct platform_driver d40_driver = {
 	},
 };
 
-static int __init stedma40_init(void)
-{
-	return platform_driver_probe(&d40_driver, d40_probe);
-}
-subsys_initcall(stedma40_init);
+subsys_platform_driver_probe(d40_driver, d40_probe);

-- 
2.56.1



