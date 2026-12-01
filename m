Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF55606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=e1Rqoi5t
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf9KJ2jSFz3fNc;
	Wed, 02 Dec 2026 06:03:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796151828;
	cv=none; b=d6woGwGkYqz+ZLULBDqUX89x9Nxo2W6rj+ezEIx//eG42bpqNVD550vLri1DukK5kDIb5uMDPy0zkpQ6ZiAS3kw51TFaPAsgfBiNTV6itbB0kvy8+/xB3k5bMaOmGlwm1QOJdYtIWtSEALcKdT6IdD+owt8O48naF61Q/6A23AU5iA+P1ks13L3QjWi4zd4P4W/tfjw4Q5Wcl2xQSXFv4vK7q/UujKsJP6J138gZFWhL32dmH0JdTL6Elehf9pHMjHy/goJubVd7K/GuEALne+Ki7fJ9iPhqZ4zaFbof+1I7vnPj8qbUQ1rWe3L4gjg4kExyYEZ8OL2bF4d6NjzbLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796151828; c=relaxed/relaxed;
	bh=PO29quWE2Bj+K70gvJwCfl6xxde515MvivyoW9xX34A=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=b+EMMIPq3LnQWd9Kwb1wHSqO8uFoYl0e3fhb1sSsh0sp5wBHPdJrhVd/bh4gTLnNXLI/Bq57NQdVzGg805r7BRAGRwx+8oQRbNwjr5vU21yhG9WSAFUom8850uEguZk5Bxl5zzltt+N2pJvER+sfpmkLE7TRAHkgOellhIYQ628HgtwebDaznst17gQiDG6dSD8jaexD8PLqe/szfUJHnPcnpjLhkptwLZu8bxmdAJ02bQlEOYwKGJF3CUKOTyTBC6KcmqzmwA9w4O6/cy0YfUEqdJRCTjEEgopbrEfo1iVZl7uvmpgk43GlGQ/xB4rXtmBBV63+7jc5UlYI5B2n7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=e1Rqoi5t; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=e1Rqoi5t;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf9KH3r2Nz3fMm
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:03:47 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F5tU82082369;
	Tue, 1 Dec 2026 19:03:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=PO29quWE2Bj+K70gv
	JwCfl6xxde515MvivyoW9xX34A=; b=e1Rqoi5tlNRZp0EVzVZJB7r6CpIBXm9gy
	FJbdyGUt0WyyPcvIahbcf7swBrcSkfa1yPa469QHqz1cuvzaSNJUh6lPHRTPwcFl
	5Sr18/ZA1It2poqBQ8zjeW9BI3qstXcQTaIbqhPnr/s+bHWduHIVIsmRcHrSAuUq
	jhYKKfnS/ErxiYY3D+eULnYa4xa4BDrlap2C3y1+ccI8rV9VJk48MghOv0oCsaAd
	yutpyqjGfFJQHdvIGv9otcXrWkl+vD39SiZkUPdKQUF58vhu+mC+dHBRZRpHIgcU
	xGy2uNX2AkNSW5quLbcDpqNdNct2PoefPoyf9E4M6LKDYctSY4bkw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mcke1r1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:03:18 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Hf8A73003820;
	Tue, 1 Dec 2026 19:03:17 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv0bwc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:03:17 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1J3GbH9831290
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 19:03:16 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E104058067;
	Tue,  1 Dec 2026 19:03:15 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AA6935804B;
	Tue,  1 Dec 2026 19:03:12 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.67.162.22])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 19:03:12 +0000 (GMT)
From: Mingming Cao <mmc@linux.ibm.com>
To: netdev@vger.kernel.org
Cc: Mingming Cao <mmc@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
        davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
        bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com
