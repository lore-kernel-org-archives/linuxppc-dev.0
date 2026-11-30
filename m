Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991DA606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oujJ3AJY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdbyM5BwXz30VV;
	Tue, 01 Dec 2026 08:00:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=172.234.252.31 arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796072427;
	cv=pass; b=Jtf/arGkgH2ORmcAc+ueQVmgGy6lPQ8dXrHZpjJeZrvp+wIbCgX030G2tSQOFaaD708DQC6fYj1o904Yctu9KojMdGlHqfIDLC1xej/XZ1kCwDgpko9JkwkdRBjfi6VoZPfxPz5hwKXBxuRWaOb0cP+gjELagmNi7Fwq225IoeV9QswiP+57mROGGYSLgzrzlOIsPOi3V9ZBQlxpeDeiSLlxeskN+GCUE1Tge7x3MXH8ysVFPZKxTXHpSiPWW+yUX8ng3/g3FgWVRuscPPNjv/bdKM4D8OlmqqirGvhljiUB3zRtoCJcXEnxGnZhO3uKHuLGgMgi+7PgF1fhQaOn5w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796072427; c=relaxed/relaxed;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=gmg1NiUBvc5gU2nIwTKVSlYD0jYsj9eIOraQ6jwxmn4NImVzisv/j9tNBS5qBBNCTJYnK6B8lpnCH/4cp4lAdS4FiJIJukhc+buYJ+RAMGd6Pfu1gPaJx5dNY5dig307hSilmqlD7WCP8EZc1I3yk+MCl6jRPqZZqeW8z+e3XvGRp1njwI0mL1fKvnfpJ0sAF5iDD+EuzOVnhO7tFlsSHKmBPB7u3zqfVHm9gk1N0OE6uEP8DtvqNKEIXjV+VcYO13P0awLtC2vzl5vZklwVfJexl8+a7ZDUqOBQrRk0TXMpnBkSs652JkiKu+bLxIDFAj+byjXXtc6tn+d0kjHZQw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oujJ3AJY; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oujJ3AJY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=devnull+davemarq.linux.ibm.com@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdbyM0B61z2yLH
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 08:00:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75B284514A;
	Mon, 30 Nov 2026 21:00:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796072425;
	b=DRqpM12ZVPI1SRBXUz1wHCuHvopCB5Yt2rctemV71MsogkTR5RKqub2C9benDmyUGI/p
	 v4jwGbnM5CwJmXTI+nRdkn0mAXmyfM1rBB/x50Kl7MM4xbEKYrJoBq7uSoQvna9eEndzM
	 HlvCgkpaVJLDEHpZ+m08dL5vhkFdtCGbE7RhVFLjd7F8tJsey024+XDRhXeaF1vFQrMsP
	 +RqDxhZaM4v8LhqT3T84GzzRUr4XWg/qvhxgxAMpx2GfQ8/YgrcYmMkULgjss9KqZF+Po
	 +h//1D8lP2gKojbTP+jSG6deqSxEV/avGp6FEMMVdvzS5/SN5dGGdYSXXK6ikfBdMlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796072425;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	b=Anu8cH6ISB9vvKQ+lOWjcnLe9aDjrVqn62g8DE7la5THMfsmZpD1g3d0rPutNWsjAYaN
	 DbicdBPMjXRKt7qo8VU8dpmniGhbtmtkPzw9e1E56dy+jyH4IKqe3TjWc76bdvZHYQt3z
	 KnPQ9kYgNqQv110UFJ+dYLPcCVnEdur/dyUvYG9H0iDL7O76di3vKgtvzagpTxkaFsUSr
	 hRSw12ZnCut/K7wpt9QDox5EeWrQlJpJYzqo/rHez3AjtLgyAcwTmCBGxwFQ9LiADcMZ4
	 njZKRl9v4oR4eYlpYj2ZEJ5FF6sS4Cbez51sPghQrR8IE9inmsVWxSvjA9T+dIk7dsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 392041F00919;
	Mon, 30 Nov 2026 21:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072425;
	bh=tVNJOytWifN6I1+y0Luo515A/FqN5Ih9GKjanGVd58c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oujJ3AJYrC+WxcpWoyLct7qP89Gaaj8gSEYNqbZ6pccgrq6svlFy1IgQ9Greq3XFc
	 FzLpdDXzRq+WRPTsr3Ufun8ijGTLYMku5x2r/AjXNRcIZrd/ipjwyRuVs135i1PgV7
	 yOHoChs2DGJJbWvhPo9revFOv8+9i5jtsCrFerOPehM48KiuSADX4pHz6z36MqU3ZW
	 v0tZdLQ6V3ZUmiEInj6yDTFdpg4D6+uenHpaJP+TJUCHvV73mq7mmT87VlXcaJtnHu
	 xsQ+h6/XB45ix97kWNRo395+o50lP6lS+jQpgRRF4/AqwQHPOldbf8CrtBhgeOmoHx
	 vWUH3I2srDAIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 43B1C4EA0E;
	Mon, 30 Nov 2026 21:00:05 +0000 (UTC)
From: Dave Marquardt via B4 Relay <devnull+davemarq.linux.ibm.com@kernel.org>
Date: Mon, 30 Nov 2026 15:00:09 -0600
Subject: [PATCH v20 08/13] scsi: ibmvfc: add FPIN extended flag and async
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
Message-Id: <20261130-ibmvfc-fpin-support-v20-8-50beb6e4b62a@linux.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796072403; l=1878;
 i=davemarq@linux.ibm.com; s=20260216; h=from:subject:message-id;
 bh=ExqixlvvA86lyXEcBnXxlhcM+a5JReZNm1VDambrNMU=;
 b=g1hKWV5/pJnbjFVESU3UJvv/vYwu7E3PwwKoa6XCXdnMB5dxa3rVSgD//jnWnmo1w2J5Nsu9e
 N4BNpQIDZtJA4o2b8gqM/+a1AqT9EqRJ4c5+zn9e0FqPiKKsQrib+HJ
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



