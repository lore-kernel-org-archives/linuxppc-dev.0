Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01993606A696
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFCqRyIT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfl9Z2JXKz3bsm;
	Thu, 03 Dec 2026 04:29:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796232546;
	cv=pass; b=lBZ17SUedU6i1akGDmr0FLpiROc3c/Ayg0EJ1oh2J2mePYnTmsWXivZ2RVguxAR7t/lSN9SAgggKxaKtvotPg+5WGPz9jWwYeM7WM7V/HezypqLL0fOZzrceKQqIV+pWqsvjDM+c37dGdCi9VazztAawDiCO5az5cUaNsvZD7nyY3Vn834HfSukqK6m8LCPVNciilLPqEO5dLVQtxUmFHTkHzBVHddrvo/ht4KoFCAQqBCD9rJEG2AWieZmYA57WureFWzl7eCX0Rg4zUcqWKqm8JZJarCzydS0GqBmfOEGnAiTtRMqdnt24hAoXSq7t2VCaUNUlGvGSG6AAzVpJZg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796232546; c=relaxed/relaxed;
	bh=PkDHZT3uXNUY1UIR7AM2cdqdtp1pCRu0dgqe7DjmOzY=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=PV0+0lNg0wO79E/mPCXwgszTUTQaYOlFO40UyJqh/LVRTceg0TbWwvu/1CwOSt91UJ+7S7MIGQxqD9QqpCnFbIQt5WShP2jJUCeFKt5m0Vk25MD9rtG9UI1gqh1o+qLQyI9Kzo8tiMWb6IRFmEoWB83Nb7AlRZSiksgGdXkFAju7ZwZzT3VzY2+IO00jSmqwCuiR1aqG2sXuNHqcFVB/Dsa3J/ixIS2T+V8L0p/ZFTmiX7dfAhofInz552IxSbgvJd9GNeemhV9Bnx/8rQ0QdZ3OMO0FoVB1zpBZg09Z3tx2m4Mgmwva/obnTf7eXcGcs/aPHR8s9FjGWUJgo6RFKw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFCqRyIT; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFCqRyIT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfl9W4rySz3bpS
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:29:03 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB2D143584;
	Wed,  2 Dec 2026 17:29:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232541;
	b=BuQNM0TsHqUWGLYRMszZoau2RIJRCoT8pECJxjovXxcWMj+dTfwqbklARdS+VDbPqGpT
	 VcFdANT/b30nzzQHsRHbRoOVL+g0ydELOxn9/VPIp6uWBQBcOGtes1tqeY8Rx8BS3S2Er
	 rOeNuj8CqwxkM350i/IgT82UqdC0NaYG0oISLzvn0frSnhDlPkFt305uyNhifpKULgSNI
	 +EXQ5X0Y/n1229LpFZjp9TDwgIDRWfAGbaLXHypkij4iKCqr8ZHkJzHEv/74+aEnmB6F5
	 pSRvx2FjMxGQg64NFEScyIcR1jlmcA2K3QvDo+CFm88nP1tyIw4DMt2UX0bBAN7MXAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232541;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PkDHZT3uXNUY1UIR7AM2cdqdtp1pCRu0dgqe7DjmOzY=;
	b=bG+1QpPQLhuWgBo3r1Xgb+6LDeMbxbN26M92MBtU55ua1ECxWCquU3DIUyKSzy2fAIDi
	 zRvJ7m9onFMkkT4UYyMm7v5KPSyEK2MFGrY9pwHd7Q7xRjFuVS2dH85jd+qdvGPwQXtJx
	 HVfiV1r1uVhKGoPOfP5yn6VMEGikch7/2SnhJJfVcf3q00kuvUvhSFbYXtN1GT3b3fdXY
	 yjse5dVBZJ9I8/x3jf1wMxw3wkukeRXZ871LN3MkJXIJF/pFjbuz9JzylzvsgkE8u3p0Z
	 qLmeTPkNZ3yM+GDieWfshyEZtP4y1dzKeey3lYVTaFxjj3b2P2ozmydpS5DKg7fll7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29B591F0089B;
	Wed,  2 Dec 2026 17:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232541;
	bh=PkDHZT3uXNUY1UIR7AM2cdqdtp1pCRu0dgqe7DjmOzY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WFCqRyITbcD67xaL0hmy10FdO6Wrws5RlOQTWQ5HYfWf/kb/Cl/LGtGZp7WkZx1iK
	 KmfOHPk/ZCqSi8oSZjR9jmiXZOGtN4A7SoPMRz/LvC+fiVN8lVUopMph7q4HshB9X4
	 whIcaI0qOOLosJRpvY6+upNz3FK3ZmhR1DbBCYEn43P+dUQSWTTI3yqqdZZX6H1aXH
	 X1KjzXrsVeaP8RhmVCnPXksENrqyBDmSd1aAoQKjQa599NKuEH3Y5janOVU6Nxe5pf
	 KwX08f5YGAR/qq7btDu56/qY5UorcWCtjjZys2ilChWBnSJUT9MRNDG/mDNXwH7DOi
	 EGITU4+ABMDJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E0294F563;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Wed, 02 Dec 2026 11:28:59 -0600