Subject: [PATCH net-next v9 10/13] ibmveth: Keep rx_no_buffer across ifdown/up
Date: Tue,  1 Dec 2026 11:02:13 -0800
Message-Id: <20261201190216.62407-11-mmc@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX4o2pBCEii1CM
 9iu5IWu4Om8+L2VqvrlKhGJsS8mUL/htofrqOwiARRpky/6rgRat+wiTysE+Y6raEYPpMp5t3cv
 jbeLuyiQY6aa5m9RuFQalfocDg3+ux4=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0f19f6 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=dPvthxftPuwstsMvI3sA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX4Pb9dKbVficF
 xApdSypRIBKLYkRTzXW0YTLwWrnwvgHAWbMX7x0Talo08y1lcd7ZZLlTXrkutPmoj7U/gllFpnj
 8U46ILQbNpTBKLvRK2I5ubEhift08xiTbPMgFvHt2whfBY6OiphVMkQx6F30dohGrI6ne5BGWBI
 AVtTa0jeD+Vx32euamHmL4H5XQJF+w5g0nQLvG6xWWd5ZlR96wplJxyqXocakB1my4g/cf/uyRL
 Q5GJdZC2vX1bkHnAmsCUNEm86rPbuQprgF118wUKRoAnfbtpLhr+4MnTXAotKIJeQMSzwIVKjHi
 hs7nEOV0aSNAvlKUXp/tJYCqIkQCMHI4Ou5FQjYCoqFi3yUFGW423JxHoLSO9KSm5Nx/rm9s3cc
 shIpD+S7oqnH063UF5mRvymNVJoBVJfjFvVu0DATA1nie4vxdLFCav0afYRiE9OF9bFR3xh8bTW
 0Jl/qnE0FGTBXue4MWg==
X-Proofpoint-GUID: UbwVK6cB78bKKVR8uJce4Fre3GxO-c_Q
X-Proofpoint-ORIG-GUID: 5OLdrtrz_TAF2igi5Xpr75ZU6OnmhOm4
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

rx_no_buffer counts frames PHYP dropped because the queue had no
buffer posted. PHYP keeps the count in each queue's buffer-list page,
which H_FREE_LOGICAL_LAN zeroes, and close() reads it after the free,
so it goes back to 0 on every close/open. The next patch reports it
as per-queue hw_drops, which must not go backwards.

Read each queue's count just before H_FREE_LOGICAL_LAN and add it to a
per-queue running total. Replenish and close store the running total
plus the live count as one precomputed sum, and readers use only that
sum, so a count moving into the total is never seen twice. Between
those updates the sum does not move, including while a queue out of
buffers gets no polls.

Report the sum as rx_missed_errors, which if_link.h defines as drops
for lack of buffer space, so ip -s link now shows these drops as
missed; ethtool -S keeps calling it rx_no_buffer. Both changes apply
to single-queue adapters too.

Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
---
 drivers/net/ethernet/ibm/ibmveth.c | 74 +++++++++++++++++++++++++++---
 drivers/net/ethernet/ibm/ibmveth.h |  6 ++-
 2 files changed, 73 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/ibm/ibmveth.c b/drivers/net/ethernet/ibm/ibmveth.c
