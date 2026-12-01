Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73C8606A32C
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UixE9+Im
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf9Jn39WVz3fJw;
	Wed, 02 Dec 2026 06:03:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796151801;
	cv=none; b=Nc+cHgnDRfu4/dFwSsj/5gTQqYCz3wR8paBKQBfY2a02cAKpE50zc5gfIgUNTnN+g3kHQFJG/T5zo4KdAqNdk0zO595buG2IXCZCUR4EmrLBhf4ftS4icrHkhMXViD3+T7SqfVC83ByGkQ6wveK5NJzFR5ZJOFVEGi6d5c55r+qrXH1X7mqzVLkn+BuSWG+jxKPvRYNxcKqzahkQ8d4hcrRhSaxeKxMbmq0TVcNbF03o3C5aLNERYDvcE/xOAZUKuXK8TzWZofvk0pTGEt8iwU/Y6TTbJc+vcsa47u+m0VBBFIlHRhhk8WkXHZWJ0DFKEXse3gjG37/XMg9tiT2OSw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796151801; c=relaxed/relaxed;
	bh=NG/XST7FjQPvD3BkV+jBM11EpYQ+xGTjWR7VPl6i4y4=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=ZkJSFEFyK4R5JKhkMWG7rvNWJG8WAnOCSsRWDEUxu5eEpGuLVo0kFZkZVDihMNionrAT2kqj+Q+M5lRj8wuNNfQ60ONCvHWZM/8L5r2MgjA8KIJyJFDbvbGOBGWwLbabKsLnFx2x7pyA9nvxdkeyHHVW02xekkMuo1BDCWCMnVtKm6oJGvlctuxMc0RzAR5k1HTOqhKROzPxySNsSig8btsTgfVKjZm0ZJZDPlzszA7dkPH6YcuQyXWoHM8AX9Z0wNTlWIjTINVrrj/atKy0rJ52F1SliuROOFmgE1yx8FQCiGOzFEFq6X6vyt/CzT5bSJ7Qf3GsyTUQ1f7qbT83Nw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UixE9+Im; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UixE9+Im;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf9Jm5Pl8z3fJp
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:03:20 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F5jhZ2132173;
	Tue, 1 Dec 2026 19:03:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=NG/XST7FjQPvD3BkV
	+jBM11EpYQ+xGTjWR7VPl6i4y4=; b=UixE9+Im+4qHrfqGbFIAMNAGN8z6+5HTp
	ISa9HyTqnB832a2ZyryNh7bVpYPZcxeMeGsJMGQE6d4gcbq9sEIu0VUNem5keNbs
	ATPKfAVJOZHHLkr/ekGXcUMEFCmuPImllc/DqsEuNtSxhLL52hPLJQi+JpIvKA4s
	xw0mA1J34Yz9bQZhGPrPCnxhinRk+qqOEyG2HWCKWaALcXB4sVdts//sQA4aTykc
	cNHBqZAmnBqTNkYD2DOtxJFaS0D7NuIuiEoDjLRLAGXE/tn6AgYkMi6RvCMwkvYz
	jz/8V68Nl5YZmXfFU7/oYdU4dKm9jgDBkhQlufQxbMvHBA6aD8uyw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5xbn6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:03:01 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1IrSiM3147133;
	Tue, 1 Dec 2026 19:03:00 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5ft4b2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:03:00 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1J2wXv7602740
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 19:02:58 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 66F4E58063;
	Tue,  1 Dec 2026 19:02:58 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 268AB58068;
	Tue,  1 Dec 2026 19:02:55 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.67.162.22])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 19:02:54 +0000 (GMT)
From: Mingming Cao <mmc@linux.ibm.com>
To: netdev@vger.kernel.org
Cc: Mingming Cao <mmc@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
        davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
        bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com
