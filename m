Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84C0606A696
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI+BjaO+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfl9Z0P9Gz3bsP;
	Thu, 03 Dec 2026 04:29:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796232545;
	cv=pass; b=RUHtMHs4mrkxiHlXgqU7zTKw6vG+vfy5dvAI87JeFoYmXGB/SX6L5yWJorFXRbmYKsG6YOyOjamVyNVxci40zqEd4F5HoJypFkI/yMcFdXZzMgPCQu7hrtpG2Isa8/bLJtBphh0lc985SK1L1H5kV1tOmtLBMjDDCGMqBkaG12Ukw8+0fpkP6ejUWWYOyjdvJeeP17bhu8EeWW9k55Mt5cK4X5fUZjF9uNc/hsmEebrezID3/+jdCOPzQMq+F2eb0WYkE5E3skGM5r0TKjRGsiRzeuCwG77ytuf0IlRFFXE/CW96Ag4wkAcD0tvG0Xvt9HIJ+tW0LVQPBBgpw0PmKQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796232545; c=relaxed/relaxed;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=cYQRLiNKIRXGxZalgk2bItGbGHsesuPLMFtvCtRZlruccziyXCdIcEuwjtpzl3W6nu11Z+HkqsWiaNi2gzPoHm4tMcvnCm9VcdeETGgtWCt18PF5i2e2vgP6Z3NHee64pW32+JPsucRAKc6sY6AzehZMs5Yh7rKjlnx/ZI6pA5DCfrZhnmoOnVUeeESDu/v/51z53zUfRwvPHPyZWLBRPexFa7sw2HLKF6tpfJEiVqd+dZ6tyYFKYjs5H1dNKy12TR3ttNCHtWXOkt37E9Lg7iuwR4BEA7Fac+txzm3kkowrnm8WexbrvjD72Ap0dsdlAfQp7l/BGcV0fYd5GmoLHw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI+BjaO+; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI+BjaO+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfl9W52Xxz3bpW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:29:03 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA6FB601E1;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232539;
	b=1cqrbDHGgj3Hwiztk9gb7VyGAKtifc4hjHuLW2b22ysD5XcjrMuRpdeZlMdp6LMVe6ed
	 L0ppiK/h7JBYokDdJBD11YLkpUVWYjf/BQEoLD67xSS7Mp6CZU6m166eWa21RBsB0C0Fn
	 A40JrVONhF8Fi9zDCbA+sURfLPORvnOhuKvG4C00rjRlpFxL9A2UkdW+l78lIVA1/xHAn
	 VsAr7OGv3jAZ1aKCD36vXMw7WCW5Zn1GrBBcCJEoLcLG/j7RQqBZiqUb/fTFB6NedXS+r
	 WVdEC7ziYC+7bQRfZRy5KjA8fxPEADyPTurDNEAHmSTdW3JYS4WsfiWXKTNSrW1O/bQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	b=fjJeyO8WlgTWzLHHPCYHX4kNeA0KHwYMhJTZfp7ikUkZfgT94edcz2zfIyqmYotcJVlc
	 Ab8BVbklD7CXyASwjkfXdzHxVW/YMSdJJFg73GC85VQSVN6Eu3DaINZODnfhq33YnKy36
	 2dQADOXvQKwQxk7eF3p58D3XrZyG/ZoYXLn/wl2knHr0kptoZCANaM6HRz6JCv61asHuX
	 JZE0b179gMF22NiQol2d3jZEt+BpSyLO0nDQJO7KMDwOtj8qI9eJKmF0yyrBEWxUQQkpO
	 /5EQ+PxEkhS+ghr6l0v3aTVbpjMu6BjJRDIVetOu7bdfRGj7fMBB03OlG/crdgtxRnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03BEA1F00896;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232539;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cI+BjaO+OWyoNxvoQVnOB4f4s4r39F0R8Y20PbuMOLOIdMGOTsoDuU++BlqstxF36
	 72hQhQoyWdxg8OHMOnVD3B72fI2vYtNcEBO/SZrUc/RtjX8FV1igX0yG42CwYRiM4V
	 RzKp+dgb6agtQYQfM/4HtNPdqyp8P5UTpE139QMZLWR+uTKArwiUlUiKAYnmXj+d1X
	 SjTtNnqabeKs82rNTUDmZ/9S9JITzT0aYS5F0Lc5ExvAQR9afMd4prRrvG6RClWstD
	 cOiZdfvCBIWzxIUVOTdHXbFqOfe/n8OG67eJbgg7zBC+zXYtgluk8hDBm50bSzUTvZ
	 TTqlI7P4QUQ1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85B784F545;
	Wed,  2 Dec 2026 17:28:58 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Wed, 02 Dec 2026 11:28:55 -0600
Subject: [PATCH v21 01/13] scsi: ibmvfc: fix IRQ leak and guard deregister
 on channel reg failure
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
Message-Id: <20261202-ibmvfc-fpin-support-v21-1-f678de2c7bb4@linux.ibm.com>
References: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
In-Reply-To: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232537; l=1858;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=PqpeaGjATK20+p1RuPooqclbYqoknJZAm1YZ2mnXXO8=;
 b=Rf7OO9INOLr4kZ/QqEc+9njhn+ExwtxamEbETLUu9ajvNB6LvU9H5Woy+Yrpz7CgnLfY9l4TJ
 IR3fIWJshHYA/9lklr5yimPqqzxW3O73fdgrCppmuJNmjCzziIPY4ON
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

If request_irq() fails during ibmvfc_register_channel(), the error path
disposes of the IRQ mapping via irq_dispose_mapping() but leaves scrq->irq
populated with the stale virq number. A subsequent call to
ibmvfc_deregister_channel() during teardown or reset cleanup then
unconditionally invokes free_irq() and irq_dispose_mapping() on the stale
IRQ descriptor, triggering kernel warnings.

Fix this by:
1. Explicitly setting scrq->irq to 0 after irq_dispose_mapping() in the
   ibmvfc_register_channel() error path.
2. Guarding free_irq() and irq_dispose_mapping() with a check for scrq->irq
   in ibmvfc_deregister_channel() so unmapped or unregistered queues are
   safely skipped.

Fixes: 39e461fddff0 ("scsi: ibmvfc: Map/request irq and register Sub-CRQ interrupt handler")
Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
Acked-by: Tyrel Datwyler <tyreld@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc-core.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc-core.c b/drivers/scsi/ibmvscsi/ibmvfc-core.c
index 0b154e07299c..7818838669ae 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc-core.c
+++ b/drivers/scsi/ibmvscsi/ibmvfc-core.c
@@ -6435,6 +6435,7 @@ static int ibmvfc_register_channel(struct ibmvfc_host *vhost,
 	if (rc) {
 		dev_err(dev, "Couldn't register sub-crq[%d] irq\n", index);
 		irq_dispose_mapping(scrq->irq);
+		scrq->irq = 0;
 		goto irq_failed;
 	}
 
@@ -6463,9 +6464,11 @@ static void ibmvfc_deregister_channel(struct ibmvfc_host *vhost,
 
 	ENTER;
 
-	free_irq(scrq->irq, scrq);
-	irq_dispose_mapping(scrq->irq);
-	scrq->irq = 0;
+	if (scrq->irq) {
+		free_irq(scrq->irq, scrq);
+		irq_dispose_mapping(scrq->irq);
+		scrq->irq = 0;
+	}
 
 	do {
 		rc = plpar_hcall_norets(H_FREE_SUB_CRQ, vdev->unit_address,

-- 
2.56.1



