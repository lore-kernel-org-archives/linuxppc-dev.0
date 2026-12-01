Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD2F606A334
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ozkFFFjV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf9K61lBzz3fLR;
	Wed, 02 Dec 2026 06:03:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796151818;
	cv=none; b=TRxijfMg9UfZ5t0bMOp9WXOFiV+JOBg/qP4kE8mpwElrS/rZUErsBy69xVJ/hzQtmJWshp3ZLlVDcsDOjRaVh1jEnd6086Qy4jCkivuKwFg8c5BAj0CE6p/k0eMV/JWdph2Osj9fKV0ZJe/37APOVO913WWHKc2q0tuGeeKe9o9Dh3ba3oeUhVFzZZNPt8T7D2HNdjsPEWWmznZQBIsTtdg8bK5vkYwtXxBl2hQW3/X2RYgYTYF7PMvlEhzRj4NE8HaiRKygM2QvkrMweTN2oeX85JtH1sSeqJyGEGLB2MZulWd9t9eP5KqDYT5lu1vUcNthZxXqh0VnFmIs2oGDcg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796151818; c=relaxed/relaxed;
	bh=yCryNzP7PBmCZS1aJcgvXUZ5kUHOdKcudcWz+vENeSU=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=biNkxzF5+tDNQlYusfC+9i4apJlYLw2qQyrAWNfw4AVppeDS8TWiUoyKNL1rnHnwKFvz2I5QtXK95G1NbHjVBYEvhQHVKbn1BahjawNtc68CPN+UvquKU0jSMLHe7MJkLMlx4yUnTLri+9tHALB5aoQWvImg5KftwwSXYmSAJgYCa5+8LCqSjCg7+pS7bnmAcYI/DKCnUwYSmqd1fZ2AiholroH6czxeOrE5s6LAmv/sT2i///LcPkERx+spnJez1qow/BAypoUwcXRM8U1f6KLxmSTTHEIqZeQ1SvtQYLIYZJVTk2QtFrsNIlcJe9TU+h68WvUhAyCypUiQqabBjQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ozkFFFjV; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ozkFFFjV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf9K53Yb5z3fDD
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:03:37 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6AvQ2275679;
	Tue, 1 Dec 2026 19:03:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=yCryNzP7PBmCZS1aJ
	cgvXUZ5kUHOdKcudcWz+vENeSU=; b=ozkFFFjVcwpMe4o4u+Iz3B+nmbRZp2WMn
	2bPGnKJuVGKJyjXaNFJTS0hgeHCy0y33m0+nCF/dK2mnQeeSsP4ipP5TLdIFLNNs
	u4wOAPhAcMeKzlQQGMp5XgzTq8+/hZVCYc2+a9cXVSPIz59P2+QoPh444Hz3ZHUD
	0y8QV0TmX7ZGWje/up8xB6T42rQB6HgRlN2rLwGIqcvLuTIGVdU+r3G93P/kyPgu
	BpiuhR3lGuO5tS3Mmxw02QDPsjl+9dxUdDxLeZrqFCoV54QxfYkGIfT7oDWlu+zH
	DruyL7S/7PnHB/pgjx9FS6GWilrMF20n1PT8GiBHe2LRRGTYqEkpg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf3xdph-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:03:10 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1IpSlE3147010;
	Tue, 1 Dec 2026 19:03:09 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5ft4bx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:03:09 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1J37ZX19595940
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 19:03:07 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F303C58066;
	Tue,  1 Dec 2026 19:03:06 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BA06D58059;
	Tue,  1 Dec 2026 19:03:03 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.67.162.22])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 19:03:03 +0000 (GMT)
From: Mingming Cao <mmc@linux.ibm.com>
To: netdev@vger.kernel.org
Cc: Mingming Cao <mmc@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
        davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
        bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com
