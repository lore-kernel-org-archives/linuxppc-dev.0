Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974EA606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 05:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rvdwUxKQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlMKV5JjFz30Wh;
	Thu, 10 Dec 2026 16:51:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796881918;
	cv=none; b=TqYdVyKLdfpoqaWuXfwuCX0o5HQFgcLNk12NgeuvF5qZrAoJNlxN13TBVFmHP2tdbJkyin4tLk7hQrH6c5y7D5D+YPwWOCT0E21A+MN0bucryYtzjNHsI4RAlsanmDX1vAWCbI9ylBv6gKkEhpzwWdJUkhqFOR4xE8WX6xBC9TOR7JkMy8K+bLhbn2xqCQMVwyVNX94pcbuprkzQw1UGToV8OSsoZWEfZC8hUJI3Ew9RgahWBf4t5SLWRcymZH4Mk/u4CQD3CptmA4SKAtmOIpP1ZHtn7HIrQXz0KWiDBfJpFsgS32X7Nyi1CAOvPvOi++W4PCk0IXhgxm5FfrYGuw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796881918; c=relaxed/relaxed;
	bh=qmcuUoONjfekuIfhLtN7LlakBeCkpDOqVy9e4UsebNs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=m4oe34PZemWAuB8nKbi9HnuYwDmJ8Pq3A4kPF8/XrqUmG1QdZpm6UIB8tPLbqShCOZm/zYJkbXgFb9Q7hOoVg03yVJ+v3Y6HlhBGfbFxcJuEfUEix7NaUBX4Bvycczixnr9oB6M2AYIrVTnsRsMtCOOv+GzewX6qwQHADIfYTV9Q5VrsP8SJSPaRICi903dW9Yl2hCIIrW50t1IhI/t3HoNqw16K17jKhyHGU34lPzGid7YRs5YHLv2HxiLak5Gv6zT8LEgegflkO6aJwMhs7eCDAg1ydfNgmYM0VAqrSWxPX7pZausahrUzqEdUOYbOTASpK9A8y8fNNKvl0KSnhw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rvdwUxKQ; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rvdwUxKQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlMKV0PC9z30Wd
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 16:51:57 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9N5tpp1844435;
	Thu, 10 Dec 2026 05:51:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=qmcuUoONjfekuIfhL
	tN7LlakBeCkpDOqVy9e4UsebNs=; b=rvdwUxKQtcDYLxw7iaxFaV4LpyaRvuLrB
	VhrD80PH9U9o4+kA8aeStebZ3htMNCCLVPusHYU6zBKcsBgIkKRD0JkMEm9mTXja
	VniXEvwtgUqghq4DzP4nCkQ4x3WvamvrhXOyzAK7DfaJyn2D8qquD7XoYaNQuMxq
	/9rTcIFLAjSSRKqz/A9qChmBbPD7HinTSqPD/9f98x07EuXK8oQkjwfKqel1ZCF3
	zv2NvAMYpmihb6aZoQ/MbTJVDASgM1iIcOesztICScAyajd+GOis+i83sStcj00h
	fpnu7m7VNw7r2nPAjuM2GzGtgNBVMuevkZjKJqqtWaxjVDUrtO9IA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qyqps-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:47 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA22WTj3523662;
	Thu, 10 Dec 2026 05:51:46 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxurm1w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:51:46 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA5pj3e41353820
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 05:51:45 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A674B58065;
	Thu, 10 Dec 2026 05:51:45 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B163C58063;
	Thu, 10 Dec 2026 05:51:41 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.157.173])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 05:51:41 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/7] powerpc/numa: Factor out coregroup availability check
Date: Thu, 10 Dec 2026 11:20:42 +0530
Message-ID: <20261210055039.876844-12-srikar@linux.ibm.com>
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
X-Proofpoint-GUID: wGO7KQEVP8u9t1KDn7P_oU2mQ50h-wfq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfXxK927pCun8Aa
 Ynphg42mHrk5XT2bwZk0kEsc6HtY/V+3jtGgcbv/nFHU0DC451vC0X+0r5KwqlbmoLpx0mC3vF6
 +8h58kLkAICzTkII3BYmzhy1C3YKJEq7/2u3qYqqSLDQ+h4u+rNhgVRCSlSRSqVmQR2LGpgzBD/
 OPc2fRZWhr2YRj3jWFoFWz8rcn/ZRa2xlFQyvmAeCqrNUNS+doJZsc2YhHonXka+0fExmVkgbyF
 upNf48hPOb5b2zH79VvPtFKLfv9M/on+KGZQTMVI55tw3v1SsKwJE4vR5o+Lkd+pMtFGms9Wu6p
 31WkYDW/VfL17LhYKvUQfKzsPlf0VLZ0Ergih5whfFDQAq+hGquLI7y36Ov46ATDY6FdoZCxlsq
 DkYFVWpFSfTgViVmlDyB63SC2Zs2uvYJAf/hBT11RAosgxdFT/JoVXHt0Ar7cHjVAGTJb6quLYV
 wPv7mK2bZgo/8ahWoXg==
X-Proofpoint-ORIG-GUID: ZSbS2ILqP_nEpnLVfPfn7yy1vkc8s638
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX0bFLApmJFAfR
 rcGqspan9Qt/Bf4fznPwTIbI7ncWRJO2wNg1NuPEcao9ptR6JdcbHJKFVKa663hOVtWFDvl/Nrq
 s876Fryd7BcAVXCf/4oa8xIFRYsj7AY=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1a3df4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=4ndiwvc5_TsPzkbv8BsA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100021
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Coregroup information is present in the associativity hierarchy when
there is an associativity level beyond the primary NUMA domain.

Factor out the check for the presence of the coregroup associativity
level into a helper so that it can be reused when determining
coregroup availability.

No functional change intended.

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
Changes in v2:
- Add inline to has_coregroup_level (Shrikanth)

 arch/powerpc/mm/numa.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
index 57b224dd1e38..c9befb32d23f 100644
--- a/arch/powerpc/mm/numa.c
+++ b/arch/powerpc/mm/numa.c
@@ -905,6 +905,16 @@ static int __init numa_setup_drmem_lmb(struct drmem_lmb *lmb,
 	return 0;
 }
 
+/*
+ * Coregroup info is present in associativity property just after
+ * primary_domain_index. In dedicated LPARs, coregroup info is present only
+ * if primary_domain_index is third from the last or earlier.
+ */
+static inline bool has_coregroup_level(int index)
+{
+	return index > primary_domain_index + 1;
+}
+
 /*
  * If hierarchy extends beyond primary_domain_index + 1, then next
  * level corresponds to coregroup.
@@ -915,8 +925,7 @@ static int detect_and_enable_coregroup(const __be32 *associativity, int index)
 		goto out;
 
 	index = of_read_number(associativity, 1);
-
-	if (index > primary_domain_index + 1) {
+	if (has_coregroup_level(index)) {
 		coregroup_enabled = 1;
 		return index;
 	}
-- 
2.52.0


