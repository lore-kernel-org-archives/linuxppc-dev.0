Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E464E606A334
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 13:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WnS0bmh2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtx5W4YX5z3bbW;
	Wed, 23 Dec 2026 00:37:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797946671;
	cv=none; b=GkREKPP3k+Uk72lDmOqIjEVt/dX40fW2cS8aJrH3IqMuqjyXs4t9bVaqRJzcVmiWcax1KQlKWEs71or8AR8zQd87JUevleVdOegCiK3aFgu5Z/PO+h/RHY2ofYCBH/iQUYpdSC9jzRJENBJbBok/162vioLXeoXRMHgHRdxTwVJuYlMz+VDtJ2sOLtEZq8Ex2shxGyBNmGCTn6S7zUm+8l/RyJ8WYRx7Aaz7+Gjdhf/nw3YglADc7+doM1ULlxXu53j4ZMZXXjQ+g+gJRiF82huWAP1lcLJO5nJ/j+dY23Ut3DOyXljXXRH8c2TKapiEYBnpzOmsjgt/7ZbCIhHwhA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797946671; c=relaxed/relaxed;
	bh=+67UmbICbDNmuRl3osoToDGOtoClMUpKM29k/PBXOl8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=KfwKALp+AQev3Bi3PgeH4ijTJckrMOxDVSW/rH3JLsuuFIYjY3ArTvwRD72okYUBJFt5wh+7wwjjWPVJ32Uf/16QHnzKjaGeh/kn+CqSQNsUig1XE2dzuNzUPgm7pFkAY6lmy9tjf4fj3xzfkD0+t1ijuTc5rhziaZ4RqHbcsMUK/R+ydkHHXaRaEzkvuW2l1/AuAXAfstMBsxXOphniFptZ/SW8p3btycZ//o/53VD9EX31JzrjTm2JTFjLwaNnlE3wz3Y51ke22L3ha0eHwul1OgByuNwwI40IhZOIu9Vs6dpQlXjMQgGS7L6Jj7GcRZrv+/RrEZ7cRPspqoK6rQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WnS0bmh2; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WnS0bmh2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtx5V6C7rz2y2T
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 00:37:50 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXUOd584958;
	Tue, 22 Dec 2026 13:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=+67UmbICbDNmuRl3osoToDGOtoClMUpKM29k/PBXO
	l8=; b=WnS0bmh2z9iDf3kk6edHiihVm2ulojlGyqc2IUOgpfNX7G0Qg1Pwy6gr5
	Sz1s7Xf0iFneoCYNNVCwtaMjLh2K96v+67sqgyCSeDVGmGFh/utOy6V2U353AhfJ
	cTv0SUhJ2/kJ4M+Sx9Lz/2W4+ZmTYpoTbfuVWjfCEfhGPs4Aqxir5hSd4PHQqgXw
	ODQzjUpSfw5K5MNw/m+J8pw379VF3FKkUzSaGgcdTRxFMFl6gIsBYdRaphHZkjv2
	w5JB9FivkPxdhPCFZl/W+n8vjpg0HV2aUsTw3C/7DaluD9RJGKLJqlTzeBDyKyvZ
	ePRfxssS7Biz4D47Zp7gw1869B/iw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefjets-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:33 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYMsS822678;
	Tue, 22 Dec 2026 13:37:33 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xygmc0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:33 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDbWWX29491766
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:37:32 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 169145803F;
	Tue, 22 Dec 2026 13:37:32 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F01AE58056;
	Tue, 22 Dec 2026 13:37:28 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:28 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 00/11] powerpc: cleanup of few dead code blocks
Date: Tue, 22 Dec 2026 19:07:15 +0530
Message-ID: <20261222133726.206675-1-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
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
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2a7d1e cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=GnpX5iO4Y8zVe-6n8eoA:9
X-Proofpoint-ORIG-GUID: aGnGHleajWoYRlBU2HhsiAxlWGlrI08W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX8lDbUiS7escw
 48rqlOPQ0ltBHjj1Lneh2F7kW7iOrjKO2B8R7seC1zppZO8MN2tFMd+vZmFCk9Tsl/z2WyfnbhX
 mYxKFsopuWeiC3GL90uBEm+Drf6D2dEwB9XXxgz3b0Crm+wCZrB2Ci3yzXaXhQkkCKDquJ8I1PM
 jaZ2jYpXv8cihkRhPuWSDRLEKIU0ZZWk3V5HpLooJja0OzyPwJ4idxae0xgZBIEXyFD7rjifWQx
 wF/GbkV54cyaAAYX9H9Ceb09HaQLw/SmBUwjo4x9YfOBV3OExnEynV38+JWXDRXZRleGGhAGmGo
 jijwW+8eJKFLpKJzXyxr6yF0YFxmkuM9xMOmpEIIl+bs/0dtd5KRILfOx66D2t98w4YsN4y+Dak
 L+3ZP3kBkfBxo+grsAghxtf3ZkAG4V/ZdVii2kQV2vRKV+HyFmSzPPrCmIRbw9UCfnraug5uENN
 Y8gJBKH9ZX3fqDMO4xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX4dftpBj0eOAV
 b0eu5pPPZl2ydkE8BhPxKGbB8aOnI/LINWHyJMOkRJcVtF9iHBUVveXQNCGdfqCs1obxjq1tEHt
 FxeIjgI1916CCE6ptJc45MRNn3VcfVM=
X-Proofpoint-GUID: ePixs9jbW6nFSgkLEl7AZmSlhccuy2aT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While going through the code noticed a few places where code
is effectively dead and not being used for quite some time.
For example, topology_inited, smt-snooze-delay= etc.

That prompted to do a few more checks across the arch/powerpc/.
Most were manually found and a few were identified by LLM.
Also fix the coding style where it is appropriate.

No changes to the underlying PowerPC functionality are intended.

Note: 
1. This is not a exhaustive cleanup of all such callsites.
2. None of them carry fixes tag, since it is not worth the backport
   effort.

Shrikanth Hegde (11):
  powerpc/numa: Remove stale topology_inited
  powerpc/sysfs: Remove stale smt-snooze-delay=
  powerpc/setup: Remove stale ppc_do_canonicalize_irqs
  ppc32/mm: Remove stale agp_special_page
  pseries: Remove redundant CONFIG_SMP checks
  powernv: Remove redundant CONFIG_SMP checks
  pseries: Remove redundant CONFIG_HOTPLUG_CPU checks
  powernv: Remove redundant CONFIG_PCI checks
  powerpc: Cleanup stale comments in __cpu_die
  powerpc/udbg: Remove functionally stale #if 0 referrences
  powerpc/eeh: Remove unused eeh_addr_cache_print

 arch/powerpc/kernel/eeh_cache.c          | 23 ----------
 arch/powerpc/kernel/setup-common.c       |  6 ---
 arch/powerpc/kernel/smp.c                |  4 --
 arch/powerpc/kernel/sysfs.c              | 58 ------------------------
 arch/powerpc/kernel/udbg.c               |  9 ----
 arch/powerpc/mm/init_32.c                |  5 --
 arch/powerpc/mm/numa.c                   |  9 ----
 arch/powerpc/platforms/powernv/Makefile  |  5 +-
 arch/powerpc/platforms/powernv/powernv.h | 13 ------
 arch/powerpc/platforms/powernv/subcore.h |  4 --
 arch/powerpc/platforms/pseries/Makefile  |  4 +-
 arch/powerpc/platforms/pseries/pseries.h | 13 ------
 12 files changed, 3 insertions(+), 150 deletions(-)

-- 
2.52.0