Subject: [PATCH net-next v9 06/13] ibmveth: Add subordinate RX queue interrupt control
Date: Tue,  1 Dec 2026 11:02:09 -0800
Message-Id: <20261201190216.62407-7-mmc@linux.ibm.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261201190216.62407-1-mmc@linux.ibm.com>
References: <20261201190216.62407-1-mmc@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 2p88CufuvPMt5k7zKcCjtzJZWQEym-7F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX3BMWiY77qZ7z
 BXKFauw0ODUCTawPYTB3/ArBsEv7D9jQy3u7FUE1yaG9zp+UjUXHtSC/8SYe3gwzGAR2L04V9Tt
 1tAH5P6Rzud2GSZ+uUQNZiSMPHay2ZU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX1TF/0ZuCHfcl
 q8ptZxK22b86B5C1Ezw+bLj8Jw66cFMHJERgK5JM1B4zutiSik419fJesS3qpAizVGlFCapLq0z
 pmE4sYSG1lJsvmdI1Ir1kT3AbwArzqeHQ46qvDbolTFPxJMLY82+vWYU6MK45A82XGqzchAbXvJ
 uRPKRFZWPShGZCzdOuEftyxJ46iIkQHCe23lSaPKvCb/6jktR1b9ySRWuxDP3e/ON4KuXb7P1Hd
 8NsuMn4wIDLS0lNkZcOgFdj/o8bqYErpFzwFsCSKjZhQ+kY+vTwkvE6aeP/dklbSgP3u1ZZ8DWV
 uS54jYp8j1ZAGd0fNgTQ/DsQ8UW0c0l9e4BAVaMRi4gXKghlupAyaUuds4AjyO0tK6msMe8fNIU
 xKOuDOltsn+AInH4nWkkMIJyWtsmU2bt6410eY2arom/mPikDihT6ep4Y+cQiCiXYJBVn+qsTFX
 XDCn1M/sP4I0VtQp+/g==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0f19e5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=Ensh4jwvI09MMFzVmAQA:9
X-Proofpoint-ORIG-GUID: W6lUZR7Gg4O3lUc8c4wvByIDMUxgacgo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010074
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is preparation for multi-queue (MQ) RX; nothing sets multi_queue
yet, so single-queue behavior does not change.

The RX interrupt handler masks the queue's interrupt and schedules
NAPI, and the poll unmasks it when done. Both go through
ibmveth_toggle_irq(), which only handles queue 0 with h_vio_signal().
A subordinate queue's interrupt is controlled with H_VIOCTL on the
hardware number H_REG_LOGICAL_LAN_QUEUE returned.

Keep that number in queue_hwirq[] and add the H_VIOCTL branch, so the
existing handler and poll can mask and unmask any queue. Mask each
subordinate queue as soon as its interrupt is mapped, so it cannot
fire before its NAPI is enabled; if that fails, open() fails.

Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
---
 drivers/net/ethernet/ibm/ibmveth.c | 32 +++++++++++++++++++++---------
 drivers/net/ethernet/ibm/ibmveth.h |  4 ++++
 2 files changed, 27 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/ibm/ibmveth.c b/drivers/net/ethernet/ibm/ibmveth.c
index 5783c0ce34a3..1a9499438930 100644
--- a/drivers/net/ethernet/ibm/ibmveth.c
+++ b/drivers/net/ethernet/ibm/ibmveth.c
@@ -402,8 +402,7 @@ ibmveth_cleanup_rx_resources(struct ibmveth_adapter *adapter)
  * @queue_index: RX queue index
  * @enable: true to unmask, false to mask
  *
- * Only queue 0 exists for now. Its interrupt is the adapter's own, which
- * h_vio_signal() controls, so @queue_index is used only for logging.
+ * Queue 0 uses h_vio_signal(); subordinate queues use H_VIOCTL.
  *
  * Return: 0 on success, -EIO on failure
  */