Subject: [PATCH v21 05/13] scsi: ibmvfc: fix resource leaks on partial
 queue allocation failure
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
Message-Id: <20261202-ibmvfc-fpin-support-v21-5-f678de2c7bb4@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232537; l=2870;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=H+NDG6z+QOVCJEeaKhtnUXswDgE5r9mLQX+AZqOwgCY=;
 b=2OniZEcOflzX4pxHFopivJtxiH0fxucXeNqkYtg/pcf0ZtsNAQbDFdOoab4tCDy1cPMAUgnfF
 Jt5+8GvljDIBjktA1Y+nxQiXPBCzJgJdWQr1dHi5rnRAIs3clCl68i7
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

ibmvfc_alloc_queue() leaks the event pool on both failure paths
after ibmvfc_init_event_pool() succeeds: neither the
get_zeroed_page() failure path nor the dma_mapping_error() failure
path calls ibmvfc_free_event_pool(). No caller compensates, since
ibmvfc_init_crq() returns immediately on ibmvfc_alloc_queue()
failure, ibmvfc_alloc_channels() only unwinds previously succeeded
queues, and ibmvfc_alloc_mem() jumps to a label that does not free
the failed queue. Add ibmvfc_free_event_pool() calls on both error
paths in ibmvfc_alloc_queue() to close the leak.

ibmvfc_free_queue() also unconditionally calls dma_unmap_single()
and free_page(), even if the message page was never allocated. In
that case msgs.handle and msg_token are both zero/NULL, and calling
dma_unmap_single() with address 0 is unsafe on many architectures.
Guard dma_unmap_single() and free_page() together under a
msgs.handle check.

ibmvfc_alloc_queue() releases everything it allocated when it
fails, so a queue it failed to allocate must not be passed to
ibmvfc_free_queue(): ibmvfc_free_event_pool() does not reset the
pool size or pointers, so the stale values would be used again. No
caller does this.

Fixes: 003d91a1393d ("scsi: ibmvfc: Init/free event pool during queue allocation/free")
Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc-core.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc-core.c b/drivers/scsi/ibmvscsi/ibmvfc-core.c
index 77c685f6f959..e04c80050b98 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc-core.c
+++ b/drivers/scsi/ibmvscsi/ibmvfc-core.c
@@ -914,9 +914,11 @@ static void ibmvfc_free_queue(struct ibmvfc_host *vhost,
 {
 	struct device *dev = vhost->dev;
 
-	dma_unmap_single(dev, queue->msg_token, PAGE_SIZE, DMA_BIDIRECTIONAL);
-	free_page((unsigned long)queue->msgs.handle);
-	queue->msgs.handle = NULL;
+	if (queue->msgs.handle) {
+		dma_unmap_single(dev, queue->msg_token, PAGE_SIZE, DMA_BIDIRECTIONAL);
+		free_page((unsigned long)queue->msgs.handle);
+		queue->msgs.handle = NULL;
+	}
 
 	ibmvfc_free_event_pool(vhost, queue);
 }
@@ -6303,8 +6305,10 @@ static int ibmvfc_alloc_queue(struct ibmvfc_host *vhost,
 	}
 
 	queue->msgs.handle = (void *)get_zeroed_page(GFP_KERNEL);
-	if (!queue->msgs.handle)
+	if (!queue->msgs.handle) {
+		ibmvfc_free_event_pool(vhost, queue);
 		return -ENOMEM;
+	}
 
 	queue->msg_token = dma_map_single(dev, queue->msgs.handle, PAGE_SIZE,
 					  DMA_BIDIRECTIONAL);
@@ -6312,6 +6316,7 @@ static int ibmvfc_alloc_queue(struct ibmvfc_host *vhost,
 	if (dma_mapping_error(dev, queue->msg_token)) {
 		free_page((unsigned long)queue->msgs.handle);
 		queue->msgs.handle = NULL;
+		ibmvfc_free_event_pool(vhost, queue);
 		return -ENOMEM;
 	}
 

-- 
2.56.1



