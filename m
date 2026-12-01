Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD41606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aN2gG/+9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf9JT1pCBz3fF2;
	Wed, 02 Dec 2026 06:03:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796151785;
	cv=none; b=PhysfMGOLK2pmWBXZul3O7uHnvubZPLuZuXFQfCHTXrhi3/hUsAdZHcUHNcMw5a0diG2iTvtPalHDFU1erwQ1SW/tZX6Y0Bd9IumcLOwp2enERD+WxBviB06usUW/zHP1vyWm72saiJJ+VG2UzMEZwWlRr+Yqfbe7GlMP8lLGd2ZT0fjMP05uG6/XTtNILmQG7FFy47B5Ivgvs+fxacHv1dR2v/81yVq2sjelNZr1Sub2YbVI4UhqSr6W4wM7NYZaJglg2sWpsHsgBmTL1OMUDrEQ+HCbLLsOZx8yHKow60plkdEWmQ4SmWLG3t04VuQUF7rkWiCki8eo5scho+K9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796151785; c=relaxed/relaxed;
	bh=mWV8bkedOrbXDoGSG0sNSnCcpFZESAdbIcxPKEQD1v4=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=POV6van7arqYt2/PTLqUxbevLL+5tNipIq9zxJBmXFPSwjf0hZI/0JnlARmFMAlmLtcNMdp2SVAB69P4YVBNgHBQaonH9AWcKcqZDswma2ULo1SAT3oxZShlcLdpy9WkBCI+HwX8g8Zx5Wk/xmEAJoUOY/wJ1W/aFD6Fq8Snj8uwOCs/+WAsbrss8snxBJ0t7DJCQPqjaf3wBl4J2i56eAPQCPX2AQJJE2b6AcOGMS7YDad+pSeQx3M4zp5iG/7/GaMVdxUQQvs/L51af1qqWwnnpsM+YTE05BjIQycb+Vy0WcRykaIjkVNdr+2wyAh5NNQOdSoTBENpTO/kBjGxkQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aN2gG/+9; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aN2gG/+9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf9JS3Qb8z3fD0
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:03:04 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F5x2T2132459;
	Tue, 1 Dec 2026 19:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=mWV8bkedOrbXDoGSG
	0sNSnCcpFZESAdbIcxPKEQD1v4=; b=aN2gG/+9w1ID/Xfn4K+uZwaMgRKk02k5g
	i+0D2aCAFxARB6+pB/h+I6Dh7qQ3BXYaEjPbK47I1UU/lSYpTAygI7ERvU1MtCXx
	hl0H+UIGgxTYWrKXuXUK7O5188Ok3pedjOqE0uOt77ekl2rLOBsEM1sSuEBQjLd1
	QNEA1LT95PeDyjFOAEnMyW520E5ZsJ3Kj7UAFjtzEwnMW4nKYPCtUVdIg9ikPnjT
	/DRGBaJvz2jhWEJ3bAMk9go8T/ZI/hdTKIuaD2x8O+gKAz/ls9Umbei0ZMSZBrww
	OuczIpxm6vlSNtXhF6nhNukkk4Xg8EaP03o5ST3sQ7o9t5Qc1lDeg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5xbk4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:02:33 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0C631655576;
	Tue, 1 Dec 2026 19:02:33 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnj15r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 19:02:33 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1J2UuM25625252
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 19:02:30 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B7ECF5804B;
	Tue,  1 Dec 2026 19:02:30 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5AAC658066;
	Tue,  1 Dec 2026 19:02:27 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.67.162.22])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 19:02:27 +0000 (GMT)
From: Mingming Cao <mmc@linux.ibm.com>
To: netdev@vger.kernel.org
Cc: Mingming Cao <mmc@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org, horms@kernel.org,
        davemarq@linux.ibm.com, haren@linux.ibm.com, ricklind@linux.ibm.com,
        bjking1@linux.ibm.com, shaik.abdulla1@ibm.com, willemb@google.com,
        jeff@garzik.org