Subject: [PATCH net-next v9 08/13] ibmveth: Start every RX queue on open and resume
Date: Tue,  1 Dec 2026 11:02:11 -0800
Message-Id: <20261201190216.62407-9-mmc@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX271EExHr4Sz3
 ZGqCeXL2YBzkNZE25y5zND/kGZksyybhecbRt4MPze5eaJ7sF1JfttSlOX3Nlxx5CwchNWVvwQD
 DP3fPZTkge0Aagd1B1yt77/w2LG+hLE=
X-Proofpoint-ORIG-GUID: pD-wyoKIl56Bfp8M5piUWW9eWdJsY9_-
X-Proofpoint-GUID: K4_6A9wq84VgEi_fMTATy6EfaNlGlbgF
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0f19ee cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=K05uf3UOZ8yLkQ0KLx0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX0Hhz1v00yQ3W
 7P8g65bT70IcgZn1qW8kwo199JPrHvPnLQbxExh1/uUJvtQLtORAc67SoD46weJ9jcRRYXIevIY
 V9fdrvpo6/jPoQESJ1agKwoAkH8lcp7zRef47ZS0PipEm5c8y8rCOMxhmZFLHQ/rddEqEyIGfE4
 Mgij6fx0zUJvVHpJsw79hNYVdfQnY2hvX1SLpowL3rBKzbs77e8hEJZ39eLLNc+50oQ2ao+e8nW
 hGEIO4USAs/ZN6Aj+r56yaJn49kztxQXEGgihUd3o0e11eX5boRdNCd38P7ICVqXsLzrRLz8kj0
 LrjQllU/Awor5II2jJKlwXc+4iYv1nbxtXtKDFEwrXd4difku4V6UuTNbUfFQa+XlrFF8OEkbdB
 Exkh2GIbpszFGI4j3dGGR2dZXwxYS5e17RLc+IBsrXOHNOPfoI1jRvQof1NICn/oY/1slJpZ0u+
 PAhimmKftaDVsQHKtcw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010074
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is preparation for multi-queue (MQ) RX; nothing sets multi_queue
yet, so single-queue behavior does not change.

An RX queue starts with no buffers and its interrupt masked, and PHYP
interrupts a queue only after placing a frame in one of its buffers.
The first NAPI poll posts the buffers and unmasks the interrupt, but
open() and resume schedule NAPI only on queue 0, so the other queues
would never receive.

Schedule NAPI on every RX queue in open() and resume. Refill still
runs only from a queue's own NAPI poll, so no two contexts touch one
queue's buffers and no lock is needed.

Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
---
 drivers/net/ethernet/ibm/ibmveth.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/ibm/ibmveth.c b/drivers/net/ethernet/ibm/ibmveth.c
index cafbed3d1512..fbaa964c6963 100644
--- a/drivers/net/ethernet/ibm/ibmveth.c
+++ b/drivers/net/ethernet/ibm/ibmveth.c
@@ -1574,8 +1574,9 @@ static int ibmveth_open(struct net_device *netdev)
 	if (rc)
 		goto out_unregister_queues;
 
-	netdev_dbg(netdev, "initial replenish cycle\n");
-	ibmveth_schedule_rx_queue(adapter, 0);
+	/* Each queue's first poll posts its buffers and unmasks it. */
+	for (i = 0; i < adapter->num_rx_queues; i++)
+		ibmveth_schedule_rx_queue(adapter, i);
 
 	/* netif_tx_lock() takes each txq lock, so a sender that then sees
 	 * DRV_XOFF clear under its txq lock also sees the LTBs set up above.
@@ -3204,8 +3205,12 @@ static int ibmveth_resume(struct device *dev)
 {
 	struct net_device *netdev = dev_get_drvdata(dev);
 	struct ibmveth_adapter *adapter = netdev_priv(netdev);
+	unsigned int num = adapter->num_rx_queues;
+	int i;
+
+	for (i = 0; i < num; i++)
+		ibmveth_schedule_rx_queue(adapter, i);
 
-	ibmveth_schedule_rx_queue(adapter, 0);
 	return 0;
 }
 
-- 
2.50.1 (Apple Git-155)


