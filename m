Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4130606A339
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 01:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eSc4gQVO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkf5b0LY0z2yjV;
	Wed, 09 Dec 2026 12:54:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796781250;
	cv=none; b=CXBAyOkWh39hBuWuY3E2yi4I66p1IcAP1ejPirmWwyyXXZNvoUuf+FTkY+ubuCMEXqsTrLqyLzu8cg+NsVqpLDHcz+IGsVytM7M3QcUSATgZX5haYgqdOT7g6gP5JhoVDcHeLLpEd2+QVSnHLDklZFhfI+VuZY+uTYEn016JQvEQRunGO+LoSMtRR9C9j9T8JuzfCcFzbJBRC9cnci6oim4NjwEAbSwI5vUn9TFmJ0SwK2Tkg3420jdqgkoDTfopTNttgBWHwZryTU/FFySDfMK6ff0AmPRq3UD1fp9mpOv0f94fYi1umosfdkvC12IAyHyJr86CPm57BJk/y6J9rw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796781250; c=relaxed/relaxed;
	bh=fcc1pNdn8+SD3Ek8ZvaiHh6sqAkOy08c34QCIfXrwDY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Uy05YCPRT7ypCixxZr4Lb4UTlPqZkyNz+ZDPdQTS/hJx7oSqTWupVvAq4l6Wz3XjZCem9J3qETJmHkrKWpMMo8kIu8gd5I20/A2Hj3tgMFsYqWCpdB/7TD+5fEWV96bJMOa0mDRNMQNtjn0BgcPfgDSjx6JPxOY1urew8DH2HmUj7Jp5qak3uxqdSrFoALQthjrKNo2f1ZvVDKSDVIhVg9lgWCbDHNA5s5su/nCqvQqDhGh5/cXw9ZR04i1ugfkaZLK65kX5D+fOpAvA6s5tweFyz3YsgU1QwVzE/qyfUgOCctXGppcpmVjMHHJcOasdXYt+o3+gGN3+dvphh1EhVg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com; dkim=pass (1024-bit key; unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eSc4gQVO; dkim-atps=neutral; spf=pass (client-ip=111.22.67.139; helo=cmccmta6.chinamobile.com; envelope-from=zhaofeng2@cmss.chinamobile.com; receiver=lists.ozlabs.org) smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eSc4gQVO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cmss.chinamobile.com (client-ip=111.22.67.139; helo=cmccmta6.chinamobile.com; envelope-from=zhaofeng2@cmss.chinamobile.com; receiver=lists.ozlabs.org)
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkf5W1M5Kz2y7W
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 12:54:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=eSc4gQVOc5YoVT2TrTRkYhfCRpzVLrt0dQxHaguhQDXNQwk8F3KE7zwLw9Galrq30Mh0nJa5oiCNg
	 paI+CWPO6yz65zqTxKDlkmK35SPM18iYBlgbqw8PniUkRPx9Lzdzxe7majbCJeH4An8GuNHL/Bt6yV
	 /anqHit1XuNRszYY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b18b4b4555-a7e11;
	Wed, 09 Dec 2026 09:53:59 +0800 (CST)
X-RM-TRANSID:2ee16b18b4b4555-a7e11
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b18b4b40bf-42131;
	Wed, 09 Dec 2026 09:53:59 +0800 (CST)
X-RM-TRANSID:2ee96b18b4b40bf-42131
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Li Yang <leoyang.li@nxp.com>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Roy Pledge <Roy.Pledge@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] soc: fsl: qbman: fix OF node leak in qbman_init_private_mem()
Date: Wed,  9 Dec 2026 09:53:54 +0800
Message-ID: <20261209015356.508-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com>
References: <20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

qbman_init_private_mem() obtains a reference to the reserved-memory
node via of_parse_phandle() (falling back to
of_find_compatible_node()), but never releases it: the
of_reserved_mem_lookup() failure path, all the reg-property
insertion error paths and the successful return all leak the
reference.

Converge the failure paths on a common out_put label that drops the
reference, and let the successful path fall through to the same
cleanup.

Fixes: 42d0349784c7 ("soc/fsl/qbman: Add common routine for QBMan private allocations")
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
---
v2: rebase onto v7.4-rc1 (devm_kzalloc_obj() was converted back to
    devm_kzalloc() treewide); no functional change.

Verified against v7.4-rc1.  Leak found by code inspection (OF
reference-counting audit of qbman_init_private_mem()).

 drivers/soc/fsl/qbman/dpaa_sys.c | 29 ++++++++++++++++++++---------
 1 file changed, 19 insertions(+), 10 deletions(-)

--- a/drivers/soc/fsl/qbman/dpaa_sys.c
+++ b/drivers/soc/fsl/qbman/dpaa_sys.c
@@ -39,7 +39,7 @@
 {
 	struct device_node *mem_node;
 	struct reserved_mem *rmem;
-	int err;
+	int err = 0;
 	__be32 *res_array;
 
 	mem_node = of_parse_phandle(dev->of_node, "memory-region", idx);
@@ -55,7 +55,8 @@
 	rmem = of_reserved_mem_lookup(mem_node);
 	if (!rmem) {
 		dev_err(dev, "of_reserved_mem_lookup() returned NULL\n");
-		return -ENODEV;
+		err = -ENODEV;
+		goto out_put;
 	}
 	*addr = rmem->base;
 	*size = rmem->size;
@@ -70,24 +71,32 @@
 		struct property *prop;
 
 		prop = devm_kzalloc(dev, sizeof(*prop), GFP_KERNEL);
-		if (!prop)
-			return -ENOMEM;
+		if (!prop) {
+			err = -ENOMEM;
+			goto out_put;
+		}
 		prop->value = res_array = devm_kzalloc(dev, sizeof(__be32) * 4,
 						       GFP_KERNEL);
-		if (!prop->value)
-			return -ENOMEM;
+		if (!prop->value) {
+			err = -ENOMEM;
+			goto out_put;
+		}
 		res_array[0] = cpu_to_be32(upper_32_bits(*addr));
 		res_array[1] = cpu_to_be32(lower_32_bits(*addr));
 		res_array[2] = cpu_to_be32(upper_32_bits(*size));
 		res_array[3] = cpu_to_be32(lower_32_bits(*size));
 		prop->length = sizeof(__be32) * 4;
 		prop->name = devm_kstrdup(dev, "reg", GFP_KERNEL);
-		if (!prop->name)
-			return -ENOMEM;
+		if (!prop->name) {
+			err = -ENOMEM;
+			goto out_put;
+		}
 		err = of_add_property(mem_node, prop);
 		if (err)
-			return err;
+			goto out_put;
 	}
 
-	return 0;
+out_put:
+	of_node_put(mem_node);
+	return err;
 }



