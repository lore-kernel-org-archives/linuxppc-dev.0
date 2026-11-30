Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1093606A327
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 02:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pTb4juB+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd7WZ3mqLz2y1Y;
	Mon, 30 Nov 2026 13:39:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796006346;
	cv=none; b=k5l+712HILNKeMoM9k6SJywryzeP+YXr0u4I+qWX+9g2TJ11xHqbL8Wy/rS8BIEzjUcvonZP2noplws2t+e3OU2vQJRjhec0gr3RrlxxqTK0EUlIq96QaVyKKVIHkinBEPzg0eZCHxZwngxOU0PbMuIv52j6rYZfrMr1XUJ9lgu6MlnU7tvBYprPAck0Z2z0Ve9eABscnDxUwPVUpl0owPr6pMnGG7rKTP0Tnx2vUWThYgFUlnrPWNfZzp1xr0nq5PdzdbhtL8iYX/RNFbFh83LLx3Rfflq2SLePCttwGmBEvXx/fIUU8ehnMOEQQI9XgbaR4m5LgFuhb9LE4gHjVg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796006346; c=relaxed/relaxed;
	bh=WOPfgWUG1FRF+A+Fsjq9N2S9GJI37yqDR3w4Rub2NWg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=mK+mukfYByW6FEheSX4ZeqQtio2kqHp9Ur9kH/GoztWDaYmgJ7OBGHIYnZ9Nyepi+FUtNZCyhgc9iF2o4GP2UO22tSzg0ViHx/gEKtDi+djrIiHrRHoFbrJtUai2eTjyGMBFxepjGW6p8Vf+gBO9EbPvVUDibFiwTlzgh1h6hokyZjtC/l3D2xN25n0kD058Ln4TclGAf8ed1SUVtTX/LCQhzOpOcm9KBu5yPgXbOtwXZ1UQcXpKGUFPcU8hNDQBaYMHJdrjaSTJUv99bp/51f24R1+z9DUPp+IuRqAiInvuawT536y5HY6TvUx8wKYHf/DRpTLPdaDZvDYhYEm31w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pTb4juB+; dkim-atps=neutral; spf=pass (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=18255117159@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pTb4juB+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=18255117159@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd7WW0F12z2xRv
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 13:38:59 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=WO
	PfgWUG1FRF+A+Fsjq9N2S9GJI37yqDR3w4Rub2NWg=; b=pTb4juB+WQV4mnv9/T
	US4QWO/r3VwhEGAGBGrOJMPYhAkOLB6+HrfPDRwz18pPVPAT19S/78J6FAeEpneI
	Ef+HAa5tx/seqy+kIaJt1GsQLbRSI3OOBJ4bq7Z1BssOnPD2h0TgjKcfIBcrTEJ8
	UVqDdn2ldA3D+jcUUbuKyAFLg=
Received: from Precision-7960.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgBnZiSU4Qxr_uxJJA--.40398S2;
	Mon, 30 Nov 2026 10:38:13 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au
Cc: andrew@lunn.ch,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	Hans Zhang <18255117159@163.com>,
	Yunlong Li <lyl_131215@163.com>
Subject: [PATCH] powerpc/pasemi: gpio_mdio: use dev_err_probe() for MDIO bus registration errors
Date: Mon, 30 Nov 2026 10:38:10 +0800
Message-ID: <20261130023810.820279-1-18255117159@163.com>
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
X-CM-TRANSID:PigvCgBnZiSU4Qxr_uxJJA--.40398S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrWrKryDWF45CF15ZryUGFg_yoW8Gr47pa
	1q9Fs3KF4vgr40va18GF4xuF4Ut3ZYqr4Igw4UX397AF13ZrnrZrWIgrWj9Fn7WFyFk3W0
	vrsxWa1FkwsruaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU8gArUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6xZ7H2sM4ZYI5wAA3m
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mdiobus_register() can return -EPROBE_DEFER.  Use dev_err_probe() for
the error message so deferred probes do not print a misleading error.

Co-developed-by: Yunlong Li <lyl_131215@163.com>
Signed-off-by: Yunlong Li <lyl_131215@163.com>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
For context, the earlier discussion is here:
https://patchwork.kernel.org/project/netdevbpf/patch/20261124070753.25972-1-18255117159@163.com/

and Andrew's guidance is here:
https://lore.kernel.org/all/fbb18cc8-9ea1-49f3-a550-98d7801baf75@lunn.ch/
---
 arch/powerpc/platforms/pasemi/gpio_mdio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/pasemi/gpio_mdio.c b/arch/powerpc/platforms/pasemi/gpio_mdio.c
index 9b7bc8efe8f73..74a0b873861dd 100644
--- a/arch/powerpc/platforms/pasemi/gpio_mdio.c
+++ b/arch/powerpc/platforms/pasemi/gpio_mdio.c
@@ -244,8 +244,7 @@ static int gpio_mdio_probe(struct platform_device *ofdev)
 	err = of_mdiobus_register(new_bus, np);
 
 	if (err != 0) {
-		pr_err("%s: Cannot register as MDIO bus, err %d\n",
-				new_bus->name, err);
+		dev_err_probe(dev, err, "Cannot register as MDIO bus\n");
 		goto out_free_irq;
 	}
 

base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.43.0


