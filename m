Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E33A606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 15:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QKLWNDis
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgJkr4nzkz2y2L;
	Fri, 04 Dec 2026 02:41:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796312484;
	cv=none; b=ddXANmmuWvLVnzwsHExK4v97/o1a9UZ/JOsU4dMeb7hwGXZICsRRMjIsOGibFcYqwHxFsP1Ovx8WwEMlQ9v7cQVA1KYSNMaWI3Lx/9jswBF1O/8xmvf9yTSGk6jVwo8O2AMTGkMWdCsHwpdzDH+tEQAEvcP2+BcJJi0BkKo0zTkNnsuWs/9oeafo1PehH0ZQxK79gRN80rUJdz9DQMT/jdEUddwhmI7xO1NyEiMg7Vcbk3c5CSLs6nNb71zT/R6kYPPDTewuKTuJUB5ohKd0T5tT4K0dldCkeV/TrHRQhP5KMuXkmGNz2j/lfIcCx1yBv1XlX39ctT6bD0LAh4p6rA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796312484; c=relaxed/relaxed;
	bh=w2njnTU/pCtE4Ie7toZR1y3DM7wXD1cPRU1TJYgqYd8=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=ZxJ7BR+59RcH/B7/vQcIpaHPnzACAXqHmOu3DZLpJGunZirxJ4QcQM1Oszm7NHv8pu5IkFTM0YqlRh2a9nttxs8w7aOkz5mHIPs2ZjIwzIrrLUAiK/6u/mXydGfWVKCkLidoVqyl01pKhssqV3K9rzdbYZmR7mLNLEInzwKy12CBP54ElkGm90pVof1mrnMZj7bMRVBBRjKLhuyQ24qiQgPhh7EXdoUNN1g3BfPH2csMPSLWDTshe1enEXou+gF4xvL0ZejNQD60fjSVNwfpdUVaZfUFQKmkxOnZ7l+kMWjBtNQrnEnGF2u5vNk/jM3WCZ4oAl9zhivT1VzisHK3ow==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QKLWNDis; dkim-atps=neutral; spf=pass (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QKLWNDis;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgJkm0MW9z2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 02:41:16 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=w2
	njnTU/pCtE4Ie7toZR1y3DM7wXD1cPRU1TJYgqYd8=; b=QKLWNDisKSQEVuGopd
	GPPdkEBYJbHrddqmzAekAelCIM4vFdxUj2HbDENqQXFm1U63yIr3IoOZAmRp8Lsy
	sH5SEDBfAoFRzvd0yWwtOTwfygR2u0M+lZz/cO2SXNmrnEIaOoqABcrcWvchJyAn
	dNzX+Rrvq9/8sOXHqU90R4fEs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3XxxJjRFr8hCIMA--.39451S3;
	Thu, 03 Dec 2026 23:39:55 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: zhongqiu.han@oss.qualcomm.com,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	ego@linux.vnet.ibm.com,
	shilpa.bhat@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH v2 1/2] cpufreq: powernv: Fix use-after-free in throttle check
Date: Thu,  3 Dec 2026 23:39:42 +0800
Message-Id: <20261203153943.1001030-2-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203153943.1001030-1-haoxiang_li2024@163.com>
References: <20261203153943.1001030-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3XxxJjRFr8hCIMA--.39451S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7XF48KF1rCF4xCr4Dtw1rtFb_yoW8Jr1UpF
	W5ZrW5C3y8tF4Dt3Z0qa1kWa4Ykrn8ArW7GF1kJw1Syr98AFn2ga45Gr1UJrn8Ars3AF12
	vF1jv347JFZ8CrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMoGHUUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7guUA2sRjUtQ0wAA3N
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

powernv_cpufreq_work_fn() invokes powernv_cpufreq_throttle_check()
through an asynchronous IPI. The callback may still be pending or
running after cancel_work_sync() returns in clean_chip_info(), allowing
it to access chips after they have been freed.

Make the IPI synchronous so that the throttle check completes before
the work function returns. This ensures that cancel_work_sync() also
waits for the IPI callback to finish before freeing chips.

Fixes: 86622cb8c57a ("cpufreq: powernv: Free 'chips' on module exit")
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


