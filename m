Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529AE606A322
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 15:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyibqCLr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhXPr0SC9z2yDs;
	Sun, 06 Dec 2026 02:30:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796452553;
	cv=none; b=NgOfNTYM+675TMu8PMilZ7YoO5FicbmYVJlxxsdf/JA9FdxxZhpxQN8LYzA+u5IF8M5yhYA/yF2HDayNXyt8UjlIIPde6WzbumH1LwHhh/UbALznT5Vl0mByIiD86EJFHJNWdXtOauZGfgX+3PbU047qGAM/6gsqRQ41sLZ0suIuUcWnSl9jqJez6ZVYqiI3sIAHlfzUn/snWMKhRI2RODYwobb7rJ3q6gKXJW8IeLxOpgjSL52oQQjwNqXOfxVn9UXbPi0p243uweP2uQC+KrkZPh9uPqDzlLb8lcnN1wqdNtlDoEfJ5OTE2V1wLYZtsg45BPx5y1SkJ7xzHB2J4w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796452553; c=relaxed/relaxed;
	bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=VXcVDsaYIcGQ+jWEA9hjbQtlQaMuC75OJKU8pe5swJ0GkuRLDNMQshPEdw1+MVHk/76NYb0Sw6ot2Tfb8sxCOJjBM2HJNH3fdTMpmk/CImgj7H0LyoRD0HfcBs6xiJL1RIYbPfv8WY0xvWRQhN338aWKslCN01z+N27qK7TrvQTifVjRBFxfh0lySj050Y6wwJi2xwWFTZuRlodEM3YrG6gaBSC6LcPQCUFWP/RmJYw3+J25JPlpfvY4vBiU2Jv2/ekNGKg/btEvvT0L4F4VZ+gs5s9uWmIlYgclH0a7AsjImGv0mKHvpsZ+lDABFJTwxzRsjlMT7hd7RIK0zzppLg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyibqCLr; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=praneethb2002@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyibqCLr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=praneethb2002@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com [IPv6:2607:f8b0:4864:20::1330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhJXR2Nbjz2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 17:35:50 +1100 (AEDT)
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-33fb4680717so7746eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 22:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452547; x=1797057347; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
        b=DyibqCLrBBtYKTEEEtOvyV2ul5zuDlFRcZzTGJON9dRO6HzN3+7Ov7ko4khyWn96ET
         lzmHi8u0sKRiYUWRRqbmWFJrFkr4Z6Zu7WNiJZGYvDBdQyVLTfr6Lf5sQ+LBo1m+K1SN
         EMOQMcUx430oheL1X+WpJ7JB+5UHEnuoD8+e6TdsW8mY9V8J4AcaZ8kSEJ9jZpF7TPn5
         3gQah1W+jdZqehpzXnpP8Cwbj0GnpcEcoumKaxJ4P0aqPz75Qsq2irvEdHvuiBSlfg2V
         V9k63e1p/lRf2POcFujgmS9XSOYBqy1ma9N+WX5KiYB/knkJo2la/as67XSm6+GAywPo
         PekA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452547; x=1797057347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
        b=dU++BJ8wqAIF41dXbRNvDl3fMO5IdCdbE0xDOfxN6U6ZsMzb4d50ATah+bi6PbsY6k
         lUJVPIxNa1JWWHDl24UaTzRCG14cv5Nwae8Saei+ABmCN3fuSXbZpN96opfQEKgPHfXV
         TrxTLgUGL4+YVAwJbnqZg8Szo2zOWtOp+uPD7/rRhYOU5tJS+f7Uw7uNN878OgkFVnGH
         qMTLWfuo3DspjB5PQ1rNu3WFxaCiCMxBxqNetS/jG0QCnRbuyPv9IOTIM1wyOGhXvJO1
         vu5gxXPxUiflDoJiAwQqQzlbkeIFX/9SUR6PFFoXQrEMKMQC85GVi2jXYw53xB1Go0W1
         RDMw==
X-Forwarded-Encrypted: i=1; AL+hErEGpvZ4XdmqKTyKcP97RmterPZP73sJ3fNsYgwOWfCxSMSaYiWwFjUR6iSX6zzqFaMKhjiQLU81uxG/lKw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFiUM8qnGiaeACTI0SYGFelHZcOfZALRT1EzXxe+0Ip6UwXq/sE
	AOHiT0dCSNbUz8+X8YTC7iRWTL2+ThXeH0zvrTfhazLfjnVbk9bS7roF
X-Gm-Gg: AZFdTZfWwH5yK+80eijWeDmuNqKpsGNK3Lp3ItmHAbRHShNnd9AB0/CHeamehFuw83S
	sv8ZVrBt+h01KZDd4bmnZlvSiSnCJg1RFlPDz1FrnJOVeX5jw6tH+rOT+41NuILyqFYOIitMvlG
	fAkZBJxNWxmeZhspLxtChIG4hY5yld6buboUzdUC8ra1ttDjgaevgnDTfqZ9uRzJ9NOE32VsfU3
	Da2FFDu5Lmgr+8v1DVkuXDqea4oRRCMl8AhLFGkw9tla2PY0TTW7O6+NcPO3/2StCbz3XGdoTRH
	52F6icVxZKTaOzxYQyhnsgJe7LfqT3g5C2DeSwm6PEImf/1sQbhvGS9wPaqj6Co4ZPqPFOGx3bc
	36Ec0p/8EAaFDvatYqdTosuEXHUFcVzON/BUBmphHrYPI/LBDzUegV5SH4m+0+6k2urI/U25nYB
	ndlf/WmshLm6t9Xhvo2WE6l3vkG/TIlvUZ5wq0konc/dZTJk34uUvqcaqpELIIM/HbNggITBHI7
	KcCbZr7WlqBuuiouMruAiiNlKIO25eq71t2kKUKxPydM9TFZqCa0R/v+hbALBwS8H9S0zG7G1bG
	xGyU8U83wgccsPCtnMbMDfU1pMPiGj8aFPL4tjYtShMUstQ3UTIhOiW87MS9AdohMig=
X-Received: by 2002:a05:7300:d084:b0:369:21a:dcca with SMTP id 5a478bee46e88-387520dbfe2mr4070830eec.10.1796452546997;
        Fri, 04 Dec 2026 22:35:46 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:46 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev
Subject: [PATCH 0/4] tty: fix a stack overread and missing locking in serial drivers
Date: Fri,  4 Dec 2026 22:35:32 -0800
Message-Id: <20261205063536.2519566-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These 4 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f).

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (4):
  tty: hvsi: fix stack overread in hvsi_version_respond()
  serial: men_z135_uart: do not release an unrequested memory region
  tty: atmel_serial: take the port lock in console write
  mxser: take termios_rwsem in mxser_set_serial_info()

 drivers/tty/hvc/hvsi.c             |  7 +++++--
 drivers/tty/mxser.c                |  1 +
 drivers/tty/serial/atmel_serial.c  | 15 ++++++++++++---
 drivers/tty/serial/men_z135_uart.c |  7 +++++--
 4 files changed, 23 insertions(+), 7 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1


