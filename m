Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DC7606A338
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nAKX+jt5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf9K53NwJz3fCs;
	Wed, 02 Dec 2026 06:03:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796151817;
	cv=none; b=nb7agffV4VPMfhfZI3nNpUXG0kSMXu3UDqCBTX9Qqk9pzUSHFOtVxUboAdbQlX4UEcw6YfrBhvKDnhSrrYHtgB0c/naQl46wXsdio9Ni97dv58NE8j60O63G04HNay0TVHSEX4Y5bgsgy+YHvukAOfVFzTaOT9l1G/IN2Pc7iO7jJGugjqW2ED6/JGFDWi6q7idvpjapfufyKQ2S4jDLbjOoeWymh6MTNSLaXEPhiIlw15j1KZtp+VlB6+uitdX7OzfOZVV74D73fJsPfPoxEDgOGrAsX5xXbI7O3jxUKKwHTzHLkb9gbsAsvPfeJdAygLp1Ifl7x0kJ/eHo7HVrMw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796151817; c=relaxed/relaxed;
	bh=uNgkh+XZyx1cGGlgNT7Uw1yvOyT/xRvpUWXtWlYY+og=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=XS73dmNGQZhw7tLzZ9sV9DpXXEwb9IrMIq9BseqyszbNifsK5oGX6tbMuoIVyyt2pYH0FE1QwtXzW478DrgtV/pwrffLjXxYVfFhsFNGK/WEoZLpXSAXw9vH/ko1Lw00Om0NAc5PX+X9TUwp1vnQeRtBhOSTv0QDvBuekV0ucPLbPIvbDOLJtkTNEUXpAAbRVC247wOe+kIUnMRXZRjTHUS8nE4SnBYiLnSwawLeNORocDifaG8lJ0hqknKWi5h8jO+tlO/tBOonPTBxNUzgDD2zsQskrq1Ew/B7d/trFWFCpwjtNsvxJhxV9HoP7RxZy7Wxe4tFYA3vtbNbnsIWlQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nAKX+jt5; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nAKX+jt5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf9K4230Pz3fL6
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:03:36 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6865862244;
	Tue, 1 Dec 2026 19:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=uNgkh+XZyx1cGGlgN
	T7Uw1yvOyT/xRvpUWXtWlYY+og=; b=nAKX+jt5aR3ymojNtyJ8XrXVCj64JHwMQ
	gE1LVkk+vySyQOl/XuoPnP4KEiwtC88bvMUV2dSBkUj77/ZDBe2/SN3diMPZqB8I
	nx4z92o6MAdIoKyUU9rahmyYw5GuKLKCdS2RawzQbMbJv0r/DSOB25j6q29HZNt9
	0Sw2dmwl4xmwafnyrqZmV3YEcm3VCah3k06Wper4BM5rToXlUHJ/eNIxMUfUWuYL
	vC0J511FRFrRrnkEKSJs2Bdr3DgTZDzqYUcDfoEexdeCC/Wwh1w3I2p5s+mCu01j
	ecbLwoAU2K7bCnwLP3vbNG4RtcRZob/V4j/J1kGX4vuIhwsUd1kdg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchnt8w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:03:14 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1IqMlq1655463;
	Tue, 1 Dec 2026 19:03:13 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnj199-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:03:13 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1J3BT815991338
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 19:03:11 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3F96958063;
	Tue,  1 Dec 2026 19:03:11 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F3E4358059;
	Tue,  1 Dec 2026 19:03:07 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.67.162.22])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 19:03:07 +0000 (GMT)
From: Mingming Cao <mmc@linux.ibm.com>
To: netdev@vger.kernel.org
Cc: Mingming Cao <mmc@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
        davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
        bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com
