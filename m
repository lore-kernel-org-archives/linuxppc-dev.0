Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CCE606A330
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/57BLhp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdbyH048Jz30Vv;
	Tue, 01 Dec 2026 08:00:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=172.105.4.254 arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796072422;
	cv=pass; b=WWejGFjDNmI1y1IPx8FwiQLwa8LOLvqzwsrUJfKdTbbHErc3B2ZS0qSep7ISdUncQlgx+gGuqpUlMRRvPpSPvUsmM6u50SrDE4DBQDSWcKFSOI/eBgQ5/c3cygOj9Prpa6A1uTpT9hUG2YCKxmxot2lbu5g/EM8myD78PeLgvQsHhHoly0/AaqrGHwLB4t14Clhx05r4RZHM8BJk04wTaV7zJs+YJU8ARysLJc0sabeuC0eKmUja9zYneQO+pZQT+FNX0D8Ni4L3e62D8qeZXhrtUpJvDq7Ols3x5dDZO30p7BGEbqMCb0Nn4cUZ3I7DZmT2axqMec968AgTOiUcFg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796072422; c=relaxed/relaxed;
	bh=PkDHZT3uXNUY1UIR7AM2cdqdtp1pCRu0dgqe7DjmOzY=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=VJSevuogcQIdGtl0DB/iiiHxmhs4FJe8XWOpXbAxAn9q24/mf6CkTTlMapUpyRWHXpB0VcD4S/uMUptsiTPQYcQzhAGMeuVR4ejyLQipP0wONvmvsTVkkvaGGXZts98vTE97+yu/CZYLBk8/rjPaIFHre8ss8VCtHkZe394YZVIvzQ7knOdrjDot6PO4pG1oUUlsoSs3mNKtnezUvpdxTIeU3tpO1eIoKuFcPeRFeb5VxjvvzzXT0ftKYValhgPhsyv6MzckhRuxd+ShQ/sgIKUL43XMiOZvQcJN8Wu3bKfQALVy4qGA1WQGE4ykPsT37u+jw5Q7B8N1xJ/NCnsN6Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/57BLhp; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/57BLhp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdbyD5l7pz2xf8
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:00:20 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69C7C61207;
	Mon, 30 Nov 2026 21:00:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796072417;
	b=oOn+t91Edw7aRJN9Zg0px7QOZ9e+RC3iqPl8VLCA/OGuSnvy3gzdfaW6LNGJHrRcJTTF
	 VSciVBxzigqsJDOqjAYIeFf2CGXek3/YBdjDCmG857ijEMiwzaxdVqErs0c5JfuzSiNu2
	 BbUw6Uu5PMYUGh7pZqFCma5FU/eavqKoDiUkOEvHDHl3D3Af7mGPQff+DZADuNALzHE/o
	 /9idu2ezAcybkSWb/hdwApKmWzk5ZgzS20MuoM4FaxFAC/b3+4PPopU9+9y7sbjxYEPwA
	 gf+stT1cnyIvfals/dm2Y9Tm2RIthH/1xOcBfzvrSQslH8QIs+QHTscU4rPLWggTbgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796072417;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PkDHZT3uXNUY1UIR7AM2cdqdtp1pCRu0dgqe7DjmOzY=;
	b=wBPWP8jRlxNZcRqUdL15DyueKJ1OmKlgszzmKSbdrjS5G9hw2TygYJejcn4+clhfzvL3
	 +M4BdROOoTdOhlUP4ddSi9s5dHtDq+ZrP9iJY5nqEGLfIqkcTvT6sNrnaqk0+6Q3pnBpO
	 y1G+94k+vZUfjv9OMFNcIzlx3pd8bWAvMoI8aveqwM281jodazOZUwa7jUlBaMRjHu6xM
	 ++OFE7YWYLX8zVawQ6HTCiueI/voNtaCVo+mI9Ax0/Dadt0W0GvwoCQvXkkwjPjWsmY3V
	 mxWcVu9TnCNqSsSSeg0Cd0UEdGdQ0R2KL9DDpwYD1I1OzKno3yYYIZeT+3i1wVKtdDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CE051F00896;
	Mon, 30 Nov 2026 21:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072417;
	bh=PkDHZT3uXNUY1UIR7AM2cdqdtp1pCRu0dgqe7DjmOzY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P/57BLhp7r5Nzbdaiqj45umGEFWWzFhA/itgSZMMl3bZGgwxor+ncNExYX8o1K81A
	 m2OT+L6FWxcRVOwcnFPCA5KpThBEEykNVq4/1xEMxx1k1DQuSFYGjZxaR87eZt0XvS
	 eEwfwBGC9rLUXtyZBg2Tg7LYw0SJYttkTTcic8RZxkAEkPxzJ5yUuTdBY3lWHoJaNJ
	 MsSFPWIAKkUWuLSWrgaCV7xtca3s9h89lIutvQ71VdmY3JjveVWLLW5mcsfLZAmVF7
	 4+IJ36MN4RfjzrZ+nv5bnDyZ8retyZcKi4WP1h7CABzcyHeMZSOk6IUvzfUlaeLpFi
	 9ngHoJmMfefSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D00D34EA02;
	Mon, 30 Nov 2026 21:00:04 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Mon, 30 Nov 2026 15:00:06 -0600
Subject: [PATCH v20 05/13] scsi: ibmvfc: fix resource leaks on partial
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
Message-Id: <20261130-ibmvfc-fpin-support-v20-5-50beb6e4b62a@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796072403; l=2870;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=H+NDG6z+QOVCJEeaKhtnUXswDgE5r9mLQX+AZqOwgCY=;
 b=X8usLHBC8ul5Twke+AU/mn+cD1K6H5+903V/ik7QQg9GAKsk9CtxNjTMGWL0eJMj7uqlqFlAD
 FY384QoU0saAMM3pe7eSfu6g+ub3u6l8WcxXF39yQFPaItt12mTgI0d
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



