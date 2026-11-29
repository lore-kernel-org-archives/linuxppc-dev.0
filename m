Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43D6606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 11:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPjDa4JR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jclG24B5Kz2yDs;
	Sun, 29 Nov 2026 22:26:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::132"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795946663;
	cv=none; b=JTWv3T9zdu4rFLeF7sQ0FzKDEFZfq9CJ4+AnnsmgNFZfohsoqOCDL95Zs8m4bMeguIOwotrdinqrQvczXqTBCPjcnWkOtYnxYk0baur+STIlJVF2NtwlVRc/UHP6REE+a3G7NC9rGtl8D4z16CHFJIMiNdQqr8mQas/ldZApEPWqNLmE+ibVAj5yuO5Wz+0/D8kUrPaCqiiU//yz+ohKwdlXtB51wGsat4wUA2WrGWSlLS5bMD7/EaCJByPg6jESiCX4YJKlFYUYOf1V3T3Z06n95aCw+JBbTT+KUp6hvZkmLRnMhPe0Jyi/RKrtbuqOIlAozjp8W4Kg8PbYlrpgkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795946663; c=relaxed/relaxed;
	bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=A1pbTIM/E0gXlAQUGacD4YFy2zFn2TFbQ9ZZh7X8rPaMw4ZpFzrn2nFPmMiiz8Jc96n4S9yvJ33OTPpQc1MdaNEnu3HVomIRx2mGI7g3fblF9j7ArIdqT01e3dzI3dNeOVP92vCneh2gqSQzgNnPUURbmTUuu+1bROqHsaZDxW0n2Foxsp06+p8WWvMVWNZfMb/wbJ5yuzPEx622sPhSD/CCoW9tnafAQumhb7Tn/TrdKCDSvnHf05QTgqpvLEkGWKaupDAWBih/TJI9DdctE/o7JMHe5VAN3RPeY2BZUgNAed41EWYz6zwBImdBwY35yZ5y+CLmoa7Y7Z2siT7yRA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPjDa4JR; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com; envelope-from=naranjo.manuel@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPjDa4JR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com; envelope-from=naranjo.manuel@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com [IPv6:2a00:1450:4864:20::132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcjRp05zRz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 21:04:20 +1100 (AEDT)
Received: by mail-lf1-x132.google.com with SMTP id 2adb3069b0e04-5c344258d79so753406e87.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 02:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946656; x=1796551456; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
        b=FPjDa4JRui2H4qFvUP1cOMdo+bsJInPZgLESZcrYhW8hg4ucPPVEk/IKTK/JukwrIx
         C7AAO1VNlKjvt2gLvOB/iIMKGFpF/iNyBLStnSeCv90k+C6UfpTcweL+6C5kveB4aV5g
         DhUG6wXKP0iyfYoKvdbMYGidTrLKQ1Zvq7cqXfbcgt3vqEsOdJJi+SARhOxVwHvC4J6g
         M/+g8gAtuLrab6KiX8wjA8RF/vlLUh9czYXcih/wm0LVguNPNiwX/RegkAv0XdTVLB7Y
         AgD8zxGm4xhWTNEkITFCnuAJKeCsTPWJVtMlYTeJL9sx/eazLWqbyUPaDGqFrNL/ADAX
         sQrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946656; x=1796551456;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
        b=his8x0D7nYPbj0sJCHYyJyXsfIrXod6w1xqMcR5dWcHXqcKnEN3QZIrfr8zop61BTv
         XSrW0Al6G8RSg4XkzSv8beavPQCWBKVNlro7S7Zf4wsYVMpTu5fEbtpOTaifhSRm3YzO
         Tqtw7g0ckxD0i2y/Sp45TYyoEBpo8zYSD5JbbsVFl2J7StlRPh2O+bpKrxrq47A4kAkU
         c/X7MHQHhWv2b1ljwleQQqSBMH5n4jPhCe1q6a145tEdzqotKYBXwovMVGnDP66HaWhW
         JqMVFjD2y/3vnAP6CFsRZILyfYWCoO6nEr+/t0BdnIqwyvBamhKLsf1SfxY4qAS7Aa+1
         HftA==
X-Forwarded-Encrypted: i=1; AL+hErEGnZSdR2FAaikw8ZMwpmLxix5nocY2SkSz/RklzAfPOFHjQzP+ZpPsjJn4wjmb5WOXOuGm68Ww9JS6g/I=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8XG8vJE4i1M/vA9KlS0sCsSGl9dJE8fcge3a7m85D4vimiPHlc
	7dgH+NfsGih3r0HnZxyZreQvX7VOgZ7HD89l2tnrOUCHIdTnNN5AyhBi
X-Gm-Gg: AZFdTZcFVVgoTm3L0IWHstdM/cQZdXiteso5Xt6P4T+TjRfVs5QTq7l+8vfwhnNQXFE
	gWsbEbGiWorqkgHH4VI9FEQQv9e75ZAL7KJvigLTbeVxd2ktg9rVYF38uCwiJWmkKoObXeVKxnu
	czRK4ilKw1S3g+vyDLnRjGrZshefCCTRR72ylmneyE+3du23GqDMqWDVf/S6txH9FpaEv+6C4jx
	PCf3ToCEW1hNou50Uh7sXaA5wrAee0MijY21CkRaSW0CLuXfBhH9BKLN5xhDBddBW7rI4bUy3mt
	7fFr9niS38YdEpVA1v944z81R8ajNyV+VVulQwc1+OvD80yKs1kol1aHrcy+ULC3GO++Tg0tSs3
	f/N7cff0ccMWLx1BebGqHnD0CA84Vvwjl8uGWssK3TX7ujcXQvXaHVE6QLnS3+cd5y+unYQ9u/X
	VTLQqyUrOGr99u4f9L6p8D17vmuSfdwLlva5BdoA+q/AIlDOZ/0drqYjUQDMVJqRk2QgSvJ0P5Z
	UdPgIRKw6kedIXf1nt7qxhhpoK0f6m1w8li7EChNz0wXcl6dGXAt2sbgozbxPidhpVqyLGHgwD7
	fi9ps3Y/9n/BNCYgWnyXs4DykLCczt7HmSM3Fr4za78/Q2FLAcfeAhlsQco+2vgZNBh7ovtOK2m
	ZfIsWd9XC6bunvg6xU801boeTQYWlxLbPzHvR3iM2KyJyb7k=
X-Received: by 2002:ac2:5695:0:b0:5bf:a872:e73b with SMTP id 2adb3069b0e04-5c1b7c45af4mr8292563e87.28.1795946655562;
        Sun, 29 Nov 2026 02:04:15 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:13 -0800 (PST)
From: Manuel Naranjo <naranjo.manuel@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Manuel Naranjo <naranjo.manuel@gmail.com>
Subject: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
Date: Sun, 29 Nov 2026 11:03:51 +0100
Message-ID: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As the original author of the aircable USB serial driver, I'd like to
remove it from the kernel. The AIRcable USB Bluetooth dongle hardware
was last sold over 20 years ago and is no longer available or testable.

Patch 1 removes the driver itself along with its Kconfig, Makefile, and
defconfig entries. Patch 2 removes the corresponding HID ignore-list
entry and USB IDs.

Manuel Naranjo (2):
  USB: serial: remove aircable driver
  HID: quirks: remove AIRcable ignore entry

 arch/mips/configs/mtx1_defconfig      |   1 -
 arch/powerpc/configs/ppc6xx_defconfig |   1 -
 drivers/hid/hid-ids.h                 |   3 -
 drivers/hid/hid-quirks.c              |   1 -
 drivers/usb/serial/Kconfig            |   8 --
 drivers/usb/serial/Makefile           |   1 -
 drivers/usb/serial/aircable.c         | 160 --------------------------
 7 files changed, 175 deletions(-)
 delete mode 100644 drivers/usb/serial/aircable.c

-- 
2.53.0


