Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38578606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 00:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvbz5PkLz3cfn;
	Wed, 16 Dec 2026 11:16:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797380207;
	cv=none; b=BEqPsncMbT4GbrsjhA9lhE7NS9YSsLgIwklkN31Fz42C1mBkhjpY/wBuZyDmKMjZuZ8fa3bi6vNbl+a1BohY4rxcnJY8mKp6G6Eb577LesTLJeNneaArl7TEvtSUEh2Al4UkitoDwXcFCAptjH7Xuxc6/zyjOeI/8VGkZtVH8BEiezMjg1FB0qEEsyy9zdjMfhuF8+uCR5qW2I9MiYPuhVfKz+9X08j0GHkX4pRTofrKw8mYAEww5J9B6JgLhfVHj/+BlIigJ68z+0PGRs9tC2I/Zm+s/EFDKLlgnPCJ4ILsNAt8Ir3IxaJYpLfvhqbJxf5DSGGBYMy/3Tqy2voLMw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797380207; c=relaxed/relaxed;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	h=From:Date:Subject:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:Content-Type; b=e/1u7GxrXsywZs3JTCFW5bmJffGz6GOnpv+E+edlpXxcUKcZ+N8TbX5LPw97h98JnfgpZkl1R6j8dgnuxfDwSTgbiLzv/hCL4uBSgV6MciTWY6vmFimnrZsT9dSskcd+RSfI8JopM9U8w8mWTJdEdAwf1xc0Xt19b3fGuRvKzJHutk1kByBmKwHrACANNV2W2nOXUprxF6vnAanns1HGlg9v0boH7qdr9H4+WhJ+NDHc9taJfkAwbyFKC5nUCjwlDrLpDFRNihwa9hVCiXOft85pBmzHElhs55oJw996p79t0KD+knrTt193c+wuctHIJwADijflZrLx/kjx3sscLA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn; dkim-atps=neutral; spf=pass (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=bmasney@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTxLUwPn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=bmasney@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvby5Fc3z3cd1
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 11:16:46 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	b=HTxLUwPnpeamLttBQ/13LbwoDkrIq1971Wu7dRaxKFlxeOnEb7intdQVPHrf5rbl3fabBK
	7M8BDz47zAbNNE78bMB4KuEwt4602LnYxKrSiXDRs4/+mSpXkrghsh1QZ/nrPnbXY+iNrs
	vd0+jyzeClM+uDDcnGbBaGvporNQlKc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	b=HTxLUwPnpeamLttBQ/13LbwoDkrIq1971Wu7dRaxKFlxeOnEb7intdQVPHrf5rbl3fabBK
	7M8BDz47zAbNNE78bMB4KuEwt4602LnYxKrSiXDRs4/+mSpXkrghsh1QZ/nrPnbXY+iNrs
	vd0+jyzeClM+uDDcnGbBaGvporNQlKc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
	b=HTxLUwPnpeamLttBQ/13LbwoDkrIq1971Wu7dRaxKFlxeOnEb7intdQVPHrf5rbl3fabBK
	7M8BDz47zAbNNE78bMB4KuEwt4602LnYxKrSiXDRs4/+mSpXkrghsh1QZ/nrPnbXY+iNrs
	vd0+jyzeClM+uDDcnGbBaGvporNQlKc=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-126-QklJKXLOOI6fb2dzucm41A-1; Wed, 16 Dec 2026 00:16:42 +0000
X-MC-Unique: QklJKXLOOI6fb2dzucm41A-1
X-Mimecast-MFC-AGG-ID: QklJKXLOOI6fb2dzucm41A_1797380201
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so1399621eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 16:16:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380201; x=1797985001;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WyPBH39w6RN6jYOX4cg5sNV99GF9zvlSPyViJFleuJA=;
        b=KX+i7mz9TZj5rhYPlID1Sp+4rIy91gx/OB2vwU/GeODTxMRGCji/ZZmplw5WhdYgCP
         aYw9I9MRJ0jWDUcIYkOq0wCLlppsgEiFiUSi0BSm2sOgVdv9yUNzqbQbmrCyqKDjvlsn
         P/q+OwfBvCn62Aqhij0ANgLJcyUDogHM2tTHEO0D+y2jcDwzi6lj2iYY1p2gDVrf9dTG
         57aSF7/RBxz8j3X5HQRYJcLc8z020E5MsU8ym67BFrmz6iscNzIXSUZAevf5ptHo8o27
         +49mb+w2Aqr/Da2uq5df8NHUwVx7SUwYAnT9mtE4W8/CIWbGCEUjPavDDf5DjbX4ZYgX
         sjfQ==
X-Forwarded-Encrypted: i=1; AL+hErF2lJqdvq0QJzAnPSibnzZxpZ02Ow+5ERtSbLxKtxa/1Pru3Dp5gZzXJkSm0W0QZLDcHWSFZu9meSJCr+Y=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEqJcVSOPH0IGKS+lehAyzfFews5VMatnAm/1h3Bynsg05gQDMz
	XU1od0NEYQMTanEotfgOTPDN6u0cnuxs/fjCjdhGmGnS9TGKW1vmxgzNoRKO+39YrSwOkUX1L8W
	5L0Lve6vN57Lpmf0kYDA32rqi4m58gCZ915GX8QWCiPrfGEv6luRmyJ+VxLrT2NihOLU=
X-Gm-Gg: AZFdTZcEkVxsmQ4W1/KvvCODJ4ACRnV8+xfKtfmuf9fjsRR4Ww3MH7qDYlc+Dvkfy72
	XLJQKZFx9olbDt3Y0ocJR/RzqREc50+XXA1oaB4C72ZxmNxDDOu8J0KVxSdgoRNz/iv8kRRDR4O
	Z5I2NIAxF4lG6r3XxrmbY9FtzPYl3kemLdGJOtEwGQCGCMB1phWPkWbbc8KmVKKgYPo8aScw6jh
	acC5UvzmCOhaH3toZiWDRwnUNadU2YDIdEqTiAlSz68H1yl1sulLd+7PfliavP2nWbqOvSmI0Ap
	9u3x0/+a/LOnaEJFniRzQJZYKuQhMdraEp8C5+V35slRSvVomY7s4QpjqILGpRncLo1ovltjR/O
	SeddGVZk769/EGld3F5TOavGnMrFGRvKrah8RL+iUlRDN7kqUGsu4jIidf63sSUvJrWkbrxpEYd
	bvRnhwb8dkyavbEDS8EK8O8si21TI=
X-Received: by 2002:a05:7301:1689:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a578f5068mr448685eec.1.1797380201117;
        Tue, 15 Dec 2026 16:16:41 -0800 (PST)
X-Received: by 2002:a05:7301:1689:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38a578f5068mr448611eec.1.1797380200425;
        Tue, 15 Dec 2026 16:16:40 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:39 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Tue, 15 Dec 2026 19:15:59 -0500
Subject: [PATCH v2 3/3] dmaengine: fsldma: convert to
 subsys_platform_driver()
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
Message-Id: <20261215-dmaengine-subsys-v2-3-3b1313a6c2cd@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1269; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=4Tmbu8lGeQaZL/DXr9wvzNR0+qaGHWPJMjK4TlBKq70=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb4QG5r66VrA5f96L1WGf/Z6sk9E6U//xR8Syp5Hfp
 2/gWFNW0lHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBELt1m+Gdr3rh2BVfQyl+Z
 JxtP/OW6G6+itnFD7H5jmfiSswVed7YwMsyze5x917hou7f5i7erNnU13fY/v3DS0WWhT3dMVfy
 b+JIRAA==
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: J718p4ogH3bDyyb5tNan7lXmHe13qTdSerNe3I7S8Sg_1797380201
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reduce boilerplate code in this driver and convert it over to use
the macro subsys_platform_driver().

Note that this driver previously displayed a log message during init
time, and this change drops that message.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/dma/fsldma.c | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 99a878ed1444..fd3dca7616a8 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -1431,19 +1431,7 @@ static struct platform_driver fsldma_of_driver = {
 /* Module Init / Exit                                                         */
 /*----------------------------------------------------------------------------*/
 
-static __init int fsldma_init(void)
-{
-	pr_info("Freescale Elo series DMA driver\n");
-	return platform_driver_register(&fsldma_of_driver);
-}
-
-static void __exit fsldma_exit(void)
-{
-	platform_driver_unregister(&fsldma_of_driver);
-}
-
-subsys_initcall(fsldma_init);
-module_exit(fsldma_exit);
+subsys_platform_driver(fsldma_of_driver);
 
 MODULE_DESCRIPTION("Freescale Elo series DMA driver");
 MODULE_LICENSE("GPL");

-- 
2.56.1



