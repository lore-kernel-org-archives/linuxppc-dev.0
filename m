Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CEA606A6A2
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jyzIvr3g
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnxg719GJz2yCr;
	Mon, 14 Dec 2026 21:46:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797245171;
	cv=none; b=AAMhVBYqyjKxjyAHcQPXI2TQJpORT2Meu94bgZ2rqrBWLj1KgtL/jnpk+bM79JPh3UjL0LiMVWk3ICW4Ht6GTOLynb3OgZYS9Wup6Y5iCaqZueLziezS3aOJ788PRyNVvWUuhvlJjevzREf/m7k4WYr0SHmYsPOpuJI8UUKGiqHFtzQtoqVtCUM2xR2h89wUBfnczSiHsYyvh2q+GBtfPTgG47X9Y+dgjKktDPpa50Zgs07qCzoqU5etpwFV9LGBMXYFL0Piam1ZJM5TJDKgBFI7vs9IqGu3sMm/CLG3Tq/jyF/SO1OxFI2jS31IGRUrDrUyz4AH5T5CfpWhxEgfIg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797245171; c=relaxed/relaxed;
	bh=fm+PGOfCtipI+wVuxgd8aZ6YMyhqwWq+xvdcFzfw1hQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SnAEbQDbxjoeLfDUFtUICx5+D63WKpPmkqT8dDhr3yG6jVJ+TOF6KjK9V4uLF7hxpKKfKS7u8kUoo2ycdklD7wGNbvAMZ1u79ANnoL8WoSQzmZ3AiaJGBrwAQ4cgxOKgM6s4ROD8eBVDHagmLfrptIJkTjy4K+l7bcQ7zxe0NisLA1RpgqddBLTldOh+w5AwuQzJeUxU1ylTDO6qrg1CSrVEpR+OMpw5wqN92DoEqSMTXDiNFlkloEyxcw+RVLaVIAVfe22WP9eeFqgDsmu+WPScyWFwD3c79hOjQesHYD8+DT2avMsA8A+0mXFpg//nCj+OL09i7MaT9XsWIMEhUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jyzIvr3g; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jyzIvr3g;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnxg63B5Hz2xr2
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 21:46:10 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7Wqh1908845;
	Mon, 14 Dec 2026 10:45:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=fm+PGOfCtipI+wVux
	gd8aZ6YMyhqwWq+xvdcFzfw1hQ=; b=jyzIvr3g/t3kHNIObrB9sR9KtcJw7lhj0
	diZczYGBvtShpYa0hR4YpaanpkhlTfAJOjJCFTbyt7sI6814cYy1cfX1jgBlrY3R
	4sMmW+zATxDd4AoXb/3FyG0JZdAHCnFfFpJaaDFWXMRR0kN/DxyBRea+Kcds2ON9
	SkHPrWINCKfEbDAMw5dvUoIR3WuqumrHZdZYNPmhsjtLsMNTy2z1ZavyXKzpDm6P
	0TsT9P/xBx9jtBwzBpHXfcJcrUSpsMDYkCh/lEHggAKzvO4gRA0BBHtGUfCwMtUL
	Rb0YyBhISDzn7GhbN5YY1FkAo1KNEy/KNqm5l5hzWa0T6VgLZY/cA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb8c41-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:45:53 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YJaZ3630130;
	Mon, 14 Dec 2026 10:45:52 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgcca4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:45:52 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAivLA18874882
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:44:57 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 157F858067;
	Mon, 14 Dec 2026 10:45:51 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7A88F58063;
	Mon, 14 Dec 2026 10:45:40 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.28.127])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:45:40 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com,
        srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com,
        ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org,
        mattst88@gmail.com, venkat88@linux.ibm.com, samir@linux.ibm.com
Subject: [PATCH v4 9/9] sched/topology: Remove stale comment around llc_bytes on powerpc
Date: Mon, 14 Dec 2026 16:13:53 +0530
Message-ID: <20261214104354.200832-10-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: SRwoWcoAGWTNPX_hlYfVCHrw6iiP8mnD
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b1fc8e2 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=Do6pITyv6I5m7piumJAA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX7z9Dn0+Ff4oU
 kgpqDYlTXWe4PMh9x2AIlEP14MQhBGF5/6Tjc4sLsSBnkJkKC0taTIHQoKRSXCZC22m4RQ6V8Bx
 glHi+Yu+krvIkAYYsCzv0nl/TPl8nQIZrRkHdbZH2Rsi7AVAYYo7/v8mLvAPnVNWzSdYm1FRirn
 FSt51fowQWZmwxO8kx/1YW1x7qFcUQkMI8rSp5bci2udvfbYo5qmjJX3WahA904rx9RBALjCEFB
 49Z2wmmXk4E9X1Ln/I4cAD+ur16J7wMtkOKKYdVRjcZ3ttdz6wbWrDS/cGfJRtdAbFZMt8e7wQs
 D55nDgjGPgozUgpmhKguM0DUc4yxRUVRGCaPFV/cpkb1oZgK9kpUvjllCa0+BLwSjGOnSq7Gk2H
 XkP+VuT0dmlwglMBPaQ0k4c3s+45KEg2up2mJz4+toTbqFC+YbiXCdZLYYy61hGcn4WMg5d3o2/
 kTPKeMSuuvLjgEhTOgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX7i4cPejh1og0
 NysqoJQ32RTkxhd8KmNz/FEw/cOPgzlbrS0ZqgApx44FcUQUjLqccbIf9Is2j+v5/SfzZ/gi7yj
 1GnV5ljuT7r8p981Kmw+59MafgsN6hw=
X-Proofpoint-GUID: XrtcAKcwPEVFbi1iVx2_krKv50DBVdgu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC now populates generic cacheinfo, allowing
get_effective_llc_bytes() to obtain the LLC size.

Remove the comment stating that get_effective_llc_bytes() always
returns zero on PowerPC.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 kernel/sched/topology.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 6b9f8292f641..1545ef35febd 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -999,15 +999,8 @@ void sched_cache_active_set(void)
 
 /*
  * Update the bottom sched_domain's llc_bytes for @cpus sharing a physical
- * LLC. Called from cacheinfo_cpu_online() or
- * cacheinfo_cpu_pre_down() with cpu hotplug lock held.
- *
- * Note: get_effective_llc_bytes() returns 0 on PowerPC.
- * thus cache aware scheduling is disabled on PowerPC for
- * now. PowerPC does not use the generic cacheinfo framework --
- * it has its own cacheinfo with a separate struct cache hierarchy
- * and does not populates the per-CPU struct cpu_cacheinfo array
- * that get_cpu_cacheinfo_llc() reads.
+ * LLC. Called from cacheinfo_cpu_online(), cacheinfo_cpu_pre_down(),
+ * cacheinfo_rebuild_all(), cacheinfo_teardown_all with cpu hotplug lock held.
  */
 void sched_update_llc_bytes(const struct cpumask *cpus)
 {
-- 
2.52.0


