Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3FB606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 02:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=keDaNMZt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx63y61Z6z30VV;
	Sat, 26 Dec 2026 13:29:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798252142;
	cv=none; b=Pk2FEeHOM/O4UR/KHYRKuYJpXXQWGpbly3W4b8UQWEDAMXXqRkTLsIQxpHf/GSYqHE2nWzQlsoXDjTOPiS1Ohp4ci9ksUyHKeGD3v4G4yDqq4X+gCpk9GfHA6AZBYpgqC1RUI8IglZ5mrgpDfDXzYc8uv7UkUw1JY8CfOOxx6/wwWsI7n5pAh1y80R24QwVJr4d0GrzMEatBjsaXkBS2mOfD37g8SYZLshpDledxLJtWZ2raKxdFOEbXdz4FXvdSH4Yvikgv4PuDrHgmAQOcM/f2tpBJyuV1c/1ZfxGZk1glt6Zz2h+Dwo+QQVL/oX1fSakgrHW6XdPFt+sDiJyfBA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798252142; c=relaxed/relaxed;
	bh=Lwc5MpMlpaSy0LFsPj0iSxsu8By2wK3uXpBlJmNqQeY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QGoN+zI6SEbiuOjkJ5AlCOcAmg4pr2jvayYa0t/g9qzBN2qKiUbsUZIURMcrl9MwJEh3ex2jfqczdmdh+1TDgh8uJd8xH/8WhscOcsypCcQ//SQCSV1856/mFPD899WIwVBMHz8e5vH8VqS/eIviivxy5XCPcn5I9NDghPn9+bjYQBTPzqWzu58hNEwLTBd+zdcsxGqA0eFIyynGuMFmjVvzmyzY1Fg1dbg3pWe3vJW+6vVyy3+VeiHjJZtiihE619fOP4tHeCH7QvFSeVvTzgu3Z3luyOl7GMYb9CWW+Q6b3eup/VduI2RgwCd/AV00c8N/NyaLlKF3VUKfXWxo2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=keDaNMZt; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=keDaNMZt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx63y0pmBz30VQ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 13:29:01 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ00F7R2349645;
	Sat, 26 Dec 2026 02:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Lwc5MpMlpaSy0LFsP
	j0iSxsu8By2wK3uXpBlJmNqQeY=; b=keDaNMZtqZknZpVmEdtAOUd/gIgqpx09g
	F57x4jc6drB8w1m49r76xLsKxCxbc53i1jbFVT+6AY3rd20AlsgF4vSYbSRM2vS4
	9uRnPkcbvMNmZw1IRo16b337u/8RGvwH72GHOt0Ifirt0Wt7uFEidQUKidqUlifq
	bfvYqjxXxO/Ik4QHRX5PxPIR7K6QkAOMGZCB8IL3kokIEJarLVUfLnga4rW3vlWm
	hkFFghZWxa1b94sEAwEoZj5udYq/Smncuf7zTjvQqEWuvyRcQacMGsCsbeDgEswI
	e3cjO7Y8s1fz40w46gYRGMhQyP9grhmUImRpW/P8YX4Pp6XkN/nmw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkuaaf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:28:51 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnPsU2961231;
	Sat, 26 Dec 2026 02:28:51 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4js4r5n4n4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 02:28:51 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ2Soph34865684
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 02:28:50 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D84A45805E;
	Sat, 26 Dec 2026 02:28:49 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4869B58052;
	Sat, 26 Dec 2026 02:28:45 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 02:28:44 +0000 (GMT)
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
Subject: [PATCH v4 1/5] powerpc/numa: Use vphn_get_nid() in find_and_update_cpu_nid()
Date: Sat, 26 Dec 2026 07:58:16 +0530
Message-ID: <20261226022815.250406-8-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226022815.250406-7-srikar@linux.ibm.com>
References: <20261226022815.250406-7-srikar@linux.ibm.com>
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
X-Proofpoint-GUID: 7pfkj5WpiFxtjUwik26HLyK2hGYBtL3x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfXy9bCZmmvzKGy
 rFtmUaztDpWvA6gn6tIMenSpFZE7vEkMWUZOmRRAAMWHA5YBEszwWQbJGD7+hVMBck+EkKLcl5e
 UFqIjV1o/8s2jXlL34+8GHo8NyTkn+U=
X-Proofpoint-ORIG-GUID: Fs26UaHwy-m8KOMN9_-dyvUEd8YvW71o
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2f2664 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=9whf7uUD2HCpeIwX8hUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNyBTYWx0ZWRfX7aoxbVPomgLZ
 EMS0AgAvAFJKDTUf0csQMgngtxfWZuBxPGER2RWDjV9Ovdqy3LCLSApg6cZEPfApCD4mHN2vmk6
 /V2r1hK7lGEVVWe0doo7L8CHaEycvOI+GhhKMoyeFrwt9a5yvRsgxpum8uFrWuenZgIQ6KwufSa
 FZnDHCt7CK0Y9F+DGpCx701mgcVUebD4KYb/tGJ2Qpl9Nl3e7eIRdihJvEm/UDc1ZmLZOFz32VD
 B8r7lq7qMhoUWwVazwoxc6tevSRQiaG8HYGqIq9gWpYQ4rr1tKTsJbQsZI/hMuwzAE0dVLA8iog
 ICZ5PT0+nB/eNS3yP60AC39OupG327vfw64KHA72iDEXNLLm2XBTZZPLJJNFAHt5Y4X08rBal+o
 gdl5HPxLKE0mG+QIY0HATQf8mjtdAKd8BAZoiHgHNd1sU+yBoMGyG5c3OS7OksWEDpv04FJQfgo
 w9FpzN3pDgjL7r18lFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260007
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


