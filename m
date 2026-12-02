Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C045606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLPrbuBd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfl9k0grDz3cGb;
	Thu, 03 Dec 2026 04:29:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796232554;
	cv=pass; b=PI6GYfRrBs7vHtyO8hYQ5710mG2MiVu/1y1dPeg0ia7uF0UmTc4wTH/hvw3djGulM1zofUC+ui8VuOUFk5/wUxiDNYJvuDTfZYmMpaOKzaP5SsxNcrj+FZU6o4oKn2kZEDB+gQqLw0Wa2f3bJ8ongIAs6uc1gTNuvCm905bKLKQdlipVVxVgAcQ6SSFYljZhNKedB5bgvTgWSh5PRUjnpGVfWQBIPaybNKr7i9tFCqj8A+It6eMD0OaM/tB+ihGAkcw+z3FExS8HNRfYpcB4octZNpQVDzY7AELFKn5MXRhwQUba1WkkVmCeaX/Be4nf8uLYha6CzfpYgm2vD2MYHg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796232554; c=relaxed/relaxed;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=M7ai6vE6lVtlPSlq8kiviq10VfzzNekwWnVfXrsK+7qfIWPQgMlSuBSceEmRpt2FFWjg0hK5mTyrpdRasWu6Jnmlwd8ieEvbyVDftj8DSt8vqEZ5jeUvGneoY1qX21RJv44kIIYbiqsyc3ZA1q/zfTYjykrE1UNsi/T+/wW7VhF5Gse+ExC8UQAzU0Ch530XrjG7HzYzQiDP7ieI8j60876katIL7sKQn4TzlZjguYcvsEjJKz1GtBLY61JJAagSKI6sICvK1cOaxODp+dV+wpJZSATTgVCEW/LbzXmaJgFlfUcI95nJK8/P5KDMwjBgarORx/06XiOlCkr9L6+FKQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLPrbuBd; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLPrbuBd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfl9f4288z3cCK
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:29:10 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A091761871;
	Wed,  2 Dec 2026 17:29:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232548;
	b=y9WFUkb8brlDQ/BFwlfhpdJTbj4EkjR4I55Y9tNBGlp3KrZyamWj9qVk/DalFDNbeA1c
	 nMzgVCj1EtzxqGPWiYL0xuW8d0N5b9WR6nzy0pldBl+tMXuQtz/d28AiY65MyqRbcaTCK
	 9+ri30rMqNEgwUJ6646RpB1u9Do3f7MxesBGMoLtQN0lH9X/O16gDqOfoTOLeqaPsEpoJ
	 WUCYDgq7Op3TN0KQW/wFMQ9jlmC+vStwgeIPSgtTiHrYh9TaJ2BizXNJhMWBvwt42W82o
	 m2kfeDcNOOJHryu53pBqxmcOfREVRX+bkPQd5CHxySGDlA41mtH24y3XE+ATPLP431w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232548;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	b=cQ7PZYRxvFWvIYATN5AxuMogmVXOFkpGbZTzyfO8a91SBG40kFpO1BoE9s3eAFQ19oMk
	 F01ZsBctNBKhALkqVyfB602iCR+r3i0h69rwSeNovF69JPxoDy9qh7kA2IdORF/PF+d55
	 /JOoBkowcb2ccAc+fW3os5ydqYfWgSsVlPfLxyFVXdBoPlEtot6VQuhEH4265nezu5CJh
	 84+eCO0GH80/yCDqkLYbnFV/zjSq/+OzDLCVgDPkrzmUN/juPFlDDlX4Cifv8a21ukJDA
	 nMC2bxICmoOcO8U3Ebd4Vq7yDiC89JmQOBKDKLuoSQBCVBVYpnzamgWwfRyCXuuJj1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 257351F00933;
	Wed,  2 Dec 2026 17:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232548;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hLPrbuBdSeBf9fqzwz+N+u0V+UbcEdkf0bIiyEIG4a7DyBAMhQ0tErRpZ9AkYWBFX
	 q5SV+UFk9xnDoKLYvNVjht/tLsZ7NWtIGpiZGcwpp+/VuTvAMzlwyFGgVr8ATtZG5l
	 JtKui0rnPV6uXCJHcI8lUMplZrdccLwHtYn/12+4DD2zqQ8Nw/cA6hULY/F60w7008
	 fR4cZaQWkQUYRXNPSVfojP2r5O2FfyWImm5hRD1ycvA3fm3btjJytQi2IU5YPe0l1/
	 3gIgxhN9FH4LLeM11rfaID9P91mm3LgOrFbjF00kaQp27npcLeDNi6XAm4+otIKW0C
	 hqlamfpLTY2NQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9BEE4F56F;
	Wed,  2 Dec 2026 17:28:59 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Wed, 02 Dec 2026 11:29:02 -0600