Subject: [PATCH net-next v9 09/13] ibmveth: Keep RX statistics per queue
Date: Tue,  1 Dec 2026 11:02:12 -0800
Message-Id: <20261201190216.62407-10-mmc@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX3DJLYt/AlCuZ
 Y5cssNZbXvq0vL6bZJWHYKgAX8O0wu5PTV8YmRnRc/JdGMQdes5z9O+XEipA4hppAlfG507khXc
 hCEGqBuwOODg/QYQx9Psd5Hj4dlvE+7YBBgqPINwewKeIkiqxqgSyAyc0NAwmXHdvuk1QSs5AF5
 /B1P1IO20ln++jC0RmAdGaww/BwdcDOgdi2jUtnsVVVvIJekpM9VCBfBXcy3j2BFDKUZSHDMlTT
 ELT2sQPZ68sKpn5Fm2+xoWoL2BK6iINCZz1z0ZI8noJBFDW+AeHO56oOn8ls/KcBdtD9pSq4+xp
 y5zs0UgM8Fj8VSS3QAUFh9pQ0ocb3gEPww+McIaLMWvfs7GF9rqNF9os5PY3wiV7qtkOFu9gCQ0
 Q6162ac/3j4pGcBUSzUcQQNLjiuoxvf/kRLZXB0/9TVGDlgbx5+gxSR4Hv/fIBOXN6TdT+UPKiF
 C6llc7/u5nQ4Lt0HIVQ==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0f19f2 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=9VROxe93scjML9i0UTYA:9
X-Proofpoint-ORIG-GUID: bf5znC_4UKCxQXz7AqCqkYbAF7OXjf4_
X-Proofpoint-GUID: PEWEjYpdROjpbVWfn_sziYRUjb6NVPTp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX76mRFAJvNtaE
 bDI0R5/2ys8kJU7u7W+swT8mak8MJ9ypf4+K2GuaxzZLx2wEYg7r4ScRrvhHCteUbLCV+3uYRaM
 pfGNS3941cTfdNde7N+BoH7ZEZMfNuU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010074
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is preparation for multi-queue (MQ) RX; nothing sets multi_queue
yet. Single-queue behavior is unchanged apart from the drop_monitor
note below.

The RX counters live in the adapter and in netdev->stats. With MQ,
each RX queue's NAPI poll can run on another CPU at the same time,
and unlocked increments of shared counters would lose counts.

Move them into per-queue counters, as an earlier patch did for TX,
each written only by its queue's NAPI poll or with that NAPI
disabled. ndo_get_stats64 and ethtool -S sum them, and ethtool -S
keeps its keys.

Nothing writes netdev->stats any more. drop_monitor's summary mode
reads dev->stats.rx_dropped directly, so it no longer reports ibmveth
RX drops; ip -s link still counts them.

Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
---
 drivers/net/ethernet/ibm/ibmveth.c | 144 +++++++++++++++++++++--------
 drivers/net/ethernet/ibm/ibmveth.h |  29 ++++--
 2 files changed, 126 insertions(+), 47 deletions(-)