Subject: [PATCH net-next v9 01/13] ibmveth: Keep a buffer pool enabled after its allocation fails
Date: Tue,  1 Dec 2026 11:02:04 -0800
Message-Id: <20261201190216.62407-2-mmc@linux.ibm.com>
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
X-Proofpoint-GUID: nUBpV3_FmhvzbNHfFyn6JHTjWv10-j4_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfXzEDtqfu7DDi5
 xa9mMdWl44Mdsls+pgDX2c6/iYQlXf6wGaJYFegrNTzQpZ7IBDHakX/2RE/hoaXYapsqLs/0h32
 Nq5kLlqMS0jvjdB/f03fcr66EvaXTZ4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NCBTYWx0ZWRfX7bNeXkr8FMyc
 umqnzNpXyguf2e8aABxEm622xMnevvgrVPT/zlrsCWNj/I42qzcsTvJQchKTVdLKpzkwHQjPnNy
 i/ys23rfzZx6ZnDPXVWDyh6ZFI5pZqpL75Z4aSOHg63VgWse/dGjA7UoyXj1QQ/xkmMEYdZAl6t
 EqIfbsDD+Yybmb6GutiNkua87UCF+w0XOt0t+TZSp95iMGhWNkUMbeYwTVDjldBlh33Hj6e9eX8
 EuHNBAa4saf+Aw70PRvsi6sox+u5chO5tREFWMiaDbYPEIYZx+0V/L/yVevBWY6KuNqG/inSSd6
 HJakuZok2fc1Kd9GazRvw6jtn5AwSNb/2eVDCfS+RkRIJ8e+t/VJdY8XdjHIMyoLRK+MYQzwlko
 Z7z3xx5X0wanL34BBiZtoSE0rum2PaNg0Elbv2uCYeMoSVSStvpRZ/HavkRi7Er5Eaw1YKr2Yzn
 9r5QaHPUwAro39eQjaQ==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0f19ca cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=ttY-5EHbicaBvACVGl4A:9
X-Proofpoint-ORIG-GUID: jCgF9IinfRNKSFXuC1Ud6aMWnQub8zVz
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

When a buffer pool cannot be allocated in open(),
ibmveth_alloc_queue_buffer_pools() clears the pool's active flag.
Nothing sets it again except an MTU change or a pool sysfs write, so
every later open() runs without that pool, possibly without one large
enough for the MTU. With multi-queue RX, later in this series, every
queue copies queue 0's pool flags on open(), so a failure on queue 0
would disable that pool on all queues.

The clear came with commit 860f242eb534 ("[PATCH] ibmveth change
buffer pools dynamically"), whose unwind freed only active pools. The
unwind now frees every pool, and ibmveth_free_buffer_pool() handles
one that was never allocated, so the clear no longer serves the
unwind. Drop it, so open() still fails with -ENOMEM and the next
open() retries the pool. This only changes what happens after an
allocation failure, so it goes to net-next.

Found by code review; not reported from the field.

Fixes: 860f242eb534 ("[PATCH] ibmveth change buffer pools dynamically")
Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
---
 drivers/net/ethernet/ibm/ibmveth.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ethernet/ibm/ibmveth.c b/drivers/net/ethernet/ibm/ibmveth.c
index e121faf50f04..388cfa43f514 100644
--- a/drivers/net/ethernet/ibm/ibmveth.c
+++ b/drivers/net/ethernet/ibm/ibmveth.c
@@ -866,7 +866,6 @@ static int ibmveth_alloc_queue_buffer_pools(struct ibmveth_adapter *adapter,
 				   queue, i,
 				   bpool->buff_size,
 				   bpool->size);
-			bpool->active = 0;
 			/* Undo the pools this queue already allocated; the
 			 * failed one freed its own partial allocation.
 			 */
-- 
2.50.1 (Apple Git-155)


