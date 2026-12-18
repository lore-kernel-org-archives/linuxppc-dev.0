Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A10606A32E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 05:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SE1Z2R9T
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrGhX6JwXz3bX3;
	Fri, 18 Dec 2026 16:40:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797572428;
	cv=none; b=NtBzX4/tiEZF2UZF6Y1qM3FmrvHgmQlDWGoSLUxe4LpxjcDAbOwrywDHJyGXazJMkVVMYv9nZ7jfiPHcHoXxmcQhYJYoB/7YZCeZjqnHMa6AaeI1SfmwodS/MxOcn6eT3644aSuNlNBfabqVHH/00NO+Rgc8zB6YIbntMqzoB+vj+PcYbZ5j54FD6J3owfiiemI5lQW7teXZwpQgey9fn5X0Sbn9AEfkHnFaMmH5S3FTRbRs/9NG1oly4d27/PlSTTBUsc6OBLnI3NnY2vEr+z2BduiM0c5ox62vxra6incncaWYwwD+5IsjORPFqozRciqT0rSbT4Y7ssU9hgqWTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797572428; c=relaxed/relaxed;
	bh=OKaar3jTEpE2E+mWhle/6Mw1IF9GDkAQ2OgKBdakFRY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ELnczfIkw4+1k1wRFUKKn028GMP2Sy/fHIw8LBQvSRg7GURUjuFwOYYYEnJJCoAMTyUf0s8tXNCgKxv+WNL0G4II9dOr0BsM9NNl2Laf3atRPdA7RSLvsBi0Xvv0enp73aWZ/wD/JhnDhu4IpH+SUips4XZzBpxEod0QE5F57OGvgsj5fRSTssVFxue38Ni4Z6fIlLHsKveYCmJMBJJRFIGujcEWIQQ3RoDHq2Oz3b89Vqq3CMSFdu4wR0ePDEfJGWGyUiu001KTOkp7KkWNJqQSZJ+Fel5aoSNmzHzqKC0VzmDlRFkzJkLMt7Y0mCmdHSmp79IQ2k1N9wcWtlTozA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SE1Z2R9T; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SE1Z2R9T;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrGhX0z16z3bWX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 16:40:27 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40Ns13178896;
	Fri, 18 Dec 2026 05:40:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=OKaar3jTEpE2E+mWh
	le/6Mw1IF9GDkAQ2OgKBdakFRY=; b=SE1Z2R9Tijoehjp6i31kLlk/KTHhzzn8x
	XTZMb6hBKeDJK3G2nkdbCAJBOp9eV85QluTvTQXt3DdboavcmOm358j3QxLLnf7Z
	yZY0fSQn01bIKgpmCefXtDAm8XQX+7+q5FKBwhrX3zEYzh3uOjLfWRAuLxatXLsx
	d1vTd0ydzfcWaTvDXsj1fJmvC5XNIGalxU9B8+2pZBmtSfxDzAu+91kC6f3i8Okp
	rYkQUlEjWWil7Zx6ugM1BUNel41b32CsSFG9DS5W4gAjLXFvu58Yfgwh08osxIbM
	5ScerplxeXW7VOzT5DokbclQxG56KJrZ6GKddUAkL1gRBzPGK6BJw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg61tw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 05:40:17 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nIdX2356970;
	Fri, 18 Dec 2026 05:40:17 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmdxquqet-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 05:40:17 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI5eGa023462470
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 05:40:16 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 57A0058060;
	Fri, 18 Dec 2026 05:40:16 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0227E5805A;
	Fri, 18 Dec 2026 05:40:00 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 05:39:59 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Nysal Jan <nysal@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] powerpc/pseries: Add CPU-to-node mappings for all present CPUs
