Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2D7606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 15:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMjdjrR1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvb7b14X7z2yrC;
	Thu, 24 Dec 2026 02:11:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::122a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798038715;
	cv=none; b=S/Zy2uiwT1+1ZYx+sR4gzE4fztPK5EaQn7RzPHJSGyVluDz0C8MkgXZk0q8WLU/ObN2tRbuVxcIlgIszy//w+vlR8MWqUHdL0yvtHHrZXDjHTuQQ4QQDQNaV4vnsx0apbsFj3PxypbQgi4E+VrtqHdT4xbzLspuWaQCPYiY8tY7HqMH4rNx5tzC63W09yCBSgyTwSWH4MdKXflSr5PJ8MXxYM5BuviHOoTkZcYD4kehpjJEvi4++3BSdavvg+erSzF9xfxhf15VOjPZvUZypIj6Nq3ai0QlIDahzW4T1DZWqSVOtDaNqxiSTkR0ma7bmkbU54R6Lt1+HrQOtVFduNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798038715; c=relaxed/relaxed;
	bh=ENuQ4dBVAovi1mzl5hi75Uc80/JlH8FhhbaJIadi+yw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Hbt/KB1t4wZKo40zXuTWTkwUiKlD/oIzGdMfZ4qYWLB92V+yqh/IS0tUeIP3FvI0giyyvIEiLY5l6WDJP2Ro7SYMiSP/S/XJH3fBiWKVpsOb2OOI7hXmgHRjFKIBKtFuPjoiy55jCnj7AKbcc8yXU6qyXklUDnxgNlYX08HMqNpgXfvW+1x/jY3r9XvoL2kkWOLaDiLFFU6WvwTIEqfFq+Du9MoMuE24Vf/1UzkSPv77l/tCqtvlkCVLI8FFDRmcq1qPHV8FCFEIHSE3/lJL+UMR3w00w+8a1PPSA78HNi9kRiB3Neo3RoOQlcDNbGcn1FCzja3fSSLZKUntKaVnnQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMjdjrR1; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::122a; helo=mail-dl1-x122a.google.com; envelope-from=kaylovefoss@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMjdjrR1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::122a; helo=mail-dl1-x122a.google.com; envelope-from=kaylovefoss@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x122a.google.com (mail-dl1-x122a.google.com [IPv6:2607:f8b0:4864:20::122a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvb7Z1zV6z2ygn
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 02:11:53 +1100 (AEDT)
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1c00498b961so3188954c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 07:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038712; x=1798643512; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ENuQ4dBVAovi1mzl5hi75Uc80/JlH8FhhbaJIadi+yw=;
        b=XMjdjrR1sSJ8iSYHb3kJ1uaiGNTqiYqoS6DPg/4KeXRuwuUkPXD/wnei+dbQsDW5oK
         2vCn4BT3P9hmQx4qBY/W1iwckBrv78WXhqdvB/B72vmro/HijwE69cQL5DlIk0ErrXhG
         TuG1yDL5HPZ/yJE1UlTeG+pTYjt256fV4lMZ0HiCuioOE0sDIMoV3qv7AJZkN1dj90IM
         QQVTySpgKy0d6NFFl6kLJcwn3qzNY4c9FUbeouKE3YM6cXAfMlhgSy0m7Lv4WDt2Pnaz
         dcn9/gzDnhpSdT7YgcdYTTf8zvSUQg705JG0FMqRb0ONr0WTDmHeODiAaeFjmnqMEzDW
         ktoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038712; x=1798643512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENuQ4dBVAovi1mzl5hi75Uc80/JlH8FhhbaJIadi+yw=;
        b=0mSQaB+c0KZVy246VBAS1dtUATTm70qO9A4g06CWID5qC7J8ddnNNxh8yfKqwfaM31
         ODZWwfCbvVbviItRha2+zk96sFeahSH/7SxTkQ6mn0NMOw/TXsJsIGEvHvcwWC695J/6
         8+BX3sJZ2WqVxs5VNqXZlM9c6TJJIC/6PAT7OztwBvR84WXq96BZrLyaRHKEjCn/3fbA
         2l/T0AvjRceztRsX8odnllbqYUO65VTJOXU2Dij+OA8zmUgOLPZoV9+HCozAmjcF0oGK
         yPVdDSIFMVi9IDZjVzN+AxH2aV9lfK+W/33t+oQSixN20FumQiE4QlN07b2+MfL4PLha
         9ljg==
X-Forwarded-Encrypted: i=1; AL+hErEZkSTN6FqGAY7A2NPJWiENGoONB1nZ7Wql2iTL0dbjoMQK+DN0wTSdntB/trt6eP25fMtKWhgz2fZM+fU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHL4SsvQDOX8ersCv2Db238P/9JruUa/P6GXq+1ghplMLGGt9qY
	9cR2y5Z8PPXBANOcIpfxFXqNymFfKpwEG+Xz2FZZnlpmFikxyNVaJplF
X-Gm-Gg: AZFdTZeJLxwF+AiNDxHPh6X5zV0eHhqKxxhmtYRZyxFXP4lf88HlDJg55VE+boj9d4W
	tc8bQ/Rrs87EKzLA0mE8Xf83DdyGNwpTefya6xgPn+Tr6d/Z4rT6q/orcpSWD6ByF5tbLRBdF4e
	6JPtF4PkNfBP+xrZrmi4/OhHznvwaP4hUt5eZxRvRFT85EIllQmCf4ie5+sRilbokAswsr8i23S
	Gd9ASqFFdXrkNkZnHsWPLkrlpQ/Q8tfAI5MT9HwcBs0BZwoWUcCS0X0/cf6VZ1I9XdED5VqdPTz
	tiXT8NBbcY7qtL2JUFgapVd5IokcvNrHzDZoqJbg7t9owg5LOCfNJCQk+PTx2zXnRTgbyzcZW9x
	X7ahubABruQGPKLCeDJSWg0VFekpuBExjUn/dotimgN95NiYVdWDpXK3jJ+h4bJwlksquWkOgwg
	hfIgus1s0bmW2/K/RPlVvhkqZc6CbL905cIvNLZZfLpLCL9oaOpxAxAR2ZzLXtOM3rIstkldSWi
	41VgSWQB+Mm0agzD0AGlFGDnaJ76K3U7PAhDG8U/hJFeFy8pL610+P7Wbr6c9cc/n7r2EVl8vRu
	FDWQPt/8rRHfH5Ezlf/OpDPTqsfyj5GZBo7W3GoMDjyZEbtuYxqYPig+H0Q+tfu7Kg8=
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr7909882eec.21.1798038711601;
        Wed, 23 Dec 2026 07:11:51 -0800 (PST)
Received: from nixos ([171.239.163.10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm38353347eec.4.2026.12.23.07.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:11:51 -0800 (PST)
From: Bui Nguyen Nhu Quynh <kaylovefoss@gmail.com>
To: mpe@kernel.org,
	maddy@linux.ibm.com
Cc: pengpeng@iscas.ac.cn,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com
Subject: [PATCH v2] powerpc/rtas-proc: reject oversized sensor properties
Date: Wed, 23 Dec 2026 22:11:46 +0700
Message-ID: <20261223151146.12001-1-kaylovefoss@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Pengpeng Hou <pengpeng@iscas.ac.cn>

ppc_rtas_find_all_sensors() uses the length of the rtas-sensors
property to determine how many descriptors to copy into a fixed array
of 17 entries. A longer property causes a write past the end of the
array when a user reads /proc/powerpc/rtas/sensors.

In QEMU with an 18-descriptor (144-byte) property and CONFIG_KASAN=y,
an unprivileged read triggered a global-out-of-bounds
write in ppc_rtas_sensors_show(). It is unknown whether shipping
PowerVM firmware supplies more than 17 descriptors.

Reject the property before copying any descriptors if the count
exceeds the capacity of the array.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
[Bui Nguyen Nhu Quynh: expand the commit message with test results]
Signed-off-by: Bui Nguyen Nhu Quynh <kaylovefoss@gmail.com>
---
Michael, as discussed in November, I'm picking up Pengpeng's April
patch. I tested on cbbddb6b08cc in QEMU as uid 65534. With the same
18 descriptors, the patched kernel logged "too many sensors reported: 18"
and the read returned "No sensors are available" without a KASAN
report. Allocating the table dynamically can be a follow-up.

Changes in v2:
  - Expand the commit message with the QEMU results. No code changes.

v1: https://lore.kernel.org/linuxppc-dev/20260401160317.88585-1-pengpeng@iscas.ac.cn/
Discussion: https://lore.kernel.org/all/5d7c5630-2834-4320-9b53-01bf8624527e@kernel.org/

 arch/powerpc/kernel/rtas-proc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/powerpc/kernel/rtas-proc.c b/arch/powerpc/kernel/rtas-proc.c
index f38df72e64b8..97a7d76ecf77 100644
--- a/arch/powerpc/kernel/rtas-proc.c
+++ b/arch/powerpc/kernel/rtas-proc.c
@@ -437,6 +437,10 @@ static int ppc_rtas_find_all_sensors(void)
 	}
 
 	sensors.quant = len / 8;      /* int + int */
+	if (sensors.quant > ARRAY_SIZE(sensors.sensor)) {
+		pr_err("too many sensors reported: %u\n", sensors.quant);
+		return 1;
+	}
 
 	for (i=0; i<sensors.quant; i++) {
 		sensors.sensor[i].token = *utmp++;

