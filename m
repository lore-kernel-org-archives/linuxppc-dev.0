Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0667606A322
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 15:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lo49NRwr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhXLx0d5dz2y2T;
	Sun, 06 Dec 2026 02:28:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796484505;
	cv=none; b=eZ8Q3fYsMedgLj6Aaznc4d+ItBsO8+TAyy19UzOASkiLBZhjZbW9/uRaXjUaJ+uWCyLY7GV9Tlr8ecodVFYz2zQe73hD5mYR+BjZ7nBuhreM2tIZ8CzDLZU86oxeTKF0HlycyKA1ftW7y90yazP4lLREdlWZ4dD9AbH76tlUqKJpUnX1sGpv2i4PfOdOHDYY7ROSysuephjfP1hFn29cx9qUqZW9X976JeiwDBPvqLVIV/9jJZHLRiIeSYE+3XJNOrGKfgshPcAlT6svjlbsxw4p52s1DHDOHoe2pw2VZzsEbGMyKLxzVTUVYDwRpxuiX3OrizcoFZMrbgeSN9LzvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796484505; c=relaxed/relaxed;
	bh=I6XlN/tsE23bn9nixqL0DGiogsbi1MEnSviRuo7E1go=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=T9/hm6DgJSDDJoozYAy5DyzHkceIE7H92VW8px5glra6nGrneebLqXPaV7CQWkhRXa6PwQ9boZsnolaqWtArqOE0elmjSUDiR6cfDwTfOOYu/PpWEX2dKc2W9DLC3ncRGAfkT2wOjKaAE2MmVDFiOFozpdTVpJC0Vy+XLoh//o4iZb2euhcYXg0xM6VmXLOzXBhtYeQd3v9t904q+/Ll8G6qNtrnwkBZ3HS1J4djc95Ewl/blzLN9WHoDpfs9jTgvBNmwlnZZYffRgzF7CGnAy5lDD2x0XESaNlO1IfHgGnQaGBzSMSDr3z8w+G2aZlXtAs/VGFtgTO1lXof9mCKsg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lo49NRwr; dkim-atps=neutral; spf=pass (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lo49NRwr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=haoxiang_li2024@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (unknown [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhXLs1cbRz2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 02:28:14 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=I6
	XlN/tsE23bn9nixqL0DGiogsbi1MEnSviRuo7E1go=; b=lo49NRwr34VbeZkKOm
	cYoF2WSmBHXtVdj3/dlJA/ZxAd/k8t9HqERWw1VqIPBSpcsa8S9VuQON1/LxCC2J
	/DRcMM+dJ7ML15N/KxVOxB+rUi3AgJrC8C/8qw9V6xt1Jltkq3px+Gc9uE/M5p3b
	eCU+wQqWwaBTO1oW0Vbi5L1m4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H5tSLRRr4n4vMw--.8298S4;
	Sat, 05 Dec 2026 23:27:19 +0800 (CST)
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
Subject: [PATCH v3 2/2] cpufreq: powernv: Free the P-state reverse map on init failure and exit
Date: Sat,  5 Dec 2026 23:26:53 +0800
Message-Id: <20261205152653.2722808-3-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3H5tSLRRr4n4vMw--.8298S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWUCr43KF4UGrWkXFW7XFb_yoW8CrWrpF
	Wku3y5Kay8tas7ta1aqF48uFy5uF1ku343G34fKw1SvFnxCFySga4kGFyjqrWYkrs5uF1S
	y3Wrtw17Gw4DGw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zZg4U5UUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hhBr2sULVg3dgAA3T
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
index 42ff23e14095..7015beec3f9d 100644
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