Date: Fri, 18 Dec 2026 11:08:45 +0530
Message-ID: <20261218053844.698175-5-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218053844.698175-4-srikar@linux.ibm.com>
References: <20261218053844.698175-4-srikar@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: xd0_xamuzSB2i7InmCNxWUxXJz8vMv21
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX8HOuEAgHBocy
 ODRlnM23rIgZFqB+SXIGu4H/tU0V9f+iKejq6IEM9ALFVYTL1swPvyUBLj6qjHIe8DDeormEtC6
 uF4yTnUlG7/4STnG/w4I1rhpTgwYKG0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX0j5/ASy+xiR5
 xBgJ+iNJRWnevlBNCM/P2o/N0VswGh0wCQE2ieyCP2gpO4tzrgi2keBj7vbYo+8HhfAyv8rQGE3
 m9un8CQdRvVCKCDv16Rc35XvDX8q7Hv0fSkUQuTD3Omi/VyDd0r/xBRCa84BPBCsu0TOE389fR0
 jyHPbTahQm00qXiEmrv1kYjFLhalXbQk5Q0okHbu/X6IYSeNG+CtlKRxt+KRB6mdOzmueF4hHQZ
 U85y0YuC4G2JLkni7tpmuErzNtLjQpCzfgX6403Aogk5vTmIIyr7/7InptqlIfooL3e4w7uJnQW
 v8hGRhuXlzeHLRGvQt5gLYMDEMGuOQTiEwLmpBi4gAU7GV5hvvlI+WJmWKFh0dRGU9EbezxjFtc
 vjHJS7CLj5aIS5UUYP+PeeiqSrFM8nC/MFGPOYZuJmGhJDtRsLlYhxts4FKPXgft4iJoZuC+h5p
 OC+A4JQysUoFgoeiJMA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b24c742 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=1fnlYXJgojCpgBqSObwA:9
X-Proofpoint-GUID: lXNWuGXpnrGLJ96X8x_gT1lcsSnW2DcM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180021
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When cores are added while the system is running in a lower SMT mode,
some threads of those cores remain offline. Moving the system to a
higher SMT mode later fails to online those threads.

For example, on a system with four cores:

  1. ppc64_cpu --smt=off
  2. nproc
       expected: 4
  3. ppc64_cpu --smt
       expected/actual: "SMT is off"
  4. drmgr -c cpu -a -q 4
  5. ppc64_cpu --smt
       expected/actual: "SMT is off"
  6. ppc64_cpu --smt=8
  7. ppc64_cpu --smt
       expected: SMT=8
       actual:   SMT=1: 4-7; SMT=8: 0-3
  8. nproc
       expected: 64
       actual:   36

Post commit d1099e2276df ("powerpc/pseries: Honour current SMT state
when DLPAR onlining CPUs"), when new CPUs are added, the CPU-to-node
mapping is currently updated only for CPUs that are immediately onlined.
CPUs that are made present but remain offline due to the current SMT
mode therefore do not get a CPU-to-node mapping.

When those CPUs are subsequently onlined after switching to a higher
SMT mode, the online operation fails because the required CPU-to-node
mapping is missing.

Set the CPU-to-node mapping when CPUs are made present, before applying
the SMT restrictions, so that all newly present CPUs have a node
mapping, including CPUs that remain offline in the current SMT mode.
Clear the mapping when CPUs are removed.

Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>
Fixes: d1099e2276df ("powerpc/pseries: Honour current SMT state when DLPAR onlining CPUs")
Reported-by: Samir Mulani <samir@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>

Changelog v1->v2:
v1: https://lkml.kernel.org/r/20261012155549.557256-2-srikar@linux.ibm.com

---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index c4f7348aa035..b0c4b0f5ed61 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -259,6 +259,7 @@ static int pseries_add_processor(struct device_node *np)
 		BUG_ON(cpu_present(cpu));
 		set_cpu_present(cpu, true);
 		set_hard_smp_processor_id(cpu, be32_to_cpu(*intserv++));
+		set_cpu_numa_node(cpu, node);
 	}
 
 	/* Record the newly used CPU ids for the associate node. */
@@ -316,6 +317,7 @@ static void pseries_remove_processor(struct device_node *np)
 			set_cpu_present(cpu, false);
 			set_hard_smp_processor_id(cpu, -1);
 			update_numa_cpu_lookup_table(cpu, -1);
+			set_cpu_numa_node(cpu, -1);
 			break;
 		}
 		if (cpu >= nr_cpu_ids)
-- 
2.52.0


