Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28FA606A687
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I8xyA1I9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnxfS45lkz309L;
	Mon, 14 Dec 2026 21:45:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797245136;
	cv=none; b=QNctCDUK1t6KwiMkgqxL45ic01uclulqxNr0K6nuj5UnOxEjz9GkpgtAruxWBtzI+1rweqNpulL4h/KifiCXRjdmAi29l9dW0JcC9xkFd780hOT/fUGEHZ0P8IB061vB8c7OFUD+jEOffnVtaF8UecI3q5ii3CQJkQJpze3RfGP8zTDLtu0CyMJhxDeYccu33LtbB0tzXUWVoVmQHkr+z789YfTrgaFKpjnD1sFQm3xc77WP1ogtx/2xtHouGkJrDb2UzSDm5rLk33QXlxnixKFrZRnz7Oz3ygKus6HKCkezQ3oJo72DJNeO5Jch9NRObx1+6fAf5Te3I88QXtSqaw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797245136; c=relaxed/relaxed;
	bh=5rxi0mdHhXhlugwqxxcU2bEupfX5HWxpfwFkO9bVisg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MPqDRKR/3aOt4SuVlb5BAWMrd4f1OIILcDdoS1CSQ11dxdODIPWdc9ftHeHRvWXbD0zc69RZYBymLCudxZp44QzRZEOw85twPSFzmwArWbFGewWZze1WEN98+v6lcByBTyxcqySP4KszABi73WEg09Zv6ZWEXBZ1c1OL75Uj7mlijytw0/2v8x54JswYWvEG73bbk5DtDrnkUO+BVkT5/L1zqFkn6zq53jDTBdbp3zpUu6FYmJshJCz4MYNI2wvlQ+EMzk3YOSWzOoR+OfBe+SQx4L9XiYkR+rW1APDaU/z+NsGo7Q1U+b4R7uHsmYaclMcbEKdjkrfsse8lkbWvOg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I8xyA1I9; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I8xyA1I9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnxfR66ncz2xtC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 21:45:35 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UTOE1042530;
	Mon, 14 Dec 2026 10:45:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=5rxi0mdHhXhlugwqx
	xcU2bEupfX5HWxpfwFkO9bVisg=; b=I8xyA1I9StNUdgaf/YxoTCnSmDMN6jV/V
	eDz6+Ms8d45zJeYdn93aPaoYrFPHlfjp05Y/CSoJo9flVBget2B1kM6yUFiBb14c
	EJ1ShaklxpLpTCOp5Iz1JcteuavwsUiKuIKii84/50J1ydF+2Slyvpgya8dMOvWT
	SDTH+0IC7Ax87qYW7AAydOi5iU4f9hgn32BR+6T0gG09lCY3FNnH6Cpd8Mv5T9qB
	qFzKK4FDRnxpkqRjmdoXjJ8q5LkIgKD6FhQ8MfEc4BB5m7qccVKSYooT3bvOHYqE
	gWiS1XX3EBV6DLT0hUg5jU2MvuJZ5fD7a4VpuMyPA0yMsF49qhmdA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpd7j4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:45:18 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YKAG4031221;
	Mon, 14 Dec 2026 10:45:17 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvcmh4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:45:17 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAjG2g19989024
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:45:16 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A6CAB5804B;
	Mon, 14 Dec 2026 10:45:16 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 203035806A;
	Mon, 14 Dec 2026 10:45:06 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.28.127])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:45:05 +0000 (GMT)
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
Subject: [PATCH v4 6/9] powerpc/dlpar: Clear any firmware node info of an offline CPU
Date: Mon, 14 Dec 2026 16:13:50 +0530
Message-ID: <20261214104354.200832-7-sshegde@linux.ibm.com>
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
X-Proofpoint-GUID: 4N2xeAXmLsaZC6Tny-y-Dnso8x8liGFg
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1fc8bf cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=2rhlchzRdxeBNKOZ2DgA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX3xAg8SfNvkSq
 67qihxoq7D8i3qPRincyu5BIXT7YNpv7tqUfm0ZRd1xpDq6DA4ytVgEQHhLxmA3PwOYXFO4BR+q
 6tR1cu4+gwBkdmr/hbWg5JPHtcGWovQ=
