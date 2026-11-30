Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222B3606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvulFIk+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdbyJ0qZkz3bYf;
	Tue, 01 Dec 2026 08:00:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796072423;
	cv=pass; b=k2FnK/kvaFe9v4/5Ahtuy7n33BEPnY2Peo/QBWVzesi9RM4M6Izi6Bup3AWbDmFxzStaKWW8Sv6HWQHDEnofaLe5A+R40cJwQVzEQJ0++82Xl6aPirxKTg1IqO6aexyeABEwqHjv1tq2B5lI2nNLOj+z7288zmHTc/WlqZMKgCJC4xBmCFT5UoKXVxah481QBKEE2wu3FGztFUvNec4aIZQ1pjpIcetjTAUBHmbXb5V1+oWyEO7xGD5jpuHUymjcgB05WZA0qFwEBIKcYROR0qdWXRSfQEzoRu0MtuAU9iRXZ7kBqA0XlXHPSKU/33jN3J6X8I3AA/VX9lDv6fKsUQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796072423; c=relaxed/relaxed;
	bh=h44QlF6ZFSLt54Cw1JVGiqOhGRt9w3+sNjcH7qwlL40=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=ERw/TVwCZW3tYjjN5IQhFX1tB0w7FgHYcTj3e/VwniyD1x/8PZCJg8QBJAsZ4+1yBI+5S2w2mnLHJgj2BWYKbWqEluJwfa9aacGjOtjyVfHzHYncs99ctFUOjHii30blujmrQ6WFUdMVtEv5byL/5SJU2YQWT4GL8HO708bWc9h1MXchTBAOaSOcLampZM7YP177TxPmKaiX8MuMcoWdwrjHCr1jFpVjkRN8ZBeWxQ/22ipmh5ZopjRPZ7g7CkkjzRhwSJdwQqZ33uvCYo5CquTVYDw4LWqsTM+jR9OLz2salnTBvuKBGAX0FgGz4PptPKF7cV8z+e7+2xc7NxheEw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvulFIk+; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvulFIk+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdbyG71P2z30VV
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:00:22 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4F86E44D4B;
	Mon, 30 Nov 2026 21:00:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796072421;
	b=IMcXXOgff85lK751mjvLfZxxTa5wQLgrc4VNUlipvudENT9IGKp+8tCSkQTbbTBbk3Pm
	 WotuBduhYW0G5b77O7rvowei+n+ITD3YmgLi0j/9uXyLOzGpAWQM8B7y2mJYgSSDZsDIn
	 e37+zGz/yEwqmgThvwGIgGHY0Up0Nd4FAqPMCaDJZyKb7oCWSeKC+cG3MuhKxsCURfAyE
	 aQP6pU6vNFL5OpJIl3cARclqp0HACzrmJ2U8GVzRb1pcLswQ025sKTjEe+bJ4PIP4n3GE
	 VqbkA9mILUuQF899dCVt0ykXAGZkGbqGv1HjRtKyuzpwo0COGh4KAKBpAn/pKVoIF2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796072421;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h44QlF6ZFSLt54Cw1JVGiqOhGRt9w3+sNjcH7qwlL40=;
	b=P6n7kN0mqwFTpVgTrT/OgGK8EeJAvxiRWBd9NgAOPQjYyYtiyUc3oNTK3BYsohwyi9yA
	 HKtjgM+MvTecD9aIIr4C3jxoOwIv1/2ZMoRrDG838s5Pqd8/Ev6e5toyE7lYHn/rCP19g
	 NptVDcSzXrIbC4e00L4j+edwudWy0ctVG/WKXOQ3iHCfQu90joKWDCOsHmUSDiVhQRr2R
	 G9ryeT3r4prmRsSf+C8hWzqlGfLGJuV4Hl1HnkVUb0mS1ikg/jXyKmG5xxTRhe6tCnHgU
	 XiWiTVZfWuwaVTZ2DEMj2VlLb4BtQsMRROIjIqH3trQ7dklHLNQDYKFp/nS6V/Up0qA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 358C61F0089B;
	Mon, 30 Nov 2026 21:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072421;
	bh=h44QlF6ZFSLt54Cw1JVGiqOhGRt9w3+sNjcH7qwlL40=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fvulFIk+OMS88hWFv/9eYWlzq1u+psth6GBToNSVIVJlx2axK4jlMv9qSbIRvgAvC
	 bGLscY7fI1HNHVTxsB5SnaXwdIWvlNjAuWVHoIzvlYN0SNTFaNZMRlE4BEI3vIsbur
	 shtb4OHDj2YvrtZF3dWK2LWyMMExncSFFDBlQPZIu+dq4EUlzbWbaRh5gFXUKzcApH
	 +qKvTsD8vOlyj695+8PiUU6IWCHPxfVApRmSrb1mKg7B4yD0SwMOY3mu6bITUEqGPX
	 klwpB8rmUn47J4fO9CormlkN+X+SV4R0w6so5GXY5rDU1maEUIArMC3bH3tf/pX2zx
	 bVK2i8xxXDXCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE2684E9FE;
	Mon, 30 Nov 2026 21:00:04 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Mon, 30 Nov 2026 15:00:05 -0600
