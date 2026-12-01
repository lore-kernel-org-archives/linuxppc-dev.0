Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AA6606A331
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kA/J+yt/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf9Jd5Zksz2yD3;
	Wed, 02 Dec 2026 06:03:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796151793;
	cv=none; b=hklZwsPWtbW/fMhTQOygmcEoYVWCIzymavDUQjEvn9jL2FSHrG7HsUWfsVtpMyz8ZMu4mn9BW147Q5zZ0uFVR9lp4XWwdpEH94UgPIpumQMN66irYx4NIAD8C9Vi1VBAQLJKR8XwK2CgEuI9JFNBKMtF277PL3L3c+ypDbX/dUlbIJh7IIwI2ReCixgxMT/s5yjevQieRyt12Z4Sso/qmegCj66S7TgN3vG44skyFAPhwXdZsJ9rf14F+aTLbJL4X2n4OAMeaBLT5noF+P/4oXfGCrbNVHhKDIaTvvwcvPNBxk4sW9gnA1PxTXG2XQzV5N4NWXCtlQ6fh3lJwyEg4w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796151793; c=relaxed/relaxed;
	bh=/zW/9NDL4P0bNZsOKNDgJPNBZkR9meDAiwKVh4N9VLw=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=E+omyAGxu+53nzTt8qotkxbDdYtCtx1jdVfYWSCNhOBuk1m3pC8C7Oej9mNjCnrs/B4rbfPhpmLdZczGt/AfcRNgXI8RDsgVpo2YXW4mpddoPieBw524nkA3L1EQrrHZqx5A1aDuX+mm5A+EFwcn6KX+HZ65NLStCm0navE1U69YePmKj80EAJUvkbeso60TyQq7NOl0IudGF0DQyMro1oWtQq2rRq5T1tK3lO9wIvTeVU0fp86aT0JcWvvaoSGyuHV86RihfmY+LZVNAT2sIIlRon6fdQUJ+AIhA060Iz2+1nbCZnQWFTG03XVUthRxRJO3Tkml/0UMD/NYARjWxg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kA/J+yt/; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kA/J+yt/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf9Jc70D0z2xGw
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:03:12 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F60CY2082537;
	Tue, 1 Dec 2026 19:02:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=/zW/9NDL4P0bNZsOK
	NDgJPNBZkR9meDAiwKVh4N9VLw=; b=kA/J+yt/wlcfqH4zPhY20vzzoDOWCBE62
	PWS1/o4y6CVNry2C3BB8nZCfEWpRsl3/NyqnxHmMP1YfDxPhBLmgB6MjbqrmluQd
	Z7mvZ65cnrvcHAOqNYbVdLGoFLVjeNCMwXQ7t63MMFlUrkOtotoT20Hhbm8Q7kaL
	0YTKIU1SQT0yFaiutoCcs/C52mRkwQ56zlBTYT6VI7Y4upEluX7jNC0+3cUd7WV4
	70o9dN24Yv8QjPjc63ITNSlCVvNsbqL4chofKAMCJ50ljrvVO0N+igrnAFgTxURe
	BKMHlqgNLivp9uUrR1WKezaqAS2ZKc/3yjBxo+Ceh9nU81g8zBsbg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mcke1ny-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:02:52 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Hf9ON3003916;
	Tue, 1 Dec 2026 19:02:51 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv0bts-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:02:51 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1J2nTw4457196
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 19:02:50 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BEB3758067;
	Tue,  1 Dec 2026 19:02:49 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 73EA85804B;
	Tue,  1 Dec 2026 19:02:46 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.67.162.22])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 19:02:46 +0000 (GMT)
From: Mingming Cao <mmc@linux.ibm.com>
To: netdev@vger.kernel.org
Cc: Mingming Cao <mmc@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
        davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
        bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com
Subject: [PATCH net-next v9 04/13] ibmveth: Add RX queue handles
Date: Tue,  1 Dec 2026 11:02:07 -0800
Message-Id: <20261201190216.62407-5-mmc@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX7QVOnHwZE9Rs
 3TcVmpu8G3+Ofq90EJXn5qxO6/uHCtbI7CsHEI3TGdmt+ll93LWWdi/fpJMb89U7NpNgB+I+95o
 10Dcr0Y+Y/ZhVI503G0TPY9/viTvW2s=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0f19dc cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=AslJCQsi8Ol376hx2UsA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX6TA0V1MunFzt
 xmGukug4fgO6eft0PRDhLvVNDIQc8Y/Pntw1z3ilWe3CTK4uijoulMbMej0msbv/bmepNSMX2MM
 PzNEBP4Wj21C9BJ6d87SEzB0uqjmac4P37+VXxifsyvE+TvVErB6LKVOvgGsNcLvo2ss7x1QqOo
 NtT+QPGa6jwcQg09IU5fZeu6k+4IlS1L+eCj2GgTgMoHrel7zs4P1SKYQnbZiy6PLExyQog0SfU
 hNUBPLBhOKx6iPu50nXk7rD0yXYhDDG6Vt5OtcwdNbdCm0/TitnAeUXmKeEG2Af2vMeKaubag8Y
 SVUSrxUqtE1/GAmMCFDvgPPU+3CdrDwf5yGN8xZVWu4hQ8XdCbHM8+KRqGYGucTXv9batC3oguG
 zrd+htpa2YepZKpEEPQoq5E2iB9kDT5Fj5yDLDQCag5V3iFEzZcXKPsSCzqsCuWnZK8tna5b1R5
 rMNcc2AHJ+hMRTd1kPQ==
