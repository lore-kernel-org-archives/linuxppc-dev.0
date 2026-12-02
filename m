Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2D3606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 03:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UQ64JEa2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfNzk16D4z2y7W;
	Wed, 02 Dec 2026 14:49:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796183362;
	cv=none; b=KdJ9GuNw41aF1RKm8ww/GJa+FU/aWK6kIy2qpe6wMsif3XKCZ3wU/xiiSuaroob6Hw8PJNCQrqpTHksOXljnp1G0EVtucUi/bKV4UCU02UbZs9oSR2mjCTTQQq+GK1D0DC+uW/Aw6u7KSaEADnwH4kmKgxu005rFQimbi1ZULv65bGfek3OLk7KZprQck9vkrCkMFoZDuz/25UyR6sARR3xY1s94WVFU2ZPfiq7SZixQ6QaIZoejD1aved+502H5ZxkPJYAtbIMQVnFCcdYrZujmjm+PnbI4Sp+5+PRKytQyUYrFcA+7nwHcYejjAeb8/bBxZinaSgl3rL8ki8Bbbw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796183362; c=relaxed/relaxed;
	bh=b2FsAz9ela2w4ehJ24QTTcdDzjGiKYDfRxCWp0nSTbE=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=MdzW+dLv+858Qzycs5Za+aFlj3mTpYzlxMaGZ2ZDesnZGym32bohn4hTEPxeMmRDUW5yRgQ55MRzdaiaBCQaUxl8GEI7ygTyJ2YP1zCBy3ETlC8T1v+lV+g+IreZUVNWKqYu5AKhHvtxrLLweNxoYGeERnn54VFYdWJ/NrJFVDhAXSY3OLhVai3EfSyUC5SSGHzdCvpq58Vosn8C3bG+bZ8D8ac4HeDOChT9I2VVMQrPW6MYKhGeEUs8P8CWfBSAjHIllUc1oUSDl3hiHyNDt1ZDwAMb2lnKFkzYbOxJ09ZsJfE3UQyojPLFnMtmnDzPYtNdqgA/o2uNd4t9kl+5Zg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UQ64JEa2; dkim-atps=neutral; spf=pass (client-ip=220.197.31.5; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UQ64JEa2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.5; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfNzf4Y4jz2xMt
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 14:49:15 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=b2
	FsAz9ela2w4ehJ24QTTcdDzjGiKYDfRxCWp0nSTbE=; b=UQ64JEa2/O/ovu7xqT
	EnoRUlABLZXuwd4E/N2SuqRHvNvE3i+bmguadRdiMnhXqoCtcgexhgBKpiG6Vl8l
	w54+K3tduIjYWkU9/JFLoqJoq7s0jKHZCO2sRiqrLIYSDzZIki+iNPLaB8pqFDAw
	WuJ16OLAVQp9JI3f/7wUhW7xU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3X9_8lA9rLM0kMg--.39310S2;
	Wed, 02 Dec 2026 11:48:13 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: chleroy@kernel.org,
	richard.genoud@bootlin.com,
	claudiu.manoil@nxp.com,
	oss@buserror.net,
	roy.pledge@nxp.com
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] soc: fsl: qbman: Free the FQ table when workqueue allocation fails
Date: Wed,  2 Dec 2026 11:48:11 +0800
Message-Id: <20261202034811.3988411-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3X9_8lA9rLM0kMg--.39310S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrW5Gr1xtF4ruF4DJFy5Jwb_yoW8ZrWUpF
	WFvryYyry5tF1rCry7tr4vyF15GayfAryv9a97ua4Fvw18A3srJF43tFyjvFn2qrW8GF13
	tFWjyr95u3W5GwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_qXHDUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7R0DcWsPlP0O5AAA3l
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fsl_qman_probe() allocates the FQ table. If workqueue allocation
fails, the probe returns without freeing the table, resulting in
a memory leak.

Introduce qman_free_fq_table() and call it on the workqueue
allocation failure path.

Fixes: c535e923bb97 ("soc/fsl: Introduce DPAA 1.x QMan device driver")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/soc/fsl/qbman/qman.c      | 7 +++++++
 drivers/soc/fsl/qbman/qman_ccsr.c | 4 +++-
 drivers/soc/fsl/qbman/qman_priv.h | 1 +
 3 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/fsl/qbman/qman.c b/drivers/soc/fsl/qbman/qman.c
index 9ddafcb18f1c..10c9fd9f98c1 100644
--- a/drivers/soc/fsl/qbman/qman.c
+++ b/drivers/soc/fsl/qbman/qman.c
@@ -1116,6 +1116,13 @@ int qman_alloc_fq_table(u32 _num_fqids)
 	return 0;
 }
 
+void qman_free_fq_table(void)
+{
+	vfree(fq_table);
+	fq_table = NULL;
+	num_fqids = 0;
+}
+
 static struct qman_fq *idx_to_fq(u32 idx)
 {
 	struct qman_fq *fq;
diff --git a/drivers/soc/fsl/qbman/qman_ccsr.c b/drivers/soc/fsl/qbman/qman_ccsr.c
index aa5348f4902f..f9f333c63c8c 100644
--- a/drivers/soc/fsl/qbman/qman_ccsr.c
+++ b/drivers/soc/fsl/qbman/qman_ccsr.c
@@ -861,8 +861,10 @@ static int fsl_qman_probe(struct platform_device *pdev)
 		return ret;
 
 	ret = qman_wq_alloc();
-	if (ret)
+	if (ret) {
+		qman_free_fq_table();
 		return ret;
+	}
 
 	__qman_probed = 1;
 
diff --git a/drivers/soc/fsl/qbman/qman_priv.h b/drivers/soc/fsl/qbman/qman_priv.h
index fd1cf543fb81..a3283bcef1ac 100644
--- a/drivers/soc/fsl/qbman/qman_priv.h
+++ b/drivers/soc/fsl/qbman/qman_priv.h
@@ -216,6 +216,7 @@ const struct qm_portal_config *qman_destroy_affine_portal(void);
 int qman_query_fq(struct qman_fq *fq, struct qm_fqd *fqd);
 
 int qman_alloc_fq_table(u32 num_fqids);
+void qman_free_fq_table(void);
 
 /*   QMan s/w corenet portal, low-level i/face	 */
 
-- 
2.25.1


