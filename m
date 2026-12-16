Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558A4606A324
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 00:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eAR+fvmz;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvbt41ytz30C9;
	Wed, 16 Dec 2026 11:16:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797380202;
	cv=none; b=WBQ9LFw3w3GcwNAHLTxCC/KOWGgUF4oze3sZstnrLn/yjO+GxLxw9dvBu4v5m70oGwIRaguZAAufb9KQNY+AVW9Pv7/5r1SrbQ59VcyfAyXJ3XgKjxwolDSMOPjMNryGVfZj5A4/JUvvfRrMD9qc6uH3HMNarCeZpuZBUT1M5spOuQ8VWe8wngtjPYZ8put2WN02T69JVrs6Tm4M/Y62md1LZpR+3N+bFqYzGfC3w29l3DMiXE7kc0JWqDLV/zLz+kJMVn/dYqeFiEQY3DSyae1XFZcdfIkiZBq9/80Uyq3GWkj0Ru+4ThIPPDH1BhGROWTtH519FHTU5mh8nBBpoA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797380202; c=relaxed/relaxed;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	h=From:Subject:Date:Message-Id:MIME-Version:To:Cc:Content-Type; b=OHVnN7yqrDjTXFqDTYaBloUOUgbyZXTQ87sV8c48qYz7ZuHw2ZBdEnDecxRuzFc1jCOeQ4KP1gEW34m64e0SOReyKnYA+/TFpZm63r41wZakgCfkdIJ3Ert4uMnuE6gEH8Qi68HFuifByXPmklHzitsdq9gwYpYfzl0zHOloJbxxpb/PqhHhkpiffu0XeGJH/+cBvcnf83mKaLi1b67pdoRU7mlefXwoBMedKK2JiIJ7C62MtRcF7civSiNB4hkzfUVWD577+f4aSgFALHPVldgC20M8HMjnxTVjm9WdbQsKjucozw6Wx7uEm4ciQhNOcTBnYLR/ZSzEm++XvSWodQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eAR+fvmz; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ; dkim-atps=neutral; spf=pass (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=bmasney@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eAR+fvmz;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nlct/AfJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=bmasney@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvbr5Tkvz2yjm
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 11:16:37 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=Nlct/AfJgWGQt/JlMwQr5KSUfhZMjba3uh58VTXeK0j+HcSCvrSqEt94uKySixrg/Q/duy
	wSwrDzXuFuyLiVa1/4upijjXtMCVOOVBSm+dypjhBLiAnQJkLEd2IjGX3OIXV/uhXz1zND
	qLkMbFT8e8LBsosWOQZvFZNxsNHYsy4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380195;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=eAR+fvmzRgKeEmvayx6bQIFftldHs2sxdODRD8/LoIoYHLUXFcBfATJapiPLm6pVXn1Wmo
	0yAQjs72g3xAO6F5ghuI3ToFjJ6u9HM1BIgyw3sMfPXJyt60zZM5wkPxZMYOqPyhjVp5d0
	PoB0qkAHw8ymBdT5US7E9d1z2sB7oYU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797380194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
	b=Nlct/AfJgWGQt/JlMwQr5KSUfhZMjba3uh58VTXeK0j+HcSCvrSqEt94uKySixrg/Q/duy
	wSwrDzXuFuyLiVa1/4upijjXtMCVOOVBSm+dypjhBLiAnQJkLEd2IjGX3OIXV/uhXz1zND
	qLkMbFT8e8LBsosWOQZvFZNxsNHYsy4=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-486-Iw_CFJOaOperkTFm-jLzFw-1; Wed, 16 Dec 2026 00:16:32 +0000
X-MC-Unique: Iw_CFJOaOperkTFm-jLzFw-1
X-Mimecast-MFC-AGG-ID: Iw_CFJOaOperkTFm-jLzFw_1797380192
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so2340450eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 16:16:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380191; x=1797984991;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vOMDiatla8yQZSk1ksz1I6yj8zi7bBUWkHjJOj1Wh3A=;
        b=YtdsBXFmhLIU0M4aF4Z8hxSSzc/0pkSVjUm/4zD12W/Ov5p8nz39VUnvlb755l+iTr
         txM00d/tReOQNIufbmP5OOsEqEqYgkawAXde1fIGHFgNdGECOHnjwkbEZmSzX1igHzFk
         y8p8OT11gwqqE4aNvO0uMTAPvUmmbW6XAJBXL6GEbHgNBgGUYCizadi//ebEi9JQlm3n
         SjgWqsKdJI5z1axrgkUuhXhBtpupyLCZd5aVDIucnsifu7w/qc2OW5u81PJ+V392vIR0
         ELjTpTaH7ViDc4Wwj0BCG8Cs/h+yfQUfAVSonOs+iXcrYHqRzLgiHs5SZB4nkyrZdvcc
         S/Pw==
X-Forwarded-Encrypted: i=1; AL+hErHZP1dbRZ51wyvbcH5nJDs5bloA6rDfSoKgoLpIokxq/C8kMACd99dwBbYdApCde2wPhoGTYETPuDmgUXc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEAvc2UskqLXfzlPYKd8wwwr+G7rHLr+WZccx2xW9sX+b6IDJa1
	4URuyt1/B7SPGal7zgKR3yV+Q9+gGG5Of0SbOSvwWHSuPvwHoYWi3wkf/gv6/wfHEAzgccih+0A
	0Sl2M9I8DP2qMyKksV+zM50u5QetVVvFmb/0+KQun1OhqFIHDASS03DPgmKCCLExobpg=
X-Gm-Gg: AZFdTZcN2uOMxj6b7s5MrjYuyjnsp/S+bUYM97Fj4Hm8bO+Yx6VY3PKqgP0m/jK+IHC
	Sz02A0E96Qzk7LCuTvKEnl/lBC/QeQMxLH47LmQrmQRRm/rhR+7ncpmCNXlpBuvCXcmDlsHaOvy
	TWcNI5jMXmEgGu5T1ow4FSo7nI9B1SBvjKIoSRk+pLSmQrEJCJq7hUedZTmewjBH1WP3Z9asv7g
	72MdOrwTS8GCDndhE/ZAv1ZiR2DImewmgY88V1kzgVyvYLHL2b5rZaH9+o4yxx7XjCWUaI8PSci
	TDZ9WipaiVuYO5Rc7ZWuKTYErj+0tDzej0xIQ2LkV/ix6o8TZZBnhDJgHyJBL5iXGUfX01UtXDn
	/J63wIGO2Wlsyp3cpVcsd5X8i93c0kgyJ8EIasLed9CHj+rVACTaSBIIsXZVHL6Uwtq1Re9UGmU
	FTEKR4Oki/SLfCl8dTt8JM02k1dVM=
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323433eec.10.1797380191437;
        Tue, 15 Dec 2026 16:16:31 -0800 (PST)
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr323387eec.10.1797380190879;
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb ([69.43.42.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7884798eec.6.2026.12.15.16.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:16:30 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Subject: [PATCH v2 0/3] dmaengine: convert to subsys_platform_driver() and
 subsys_platform_driver_probe()
Date: Tue, 15 Dec 2026 19:15:56 -0500
Message-Id: <20261215-dmaengine-subsys-v2-0-3b1313a6c2cd@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQ6CMBBFr0JmbU2nKBhX3sOwgHYKY0IxHSQSw
 t0tGFcuX/L++wsIRSaBa7ZApImFh5DAHDKwXR1aUuwSg9GmQNRn5fqaQsuBlLwamUWhsyUWmGu
 PJ0izZyTP7z15r76czAfZcetsRscyDnHePyfcvF+++M9PqLQqL5rIucbn5G+RXFePRzv0UK3r+
 gHYOZrRwwAAAA==
X-Change-ID: 20261105-dmaengine-subsys-1dc716130f14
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=vWC1hF9/D8PQuS0lvw4agVr53R92crZh0ACLAT7qYsI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIVb/iG/sudOjV51aGcPSVrPdc53O2MkjKX+b5irev1p
 J3cEg/6O0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZiI8h9GhhOavSzh3xTbFz6w
 rvXfEuImyhRbs/CEhFnvnvWNbtO8exj+1+r+n5flZDt3Ssx+m8bFvSb3HrctPvS/lashXWDGFaO
 FfAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: yAQ2aagvayHzL7NtKyE_yIiCVQGv2EHtE-ZBW0N9hgI_1797380192
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-25.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reduce boilerplate code in these drivers and convert them over to use
the macros subsys_platform_driver() and subsys_platform_driver_probe().

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
Changes in v2:
- Rebased onto next-20261215
- Link to v1: https://patch.msgid.link/20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com

---
Brian Masney (3):
      dmaengine: convert to subsys_platform_driver()
      dmaengine: convert to subsys_platform_driver_probe()
      dmaengine: fsldma: convert to subsys_platform_driver()

 drivers/dma/at_xdmac.c          | 12 +-----------
 drivers/dma/bestcomm/bestcomm.c | 18 +-----------------
 drivers/dma/dma-jz4780.c        | 12 +-----------
 drivers/dma/dw/platform.c       | 12 +-----------
 drivers/dma/fsl-edma-main.c     | 12 +-----------
 drivers/dma/fsldma.c            | 14 +-------------
 drivers/dma/imx-dma.c           |  6 +-----
 drivers/dma/mcf-edma-main.c     | 12 +-----------
 drivers/dma/moxart-dma.c        | 12 +-----------
 drivers/dma/owl-dma.c           | 12 +-----------
 drivers/dma/sa11x0-dma.c        | 12 +-----------
 drivers/dma/sf-pdma/sf-pdma.c   | 14 +-------------
 drivers/dma/ste_dma40.c         |  6 +-----
 drivers/dma/ti/omap-dma.c       | 12 +-----------
 14 files changed, 14 insertions(+), 152 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261105-dmaengine-subsys-1dc716130f14

Best regards,
--  
Brian Masney <bmasney@redhat.com>