@@ -414,8 +413,17 @@ ibmveth_toggle_irq(struct ibmveth_adapter *adapter, int queue_index,
 	const char *action = enable ? "enable" : "disable";
 	unsigned long h_rc;
 
-	h_rc = h_vio_signal(adapter->vdev->unit_address,
-			    enable ? VIO_IRQ_ENABLE : VIO_IRQ_DISABLE);
+	if (queue_index == 0)
+		h_rc = h_vio_signal(adapter->vdev->unit_address,
+				    enable ? VIO_IRQ_ENABLE : VIO_IRQ_DISABLE);
+	else
+		h_rc = plpar_hcall_norets(H_VIOCTL,
+					  adapter->vdev->unit_address,
+					  enable ? H_ENABLE_VIO_INTERRUPT :
+						   H_DISABLE_VIO_INTERRUPT,
+					  adapter->queue_hwirq[queue_index],
+					  0, 0);
+
 	if (h_rc) {
 		dev_err_ratelimited(&adapter->netdev->dev,
 				    "Failed to %s IRQ for queue %d, rc=0x%lx\n",
@@ -477,9 +485,9 @@ ibmveth_dispose_subordinate_irq_mappings(struct ibmveth_adapter *adapter)
  * ibmveth_setup_rx_interrupts - Register IRQs and enable NAPI
  * @adapter: ibmveth adapter structure
  *
- * The queues must already be masked in PHYP, as they are before the LAN
- * is registered; this does not unmask them. The caller kicks NAPI, and
- * the first poll unmasks.
+ * The queues must already be masked in PHYP: queue 0 before the LAN is
+ * registered, the others as they are registered. This does not unmask
+ * them. The caller kicks NAPI, and the first poll unmasks.
  *
  * Return: 0 on success, negative error code on failure
  */
@@ -1328,7 +1336,8 @@ static void ibmveth_free_all_queues(struct ibmveth_adapter *adapter)
  * H_FREE_LOGICAL_LAN.
  *
  * Return: 0 on success, -ENOMEM if the interrupt cannot be mapped,
- *         -EIO if H_REG_LOGICAL_LAN_QUEUE fails
+ *         -EIO if H_REG_LOGICAL_LAN_QUEUE fails or the interrupt
+ *         cannot be masked
  */
 static int ibmveth_register_rx_queue(struct ibmveth_adapter *adapter,
 				     int queue_idx)
@@ -1371,7 +1380,12 @@ static int ibmveth_register_rx_queue(struct ibmveth_adapter *adapter,
 
 	adapter->queue_handle[queue_idx] = handle;
 	adapter->queue_irq[queue_idx] = virq;
-	return 0;
+	adapter->queue_hwirq[queue_idx] = hwirq;
+
+	/* setup_rx_interrupts() expects every queue masked: until NAPI is
+	 * enabled, the handler does not mask it.
+	 */
+	return ibmveth_disable_irq(adapter, queue_idx);
 }
 
 /**
diff --git a/drivers/net/ethernet/ibm/ibmveth.h b/drivers/net/ethernet/ibm/ibmveth.h
index 34f57ad07a2f..398d3a862503 100644
--- a/drivers/net/ethernet/ibm/ibmveth.h
+++ b/drivers/net/ethernet/ibm/ibmveth.h
@@ -256,6 +256,10 @@ struct ibmveth_adapter {
 	/* Opaque PHYP cookie, 0 can be valid. Set only in multi_queue mode. */
 	u64 queue_handle[IBMVETH_MAX_RX_QUEUES];
 	unsigned int queue_irq[IBMVETH_MAX_RX_QUEUES];
+	/* PHYP interrupt number for H_VIOCTL, subordinate queues only;
+	 * queue 0 uses h_vio_signal(), so entry 0 is never read.
+	 */
+	unsigned long queue_hwirq[IBMVETH_MAX_RX_QUEUES];
 	bool multi_queue;
 	unsigned int num_rx_queues;
 	int rx_csum;
-- 
2.50.1 (Apple Git-155)