diff --git a/drivers/net/ethernet/ibm/ibmveth.c b/drivers/net/ethernet/ibm/ibmveth.c
index fbaa964c6963..e36c25609c62 100644
--- a/drivers/net/ethernet/ibm/ibmveth.c
+++ b/drivers/net/ethernet/ibm/ibmveth.c
@@ -77,12 +77,14 @@ MODULE_PARM_DESC(old_large_send,
 /**
  * enum ibmveth_stat_src - where an ethtool -S counter is stored
  * @IBMVETH_STAT_ADAPTER: plain u64 in struct ibmveth_adapter
+ * @IBMVETH_STAT_RX_QSUM: per-queue u64, summed over rx_qstats[]
  * @IBMVETH_STAT_TX_QSUM: per-queue u64, summed over tx_qstats[]
  *
  * Counters live per queue so that queues never share a field.
  */
 enum ibmveth_stat_src {
 	IBMVETH_STAT_ADAPTER,
+	IBMVETH_STAT_RX_QSUM,
 	IBMVETH_STAT_TX_QSUM,
 };
 
@@ -94,6 +96,7 @@ struct ibmveth_stat {
 };
 
 #define IBMVETH_STAT_OFF(stat) offsetof(struct ibmveth_adapter, stat)
+#define IBMVETH_RXQ_OFF(stat) offsetof(struct ibmveth_rx_queue_stats, stat)
 #define IBMVETH_TXQ_OFF(stat) offsetof(struct ibmveth_tx_queue_stats, stat)
 
 /* Single writer per counter; lockless readers use READ_ONCE(). */
@@ -103,25 +106,27 @@ struct ibmveth_stat {
 
 #define IBMVETH_ADAPTER_STAT(key, field) \
 	{ key, IBMVETH_STAT_ADAPTER, IBMVETH_STAT_OFF(field) }
+#define IBMVETH_RXQ_STAT(key, field) \
+	{ key, IBMVETH_STAT_RX_QSUM, IBMVETH_RXQ_OFF(field) }
 #define IBMVETH_TXQ_STAT(key, field) \
 	{ key, IBMVETH_STAT_TX_QSUM, IBMVETH_TXQ_OFF(field) }
 
 /* Key names and order are user-visible: append only. */
 static struct ibmveth_stat ibmveth_stats[] = {
-	IBMVETH_ADAPTER_STAT("replenish_task_cycles", replenish_task_cycles),
-	IBMVETH_ADAPTER_STAT("replenish_no_mem", replenish_no_mem),
-	IBMVETH_ADAPTER_STAT("replenish_add_buff_failure",
-			     replenish_add_buff_failure),
-	IBMVETH_ADAPTER_STAT("replenish_add_buff_success",
-			     replenish_add_buff_success),
-	IBMVETH_ADAPTER_STAT("rx_invalid_buffer", rx_invalid_buffer),
-	IBMVETH_ADAPTER_STAT("rx_no_buffer", rx_no_buffer),
+	IBMVETH_RXQ_STAT("replenish_task_cycles", replenish_task_cycles),
+	IBMVETH_RXQ_STAT("replenish_no_mem", replenish_no_mem),
+	IBMVETH_RXQ_STAT("replenish_add_buff_failure",
+			 replenish_add_buff_failure),
+	IBMVETH_RXQ_STAT("replenish_add_buff_success",
+			 replenish_add_buff_success),
+	IBMVETH_RXQ_STAT("rx_invalid_buffer", invalid_buffers),
+	IBMVETH_RXQ_STAT("rx_no_buffer", no_buffer_drops),
 	IBMVETH_ADAPTER_STAT("tx_map_failed", tx_map_failed),
 	IBMVETH_TXQ_STAT("tx_send_failed", send_failures),
 	IBMVETH_ADAPTER_STAT("fw_enabled_ipv4_csum", fw_ipv4_csum_support),
 	IBMVETH_ADAPTER_STAT("fw_enabled_ipv6_csum", fw_ipv6_csum_support),
 	IBMVETH_TXQ_STAT("tx_large_packets", large_packets),
-	IBMVETH_ADAPTER_STAT("rx_large_packets", rx_large_packets),
+	IBMVETH_RXQ_STAT("rx_large_packets", large_packets),
 	IBMVETH_ADAPTER_STAT("fw_enabled_large_send", fw_large_send_support),
 };
 
@@ -252,6 +257,33 @@ ibmveth_free_filter_list(struct ibmveth_adapter *adapter)
 	}
 }
 
+/**
+ * ibmveth_alloc_rx_qstats - Allocate per-queue RX statistics
+ * @adapter: ibmveth adapter structure
+ *
+ * Return: 0 on success, -ENOMEM on failure
+ */
+static int ibmveth_alloc_rx_qstats(struct ibmveth_adapter *adapter)
+{
+	adapter->rx_qstats = kcalloc(IBMVETH_MAX_RX_QUEUES,
+				     sizeof(*adapter->rx_qstats),
+				     GFP_KERNEL);
+	if (!adapter->rx_qstats)
+		return -ENOMEM;
+
+	return 0;
+}
+
+/**
+ * ibmveth_free_rx_qstats - Free per-queue RX statistics
+ * @adapter: ibmveth adapter structure
+ */
+static void ibmveth_free_rx_qstats(struct ibmveth_adapter *adapter)
+{
+	kfree(adapter->rx_qstats);
+	adapter->rx_qstats = NULL;
+}
+
 /**
  * ibmveth_alloc_tx_qstats - Allocate per-queue TX statistics
  * @adapter: ibmveth adapter structure
@@ -703,6 +735,14 @@ static long ibmveth_add_logical_lan_buffers(struct ibmveth_adapter *adapter,
 	return rc;
 }
 
+static void ibmveth_count_add_fail(struct ibmveth_rx_queue_stats *qstats,
+				   bool no_mem)
+{
+	if (no_mem)
+		IBMVETH_STAT_INC(qstats->replenish_no_mem);
+	IBMVETH_STAT_INC(qstats->replenish_add_buff_failure);
+}
+
 /* replenish the buffers for a pool.  note that we don't need to
  * skb_reserve these since they are used for incoming...
  */
