Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EE8606A322
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 15:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qGx4nYsZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhXM04rMwz2yS4;
	Sun, 06 Dec 2026 02:28:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796484508;
	cv=none; b=XJgCt/7Q6Z8oJs9qjdeDNJ6XlivhMnC322SVob1REDO/doYfImCneonY1L0vBmr1wb76Po0SzVC45fqourHozyn1+sDIi7E+TusALHn1Sg334d+EdvGEGHQ4slzxG20W6OeB1OEJ9rJ8aSwB+MEWqOQR+E3OX1BK01CMmASerWaDbpEVhRneOCL74/zb8gF3pnftZ0LpwQvBFPvtSc7cnL1kXmwUNHKtQveZ0PUKr90bxYtCavbsDxD446zxKWPdTocfRmprd8ufElRHNSMlInEpI4kIsfgcLitAhoV/w2WfVA6lnQUF2RlC51eLOJnpiiji3+pEbnqDen712M9Quw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796484508; c=relaxed/relaxed;
	bh=Ep0wpciC4E3wheFLj3BVkte/eSuJb7DwUWpulcxAiUs=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=SWIflKcBrr38a6N31WE9nhTkbvcciz0xA8FzwbFsVz8MufeXk7LjHHu3I576C5pVHEdqDzT2A4mUhOwxtItSo8wLCkoRmojwerrilxCsS4ahOssTI/xNlc9UengCR+6lVk6gWkobPywp10qoQkCbedpxXEnzYdqm2gv7jLuUkjO7Y0QLQ2ctB7JSZ3UK8Naac2BhTdC1vNJDE3jVct2BQK6sMYG1k/BtnslBGVY54W4uhkzajU2MhVLCNGrHGZMdrU9BKoL1K9qcvWw5rg0QVYTwM6G/IGpfDMSKwR5mlZ7czu2f8x6fGJWPdJTZbMZqgQIZAPCAuBH06dvHeArPAA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qGx4nYsZ; dkim-atps=neutral; spf=pass (client-ip=220.197.31.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qGx4nYsZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhXLy5Wwyz2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 02:28:26 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ep
	0wpciC4E3wheFLj3BVkte/eSuJb7DwUWpulcxAiUs=; b=qGx4nYsZCMnIpNpdmR
	qhyoij4wo7NgXu0zKdhX7g3oUUDFNeO0RyqcQBk1WrclGBFQStocAA2d5uCQQxUP
	uT/7GYYC6lgnlN4gRryIKaViXutNAIGMxK2n+mcogn4EuC+giAPIzKitpa5SpTJA
	SBxLqFcB2Mq6993Ok1ebacB60=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H5tSLRRr4n4vMw--.8298S3;
	Sat, 05 Dec 2026 23:27:18 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	ego@linux.vnet.ibm.com,
	zhongqiu.han@oss.qualcomm.com
Cc: linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH v3 1/2] cpufreq: powernv: Fix use-after-free in throttle check
Date: Sat,  5 Dec 2026 23:26:52 +0800
Message-Id: <20261205152653.2722808-2-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205152653.2722808-1-haoxiang_li2024@163.com>
References: <20261205152653.2722808-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3H5tSLRRr4n4vMw--.8298S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy5Ar13CF43ArW8Kw17ZFb_yoW8GFy5pF
	Z8ZrWjkay8KF4qyw1Yqr48Wa45CrWkA3y7GF48Jw4avr90vF1S9a45GF17Xry5ZrZ3ZF1a
	vF1Yq347JFs8CFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEWlkDUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hdArmsULVc3WgAA3-
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The throttle work can send an asynchronous IPI. Its callback can
still run after cancel_work_sync() returns and the driver frees
the chip data.

Make the IPI synchronous so cancel_work_sync() also waits for the
check. The worker runs with interrupts enabled and holds the CPU
hotplug read lock to keep the target CPU online. The check does
not sleep or take that lock.

If the check runs on another CPU, the worker waits for the IPI to
arrive and for the check to finish. Only On-Chip Controller (OCC)
throttle events queue this work, including thermal and power-cap
events and recovery after an OCC reset.

Fixes: 86622cb8c57a ("cpufreq: powernv: Free 'chips' on module exit")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/cpufreq/powernv-cpufreq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cpufreq/powernv-cpufreq.c b/drivers/cpufreq/powernv-cpufreq.c
index 9dee341b407e..42ff23e14095 100644
--- a/drivers/cpufreq/powernv-cpufreq.c
+++ b/drivers/cpufreq/powernv-cpufreq.c
@@ -920,7 +920,7 @@ static void powernv_cpufreq_work_fn(struct work_struct *work)
 	cpus_read_lock();
 	cpumask_and(&mask, &chip->mask, cpu_online_mask);
 	smp_call_function_any(&mask,
-			      powernv_cpufreq_throttle_check, NULL, 0);
+			      powernv_cpufreq_throttle_check, NULL, 1);
 
 	if (!chip->restore)
 		goto out;
-- 
2.25.1


