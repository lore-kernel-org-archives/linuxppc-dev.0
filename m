Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D98606A329
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LcymY5uj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnxfB0WQgz2y2T;
	Mon, 14 Dec 2026 21:45:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797245122;
	cv=none; b=oNs30/euiXtkbVl8oSZug4VpXQwt3GfxQfuwcLaT6/LMWZrMYp1TiQnks5ClB5FAPefp56akutmZDgZvUO6WnY2bJ8TN+q4cGYYrZ3ugDANGRFmRNsgEO134RG6eLzzy5E8LDKtWvT/GaCuwyW7ERMsxEbe733mvee3jDtY074eXAws6+yxqvkefxe9GnNwAntmXZjitRUbGDGLrLjuY1TMQc5aBsrJhTRRl9MHXMF+X1mbj1rIHL5t2MTkUQXD/n5Cxo4uCGI+WGb+6sYu95BxlW6U4bYo7II1aG7bWlbRRTn+v/r/t4gAonHPkQBgQZjxhUZtfZjG1O7BsNAXsmA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797245122; c=relaxed/relaxed;
	bh=dPMrfPXpffEwNY7CJz1Q9bcyGg9MC8sv3Or2KdCfMyY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JALbaRZ6ECgm031qpQGWnhLECWm6UQo1hMvpJvmPAvSY4y68Dj2jsu6ruGbnDF6nLOeb9BtJCRzeWi63e7AyA9dycdVyfUYtJ/IL9yHiQV8OygywEFwnI2zcLGVNbIHGLxwP3JfAxhNPI0NlnrJ+HYIRbms0/BB55bsy5t5FUrtM83U2k3DzkBM7UMxzhlkfpL1ddgHNU+xVW+nzIHxKIyy80vR3U0WxcQg5LDp4Bg59Dw5qw8TNUw5nFzBhGxwB3c1KT8RITAT+ruy4djYc8fWkofKWewC8nf+joLjm17PlEkNwZxG3gWCnRAVqUKRaycs2bzTnCw9QbglhNmeY7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LcymY5uj; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LcymY5uj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnxf926Rqz2xtC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 21:45:21 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VCox3859669;
	Mon, 14 Dec 2026 10:44:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=dPMrfPXpffEwNY7CJ
	z1Q9bcyGg9MC8sv3Or2KdCfMyY=; b=LcymY5ujR+EE2qYEGMZredolFGxfyQk16
	hHbORp2Wi2lhRhopiYjCJh96+QJbJF/UteT4rNLaITy+98UiEwoC4fFzE2MFepHx
	p3nim+I13QJDosFVb027onLFcLPkOpoDoEFx3XKAnBszxDwjO9Ljjtb4ivL1CGxB
	K3Veq5qzeE0KfYqVldA8DmvGnmrj8icJf7notUAdGlfgB3l6PescmD+4ujp/AjLw
	XUG6/2umtO4ZpygF/jLGdMOMhlLZu44xLWEzvbHxeT2sdvXelvnJ8/dzthhKAg4g
	DkgnwwuPDfxOM6s4AuxLRiWLsLCktWeMMEcMunvk8fh16jnMow/CA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfgb58-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:56 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YHh81671498;
	Mon, 14 Dec 2026 10:44:55 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3gvf4m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:55 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAis9A29426386
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:44:54 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 025F358067;
	Mon, 14 Dec 2026 10:44:54 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9369A5804B;
	Mon, 14 Dec 2026 10:44:43 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.28.127])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:44:43 +0000 (GMT)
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
Subject: [PATCH v4 4/9] cacheinfo: Support higher level split caches
Date: Mon, 14 Dec 2026 16:13:48 +0530
Message-ID: <20261214104354.200832-5-sshegde@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: IOf76t60YD7SNmAjnoKRcTqpln4shNLE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX/5/+JINWlo6n
 ZMQuR41eBIHopnimrRsSxLdXw4+2Ne6w5RI74YyKDWxzMVNipHyuz7ROnB3oVKG4buqRNPF0QWI
 P+p5Yplg48hoe3KKW7iQ7ZZ5k9gLAZg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXzS4jZGja/vOD
 9ra0s5rTn5zXeQ862zH09IxgFIkQwTi47qyjzyg3NNR6lu+00nkY7H6igtUdTCOhw9qJKjkue/d
 ANFlTtKWLOdTCZ19bnPeEpB5denrLX4WNSzZGgVj/4fkKqyhSVGoKxQwJNVLlwJ4La3FHHsavhP
 ix65yMU5TsumM8eFmN7J/HICvBzABmeUpR1YVjaAzThsneAso9xU/t42G3mni7gU6ddn9IbeTlW
 An7kPIWcNEEwJVYUU9DqTHaqKefPkLPt3uTCAyLHL4mSMcKHn5zV7Frj+Oqo3d42N3GN/+78dzA
 fbiy/MoYuu5+9+eflEitMcrTv1pbNibZGLJ/axmVfF98lYZrbLzAoO88UURwEJVjAGoGpoZ7Z4J
 bw7gsaZcpPbkQaa5OsWt0P2my1v5gUlqBLJLwW6ZdMN894HiZwDIras3ad81wH5VRh5c0rYEkT0
 95Sf+U0+Q8FjvE5PlXg==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1fc8a8 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=25KcwLW4Uu4SyzGK1xAA:9
X-Proofpoint-GUID: qxR2hK9TXW3ynlOLft0GHPOmee7LG1OE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko found that generic cacheinfo doesn't support platforms
where L2 or L3 may have split caches. This could be true for platforms
like powermac or fsl p4080si. Since failure here would cause CPU
bringup to fail, the move to generic info for powerpc could break such
platforms.

Provide support for higher split level caches. Cache the level info of
leave when traversing and get the next firmware node when level doesn't
match.

This ensures no impact on existing logic.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 drivers/base/cacheinfo.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index 5c65ae978635..857c0c109d52 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -320,6 +320,7 @@ static int cache_setup_of_node(unsigned int cpu)
 {
 	struct cacheinfo *this_leaf;
 	unsigned int index = 0;
+	unsigned int level = 1;
 
 	struct device_node *np __free(device_node) = of_cpu_device_node_get(cpu);
 	if (!np) {
@@ -333,11 +334,12 @@ static int cache_setup_of_node(unsigned int cpu)
 
 	while (index < cache_leaves(cpu)) {
 		this_leaf = per_cpu_cacheinfo_idx(cpu, index);
-		if (this_leaf->level != 1) {
+		if (this_leaf->level != level) {
 			struct device_node *prev __free(device_node) = np;
 			np = of_find_next_cache_node(np);
 			if (!np)
 				break;
+			level = this_leaf->level;
 		}
 		cache_of_set_props(this_leaf, np, cpu);
 		this_leaf->fw_token = np;
-- 
2.52.0


