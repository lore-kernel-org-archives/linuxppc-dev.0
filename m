Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19622606A32A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XY5/4zBw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdby22Jvbz2xQr;
	Tue, 01 Dec 2026 08:00:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=172.234.252.31 arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796072410;
	cv=pass; b=G+EhWMBUtcLc6NTmsIALjwULiIpMLbs8fRlf4wmsGJzvryAvYmioruaE2xiVM6mJF2cYwjn3GzfXRo94CyaZqvqHpUUbBUf8t9Vs4eiEL6zECwB56jW2PHmek+YIuuSFyuhItpwqBAG0h2M5d1PMHS1Hx71x7phTRMTQqFDe6LHzEuIHalP3Z9gdb3ViPTWe0i4J0sIgnn4W3cogxQwpL4/vuxqY4gBMzGbNpUW18u6WuBBoUfVE0V847hs9NRGymKdzLmKxv19YxT2AZHVaUT7thC7Mh0ynXy1kos75XhuUThbNmnhi+14uUEQA/e9Vc4/8TO5w1rrQc/AIxovIaw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796072410; c=relaxed/relaxed;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=hk6ep66HsamR9RFEnRFBhvDCt5SPUfnsKvcFWPgFDSeeiW0Of53riDwRnimgLtmQfJAwDWXfSNpzyiM5h2F39x7mYMILUZoNsmHVZEm9xgCqwA2C1zC3xvHFuiSxtJsS0awKg2F/aj2E5VQ3hTHLVB2fQO7Q2lL8NtuuXC3mRTGXDU7Dso39thEWeDR/FVZn9aUqUoebwrkZeyMJX/F9qMRW5uuMbLalDNgQeRUIWEnnBPsiLiYzf/KelOdTa/WhrzhBdwB0FpWoCIgC1l8J5UdFZU6bejkEa4iqeko6ICaLlFkfvVjEcKE4TXBkiC20cvaNpNQ8UddPXG9oaQCwjw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XY5/4zBw; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XY5/4zBw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdby13Jjfz2xMt
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:00:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 14249432BC;
	Mon, 30 Nov 2026 21:00:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796072407;
	b=WppvVFyPB8Pc955hj3Cy4rqdBcxAU7ythwZYf403z4FVKSnshY7eTpfCnuzCZBDqGWWq
	 gRgJDqrjihGfRKm5Z9I3rRzIm34IVpTqWiQCKBvY759BZB8C2MTDzh1FnlDyiQGGG6kyr
	 nq0OP3BmUJfhBV5TqylZ5WNtdHJuuhy3z7zKR8kUMOliwzRkgv4BJM+3gpRyNPXLSrSfj
	 qym5hrFjI8hCaI/Fd+D+ZXlLo49uCcizq/aArg2Ntj8DJXuzCSYqsuixbBfjWsJNb2Pu3
	 ucw4qZbYWxVA9k48+elHpbCzaGZxMy8D+l2GkumqJvBJCpGqCDTfHwnqQq6rxwnNa0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796072407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	b=cAxOtFxdD9RtdNavfkPz/S3ZcLefoZKgctMkp8J6iJt2BnRwVe8qamw/BHLHIN+tIlYE
	 ZK2q4/pxnXS5JX7hO3sOUoZ36csJZbDxwLho+J4d8qHLtwhKegIbYnq0wICuoNY+V7Pfx
	 DARk8PJ06TkuQxitz8MzkGxsHh8LzRqKYpYGUxT52TGkxAkyB8o1XwpI2PY1YPma86AwM
	 owpVjG9Hvjfh8IIHxcNP18fsTSOwF1UmaY3zjiADtnmcGfX1CZhn3rBLuscKGA6sAVXtP
	 OhlkalZuZKu4V+T2iRRDOpMU1laFz9PDWCqxQ9aE0RxHCKEC/Q4pmh2pC4Jr/sz3Iug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFBFF1F00896;
	Mon, 30 Nov 2026 21:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072406;
	bh=w93tgPAkaYGpKCa/6Qi2zJUsOmOFFOeG4jS9sVRN8xg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XY5/4zBwg5iQWCpSyVjy33i4pmYvHOhJrRb9pKtpapQzy2S7m2uGZGtJTopmU05Au
	 tWBA5Rft16ld+Kc//Z9NW+I4YOGi/oYiJPWf+m6XjCQrUmt8EK9+OCi6ahvwBocWco
	 uC7M8Y/R5bcLqpGifQv47NEAf9YR7aR7Gvgon7bieXrLgoeYwdbl2tgpMKr/tTXlfJ
	 6CwFj9BaDKSKJuuDyvz/0xB5mO6WdqmwOVUfEAgcXw5hTlOpH4CBfJCbbwUADSOfi0
	 +84cTuHHExZxgLMlI6vP3tPkDL17NHESX0e79zn4B6KLIGEKUtfs1kalQvismwOXSb
	 vVPqp/ZK/gCvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 46F634E9ED;
	Mon, 30 Nov 2026 21:00:04 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Mon, 30 Nov 2026 15:00:02 -0600
Subject: [PATCH v20 01/13] scsi: ibmvfc: fix IRQ leak and guard deregister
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
Message-Id: <20261130-ibmvfc-fpin-support-v20-1-50beb6e4b62a@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796072403; l=1858;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=PqpeaGjATK20+p1RuPooqclbYqoknJZAm1YZ2mnXXO8=;
 b=0I/y6cGFEaLtLcbFP4HqrHcuihVm6t24cqJM0oQLc1I1YIS3Y8YU350YEmpEIjVnoTiJeEkqt
 zZzEzwQiOtOAVlpdXeTpZJZ4AsfpLH4vVBpr1qbPS857augYEBXo0MV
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



