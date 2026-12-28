Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60983606A682
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 06:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=e1JFk4/k
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyRXK5rDZz2yl0;
	Mon, 28 Dec 2026 17:39:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798439985;
	cv=none; b=FkVjDYOvOY2OpBanf/CasGP1aYtA7rBAFg2E+u6ggkjUn4ZxM5Y6XVF4a+B8BzqNVU2DLH4P+iXiODcBpQdw5utmNM5xonTXZXaPHzr2Qm85C441IUdYOpQO1oRREbPlNjZsUPuvMd7b99xxeGct379BbG4qTqZnn/S4S2OoA+AXAChf3gSZR+3trXsEgsc9lhzzI425k/0mCYp16y2WuKAcqTOdAzmD9PcsJx915IY9L32CkXY0jPJOxVlAHE/iBvViDnM4d9nz69Z7sWPXzwPzQatbbK1l6UcpNGvFefQGv2VWgqSO8cz/YePgCZf1xSIuEEatQuhcxMRK9o71ng==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798439985; c=relaxed/relaxed;
	bh=j+4cbMGqnKkb7qmne+gqCry7IeF4IX4Dsz/L6v/5BNc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CGNItjO64c+onzeWsqwKok3kyhBsVT5DWlhXA3c3fssLoDaapeqqu9L94Hzd+j9RMgRIO+8lq3j9+E5UC8gnn1QBECd8xl6SC548vsgIiFhTWFob5hnbKPuzvfzp5ZKCqVhPbHKP+k3lfM0chGme1+/XENaJgBte0bRauUwBU3Lo16Ob6kTGcJ2h3bhP5dQZSPBTwm3DYgDMf/p6qBdPHYFeTXbJeg+ZEJyspspWuvPStqSBTjptV+PKvBTv6JlbbEW40unCcyHrYzHhPiHwbr4sVwOEMAsgl5kNxajSfX5/W+tqByooVPjCYFciT2N6RH9kz9qtfJEfkJdX3MqHow==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=e1JFk4/k; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=e1JFk4/k;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyRXK08x5z2yhv
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 17:39:44 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40EFY2459858;
	Mon, 28 Dec 2026 06:39:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=j+4cbMGqnKkb7qmne
	+gqCry7IeF4IX4Dsz/L6v/5BNc=; b=e1JFk4/kypLn9prUcIwM309RTCJNPfesa
	cx/zfAeVsKNrZRDAKznY3/YRC6yon2oL6ssoZr3E1tfS8zIy0YJD3a6TBuHEFYky
	T1e++ORoqRVxSMg0Z0rL8KNyHwSkqKrED4wC+Tyh/BUoFMGBe7ZzIxjrTgdON0cY
	Nv4zjwobAkd7FtJNq+z4hADaH/nfcAUyStvm1a0qybCERgqR4ERWECP6SlmDZu5Q
	ZvTi+kbg6qSvRvscuTMvaO2mfmq/DI8bAjzOxWjwzLwM3eLh5b74ig8B/6Or8Rmi
	kRyMb46tOUw9RamwR9QpIeDTgmY8SlJ/d4oyZ8ZdJZDdzACjc/lgg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58qwmpv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:39:36 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nsNY3949907;
	Mon, 28 Dec 2026 06:39:35 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jtt4fucku-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:39:35 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS6dXW731523566
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 06:39:34 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9FFF75805E;
	Mon, 28 Dec 2026 06:39:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EB34458052;
	Mon, 28 Dec 2026 06:39:25 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.52.181])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 06:39:25 +0000 (GMT)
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
Subject: [PATCH v5 1/6] powerpc/pseries: Validate CPU nodes during DLPAR operations
Date: Mon, 28 Dec 2026 12:08:29 +0530
Message-ID: <20261228063829.755914-9-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX3UJw5O3KJEeG
 u/qO/XjoOVqo06SZyVslCgdTG20Ge+04JgniOGkRYDL9bSQUA9P6oHI2DuTPFOpu0wXM5X8elLo
 GJy2dHoSGId96NE69MMAu3lPzKsge+sMpHWRKmSUgf6TK6fFQKsBmk9i/3x8PNQvLSWkH95zyth
 gYM/1zHXkWaBLJ2COJXm2lsJxdO6dtmDLOzekXZozeFNDTadPBioUh1QtGW0hBiX2cenuCPeXJ9
 IlajfHNg1gCsya8UafR+IS7LXtly5eEypru5eqv7kFd3Ma/O6y7LNQ7ReKDE++TmKkLlWvaZp1J
 G2j+h36nWp1PVIKQcbSOMQd1KL7devbmXLpT8bAcxh+I6CBBkjQQBixsTz2sLtW6IFNwEMlPGv1
 Z45Ei9a+OXITHt/1cMN90YKzxnvStEZeEhjAWZzr0ayW+nXBLmza18vjLXCY8u0OoAer19O5EbR
 OOtFIoRER0HdW5mRT9g==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b320428 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=fRgzFUjqHmkU0Qjrwj4A:9