Subject: [PATCH v20 04/13] scsi: ibmvfc: fix stale rc and IRQ mapping leak
 in ibmvfc_register_channel()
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
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-ibmvfc-fpin-support-v20-4-50beb6e4b62a@linux.ibm.com>
References: <20261130-ibmvfc-fpin-support-v20-0-50beb6e4b62a@linux.ibm.com>
In-Reply-To: <20261130-ibmvfc-fpin-support-v20-0-50beb6e4b62a@linux.ibm.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Tyrel Datwyler <tyreld@linux.ibm.com>, 
 Brian King <brking@linux.vnet.ibm.com>, Brian King <brking@linux.ibm.com>
Cc: linux-scsi@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Dave Marquardt <davemarq@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796072403; l=1968;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=sTJyPHJfs/bQRnn+2XyQ7Vx6ZuZqFlLSLwCrzeGUCTM=;
 b=bCPzRALs/xIS73IieTqvdGsq2JzBbZAxqVBY+Q8Nla2LT3exEo0nN1MBJ8/zYD+39PNpn0zJO
 +LfdCT3ZR+DC8E8cA1C9BI4rOcMM8tS+C5oejPdhsfJ8d+qmRKLF4HI
X-Developer-Key: i=davemarq@linux.ibm.com; a=ed25519;
 pk=vy0/nfobrje6EqZxuyw6a3ZstytG8WK2vf5Y3xtGrEg=
X-Endpoint-Received: by B4 Relay for davemarq@linux.ibm.com/20260216 with
 auth_id=689
X-Original-From: Dave Marquardt <davemarq@linux.ibm.com>
Reply-To: davemarq@linux.ibm.com
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Marquardt <davemarq@linux.ibm.com>

The default: case of the protocol switch in ibmvfc_register_channel()
jumps to irq_failed without setting rc, leaving a stale value from
h_reg_sub_crq() (0 or H_CLOSED) that the caller sees as success even
though the sub-CRQ was just freed. The mapping created by
irq_create_mapping() is also never disposed, leaving scrq->irq non-zero.

Set rc = -EINVAL in the default: case. Introduce an irq_mapping_failed:
label that calls irq_dispose_mapping() and clears scrq->irq before
falling through to irq_failed, and jump to it from both the default:
case and the request_irq() failure path, eliminating the duplicate
inline dispose/clear in the latter.

Fixes: eb85f1d76aac ("scsi: ibmvfc: Add protocol field to ibmvfc_channels")
Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc-core.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc-core.c b/drivers/scsi/ibmvscsi/ibmvfc-core.c
index 65829c3d2eea..77c685f6f959 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc-core.c
+++ b/drivers/scsi/ibmvscsi/ibmvfc-core.c
@@ -6429,16 +6429,15 @@ static int ibmvfc_register_channel(struct ibmvfc_host *vhost,
 	default:
 		dev_err(dev, "Unknown channel protocol (%d)\n",
 			channels->protocol);
-		goto irq_failed;
+		rc = -EINVAL;
+		goto irq_mapping_failed;
 	}
 
 	rc = request_irq(scrq->irq, scrq->handler, 0, scrq->name, scrq);
 
 	if (rc) {
 		dev_err(dev, "Couldn't register sub-crq[%d] irq\n", index);
-		irq_dispose_mapping(scrq->irq);
-		scrq->irq = 0;
-		goto irq_failed;
+		goto irq_mapping_failed;
 	}
 
 	scrq->hwq_id = index;
@@ -6446,6 +6445,9 @@ static int ibmvfc_register_channel(struct ibmvfc_host *vhost,
 	LEAVE;
 	return 0;
 
+irq_mapping_failed:
+	irq_dispose_mapping(scrq->irq);
+	scrq->irq = 0;
 irq_failed:
 	do {
 		hcall_rc = plpar_hcall_norets(H_FREE_SUB_CRQ, vdev->unit_address, scrq->cookie);

-- 
2.56.1