Subject: [PATCH v21 08/13] scsi: ibmvfc: add FPIN extended flag and async
 sub-CRQ queue handle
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
Message-Id: <20261202-ibmvfc-fpin-support-v21-8-f678de2c7bb4@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232537; l=1878;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=ExqixlvvA86lyXEcBnXxlhcM+a5JReZNm1VDambrNMU=;
 b=xwxPmjSxjRqhkuTMgmHGbqwti6dlXGUTtdhP9r/TwA1i7g1aEI456NT8vNqkDr//kd5bFdtx2
 k9TtgNfK4VGALK1uGlKTn3x4qy5BZKMzNvEluF3Q4zeRQ2XGAkiLJ6m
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

Add IBMVFC_ASYNC_IS_FPIN_EXT flag bit (0x02) to ibmvfc_async_sub_crq.flags
to distinguish extended FPIN events from standard ones.

Add async_scrqs field of type ibmvfc_channels to ibmvfc_host to hold the
channel set for the asynchronous sub-CRQ, alongside the existing scsi_scrqs
and nvme_scrqs channels. This uses the same ibmvfc_channels infrastructure
as the SCSI and NVMe channel queues.

Add IBMVFC_ASYNC_SUB_CRQ_FMT to enum ibmvfc_msg_fmt and a corresponding
async_scrq pointer to union ibmvfc_msgs to support the new async sub-CRQ
message format.

Signed-off-by: Dave Marquardt <davemarq@linux.ibm.com>
Signed-off-by: Tyrel Datwyler <tyreld@linux.ibm.com>
---
 drivers/scsi/ibmvscsi/ibmvfc.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/scsi/ibmvscsi/ibmvfc.h b/drivers/scsi/ibmvscsi/ibmvfc.h
index 3fffd2db8ef5..2ecd60138d58 100644
--- a/drivers/scsi/ibmvscsi/ibmvfc.h
+++ b/drivers/scsi/ibmvscsi/ibmvfc.h
@@ -773,6 +773,7 @@ struct ibmvfc_async_sub_crq {
 	volatile u8 valid;
 	u8 flags;
 #define IBMVFC_ASYNC_ID_IS_ASSOC_ID	0x01
+#define IBMVFC_ASYNC_IS_FPIN_EXT	0x02
 	u8 link_state;
 	u8 fpin_status;
 	__be16 event;
@@ -893,6 +894,7 @@ enum ibmvfc_msg_fmt {
 	IBMVFC_CRQ_FMT = 0,
 	IBMVFC_ASYNC_FMT,
 	IBMVFC_SUB_CRQ_FMT,
+	IBMVFC_ASYNC_SUB_CRQ_FMT,
 };
 
 union ibmvfc_msgs {
@@ -900,6 +902,7 @@ union ibmvfc_msgs {
 	struct ibmvfc_crq *crq;
 	struct ibmvfc_async_crq *async;
 	struct ibmvfc_sub_crq *scrq;
+	struct ibmvfc_async_sub_crq *async_scrq;
 };
 
 struct ibmvfc_queue {
@@ -992,6 +995,7 @@ struct ibmvfc_host {
 	struct ibmvfc_queue async_crq;
 	struct ibmvfc_channels scsi_scrqs;
 	struct ibmvfc_channels nvme_scrqs;
+	struct ibmvfc_channels async_scrqs;
 	struct ibmvfc_npiv_login login_info;
 	union ibmvfc_npiv_login_data *login_buf;
 	dma_addr_t login_buf_dma;

-- 
2.56.1