index e36c25609c62..56b645ffb18c 100644
--- a/drivers/net/ethernet/ibm/ibmveth.c
+++ b/drivers/net/ethernet/ibm/ibmveth.c
@@ -79,6 +79,8 @@ MODULE_PARM_DESC(old_large_send,
  * @IBMVETH_STAT_ADAPTER: plain u64 in struct ibmveth_adapter
  * @IBMVETH_STAT_RX_QSUM: per-queue u64, summed over rx_qstats[]
  * @IBMVETH_STAT_TX_QSUM: per-queue u64, summed over tx_qstats[]
+ * @IBMVETH_STAT_RX_NO_BUFFER: running total plus the value from the
+ *	queue's last replenish pass (see ibmveth_sum_rx_no_buffer())
  *
  * Counters live per queue so that queues never share a field.
  */
@@ -86,6 +88,7 @@ enum ibmveth_stat_src {
 	IBMVETH_STAT_ADAPTER,
 	IBMVETH_STAT_RX_QSUM,
 	IBMVETH_STAT_TX_QSUM,
+	IBMVETH_STAT_RX_NO_BUFFER,
 };
 
 struct ibmveth_stat {
@@ -120,7 +123,8 @@ static struct ibmveth_stat ibmveth_stats[] = {
 	IBMVETH_RXQ_STAT("replenish_add_buff_success",
 			 replenish_add_buff_success),
 	IBMVETH_RXQ_STAT("rx_invalid_buffer", invalid_buffers),
-	IBMVETH_RXQ_STAT("rx_no_buffer", no_buffer_drops),
+	/* off unused; summed in ibmveth_ethtool_adapter_stat() */
+	{ "rx_no_buffer", IBMVETH_STAT_RX_NO_BUFFER, 0 },
 	IBMVETH_ADAPTER_STAT("tx_map_failed", tx_map_failed),
 	IBMVETH_TXQ_STAT("tx_send_failed", send_failures),
 	IBMVETH_ADAPTER_STAT("fw_enabled_ipv4_csum", fw_ipv4_csum_support),
@@ -934,15 +938,49 @@ hcall_failure:
 static void ibmveth_update_rx_no_buffer(struct ibmveth_adapter *adapter,
 					int queue_index)
 {
+	struct ibmveth_rx_queue_stats *qstats;
 	__be64 *p;
+	u64 drops;
 
 	/* NULL after ibmveth_leak_rx_memory(). */
 	if (!adapter->buffer_list_addr[queue_index])
 		return;
 
 	p = adapter->buffer_list_addr[queue_index] + 4096 - 8;
-	WRITE_ONCE(adapter->rx_qstats[queue_index].no_buffer_drops,
-		   be64_to_cpu(READ_ONCE(*p)));
+	drops = be64_to_cpu(READ_ONCE(*p));
+
+	qstats = &adapter->rx_qstats[queue_index];
+
+	/* PHYP's count only grows while the queue is registered, and the
+	 * free path retires it; if it ever reads lower, keep what was seen.
+	 */
+	if (drops < qstats->no_buffer_drops)
+		IBMVETH_STAT_ADD(qstats->no_buffer_retired,
+				 qstats->no_buffer_drops);
+	WRITE_ONCE(qstats->no_buffer_drops, drops);
+	WRITE_ONCE(qstats->no_buffer_total,
+		   qstats->no_buffer_retired + drops);
+}
+
+static u64 ibmveth_rx_no_buffer_total(struct ibmveth_adapter *adapter,
+				      int queue_index)
+{
+	return READ_ONCE(adapter->rx_qstats[queue_index].no_buffer_total);
+}
+
+/*
+ * Fold the last sample into retired once the queue is freed: the next
+ * registration restarts PHYP's counter at 0. The fold leaves
+ * no_buffer_total unchanged.
+ */
+static void ibmveth_retire_rx_no_buffer(struct ibmveth_adapter *adapter,
+					int queue_index)
+{
+	struct ibmveth_rx_queue_stats *qstats;
+
+	qstats = &adapter->rx_qstats[queue_index];
+	IBMVETH_STAT_ADD(qstats->no_buffer_retired, qstats->no_buffer_drops);
+	WRITE_ONCE(qstats->no_buffer_drops, 0);
 }
 
 /* replenish routine */
@@ -1430,16 +1468,26 @@ static void ibmveth_leak_rx_memory(struct ibmveth_adapter *adapter)
  * CMO partitions are single-queue and must not keep it mapped at
  * remove, and the unmap clears the adapter's TCEs before the pages are
  * freed.
+ *
+ * PHYP zeroes the buffer-list pages on free, so each queue's no-buffer
+ * counter is sampled before H_FREE_LOGICAL_LAN and retired after it.
  */
 static void ibmveth_free_all_queues(struct ibmveth_adapter *adapter)
 {
 	long lpar_rc;
+	int i;
+
+	for (i = 0; i < adapter->num_rx_queues; i++)
+		ibmveth_update_rx_no_buffer(adapter, i);
 
 	lpar_rc = ibmveth_free_logical_lan(adapter);
 	if (lpar_rc != H_SUCCESS)
 		netdev_err(adapter->netdev,
 			   "h_free_logical_lan failed: %ld\n", lpar_rc);
 
+	for (i = 0; i < adapter->num_rx_queues; i++)
+		ibmveth_retire_rx_no_buffer(adapter, i);
+
 	if (lpar_rc != H_SUCCESS && lpar_rc != H_PARAMETER &&
 	    adapter->multi_queue)
 		ibmveth_leak_rx_memory(adapter);
@@ -1651,7 +1699,6 @@ out:
 static int ibmveth_close(struct net_device *netdev)
 {
 	struct ibmveth_adapter *adapter = netdev_priv(netdev);
-	int i;
 
 	/* change_mtu, pool sysfs, set_csum and set_tso call close() and
 	 * open() directly. If that open() fails, IFF_UP stays set and
@@ -1670,8 +1717,6 @@ static int ibmveth_close(struct net_device *netdev)
 	adapter->mq_hfunc_reopened = false;
 
 	ibmveth_free_all_queues(adapter);
-	for (i = 0; i < adapter->num_rx_queues; i++)
-		ibmveth_update_rx_no_buffer(adapter, i);
 	ibmveth_free_buffer_pools(adapter);
 	ibmveth_cleanup_rx_resources(adapter);
 	ibmveth_free_filter_list(adapter);
@@ -1966,6 +2011,17 @@ static u64 ibmveth_sum_rx_qstat(struct ibmveth_adapter *adapter, size_t off)
 	return total;
 }
 
+static u64 ibmveth_sum_rx_no_buffer(struct ibmveth_adapter *adapter)
+{
+	u64 total = 0;
+	int i;
+
+	for (i = 0; i < IBMVETH_MAX_RX_QUEUES; i++)
+		total += ibmveth_rx_no_buffer_total(adapter, i);
+
+	return total;
+}
+
 static u64 ibmveth_sum_tx_qstat(struct ibmveth_adapter *adapter, size_t off)
 {
 	u64 total = 0;
@@ -1990,6 +2046,8 @@ static u64 ibmveth_ethtool_adapter_stat(struct ibmveth_adapter *adapter,
 		return ibmveth_sum_rx_qstat(adapter, stat->off);
 	case IBMVETH_STAT_TX_QSUM:
 		return ibmveth_sum_tx_qstat(adapter, stat->off);
+	case IBMVETH_STAT_RX_NO_BUFFER:
+		return ibmveth_sum_rx_no_buffer(adapter);
 	case IBMVETH_STAT_ADAPTER:
 		break;
 	}
@@ -2843,6 +2901,9 @@ static netdev_features_t ibmveth_features_check(struct sk_buff *skb,
  * @stats: rtnl link statistics storage
  *
  * Sums per-queue rx_qstats and tx_qstats into the rtnl counters.
+ * rx_missed_errors is the PHYP no-buffer sum (retired plus the value
+ * from the last replenish pass), which if_link.h counts separately
+ * from rx_dropped.
  * Walk the full allocated arrays (not the live queue count) so shrinking
  * channels cannot make the totals go backwards.
  */
@@ -2857,6 +2918,7 @@ static void ibmveth_get_stats64(struct net_device *dev,
 		stats->rx_bytes += READ_ONCE(adapter->rx_qstats[i].bytes);
 		stats->rx_dropped += READ_ONCE(adapter->rx_qstats[i].dropped);
 	}
+	stats->rx_missed_errors = ibmveth_sum_rx_no_buffer(adapter);
 
 	for (i = 0; i < IBMVETH_MAX_QUEUES; i++) {
 		stats->tx_packets += READ_ONCE(adapter->tx_qstats[i].packets);
diff --git a/drivers/net/ethernet/ibm/ibmveth.h b/drivers/net/ethernet/ibm/ibmveth.h
index d45f173edda2..d6d28b75dd99 100644
--- a/drivers/net/ethernet/ibm/ibmveth.h
+++ b/drivers/net/ethernet/ibm/ibmveth.h
@@ -250,8 +250,12 @@ struct ibmveth_rx_queue_stats {
 	u64 large_packets;
 	u64 invalid_buffers;
 	u64 dropped;
-	/* PHYP's drop count from the buffer-list page. */
+	/* PHYP's per-page absolute drop count for the live page. */
 	u64 no_buffer_drops;
+	/* Absolutes from retired pages or seen before a lower reading. */
+	u64 no_buffer_retired;
+	/* no_buffer_retired + no_buffer_drops, for lockless readers. */
+	u64 no_buffer_total;
 	u64 replenish_task_cycles;
 	u64 replenish_no_mem;
 	u64 replenish_add_buff_failure;
-- 
2.50.1 (Apple Git-155)


