Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0D4606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L5ePPUVr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf5Rb3b8bz3dWP;
	Wed, 02 Dec 2026 03:08:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796141339;
	cv=none; b=lnMofjfobW/z+HNllORVhv1m1ZCHXY5BsxGsyEL8wNnxZJ1PPfPC3n/RIpa2UtRmeWxZjfESzakZ08ktTm4ZDVr1SGsgxOdpOkSDS+vnSgkKrHB8r8lR0xb9LiucLljG7yLS6+9tjYMnZyPO6yaZbwWQ/wqzjBjOiwyXVZYXvWW3lnWVKh8ZrCSZBywn2lrQt5UkGUI42fr67Y9EnHi4gUV6rDzjleHwaLVU9B7/U0OlITYTekx2tdHwLx87F/CM1u2/4CLi0lqVsf48NemHuoQckZj9sYC2FI69lRkAE6ZvA33l6xlWAP3TI0lHqclxwmpE625S5AuTRYl1csyU3A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796141339; c=relaxed/relaxed;
	bh=5c2Tu/bYXK1MM5Zq4zZRN8aLL+8OIi7+MPwofOdsY40=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=NeoGw5S8vzGQmCqWvLVwtovHTQaDFV1iqn8ButeFKFoC30gSrhrWawadSet3SkirxBmr5PaODuIaN/l/a7/cFE5g4bTEDUiBHxzxvk0bvMhTnvNIyxnZn1lNdoKK4VJzr3oN912+cf01yT++ikP+paWjBtK90KLzAnRL0UJVb3TQo5hUNJg7PnPUi60T/EvrL6xSiFzL+Ufgz90YdMXrZYbIPU0zDOK/RcbWTK27ZdSvYXi1uiolXcqnepWLVxTqOPFWYr5ru2vRiAaOQomMLE5znd14YTzkt+EqbgQvgnHIuOxwtUMSUnTPOXlcwwDI0jG6SCQMxVWSP+qL0NOCPA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L5ePPUVr; dkim-atps=neutral; spf=pass (client-ip=220.197.31.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L5ePPUVr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf5RV2KS8z3dVv
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:08:51 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5c
	2Tu/bYXK1MM5Zq4zZRN8aLL+8OIi7+MPwofOdsY40=; b=L5ePPUVrRaYOCEBvNs
	x3QjaxcFkBHIEzIDQU7iXSB6KuUoMteQQjvhZYPJGpdgIve7Q+h1fQEzxYTl83li
	EvWM5+kSea3C9b43SINUpsIvmFlzsIgJKvVnsjq1xmhhqe3vGiprnS7KxGtaI7cg
	lWA6szAhKOm2fvEGiMU+3J4IY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wCnhiPG8A5rZp69Lg--.25970S2;
	Wed, 02 Dec 2026 00:07:35 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	ego@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] cpufreq: powernv: Free the P-state reverse map on init failure and exit
Date: Wed,  2 Dec 2026 00:07:33 +0800
Message-Id: <20261201160733.3570549-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wCnhiPG8A5rZp69Lg--.25970S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWUCr43KF4UGrWkJryUtrb_yoW8CrWrpF
	WDu3y5K3y8tas7ta1avF48uF98uF1ku343W34fKw1SvFnxCF92ga4kGFyjqrWYkrWkuF1S
	y3Wrt347Gw4DGaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piGjg7UUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gjMO2sO8MgS2wAA3F
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

init_powernv_pstates() allocates hash entries to build the P-state
reverse map. These entries are leaked if allocation fails partway
through initialization, if subsequent chip initialization or cpufreq
driver registration fails, or when the module is unloaded.

Add a helper to free the reverse map and call it on all relevant
initialization failure paths and during module exit.

Fixes: 332f0a01f0dd ("powernv-cpufreq: Fix pstate_to_idx() to handle non-continguous pstates")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/cpufreq/powernv-cpufreq.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/cpufreq/powernv-cpufreq.c b/drivers/cpufreq/powernv-cpufreq.c
index 9dee341b407e..b32cccd27b5c 100644
--- a/drivers/cpufreq/powernv-cpufreq.c
+++ b/drivers/cpufreq/powernv-cpufreq.c
@@ -1108,6 +1108,18 @@ static inline void unregister_all_notifiers(void)
 	unregister_reboot_notifier(&powernv_cpufreq_reboot_nb);
 }
 
+static void free_pstate_revmap(void)
+{
+	struct pstate_idx_revmap_data *entry;
+	struct hlist_node *tmp;
+	unsigned int bucket;
+
+	hash_for_each_safe(pstate_revmap, bucket, tmp, entry, hentry) {
+		hash_del(&entry->hentry);
+		kfree(entry);
+	}
+}
+
 static int __init powernv_cpufreq_init(void)
 {
 	int rc = 0;
@@ -1142,6 +1154,7 @@ static int __init powernv_cpufreq_init(void)
 cleanup:
 	clean_chip_info();
 out:
+	free_pstate_revmap();
 	pr_info("Platform driver disabled. System does not support PState control\n");
 	return rc;
 }
@@ -1152,6 +1165,7 @@ static void __exit powernv_cpufreq_exit(void)
 	cpufreq_unregister_driver(&powernv_cpufreq_driver);
 	unregister_all_notifiers();
 	clean_chip_info();
+	free_pstate_revmap();
 }
 module_exit(powernv_cpufreq_exit);
 
-- 
2.25.1