X-Proofpoint-ORIG-GUID: ws1n6kXKVe4oZJmf0qMxw7Turc7rZfnB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXwuwLdklB2H15
 bxrd8laBebhoFRqLjQL+wJmZnH9by1Oh4VbNq7EzvhVuLm8jI7vaxDSCxCPP1deaKHwj0ZAwOEQ
 9ZffCAbxANIljVjucNb8UhPWcvDj/5vnvQ/kB9CuulUyeopfx5B61NK+0hLOchuWnxdQc6214+N
 oaJhyARbZh/he3ud/jlr5D5Xo3ELJeb4xujQ1+4Om+fj2wzMmORiVHNeiT03MXXlx4UIAJbfIOA
 S27B1FO86lFectY43X4QxXub9sYqZXDvbqYS4ZgEd2+phDshArb/281SesFftMnOEzOWUMGhSx7
 WWwXK/5BZlqCc+UEzIzcTqnXj1jVXq+okNTpowHrt9yVU77+jUS7EbYTM0OOXh1HQsgiiz1w4fv
 gFoSmLBrtrUP5xBdwzRRACOtJfgKYjXzxZ7jI2O14wGdCMkztvd5qsFvOhoR8mmxpTXz8DromzX
 5H+uju0kNyOXNWHFcXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko pointed out that an offine CPU may hold the stale of_node
referrence during DLPAR CPU remove. register_cpu at boot assigns
dev->of_node referrece for all present CPUs. So if a CPU happens to
be offline due to smt mode or maxcpus, then it may retain the stale
of_node referrence.

This is existing bug in current code. With this, on DLPAR add, the
firmware node gets assigned correct before cacheinfo init.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 44 ++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index 1ade9a811157..27b0e9c19704 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -323,6 +323,46 @@ static void pseries_remove_processor(struct device_node *np)
 	cpu_maps_update_done();
 }
 
+/* Clear any pending cacheinfo or of_node referrence of an offline CPU */
+static void dlpar_clear_node_state(struct device_node *dn)
+{
+	const __be32 *intserv;
+	struct device *dev;
+	unsigned int cpu;
+	int len, nthreads, i;
+	u32 thread;
+
+	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
+	if (!intserv)
+		return;
+
+	nthreads = len / sizeof(u32);
+
+	for (i = 0; i < nthreads; i++) {
+		thread = be32_to_cpu(intserv[i]);
+
+		for_each_present_cpu(cpu) {
+			if (get_hard_smp_processor_id(cpu) != thread)
+				continue;
+
+			if (WARN_ON_ONCE(cpu_online(cpu)))
+				break;
+
+			/*
+			 * CPUs already offline before DLPAR removal may
+			 * retain the OF-node reference acquired at boot.
+			 */
+			dev = get_cpu_device(cpu);
+			if (dev && dev->of_node == dn) {
+				dev->of_node = NULL;
+				of_node_put(dn);
+			}
+
+			break;
+		}
+	}
+}
+
 static int dlpar_offline_cpu(struct device_node *dn)
 {
 	int rc = 0;
@@ -614,6 +654,8 @@ static ssize_t dlpar_cpu_add(u32 drc_index)
 		pr_warn("Failed to online cpu %pOFn, rc: %d, drc index: %x\n",
 			dn, rc, drc_index);
 
+		dlpar_clear_node_state(dn);
+
 		rc = dlpar_detach_node(dn);
 		if (!rc)
 			dlpar_release_drc(drc_index);
@@ -701,6 +743,8 @@ static ssize_t dlpar_cpu_remove(struct device_node *dn, u32 drc_index)
 		return rc;
 	}
 
+	dlpar_clear_node_state(dn);
+
 	rc = pseries_cpuhp_detach_nodes(dn);
 	if (rc) {
 		int saved_rc = rc;
-- 
2.52.0


