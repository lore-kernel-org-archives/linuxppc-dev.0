Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5713606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=c/lblLu7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfd1n2bDgz2xdV;
	Wed, 02 Dec 2026 23:51:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796215917;
	cv=none; b=bB/xr1oIggGW3P2SzaLuIcFPoLm378E91Kg9jfj++WZDUiONFCtnJy7d2DZPMCNQSiJhWGwCK5eyAfYwBktHH368ZzKu0D3eT1IAim9nKUizAjJL4fmGTWtS1lYZKTzepr3Jnmpu/vpTvFoMJ5gEnOVifDE7LcbVC72G3ZWEwzap99Et1EJ5ynUksOq1BpuqJuQbAXrKUegUu41oEu+/sSu1wJUOQxlqiACDYAnd6cOCZPYb/zbRJ2rW1NIZVNTaqWSEMzlra6XyhOSdFSLFbkUDgkbLZnubV6PoLEVu0/DzcYMUM8wPKHsAtIGRL9trlddX3HMHZ0cZAy0y2iH2CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796215917; c=relaxed/relaxed;
	bh=ItyubF3JFh2yhvv6oJ4mRciuV2c1Hub/Ta4qNbZH0lc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Mf1DbYpztwmaGxSVckAkgIHUT0qlpFPMmKTPjC5dOGWB4k9alqpZbO+kvaszmH214dTAmESemUY9cteXOPsyWP8+LqdsHPqOV1W8fMOiAUoYfLM7tgzJXTMl9YQWiwlJ0QejHFCqzOgYJVVbef4l/vtRk18cXRsbBpDp+E8zSb4QvlFutWDHn5sCLRI0KEFRGKZ41cPnZ2iK4ZQ+f3ern+M6foZ5gYCHQt0uKGatqKzbg72mcpjTPlX31s8rDSp+t/V/kpMVclmjzzJnYt203e6U+9dU4hEUIIeK35btWdr39q5Cai/4whLTiZLZprF4X3+5Xm2E1ox5CKnP164M0A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=c/lblLu7; dkim-atps=neutral; spf=pass (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=c/lblLu7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mail.sdu.edu.cn (client-ip=45.254.49.197; helo=mail-m49197.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfd1c5tjMz2xRm
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 23:51:45 +1100 (AEDT)
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d61e243;
	Wed, 2 Dec 2026 20:51:36 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: qiang.zhao@nxp.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH net] net: wan: fsl_ucc_hdlc: Fix potential use-after-free on removal
Date: Wed,  2 Dec 2026 20:51:34 +0800
Message-ID: <20261202-19c6929445-net-wan@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa236cf777603a1kunm5b330f88584207
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTktPVh1NQh8ZGR1MQ00eSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=c/lblLu7mtBeNrowQFvanrUqRFjujlrVgjy8JEpJAcpr+IlaGOBdINVJto2/tQaAcoziJDePAhaVFqcFdPZtw1HkglNMTnolP1IZywo6AJuP4Lr013NjW99e5PH7e6f+UIt2Pu2Yc/wlLmwRSNjhIlmYT0UuTMwClD7weHFKZX0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=ItyubF3JFh2yhvv6oJ4mRciuV2c1Hub/Ta4qNbZH0lc=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removal frees the HDLC private state without unregistering its network
device. The registered device retains that pointer and its operations
can access freed memory.

Unregister and free the network device before releasing its private
state and hardware resources.

This issue was found by our static analysis tool under development.

Confirmed by tracing removal and the netdev callbacks in the source.
Build-tested on powerpc with allyesconfig and allmodconfig, W=1 and
CONFIG_WERROR=n after reproducing existing baseline warnings. No
hardware, reproducer or kernel selftest runs were performed.

Fixes: c19b6d246a35 ("drivers/net: support hdlc function for QE-UCC")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/net/wan/fsl_ucc_hdlc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wan/fsl_ucc_hdlc.c b/drivers/net/wan/fsl_ucc_hdlc.c
index 809f21fb93f5..5cdabe14e606 100644
--- a/drivers/net/wan/fsl_ucc_hdlc.c
+++ b/drivers/net/wan/fsl_ucc_hdlc.c
@@ -1255,6 +1255,8 @@ static void ucc_hdlc_remove(struct platform_device *pdev)
 {
 	struct ucc_hdlc_private *priv = dev_get_drvdata(&pdev->dev);
 
+	unregister_hdlc_device(priv->ndev);
+	free_netdev(priv->ndev);
 	uhdlc_memclean(priv);
 
 	if (priv->utdm && priv->utdm->si_regs) {

base-commit: b6c8f45ed340f00bf2004d407cf7316fe3e24c48

