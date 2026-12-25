Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5D4606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 07:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oV0AKMsp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwctg3MwWz2ykf;
	Fri, 25 Dec 2026 18:34:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798184059;
	cv=none; b=DY8lzeiNOWTVQUtjdfiU86puxm5bIh0k7O3lPX0qwFF3U3HLspIYRWKKPa/Q/AgIj84IpMPZj/JdHgkizu+OoqxUBg1nlSjV1qAjJnnDW50oZ9pz7iLjOnNH9J38i9QR3TDpmcJnwSFV2SdnUi0dhj62vLKjC6m8sAEgx0GpSoOd3ZVjgDtlvHTRv20ocoWaglDleclASi3/9G282itTZl5RDMkiF/t0Ks4Z2ywIIGzI6nW29bSHyaQXLgMOqkVsyBwUA68ijfbjfoY7socCZs8ApXG4xnc8Tlj4uBhylpaatX3HjNQ4LGBr2zmVMGQ23GLLQ0NCEJ1mRATnIROWIg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798184059; c=relaxed/relaxed;
	bh=Lwc5MpMlpaSy0LFsPj0iSxsu8By2wK3uXpBlJmNqQeY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=jcF8B6ZsNHxMgJ5ioH3JSqIwkWchnx/3OdXX9ZjB9SawnsP9rJn3Gqa/1YZu6/0oaoB0aUchuBC39UqDLENLYVtJ77gUo6hfdkpuZhtr+nQmpfgtyR0iqWSjOe5MzOQvuW2Xkq3pmf2JTgAfCzDzkmYicZ6MoOQfxjU85qM3uNrEtK0WQVQeRD2JjLjL4hPJpUp/vvuWh4l03xW3+FjRnwzLl5bV6eTjyz3u+5O+KxSaZ4v3+Zl9nLztcoAMS9VRHN+ael5mAd7IPu4KsYedmZt2p/R5fru2dx4JadcyW1zVZaG5QFoc4RX2gSuWMfuKpPgCDpYH0xyUNuEAmtG+KQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oV0AKMsp; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oV0AKMsp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwctf6D6lz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 18:34:18 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41NTV154493;
	Fri, 25 Dec 2026 07:34:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Lwc5MpMlpaSy0LFsP
	j0iSxsu8By2wK3uXpBlJmNqQeY=; b=oV0AKMspHsxM6aWOowA1mcoGorIRD095m
	eqahaEDjOcYIUJdAseOUUksAyrO3IhtKuD+SwZA1OnAhc6fxg1hGUoFsOYNfbAD4
	K8V3SyRafBZC4TrGFHRoM7uZ/pBhoViUyhwlVLPId24fgi+6+WXgEx3gm7Rh05Fa
	DB+P7h/9o/iOUobjWdf57SZisbMu1o5TYuQMuajBDmsHP6qzudPs+wxlPkwW6Qqa
	liLkGFqpJr5ZBc8d/Yw1MoO34WdjVGOuUHahJFe5UCC1RcfE5SDRIBcrIU0YMuBl
	hvbXOUEGCDB3PoIc5dfVcZ++U20xSc844k72NeVUr6l+T00bIno4w==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5hdsc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:10 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP44IsO2115773;
	Fri, 25 Dec 2026 07:34:09 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jscrw95cs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:34:09 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BP7Y8et18023138
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 07:34:08 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 106FC58063;
	Fri, 25 Dec 2026 07:34:08 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5E9415805E;
	Fri, 25 Dec 2026 07:34:03 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.153.152])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 25 Dec 2026 07:34:02 +0000 (GMT)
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
Subject: [PATCH v3 1/5] powerpc/numa: Use vphn_get_nid() in find_and_update_cpu_nid()
Date: Fri, 25 Dec 2026 12:58:19 +0530
Message-ID: <20261225072818.125821-8-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225072818.125821-7-srikar@linux.ibm.com>
References: <20261225072818.125821-7-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfXzKr8vlze5SdG
 mVS7V1I45RshawMVMl7InsGnDzS6q5TlcMbks7fvRAiNkoxfZnTvc5oDN1i136tGrC5OGEhs1Wu
 bTsdz+Oy3S78mklorATZ9p0jTkW0D2E=
X-Proofpoint-GUID: 0CWZGdupckEW3MF6fUCgAsdzhJkOfmh8
X-Proofpoint-ORIG-GUID: jrH1xIsVzFCgL3ZpM6xEDiMP37CEAKZK
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2e1c72 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=9whf7uUD2HCpeIwX8hUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfX+xe3gkHHa7ID
 o2xaxPpcAuIadQYLQta+//iX4Xzdb4HcxKEWQwGfx7VFJSbUrbN9jdzE83gPNISZhAgVX8Iigrk
 nmWWbHQMFDbkWjrSCCqd81IWWyVJwCl37znWf9sVbttb9b4MpzE9m1qHGPPRV7Sj38AatGA5AJw
 x21+/+HJ0QgnG3v/rTAZ2j9BDJ/s5ImN+lV8yS9MOSzRmxdsC8utEk+oHP2PYHKj2xIpwzXCFK1
 ymoIBedcDiD5Sfq2nWYMuDVejQ0/Hg4v4DIxxcMcrbLkLrEZIYcF+AFwLqHHEXbCi5PVNvs6lwL
 SU1XSZYmVNKL4mQjf8ZG2hk1rzMayLPXC/+DNsvjNoxyxVix3Mlzt5jlBQN75BbxuaAlH4UV7zV
 y3Pg4mYTkykL04/wyIAvPk96mywL/BxC1GheAfXHmsob/hliFw57dASwdIXI4w/LVKvkwfRQ3Hn
 KI/gCxfqYmBjIhQK2DA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250029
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


