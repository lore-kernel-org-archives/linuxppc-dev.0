Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DA4606A32F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h9tZlUDx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jntf23GTcz2ySS;
	Mon, 14 Dec 2026 19:30:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797237002;
	cv=none; b=IVOlQPS+dvCtnNurlpdEi1HyX2xgtrPfQZ/+q86Qs58S8jgxm3C8FKVjzZbOOQQvn8yma97tj4oTXK2bQ2Egx/BdFDmME3DbCbwLZMNREcLWOtea4jFQjGzOwqiyybw2BIK/IkuF48KRWc9Hiib5XSTPNVSZkLM1h/5VFXakWw/KVW/TrN6YB9mpfGnlxYludEaMiHwIEpgJvacMmTwuSWESt0dn8rQx5Q0sb+jnhgAPen10zIuZ0fdtW7xK/7+oD7/lnrj/02xImtZMM1UHIvwxlImZitnkZka90BBaKI/+t4Vlbv3JCTPLB7b2Pl6BEhFIm6tXf/SUx2HFqXHZAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797237002; c=relaxed/relaxed;
	bh=PsBW5XUaYv/mCixI0zBjwYJEQdiKtPwrpXi7oQmFYlY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Y6ALeCD7FNRucpOA4ZoLpiGZhoabYpOJ9fvPNYfbaRONNuvnNADsSSoCdjxmTReVaSMm5F+PLvBjxkrMAX+BRSbHYHy756iNS+L76soF2B77mnSJ/04HakuNFh6njeYWayBhTsWL/jCTwM4XPIySrK3M2wOZ8ReNC2LEVLxD7gWPjGzFB5MbARnQcda2ccli3SrbAzGVn1Nd1WUjJlNrf8L0HpaFO5eDsi/Hj87PrgNnJ+hWO1vt9wUQW41pbiFqYsJdlZppMPBNSFCMJ0wh/yuWsP3gyBnPxBmQ0GqfMJugOXNX0A833aznBK/MnQDSQp4mI5aGlTeH1650Hpc2Qg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h9tZlUDx; dkim-atps=neutral; spf=pass (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h9tZlUDx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=45.254.49.198; helo=mail-m49198.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jntdy6cxhz2yHD
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 19:29:56 +1100 (AEDT)
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d38b425;
	Mon, 14 Dec 2026 16:29:46 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Tyrel Datwyler <tyreld@linux.ibm.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: ibmvscsi: init event pool before registering the CRQ
Date: Mon, 14 Dec 2026 16:29:45 +0800
Message-ID: <20261214082945.2497672-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273ac110a03a1kunmbe0364b7190307
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUlIVk0aQk8fT0xITU4eTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=h9tZlUDxALUXWPF1J0FlhAZv/PDmqBI/ohsbo6em45vXyfHqnXJbq9X/xrte4jrLwgmpwdXWFb439DhgGqpgdTuKc7QCIDNpxN+OttFndFG5+ch6s05gTrTMDduU2yy+d1R0ZV7LJeJPNp3tbH8UTHXoltH69lNPV0l5iHaWNEs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=PsBW5XUaYv/mCixI0zBjwYJEQdiKtPwrpXi7oQmFYlY=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ibmvscsi_probe() registers the CRQ and enables its interrupt in
ibmvscsi_init_crq_queue() before initialize_event_pool() allocates the
event pool.  The VIOS partner may send VIOSRP_CRQ_INIT as soon as the
interrupt is enabled; the tasklet then runs init_adapter() and
send_mad_adapter_info(), which find the zeroed pool and hit
BUG_ON(!evt_struct) or dereference pool->events before it is allocated.
Allocate the event pool before the CRQ is registered, and release it on
the later failure paths.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Cross-compile-tested for ppc64le on v7.3 (c03c1a14507d) with the
default and W=1 configurations: no new warnings.  The patch applies
cleanly to v7.4-rc6 (292ac9b693fa).  Not runtime-tested: triggering
needs a PowerVM/VIOS partner that sends VIOSRP_CRQ_INIT right after
the CRQ is registered.

 drivers/scsi/ibmvscsi/ibmvscsi.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/ibmvscsi/ibmvscsi.c b/drivers/scsi/ibmvscsi/ibmvscsi.c
index 609bda730b3a..43d19be3d728 100644
--- a/drivers/scsi/ibmvscsi/ibmvscsi.c
+++ b/drivers/scsi/ibmvscsi/ibmvscsi.c
@@ -2265,15 +2265,18 @@ static int ibmvscsi_probe(struct vio_dev *vdev, const struct vio_device_id *id)
 		goto init_crq_failed;
 	}
 
+	rc = initialize_event_pool(&hostdata->pool, max_events, hostdata);
+	if (rc != 0) {
+		dev_err(&vdev->dev, "couldn't initialize event pool\n");
+		goto kill_kthread;
+	}
+
 	rc = ibmvscsi_init_crq_queue(&hostdata->queue, hostdata, max_events);
 	if (rc != 0 && rc != H_RESOURCE) {
 		dev_err(&vdev->dev, "couldn't initialize crq. rc=%d\n", rc);
+		release_event_pool(&hostdata->pool, hostdata);
 		goto kill_kthread;
 	}
-	if (initialize_event_pool(&hostdata->pool, max_events, hostdata) != 0) {
-		dev_err(&vdev->dev, "couldn't initialize event pool\n");
-		goto init_pool_failed;
-	}
 
 	host->max_lun = IBMVSCSI_MAX_LUN;
 	host->max_id = max_id;
@@ -2329,7 +2332,6 @@ static int ibmvscsi_probe(struct vio_dev *vdev, const struct vio_device_id *id)
 	scsi_remove_host(hostdata->host);
       add_host_failed:
 	release_event_pool(&hostdata->pool, hostdata);
-      init_pool_failed:
 	ibmvscsi_release_crq_queue(&hostdata->queue, hostdata, max_events);
       kill_kthread:
       kthread_stop(hostdata->work_thread);
-- 
2.43.0