@@ -710,6 +750,8 @@ static void ibmveth_replenish_buffer_pool(struct ibmveth_adapter *adapter,
 					  struct ibmveth_buff_pool *pool,
 					  int queue_index)
 {
+	struct ibmveth_rx_queue_stats *qstats =
+		&adapter->rx_qstats[queue_index];
 	union ibmveth_buf_desc descs[IBMVETH_MAX_RX_PER_HCALL] = {0};
 	u32 remaining = pool->size - atomic_read(&pool->available);
 	u64 correlators[IBMVETH_MAX_RX_PER_HCALL] = {0};
@@ -735,7 +777,7 @@ static void ibmveth_replenish_buffer_pool(struct ibmveth_adapter *adapter,
 		for (filled = 0; filled < min(remaining, batch); filled++) {
 			index = pool->free_map[free_index];
 			if (WARN_ON(index == IBM_VETH_INVALID_MAP)) {
-				adapter->replenish_add_buff_failure++;
+				ibmveth_count_add_fail(qstats, false);
 				netdev_info(adapter->netdev,
 					    "Invalid map index %u, reset\n",
 					    index);
@@ -749,8 +791,7 @@ static void ibmveth_replenish_buffer_pool(struct ibmveth_adapter *adapter,
 				skb = netdev_alloc_skb(adapter->netdev,
 						       pool->buff_size);
 				if (!skb) {
-					adapter->replenish_no_mem++;
-					adapter->replenish_add_buff_failure++;
+					ibmveth_count_add_fail(qstats, true);
 					break;
 				}
 
@@ -759,7 +800,7 @@ static void ibmveth_replenish_buffer_pool(struct ibmveth_adapter *adapter,
 							  DMA_FROM_DEVICE);
 				if (dma_mapping_error(dev, dma_addr)) {
 					dev_kfree_skb_any(skb);
-					adapter->replenish_add_buff_failure++;
+					ibmveth_count_add_fail(qstats, false);
 					break;
 				}
 
@@ -819,7 +860,7 @@ static void ibmveth_replenish_buffer_pool(struct ibmveth_adapter *adapter,
 		}
 
 		buffers_added += filled;
-		adapter->replenish_add_buff_success += filled;
+		IBMVETH_STAT_ADD(qstats->replenish_add_buff_success, filled);
 		remaining -= filled;
 
 		memset(&descs, 0, sizeof(descs));
@@ -842,7 +883,7 @@ hcall_failure:
 				pool->skbuff[index] = NULL;
 			}
 		}
-		adapter->replenish_add_buff_failure += filled;
+		IBMVETH_STAT_ADD(qstats->replenish_add_buff_failure, filled);
 
 		/* PowerVM blocks LPM to a host without MQ support once probe
 		 * has enabled multi-queue mode, so unlike the legacy batch
@@ -890,16 +931,18 @@ hcall_failure:
  * because there was not a buffer in the buffer list capable of holding
  * the frame.
  */
-static void ibmveth_update_rx_no_buffer(struct ibmveth_adapter *adapter)
+static void ibmveth_update_rx_no_buffer(struct ibmveth_adapter *adapter,
+					int queue_index)
 {
 	__be64 *p;
 
 	/* NULL after ibmveth_leak_rx_memory(). */
-	if (!adapter->buffer_list_addr[0])
+	if (!adapter->buffer_list_addr[queue_index])
 		return;
 
-	p = adapter->buffer_list_addr[0] + 4096 - 8;
-	adapter->rx_no_buffer = be64_to_cpup(p);
+	p = adapter->buffer_list_addr[queue_index] + 4096 - 8;
+	WRITE_ONCE(adapter->rx_qstats[queue_index].no_buffer_drops,
+		   be64_to_cpu(READ_ONCE(*p)));
 }
 
 /* replenish routine */
@@ -908,7 +951,7 @@ static void ibmveth_replenish_task(struct ibmveth_adapter *adapter,
 {
 	int i;
 
-	adapter->replenish_task_cycles++;
+	IBMVETH_STAT_INC(adapter->rx_qstats[queue_index].replenish_task_cycles);
 
 	for (i = (IBMVETH_NUM_BUFF_POOLS - 1); i >= 0; i--) {
 		struct ibmveth_buff_pool *pool =
@@ -920,7 +963,7 @@ static void ibmveth_replenish_task(struct ibmveth_adapter *adapter,
 						      queue_index);
 	}
 
-	ibmveth_update_rx_no_buffer(adapter);
+	ibmveth_update_rx_no_buffer(adapter, queue_index);
 }
 
 /* empty and free ana buffer pool - also used to do cleanup in error paths */
@@ -1608,6 +1651,7 @@ out:
 static int ibmveth_close(struct net_device *netdev)
 {
 	struct ibmveth_adapter *adapter = netdev_priv(netdev);
+	int i;
 
 	/* change_mtu, pool sysfs, set_csum and set_tso call close() and
 	 * open() directly. If that open() fails, IFF_UP stays set and
@@ -1626,7 +1670,8 @@ static int ibmveth_close(struct net_device *netdev)
 	adapter->mq_hfunc_reopened = false;
 
 	ibmveth_free_all_queues(adapter);
-	ibmveth_update_rx_no_buffer(adapter);
+	for (i = 0; i < adapter->num_rx_queues; i++)
+		ibmveth_update_rx_no_buffer(adapter, i);
 	ibmveth_free_buffer_pools(adapter);
 	ibmveth_cleanup_rx_resources(adapter);
 	ibmveth_free_filter_list(adapter);
@@ -1904,9 +1949,23 @@ static int ibmveth_set_features(struct net_device *dev,
 }
 
 /*
- * Sum every slot, not just the live queues, so shrinking the queue
- * count cannot make a counter go backwards.
+ * The RX and TX sums below add every slot, not just the live queues,
+ * so shrinking either queue count cannot make a counter go backwards.
  */
+static u64 ibmveth_sum_rx_qstat(struct ibmveth_adapter *adapter, size_t off)
+{
+	u64 total = 0;
+	int i;
+
+	for (i = 0; i < IBMVETH_MAX_RX_QUEUES; i++) {
+		const u8 *q = (const u8 *)&adapter->rx_qstats[i];
+
+		total += READ_ONCE(*(const u64 *)(q + off));
+	}
+
+	return total;
+}
+
 static u64 ibmveth_sum_tx_qstat(struct ibmveth_adapter *adapter, size_t off)
 {
 	u64 total = 0;
@@ -1927,6 +1986,8 @@ static u64 ibmveth_ethtool_adapter_stat(struct ibmveth_adapter *adapter,
 	const struct ibmveth_stat *stat = &ibmveth_stats[index];
 
 	switch (stat->src) {
+	case IBMVETH_STAT_RX_QSUM:
+		return ibmveth_sum_rx_qstat(adapter, stat->off);
 	case IBMVETH_STAT_TX_QSUM:
 		return ibmveth_sum_tx_qstat(adapter, stat->off);
 	case IBMVETH_STAT_ADAPTER:
@@ -2380,12 +2441,12 @@ static bool ibmveth_poll_recycle_invalid(struct net_device *netdev,
 {
 	int rc;
 
-	adapter->rx_invalid_buffer++;
+	IBMVETH_STAT_INC(adapter->rx_qstats[queue_index].invalid_buffers);
 	netdev_dbg(netdev, "recycling invalid buffer\n");
 	rc = ibmveth_rxq_harvest_buffer(adapter, queue_index, correlator,
 					true);
 	if (unlikely(rc))
-		netdev->stats.rx_dropped++;
+		IBMVETH_STAT_INC(adapter->rx_qstats[queue_index].dropped);
 	return rc;
 }
 
@@ -2400,7 +2461,7 @@ static void ibmveth_poll_drop_bad_frame(struct net_device *netdev,
 			   "bad RX frame offset %u length %u (buffer %u) on queue %d, dropping\n",
 			   off, len, room, queue_index);
 	ibmveth_rxq_harvest_buffer(adapter, queue_index, correlator, true);
-	netdev->stats.rx_dropped++;
+	IBMVETH_STAT_INC(adapter->rx_qstats[queue_index].dropped);
 }
 
 /**
@@ -2416,6 +2477,7 @@ static void ibmveth_poll_deliver_frame(struct napi_struct *napi,
 				       struct net_device *netdev,
 				       int queue_index, u64 correlator)
 {
+	struct ibmveth_rx_queue_stats *rxs = &adapter->rx_qstats[queue_index];
 	int length = ibmveth_rxq_frame_length(adapter, queue_index);
 	int offset = ibmveth_rxq_frame_offset(adapter, queue_index);
 	int csum_good = ibmveth_rxq_csum_good(adapter, queue_index);
@@ -2430,7 +2492,7 @@ static void ibmveth_poll_deliver_frame(struct napi_struct *napi,
 	skb = ibmveth_rxq_get_buffer(adapter, queue_index, correlator);
 	if (unlikely(!skb)) {
 		ibmveth_rxq_advance(adapter, queue_index);
-		netdev->stats.rx_dropped++;
+		IBMVETH_STAT_INC(rxs->dropped);
 		return;
 	}
 
@@ -2468,7 +2530,7 @@ static void ibmveth_poll_deliver_frame(struct napi_struct *napi,
 						correlator, true);
 		if (unlikely(rc)) {
 			dev_kfree_skb_any(new_skb);
-			netdev->stats.rx_dropped++;
+			IBMVETH_STAT_INC(rxs->dropped);
 			return;
 		}
 		skb = new_skb;
@@ -2476,7 +2538,7 @@ static void ibmveth_poll_deliver_frame(struct napi_struct *napi,
 		rc = ibmveth_rxq_harvest_buffer(adapter, queue_index,
 						correlator, false);
 		if (unlikely(rc)) {
-			netdev->stats.rx_dropped++;
+			IBMVETH_STAT_INC(rxs->dropped);
 			return;
 		}
 		skb_reserve(skb, offset);
@@ -2499,7 +2561,7 @@ static void ibmveth_poll_deliver_frame(struct napi_struct *napi,
 	    lrg_pkt || iph_check == 0xffff) {
 		if (!ibmveth_rx_mss_helper(skb, mss, lrg_pkt))
 			csum_good = 0;
-		adapter->rx_large_packets++;
+		IBMVETH_STAT_INC(rxs->large_packets);
 	}
 
 	if (csum_good) {
@@ -2509,8 +2571,8 @@ static void ibmveth_poll_deliver_frame(struct napi_struct *napi,
 
 	napi_gro_receive(napi, skb);	/* send it up */
 
-	netdev->stats.rx_packets++;
-	netdev->stats.rx_bytes += length;
+	IBMVETH_STAT_INC(rxs->packets);
+	IBMVETH_STAT_ADD(rxs->bytes, length);
 }
 
 static int ibmveth_poll(struct napi_struct *napi, int budget)
@@ -2780,8 +2842,7 @@ static netdev_features_t ibmveth_features_check(struct sk_buff *skb,
  * @dev: network device
  * @stats: rtnl link statistics storage
  *
- * Sums per-queue tx_qstats into the rtnl counters; RX still comes from
- * dev->stats.
+ * Sums per-queue rx_qstats and tx_qstats into the rtnl counters.
  * Walk the full allocated arrays (not the live queue count) so shrinking
  * channels cannot make the totals go backwards.
  */
@@ -2791,9 +2852,11 @@ static void ibmveth_get_stats64(struct net_device *dev,
 	struct ibmveth_adapter *adapter = netdev_priv(dev);
 	int i;
 
-	stats->rx_packets = READ_ONCE(dev->stats.rx_packets);
-	stats->rx_bytes = READ_ONCE(dev->stats.rx_bytes);
-	stats->rx_dropped = READ_ONCE(dev->stats.rx_dropped);
+	for (i = 0; i < IBMVETH_MAX_RX_QUEUES; i++) {
+		stats->rx_packets += READ_ONCE(adapter->rx_qstats[i].packets);
+		stats->rx_bytes += READ_ONCE(adapter->rx_qstats[i].bytes);
+		stats->rx_dropped += READ_ONCE(adapter->rx_qstats[i].dropped);
+	}
 
 	for (i = 0; i < IBMVETH_MAX_QUEUES; i++) {
 		stats->tx_packets += READ_ONCE(adapter->tx_qstats[i].packets);
@@ -2971,7 +3034,8 @@ static int ibmveth_probe(struct vio_dev *dev, const struct vio_device_id *id)
 			kobject_uevent(kobj, KOBJ_ADD);
 	}
 
-	if (ibmveth_alloc_tx_qstats(adapter)) {
+	if (ibmveth_alloc_rx_qstats(adapter) ||
+	    ibmveth_alloc_tx_qstats(adapter)) {
 		rc = -ENOMEM;
 		goto err_put_pools;
 	}
@@ -3006,6 +3070,7 @@ static int ibmveth_probe(struct vio_dev *dev, const struct vio_device_id *id)
 err_put_pools:
 	ibmveth_put_pool_kobjs(adapter);
 	ibmveth_free_tx_qstats(adapter);
+	ibmveth_free_rx_qstats(adapter);
 	free_netdev(netdev);
 	return rc;
 }
@@ -3022,6 +3087,7 @@ static void ibmveth_remove(struct vio_dev *dev)
 	unregister_netdev(netdev);
 
 	ibmveth_free_tx_qstats(adapter);
+	ibmveth_free_rx_qstats(adapter);
 
 	free_netdev(netdev);
 	dev_set_drvdata(&dev->dev, NULL);
diff --git a/drivers/net/ethernet/ibm/ibmveth.h b/drivers/net/ethernet/ibm/ibmveth.h
index dd89f108e726..d45f173edda2 100644
--- a/drivers/net/ethernet/ibm/ibmveth.h
+++ b/drivers/net/ethernet/ibm/ibmveth.h
@@ -238,6 +238,26 @@ static int pool_active[] = { 1, 1, 0, 0, 1};
 
 #define IBM_VETH_INVALID_MAP ((u16)0xffff)
 
+/*
+ * Per-queue RX counters, written only from this queue's NAPI poll or
+ * with its NAPI disabled. Readers take no lock; 64-bit accesses do not
+ * tear on PPC64, so writers use IBMVETH_STAT_INC()/IBMVETH_STAT_ADD()
+ * and readers READ_ONCE().
+ */
+struct ibmveth_rx_queue_stats {
+	u64 packets;
+	u64 bytes;
+	u64 large_packets;
+	u64 invalid_buffers;
+	u64 dropped;
+	/* PHYP's drop count from the buffer-list page. */
+	u64 no_buffer_drops;
+	u64 replenish_task_cycles;
+	u64 replenish_no_mem;
+	u64 replenish_add_buff_failure;
+	u64 replenish_add_buff_success;
+} ____cacheline_aligned_in_smp;
+
 /* Per-queue TX counters; serialized by the stack's per-queue TX lock. */
 struct ibmveth_tx_queue_stats {
 	u64 packets;
@@ -311,16 +331,9 @@ struct ibmveth_adapter {
 	u64 fw_ipv6_csum_support;
 	u64 fw_ipv4_csum_support;
 	u64 fw_large_send_support;
-	/* adapter specific stats */
-	u64 replenish_task_cycles;
-	u64 replenish_no_mem;
-	u64 replenish_add_buff_failure;
-	u64 replenish_add_buff_success;
-	u64 rx_invalid_buffer;
-	u64 rx_no_buffer;
 	u64 tx_map_failed;
-	u64 rx_large_packets;
 
+	struct ibmveth_rx_queue_stats *rx_qstats;
 	struct ibmveth_tx_queue_stats *tx_qstats;
 
 	/* Ethtool settings */
-- 
2.50.1 (Apple Git-155)


