Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD60606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RGyx1LUb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf2pQ4M6tz3dRP;
	Wed, 02 Dec 2026 01:10:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796112326;
	cv=none; b=Leyq+V1WyQT3cyFn9S0l/lvOAsuhLOJe7vOMNgvr4560dPp6lWqY/4te1iGP8VEKVtyt/LBeIswoc4LR0xThlswfZw7cVrWGeRROaAUK3QeUguFQ+OwrgGKS0ri9qUnWIYl6lwGOmG1BYsfChReafvHjhJ0e9oWLsRAIv9fNQRlgVmOCX2HM9yQUA6LkRns6+hDQ8yQidaD+B2ZeoArfA7HZ0WOOxWyTUb9vn5oSI5hGMua2lbJA/Pj2aoVSvUew8+FUZeNSo4sJuVD+v0rFEFRsfZZjis6fzCTLnjZXb5nP2rtUuHLmU6+pZy8A/4Uar5wCNexpc/HEr1U8dX+j9w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796112326; c=relaxed/relaxed;
	bh=pwa4yUyc1TYE970IxfbD8guvlHFyDa1rmanSNkMqKms=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=RCASkOAhrCTVM2yCumkRZ0tCyon5BIcEtt2GJkTJDnoQqo4f7VKzKr+RvftD8CjtZ6fafJphEUCC6oxgSsQ1dPt7rcjAgcYcElWSDL/sXBxjKgfTJj7oIqI+H19w1KVs6G+8KY/jdR2HYWBc8/32k2y2ubQlBuF1kFXaDvn0fc4a5P0wtErVMB1A8qhAUeGZmRDWxRCd5Ftyl75Jtq2lcaojWqOKUBlJhDHqMAF2gLOYcutkl+xGjQQwTrvxMjxcyDEnej5isNeXsbfMcwPmaPgU9+64AlMQ5H//N0r9OWSpjkH+ImGZMc4Kro1xMEDqWi7louLYgWjaYBTWmRQdYA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RGyx1LUb; dkim-atps=neutral; spf=pass (client-ip=117.135.210.4; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RGyx1LUb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.4; helo=m16.mail.163.com; envelope-from=fuwh1120@163.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 407 seconds by postgrey-1.37 at boromir; Tue, 01 Dec 2026 19:05:21 AEDT
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdtjY5Xldz3cGb
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 19:05:17 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pw
	a4yUyc1TYE970IxfbD8guvlHFyDa1rmanSNkMqKms=; b=RGyx1LUbhgpVFAajc0
	tc8l1TUuar3ms4P9FEBdfnOm/assXpmHMbaMxW9y7I4un8rvTbfxjlPlG7sHQwVY
	js90Gm66lm7yL+jQnEbP+Xey6djJmAr+gu5P11Cd3q0KvMAsCLAGdYBhLeBzODXz
	RHSUKu82lrwFW7an0cf8zFvzQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgA3maAIfg5rWZ3NJA--.33510S2;
	Tue, 01 Dec 2026 15:58:02 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: qiang.zhao@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net] net: wan: fsl_ucc_hdlc: Fix resource leak on probe failure
Date: Tue,  1 Dec 2026 15:57:57 +0800
Message-Id: <20261201075757.3160459-1-fuwh1120@163.com>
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
X-CM-TRANSID:QCgvCgA3maAIfg5rWZ3NJA--.33510S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyrGr1rWr45ZF13Xw1kKrg_yoW8Jr48pF
	W5Ca48CF98Xr1xCa4DCrsYvFy8ua47KFy8KrySvw4fuFyDAry5Jr1vgFy7Cr4YyFW8WF45
	tw1xK3W2vFn8AwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U15lnUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7goAn2sOfgqfbgAA3b
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If alloc_hdlcdev() or register_hdlc_device() fails after
uhdlc_init() succeeds, ucc_hdlc_probe() fails to free the
resources acquired by uhdlc_init(), causing a resource leak.

Fix this by calling uhdlc_memclean() on both error paths.

Found it by self-developed static analysis tool and compile-
test passed.

Fixes: c19b6d246a35 ("drivers/net: support hdlc function for QE-UCC")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/wan/fsl_ucc_hdlc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wan/fsl_ucc_hdlc.c b/drivers/net/wan/fsl_ucc_hdlc.c
index 809f21fb93f5..7f2ff519d9c1 100644
--- a/drivers/net/wan/fsl_ucc_hdlc.c
+++ b/drivers/net/wan/fsl_ucc_hdlc.c
@@ -1216,7 +1216,7 @@ static int ucc_hdlc_probe(struct platform_device *pdev)
 	if (!dev) {
 		ret = -ENOMEM;
 		pr_err("ucc_hdlc: unable to allocate memory\n");
-		goto undo_uhdlc_init;
+		goto clean_uhdlc;
 	}
 
 	uhdlc_priv->ndev = dev;
@@ -1237,6 +1237,8 @@ static int ucc_hdlc_probe(struct platform_device *pdev)
 
 free_dev:
 	free_netdev(dev);
+clean_uhdlc:
+	uhdlc_memclean(uhdlc_priv);
 undo_uhdlc_init:
 	if (utdm)
 		iounmap(utdm->siram);
-- 
2.25.1


