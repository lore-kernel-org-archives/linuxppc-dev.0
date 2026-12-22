Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08343606A337
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 13:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FISIg+MX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtx5Z3c5hz3bgh;
	Wed, 23 Dec 2026 00:37:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797946674;
	cv=none; b=NjGYsOv6CAn6zb0d5P4PFKOG9TkMtStT615iF66qf87mQ7o7YT5tlGvlW5Uhoxu65QcHMBWpX2So10p/RYfn39UfWqbOhyWu1IIahNJ7olgm34BfEBuSUXv1HG5ZOF1jVN9kHYNo0mFdkQ3/KpfQt3Op2vdOIpyqVI9CRg/96I70ZtDLmQJOd3sIEluZOCQ+yYq/vodcV8GMaSgyFW6MExk9Q/mBYWBwW/9v/ZZoooa4sGffNSO3GChZrNo1TYLna80EUQX5hyshDrhsabo0sv+nulR46fFON6jy25CCZFLsfqnnA589HjcJaYgOkU5sIIIMCGLN9y+B7GL+LDXfHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797946674; c=relaxed/relaxed;
	bh=hLQQewvoAgOeKn6Un6Py9kYSEUQE1QoEXkmH8eKN8D0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Dt68ubP1v+cx/oHtw4jRiXpoHh/KQy4q5uGtTs4VkVOSG7aY1zyTAZ/WjXkE9mbBknv1M+0yaQ73Io/MSLLzRH6amHjr+VzHpqXGtkr0PBFv9TcMc/GEI9FG7H5AynaFa5WEkFYGzDzNNWgcjmnkJCC3JCBc5kOot5gmioYfLXAG3LUVbHF/Me+M35McUzhqOgcbri965z8y3hG+Ul/AoUXoZ3Us5CJc8OXMjWkSxBIZGht/fMJyvXIp4sTBC/qe5tQzzWGjoJlkKMQsIlhivcaLiOQfRVczys8vUXAD7Ulreg+RyFB/oW2HscI64q9yysmzE6tIbQN9R1llbgW3gQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FISIg+MX; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FISIg+MX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtx5Y6ZqFz3bjW
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 00:37:53 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXVWD584976;
	Tue, 22 Dec 2026 13:37:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=hLQQewvoAgOeKn6Un
	6Py9kYSEUQE1QoEXkmH8eKN8D0=; b=FISIg+MXw01q9svRfdAxlhEEowQz5aGJ2
	xE+HSOX8afUEiS9hJI/AJ5EX4o8e3lypP/SROIFAW04Ftk5Ib6RwR/EO44ijqtCp
	Rfkz/ugDleUBG8TRySXKCAZlNZYm4AWAQVaB3HdyM+freJ+jaImyYrp37Igp0N6w
	s/N44Q3hnSRwN2jTOGjiPA3LohmW5lSZdZA/IPkf/TKJ4c8BF/nqqqsJosRKTRva
	WI5lhqjy/hiX4N3iwGIgWOuTupfpBZdiUH1G3RCzcN7Nxh0ZqFbxD5hBlQ4wAFEx
	mBTs7gHZSFMlSIIp2Vz8VbcjVzdtE2K3icAbd0qMtzjInDSl+LWQQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefjeu6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:38 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYTfR2328658;
	Tue, 22 Dec 2026 13:37:37 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19g90y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:37 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDbZQS30212692
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:37:35 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BEF245803F;
	Tue, 22 Dec 2026 13:37:35 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ACAEB58056;
	Tue, 22 Dec 2026 13:37:32 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:32 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 01/11] powerpc/numa: Remove stale topology_inited
Date: Tue, 22 Dec 2026 19:07:16 +0530
Message-ID: <20261222133726.206675-2-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222133726.206675-1-sshegde@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2a7d22 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=-zJfSTzR8IqYpNJqM6EA:9
X-Proofpoint-ORIG-GUID: q6a0ZoD_e-VEgnXqaF2c1Xpvr6pENADr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX15qlF/VxtjaV
 76TOOZZ72waQnxGSt8Cl6PutkoLr/XApG1Lar7sfkEO6YDPAl6DO42FUgOiDNyk+mhM7YSEKc7l
 e+14OnZ52Jgg1/aGE+xIdJy5g0DPKpOgwfLTKnhQc6cLnQ4f42Wmh2+HgyMABJsdBBQqRMWcoNu
 cw223EtVAynDBwg6/PLWDDfdRl90uE86aMndt0vQSonozHuz6AdnWRiIxeFzzV6TVNJsADcwmOR
 Ax8lTVIV7xwH+awswjdqG6gHSoVlMJDGXq+VQpZ6BQ5lJ2o76holgVPpEx3uqG1v1d5xKV4B15w
 cCxEmSoVZu2LgBis8QnzUb9oCbSEiPo+lm5IYXdTMO7rQoy0nq1iR3kZvGni2sbPaGZn2ISnPoE
 gqxRgRnaH0ZU9pVIZycvrBOTxJ9uZSQ0B2uqEiucj9a/gSNi73WSvGF8O9R0hU3guLi9Mw4+D/7
 E30SoTKW0jO+QT8tkog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX8r3F2ZbpcYw9
 FDi/uxWQjZwXtyX15pPjshzV21Mqa1KiPG+5ZjVAboMVFoACrcsRsU2PZ+x36rzenAGONgPftq3
 s/7MYryUHc30TsGKX1khR/18wu0JyVU=
X-Proofpoint-GUID: 5cN4Pmsg28QO35naJceZNVEEiFFpqsXu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

topology_inited is set to 1 by topology_update_init(), but is never
read anywhere.

Since topology_update_init() has no other side effects, the initcall
does not do anything meaningful.

Remove the unused variable and its associated initcall.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/mm/numa.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 489f9cbc0b76..33ee9cf3ac88 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -1420,8 +1420,6 @@ u64 memory_hotplug_max(void)
 
 /* Virtual Processor Home Node (VPHN) support */
 #ifdef CONFIG_PPC_SPLPAR
-static int topology_inited;
-
 void find_and_update_cpu_nid(int cpu)
 {
 	__be32 associativity[VPHN_ASSOC_BUFSIZE] = {0};
@@ -1443,13 +1441,6 @@ void find_and_update_cpu_nid(int cpu)
 
 	pr_debug("%s:%d cpu %d nid %d\n", __func__, __LINE__, cpu, new_nid);
 }
-
-static int topology_update_init(void)
-{
-	topology_inited = 1;
-	return 0;
-}
-device_initcall(topology_update_init);
 #endif /* CONFIG_PPC_SPLPAR */
 
 int cpu_to_coregroup_id(int cpu)
-- 
2.52.0


