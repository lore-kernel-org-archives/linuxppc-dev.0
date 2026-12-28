Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4647D606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 06:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r/zAOdqh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyRXb0ynnz2ygn;
	Mon, 28 Dec 2026 17:39:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798439999;
	cv=none; b=otq/zePzrq2I9/t6hM8PSvq3Z9ztfQSDTZ+thnK5Ljh4yyXiC7Ntou5KQeLLRlCcogigECn05MiyK8BEXrXcuF7heuBeSGlV9MWYCNxZXms/P7skquf0VDUpdFH2UCsdab2Ch3i6l4asa5PX53sgFDvxRThP/n18pUKuUZKuNpYCjyoBwXZZeC0259tRRZhCc7iUnk9J8KGC7lEMo9r3wZGdgyQM25QxrSgThwIilIH7qBQX4K2wyelJXi558HmST8MrXrtfCEXBr1srz/xrXvqQBQ0vNWg5t8NKRAxYYv/mYrd8N5K/2iBSwigkUIGSvLiT9G4JUWPezJfW1TlQNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798439999; c=relaxed/relaxed;
	bh=Lwc5MpMlpaSy0LFsPj0iSxsu8By2wK3uXpBlJmNqQeY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MolZnJsw+kajCMESC4/95Q67lwF04aR1R4XEIbarjePLNELksvUhHOnsUy41KE5Qqf/MWst1QNvtBTtK35RKlzi0k9/9Vdaved9WVozk1LQoaLb87SSdFgMRZZVLwKhBuNwP2pAfhJ5T4fk/Oti1Cdxr45SH9BOvdct7YE+VyunyCZKSGMDdxtZBqNVs7av2aAjYThE6gJ4+bPXpH0r8qJJeZzwXBQwXrbTu3K0NRzBAZANB+jaArhsru5OQMIQf1VpqZn6/yWJ17YUVnyafLfKW7LwiuO+zmjaM5+qXiBl0UanOQUg/GKJjOUF7cVXIa5gYhQb8UqO/uq4zC9eDlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r/zAOdqh; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r/zAOdqh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyRXZ1xXXz2ygm
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 17:39:58 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40mbU2461023;
	Mon, 28 Dec 2026 06:39:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Lwc5MpMlpaSy0LFsP
	j0iSxsu8By2wK3uXpBlJmNqQeY=; b=r/zAOdqh4wnSIzJIn2p5sj+f+gby4IVvM
	HnZ3mRcxNcEhdnXVQl9CpsQnHyPkjC7Rrsx14v2Ctv52HUTuf2jjgEY8ATUaH8R+
	GXvjqDjHyvve6+AGSUukJHeBFhYYc13YLUjvZ4F9ojJ4vj8+xWiEG/b9LSho8zfT
	lzNPRkNUFvg7Pp/k4pqIHmxHaUUAucE5Vi/9UOken4ItZ36ZL46dEKkCRDZK2V2v
	BaUuo9HJnRd+of5nb7ExRHzJthkpBoo0MLzv6UsgbD2sMBAQjGy4eZ8F5Cdajcp3
	kY+UpDb80XvDI+Kb1WMDb+p/x+V6wGa1iLofLstI/a/lEnhBnEbpQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58qwmqc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:39:49 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nOKj2381328;
	Mon, 28 Dec 2026 06:39:49 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtrwjkhsv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:39:49 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS6dl3l33554986
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 06:39:47 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B44DB5805E;
	Mon, 28 Dec 2026 06:39:47 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B687958052;
	Mon, 28 Dec 2026 06:39:35 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.52.181])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 06:39:34 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>, Nysal Jan <nysal@linux.ibm.com>,
        Haren Myneni <haren@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>
Subject: [PATCH v5 2/6] powerpc/numa: Use vphn_get_nid() in find_and_update_cpu_nid()
Date: Mon, 28 Dec 2026 12:08:30 +0530
Message-ID: <20261228063829.755914-10-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228063829.755914-8-srikar@linux.ibm.com>
References: <20261228063829.755914-8-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX7vSLAGAMIhyD
 uYiPltbbkxr5m5iMHw08pt4hdRa5mhy+MFTUvJCSnJV83YQ1iV5brI8/rT/tA+4fXHp2Uesc8mt
 DjY2qGHCtdB1S11RrlVsA8shc3vQj+RqjyzrvXpSfpERdZjF21hQRcL+bZDlxOwiX8fDb7usEfS
 IbMLZXhPRfF3HE0I/HFtN+uiEUXMh8N3mZbSqSYlPzohL9+dqrkkLxlzRqFUyiOSDwEwcj+srUI
 TJeUB/0wjUZYn1QBmzDOcRNhkEzurTKEjc9IWR4qd4CDF9NaIZTtiBdpDd/kiUQpOfHYm6s3LIO
 b5e3ermCPEmw/NCORUESrKj8IeqzL6BtLhcOwZ1VWaBrN90s1bKAYmKc/NmbOcHAo9JfC2uM/qe
 CqbuaJpHedIBW9BpVf2+Sj9+OylsY5mFyCSy0zmBlIYrY15oCXXvr2o4cQWV0kU9hc2+wZSwORv
 ny4GPEy+1X2idzay5DQ==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b320436 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=9whf7uUD2HCpeIwX8hUA:9
X-Proofpoint-GUID: rDbEDxamZoFwhMAPM6_raFrnRL9Z-ZGn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfXzL4etvuw22ip
 8Hj13f4OIqjvIXZ6aha4nc/izslybROCZb5DgxI7g5xK2AEj/Z3YeIWMWyEEWeqx3pHtextrx9Q
 85A81+xOyuO6BdpvelED89hXdpCwLug=
X-Proofpoint-ORIG-GUID: yYNGDlKPTBJpV335VfFMcNkXs_I-2skq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280024
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

find_and_update_cpu_nid() currently retrieves the CPU's associativity
using vphn_get_associativity() and converts it to a NUMA node using
associativity_to_nid().

Use the existing vphn_get_nid() helper to perform this lookup and
conversion, avoiding duplication of the VPHN lookup logic.

This also prepares the helper for subsequent changes that separate
NUMA node determination from assignment.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/mm/numa.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 489f9cbc0b76..81345107f386 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -1424,15 +1424,7 @@ static int topology_inited;
 
 void find_and_update_cpu_nid(int cpu)
 {
-	__be32 associativity[VPHN_ASSOC_BUFSIZE] = {0};
-	int new_nid;
-
-	/* Use associativity from first thread for all siblings */
-	if (vphn_get_associativity(cpu, associativity))
-		return;
-
-	/* Do not have previous associativity, so find it now. */
-	new_nid = associativity_to_nid(associativity);
+	int new_nid = vphn_get_nid(cpu);
 
 	if (new_nid < 0 || !node_possible(new_nid))
 		new_nid = first_online_node;
-- 
2.52.0