X-Proofpoint-GUID: wYX2ausg_xn1DYY5yqKwZK0-7AHjlaoO
X-Proofpoint-ORIG-GUID: CO0zfQsJ-efelIL852FOCsN25xs1fynT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

With MQ, PHYP (the PowerVM hypervisor) identifies each RX queue by a
handle, and buffers are posted to a queue through it. On MQ firmware,
H_REGISTER_LOGICAL_LAN also returns queue 0's handle, which ibmveth
ignores today.

Add a multi_queue flag and a queue_handle[] array. When multi_queue
is set, register queue 0 with h_register_logical_lan_with_handle(),
which makes the same hcall and saves the handle.

Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
---
 drivers/net/ethernet/ibm/ibmveth.c | 20 +++++++++++++--
 drivers/net/ethernet/ibm/ibmveth.h | 40 ++++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/ibm/ibmveth.c b/drivers/net/ethernet/ibm/ibmveth.c
index 3a29fa601dba..236992ded33a 100644
--- a/drivers/net/ethernet/ibm/ibmveth.c
+++ b/drivers/net/ethernet/ibm/ibmveth.c
@@ -1192,6 +1192,7 @@ static long ibmveth_register_logical_lan(struct ibmveth_adapter *adapter,
 	unsigned long ua = adapter->vdev->unit_address;
 	unsigned long buf_dma = adapter->buffer_list_dma[0];
 	unsigned long filter_dma = adapter->filter_list_dma;
+	unsigned long qh0;
 
 	/*
 	 * After a kexec the adapter will still be open, so our attempt to
@@ -1199,8 +1200,23 @@ static long ibmveth_register_logical_lan(struct ibmveth_adapter *adapter,
 	 * try again, but only once.
 	 */
 retry:
-	rc = h_register_logical_lan(ua, buf_dma, rxq_desc.desc, filter_dma,
-				    mac_address);
+	/* In multi-queue mode, obtain a queue handle for queue 0 so all RX
+	 * queues, even a single one, use the per-queue buffer hypercalls.
+	 * multi_queue never changes after probe; PowerVM blocks LPM to a
+	 * host without MQ support, so these hypercalls do not go away.
+	 */
+	if (adapter->multi_queue) {
+		rc = h_register_logical_lan_with_handle(ua, buf_dma,
+							rxq_desc.desc,
+							filter_dma,
+							mac_address,
+							&qh0);
+		if (rc == H_SUCCESS)
+			adapter->queue_handle[0] = qh0;
+	} else {
+		rc = h_register_logical_lan(ua, buf_dma, rxq_desc.desc,
+					    filter_dma, mac_address);
+	}
 
 	if (rc != H_SUCCESS && try_again) {
 		rc = ibmveth_free_logical_lan(adapter);
diff --git a/drivers/net/ethernet/ibm/ibmveth.h b/drivers/net/ethernet/ibm/ibmveth.h
index 03b087ed5761..7ac3372afc0f 100644
--- a/drivers/net/ethernet/ibm/ibmveth.h
+++ b/drivers/net/ethernet/ibm/ibmveth.h
@@ -68,6 +68,43 @@ static inline long h_add_logical_lan_buffers(unsigned long unit_address,
 			    desc5, desc6, desc7, desc8);
 }
 
+/**
+ * h_register_logical_lan_with_handle - Register primary queue and get handle
+ * @unit_address: Device unit address
+ * @buffer_list: DMA address of buffer list
+ * @rec_queue: Buffer descriptor of receive queue
+ * @filter_list: DMA address of filter list
+ * @mac_address: MAC address
+ * @queue_handle: Output queue handle on success
+ *
+ * Like h_register_logical_lan(), but returns queue 0's handle so that
+ * multi-queue mode can post buffers to every queue by handle. R4
+ * carries a handle only on firmware that reports MQ RX support in
+ * H_ILLAN_ATTRIBUTES.
+ *
+ * Return: hypervisor return code
+ */
+static inline long
+h_register_logical_lan_with_handle(unsigned long unit_address,
+				   unsigned long buffer_list,
+				   unsigned long rec_queue,
+				   unsigned long filter_list,
+				   unsigned long mac_address,
+				   unsigned long *queue_handle)
+{
+	unsigned long retbuf[PLPAR_HCALL_BUFSIZE];
+	long rc;
+
+	rc = plpar_hcall(H_REGISTER_LOGICAL_LAN, retbuf,
+			 unit_address, buffer_list, rec_queue,
+			 filter_list, mac_address);
+
+	if (rc == H_SUCCESS)
+		*queue_handle = retbuf[0];
+
+	return rc;
+}
+
 /* FW allows us to send 6 descriptors but we only use one so mark
  * the other 5 as unused (0)
  */
@@ -184,7 +221,10 @@ struct ibmveth_adapter {
 	struct ibmveth_buff_pool
 		rx_buff_pool[IBMVETH_MAX_RX_QUEUES][IBMVETH_NUM_BUFF_POOLS];
 	struct ibmveth_rx_q rx_queue[IBMVETH_MAX_RX_QUEUES];
+	/* Opaque PHYP cookie, 0 can be valid. Set only in multi_queue mode. */
+	u64 queue_handle[IBMVETH_MAX_RX_QUEUES];
 	unsigned int queue_irq[IBMVETH_MAX_RX_QUEUES];
+	bool multi_queue;
 	unsigned int num_rx_queues;
 	int rx_csum;
 	int large_send;
-- 
2.50.1 (Apple Git-155)


