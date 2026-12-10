Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDD7606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 05:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I0uWpFru
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlMKJ1yfmz2ygm;
	Thu, 10 Dec 2026 16:51:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796881908;
	cv=none; b=j0Kz0CiVMOXph1u/04KLJFufrPJLbXdBRv7NtVLBzoki4hXWWbKXOh10XY8v6xClUw5FGpPwp4n5GD1cdRe0wkrDg6dszFx3iSKkl8W7KvBfcThZKY9hBQvmnVJNcrCtBILGwTvQBQKSsp3GvJ8QCJUsbSMzCrMjIRggAIhNswzmxAb4FsrYj7o0f3RptUDCXVAAXDQjvo2qU+QrnTTCY/q9Nxz7DpKqsBHuXs2jlQVXNPiEKYVsE92TCnsDiSGo1PvCuidOMRksh0KMadWP33vmoNaCzDTBPVHBglKRWt+n8KXkcac7DIeoKis5fvuXcoyzeU9x3Ns/Y407/WUrfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796881908; c=relaxed/relaxed;
	bh=C1EF/uLXLfRRa1gm1D4Q/0S7o4FDIpwYjvHlSxfftO8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Si3ioFyn1E2zS3zGMjkv3JLw05y9iUKtvTifCkP3ggMBq9uwmNzHGPozS5ZSQ6NlEJMoDUbv+o79g6+0sKJtiJz0LjkcafcC2HWDKmEE+33UupPALhBpWjdYmseTu+Sm/0m+BRABKYyu46wCWLMJbuXZUgNNU9h1YLPnI6g+8fuzP0yuOt6glLjohtWsIYjo4mBILW2oV+LaglZVxpsxbNv7mRxj95SKYv19o8TxeeMImgTzPz1g6epg+LyRLXWNKH9NI45V2943d0AnNcIgTHCHAGWOxIodaWp529Au4fiRrxdNGKoGyfwaul5KD8SdoMX9YjePitF39THYIHQdgg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I0uWpFru; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I0uWpFru;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlMKH3D6Bz2xlq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 16:51:47 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LpbTh2219732;
	Thu, 10 Dec 2026 05:51:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=C1EF/uLXLfRRa1gm1
	D4Q/0S7o4FDIpwYjvHlSxfftO8=; b=I0uWpFru5D7pkijvePZIzzELBEEq9EC2x
	j9vXXsdRbwNa/qKXh/toUhOBZSwah8lax1sTHDwd+imlMS4ClNEPY37lgKDaRHZz
	hLBnTG3+URImmavXtI3Pq8AK01JTkMSMnib/IdLah2oYszl+bq3ygc8kByr9HNyS
	Vcv32aPkLf0BNn1Rx/rhIX1N6OsSRcCuslMNrCm7x3Jje9ZCDN2TBh7Vl5pRSxvw
	v17GKtciFMlXKKeza4I491syJvu2dP0iXi/SQGBGiNd+vwm8kuLNAWY3VPM7NjUN
	bkgZZJFow4cdD5sF845NV5Ng7o3tE7IvR9eiHVutl98X4TgUml4uA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7vmna-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:37 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA253Zb3210518;
	Thu, 10 Dec 2026 05:51:36 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee288f6c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:36 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA5pZ5413566584
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 05:51:35 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7F7A458055;
	Thu, 10 Dec 2026 05:51:35 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8851758059;
	Thu, 10 Dec 2026 05:51:31 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.157.173])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 05:51:31 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/7] powerpc/numa: Remove redundant coregroup enablement
Date: Thu, 10 Dec 2026 11:20:40 +0530
Message-ID: <20261210055039.876844-10-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210055039.876844-9-srikar@linux.ibm.com>
References: <20261210055039.876844-9-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX4H+fYb58U0IP
 Dw72pgalkemIjfRheJi3K9Fo9TfgU+WCho4/9yxZDrjx9g185a0HaoZExw9hqsjtIvYRvA4wO6Y
 7z4qxk/QfUQIVVJddgzU3nQ1EPBFFVwetdcvaK5yr950ZHMXL9BIkUvJVOkQ8wi7bJLZzr/ge08
 JfP3r8nBHqK+yfesBKL5iNI1VE7+2vfZhPKX+8mKNVZT08bBgPvplyaE9AivFlteIMN9Tqkbsv8
 oNpp+mr08NPcr2PRKLbDAstqVnqu1sg3i0AIAZ0fw+oLJLxnoGOGbUgUPBF7iZ/Atp/0dwIYAGL
 enhxFVvQO6XN0TjF97ww2l5R3StKDkgLcNsNVBXlSXyaLw4z7HMWw3uSZ+ANeb9qL2A8mfpH66S
 pDsbK0nMaKeAXshzPpO9Bul89rtm5o3EAqq0Zx6OombZH6xo1FFexhX29x51f3H1odlgsmTyf1Y
 8Y9yMEDLqJoSoO4RjHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX/uGoOTur0Las
 cNQ9BwqN8kFyAsd4I8iqj9g4zwMyUUtiBaSETXs9sJ2ue+PUbSvN4iaRjIhBPFUSKu1w+Dc5L4m
 w434vjJybOVsYNeMAOW+tT/ZVHGz83g=
X-Proofpoint-GUID: _Xi9zvFCgt3Iw6KEfzg_o6n1OUSPGsvu
X-Proofpoint-ORIG-GUID: N_d78Xhk_zLciHr-NLLS4LKevuFW5gu7
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1a3de9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=CDgvEfb8gciP4XstMcMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100021
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

parse_numa_properties() determines whether the coregroup associativity
level is present and sets coregroup_enabled before find_possible_nodes()
is called.

Therefore, there is no need for find_possible_nodes() to determine the
same information again from the length of the associativity domain
property.

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/mm/numa.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index e97b624203ea..09f7e7b2b192 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -1124,7 +1124,7 @@ static void __init find_possible_nodes(void)
 {
 	struct device_node *rtas, *root;
 	const __be32 *domains = NULL;
-	int prop_length, max_nodes;
+	int max_nodes;
 	u32 i;
 
 	if (!numa_enabled)
@@ -1145,13 +1145,10 @@ static void __init find_possible_nodes(void)
 	 */
 	root = of_find_node_by_path("/");
 	if (!of_get_property(root, "ibm,migratable-partition", NULL))
-		domains = of_get_property(rtas,
-					  "ibm,current-associativity-domains",
-					  &prop_length);
+		domains = of_get_property(rtas, "ibm,current-associativity-domains", NULL);
 	of_node_put(root);
 	if (!domains) {
-		domains = of_get_property(rtas, "ibm,max-associativity-domains",
-					&prop_length);
+		domains = of_get_property(rtas, "ibm,max-associativity-domains", NULL);
 		if (!domains)
 			goto out;
 	}
@@ -1164,10 +1161,6 @@ static void __init find_possible_nodes(void)
 			node_set(i, node_possible_map);
 	}
 
-	prop_length /= sizeof(int);
-	if (prop_length > primary_domain_index + 2)
-		coregroup_enabled = 1;
-
 out:
 	of_node_put(rtas);
 }
-- 
2.52.0


