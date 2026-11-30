Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E4F606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 07:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Ns48pfM3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdG4b0HqWz2y1Y;
	Mon, 30 Nov 2026 18:34:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796012890;
	cv=none; b=Ae3/9PelOyLYG8+bZh5TaQrqSHi83tMz3rR48Oz4UbB/+qNB15wZsdIOV6Pm4FogPNmWW5AcYP17eOte4xOAfi0BD2tm4mYY6xEALLQMrKDF9T+QY3gu+/qr0ndJxwzzV0JTgH1JAFgFOIwdp1JQYlU3sg6LmDVi6DOFHNWFSWj+s20mNt9rQQ+yzc0POym4mKjUlF19h5yR9RW74Csx8C9blhDJ/qT/cUdBt3SC+HukVG+IWf0rZF3ybKpNBdgyMAhcMhiig5IPcEGd7xl6QVjdKUTC6gVy/ggtQ5MXHtz6RseKAMlPZtUaUBNzrZF5ox+OOO1LZb3ll+m4rvoEoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796012890; c=relaxed/relaxed;
	bh=ZHJQt4tHC3igw7eEiBvfg3w69U2l3ulXIxg7aoMESL0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=GxI3R+D6OOh5U1WiyuQ8USpqx862tB9U5/0f5r5o1vUKQktWtF/pkablGYo3A/1U8UgJ/veJIRCvl4s5XNKDJzrZ1o9mdsrm33OERCJeJi2Cfv6h1VIoeH/Xj880K+b6IFj5jtGSwVXDrSusBi0YZlDT6RuKfBBJqSggRX8LAbvZJ3N1HSWglgG/NA152edIRHl/EgcCgaVBZZBBjCosUSYVB0j4wxkU5maXHFmI9dh3MqkQIU6MZtKLh1OKXx2nd8UoaWLVTH0A+z5YArZfguUIWkBGkprBZlCf2nOdfJNeS15SBsnis1AlJiSTArc2MR2MWJiavc0jeJVM4awcfA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com; dkim=pass (1024-bit key; unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Ns48pfM3; dkim-atps=neutral; spf=pass (client-ip=111.22.67.135; helo=cmccmta2.chinamobile.com; envelope-from=zhaofeng2@cmss.chinamobile.com; receiver=lists.ozlabs.org) smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Ns48pfM3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cmss.chinamobile.com (client-ip=111.22.67.135; helo=cmccmta2.chinamobile.com; envelope-from=zhaofeng2@cmss.chinamobile.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 182 seconds by postgrey-1.37 at boromir; Mon, 30 Nov 2026 15:28:06 AEDT
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd9xL5QPRz2xRv
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 15:28:06 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Ns48pfM3XaNScUkxXui6lmJHPXgZmw7If4kOtSxmLfoVykKycznijTKo8kXQXIka/JeBJUomJ1KBv
	 IgZCx7wPzur3gAe6/ax45oWLfWKK4bLdpPvyLcJYYQ0MAahq7PQntIxKTX50POAkW8wMcQWJHkDlJ9
	 UqOmszRRHDYA1iBM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b0cfa95924-42e9b;
	Mon, 30 Nov 2026 12:24:56 +0800 (CST)
X-RM-TRANSID:2ee36b0cfa95924-42e9b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b0cfa95eab-e6421;
	Mon, 30 Nov 2026 12:24:56 +0800 (CST)
X-RM-TRANSID:2ee56b0cfa95eab-e6421
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Li Yang <leoyang.li@nxp.com>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Roy Pledge <Roy.Pledge@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] soc: fsl: qbman: fix OF node leak in qbman_init_private_mem()
Date: Mon, 30 Nov 2026 12:24:53 +0800
Message-ID: <20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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
Verified against current upstream master.  Leak found by code
inspection (OF reference-counting audit of qbman_init_private_mem()).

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
 
 		prop = devm_kzalloc_obj(dev, *prop);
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