X-Proofpoint-GUID: 91MAMgMGWESi1ItJpmJZfZRihatGHHAZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX7Grr6K9PokNX
 RPStliAl4A+/rtfipy9OHuLvGikOztKDSP91eEMAZ6ZuDk1wHRUdKdPfrrIUybLsPXavV08KH75
 5kqwQFKWyHJMruzZBdIT0mGScrua5Wo=
X-Proofpoint-ORIG-GUID: mO0wavuvRPK_A8m6sJIi_v3Q2MRvlcIk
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

The pseries CPU hotplug handlers can be invoked for device-tree nodes
that are not CPU nodes. In particular, the device-tree reconfiguration
notifier also receives notifications for cache nodes associated with
DLPAR CPU operations.

Skip non-CPU nodes in the processor add and remove handlers. Reject
non-CPU nodes in the DLPAR CPU online and offline helpers.

Also check that the interrupt-server property contains at least one
complete thread entry before processing it. This prepares the CPU
hotplug paths for subsequent changes that use the first interrupt-server
ID to determine the processor's NUMA association.

For CPU nodes with no complete interrupt-server entries, return
-ENOSPC, matching the existing failure from find_cpu_id_range()
when nthreads is zero.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index c4f7348aa035..e917e7c418eb 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -218,11 +218,16 @@ static int pseries_add_processor(struct device_node *np)
 	cpumask_var_t cpu_mask;
 	const __be32 *intserv;
 
+	if (!of_node_is_type(np, "cpu"))
+		return 0;
+
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
 		return 0;
 
 	nthreads = len / sizeof(u32);
+	if (!nthreads)
+		return -ENOSPC;
 
 	if (!alloc_cpumask_var(&cpu_mask, GFP_KERNEL))
 		return -ENOMEM;
@@ -300,11 +305,16 @@ static void pseries_remove_processor(struct device_node *np)
 	const __be32 *intserv;
 	u32 thread;
 
+	if (!of_node_is_type(np, "cpu"))
+		return;
+
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
 		return;
 
 	nthreads = len / sizeof(u32);
+	if (!nthreads)
+		return;
 
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
@@ -333,11 +343,18 @@ static int dlpar_offline_cpu(struct device_node *dn)
 	const __be32 *intserv;
 	u32 thread;
 
+	if (!of_node_is_type(dn, "cpu")) {
+		pr_warn("Not a valid CPU node %pOFn\n", dn);
+		return -EINVAL;
+	}
+
 	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
 		return -EINVAL;
 
 	nthreads = len / sizeof(u32);
+	if (!nthreads)
+		return -EINVAL;
 
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
@@ -389,11 +406,18 @@ static int dlpar_online_cpu(struct device_node *dn)
 	const __be32 *intserv;
 	u32 thread;
 
+	if (!of_node_is_type(dn, "cpu")) {
+		pr_warn("Not a valid CPU node %pOFn\n", dn);
+		return -EINVAL;
+	}
+
 	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
 		return -EINVAL;
 
 	nthreads = len / sizeof(u32);
+	if (!nthreads)
+		return -EINVAL;
 
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
-- 
2.52.0


