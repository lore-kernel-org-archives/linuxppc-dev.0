Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE0E606A689
	for <linuxppc-dev@archiver.kernel.org>; Fri,  1 Jan 2027 13:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BeU30OsC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k14785fmpz2yDm;
	Sat, 02 Jan 2027 00:15:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798809332;
	cv=none; b=Mra6Q3N/EVnl/rXtEr3mpiZ/yYcAviRpiHW3uK0/c2n5IzHxSUmkaIyFUQUX8aa6Cr+xHNw0QQ0e0ZJ1r3RvYg11AHc+K2NyHyjGZsr8WGe9kNgi1kbOHys9w7nPBY0so2Wr4elBvKa5pmL9AC/6HRZ8Ufcka+7HjUIQRurVrbdkCz0O8NUYJZFNfMjJmeTokO3NfLxkjwLJjcNuF6SM6AH2NemZWNogWpde3QYasBOgl0K0DEF7ZZDA2UHn0XfBj679PfHk9QIwPcG8romBBwfs7L08C0eT/IYm0LRovG8kSe8iXnroEES6acKwH9KMAOv2a3JRBF/pvUzXM4nCww==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798809332; c=relaxed/relaxed;
	bh=uJ7w336ZcOVWmduqyO2xEkLWDUw6lZyCETDnMk/dJcI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=cdW38XE9q35zHIcpfWJTE43/MppU0hbIMePP9cVgyN9RHcSeB10NS0e6a9IBvUj9EmA1RSHjVVqdWT30ouNXKth9aHvNqCr3Mt05J3oFqxQ/vCun2jLO1RXexLKJCagVGeP/jr1Egb6MzSTFxVmEcPUR/C6tHL6yIOck9JiK1JJ8mGK+Gu4DICmDo4/p0WPGyf5thMEa5sPHfEt9ZubFp+H+S0nMu9RoFqGq8Stf144oQ68Fje1RjKWGwNueVDLjmDG/lLcZsw7k3BDz0h8wik1rYz7cRbXAM7NgpjOgo+MSnTYIgSJlwnoML6yUwlIOsDuYhFrYYXDlzDAJDdhxrQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BeU30OsC; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BeU30OsC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k14775xdjz2xyh
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 00:15:31 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701B0XK83717799;
	Fri, 1 Jan 2027 13:15:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=uJ7w336ZcOVWmduqyO2xEkLWDUw6lZyCETDnMk/dJ
	cI=; b=BeU30OsCgtYNLyrkpFMSp9/rkdWSoKujIQJf773lKajhl0U9j+WzZ9wxY
	JB3O9qIZt1RUGoavCVzNUtGrBwmvS/KwiqlbempF1TZiKLxXkGBxgxwbFcbjJE2U
	KKWwJ6DYS9Yi1xZ76eEauBIOA13/Y4+aYdobxsd72ng2PDpNRzaIJFMKhvlNpLkj
	jH73N4RjYn9U44IVCSrpcMLrBQy5labOR8KhK0RkI07hqKShFxO+av4TuHbnk1AP
	gAXZtZjQ24GRlWbRAVl/axRmMbVC/IID1RmwPdDGO+WLLn62+xtqcdAd90sV1y8J
	bFozGYFhSmpNJlKTZlPPF093BPB/Q==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57v4xp1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 13:15:19 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 701AnMMi543852;
	Fri, 1 Jan 2027 13:15:18 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jx4yr994p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 13:15:18 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 701DFHqP49938886
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 13:15:17 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6597258089;
	Fri,  1 Jan 2027 13:15:17 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DC4C258088;
	Fri,  1 Jan 2027 13:15:12 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.damusercontent.com (unknown [9.39.27.61])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  1 Jan 2027 13:15:12 +0000 (GMT)
From: Gautam Menghani <gautam@linux.ibm.com>
To: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        atrajeev@linux.ibm.com, amachhiw@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/4] powerpc/perf: Fix vpa-pmu driver to report correct numbers
Date: Fri,  1 Jan 2027 18:44:58 +0530
Message-ID: <20270101131508.215467-1-gautam@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-ORIG-GUID: Oj8VzPcfPKVKfiOw0Ha-KDm0eiYoTMtv
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfXz41sp/DRQ6k4
 Pl24Ss5H6ujND5erqEQlRCbqI+lw9svE+tuDWTCUC4oYn9dheroAjqyba9SGqjlq7hlAzkWPK/h
 e6WL4XNvSLWQlrVgp+8gA1QgIFgiDxs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MSBTYWx0ZWRfX+ZgbeXyBZRMq
 6ZT0vURqYqp9jbBNJE7zq3RjjARTZW6nzvXkJHuDJKvP1l2LsVAD2KBL/KHNRYhkYY1OCkTJzk6
 ATabJEB/EEuH1geEtFbVu6XsiIQ6VRqkjMbAbitQSqN2GUL/9btUoN5V8Qqmail2XhuOkMtlr9S
 q2aO65Zdt97oScQC8zQTWcmWTNmcoTYWQDT6/NywtCGx4KlpFFM/wvUQQYtQkF8J4qIJHWwwMCl
 E1wuE+uMAVV4BVfUhFdTCOz+Uk0Fy5rSrCvqEA2yUNoo/AZ1u8d02gEU/vh2Cqkho7Zk8gTsHrB
 mpXFP9JYFJJAFmUMWSbfT6jpJjT1rUhFESFHl7BtSh4dkhxmsmx3t+Y5q8Dg9lFPv6c7TVTJFKw
 yJ2fnVW5lVzYNyBSWVN9mC3t/x26aDgE+b1Ei2GYYsQtUEzjgdqNTce5CG0g/VlJcCniq3mE7ay
 XR330hLlfOlya71z7lg==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b37a6e7 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=T3DygJoGndoVIywg3N8A:9
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: oHph2steXskIfooQRpSV6IWV5Lsj-IDz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vpa-pmu driver can sometimes report incorrect context switch latency
numbers:

$ perf stat -e vpa_pmu/l1_to_l2_lat/  --tid=2061  -I 1000
           time             counts unit events
     1.001022517 18,446,744,073,708,177,408      vpa_pmu/l1_to_l2_lat/
     2.002120674            345,092      vpa_pmu/l1_to_l2_lat/
     3.003171582            406,342      vpa_pmu/l1_to_l2_lat/
     4.004234838            340,836      vpa_pmu/l1_to_l2_lat/

These invalid numbers are observed because of 2 issues:

1. The PACA never points to the correct vCPU running on a host vCPU when
vpa_pmu_add() is called.

2. When get_counter_data() reads the PACA counter values, it does not
update the event->hw.prev_count.

Changes in V4:
1. Revert commit 5f0b48c6a168 ("powerpc/kvm: Add vpa latency counters to kvm_vcpu_arch")
   (offline LLM review)
2. Drop the redundant update to prev_data (Sashiko)
3. Prevent overflow of the u8 variable that enables/disables the
   counting of context switch latencies (Sashiko)
4. Use a refcnt to allow more than 255 calls to
   kvmhv_set_l2_counters_status() (offline LLM review)
5. Use a per-cpu spinlock to eliminate lock contention when using both
   tracepoints and vpa-pmu driver (offline LLM review)

Changes in V3:
1. Drop the usage of the PACA's vCPU pointer.
2. Introduce a new patch to fix an issue seen when a tracepoint and vpa-pmu
driver concurrently enable/disable access to latency counters in VPA.


Gautam Menghani (4):
  Revert "powerpc/perf: Add per-task/process monitoring to vpa_pmu
    driver"
  Revert "powerpc/kvm: Add vpa latency counters to kvm_vcpu_arch"
  powerpc/perf: Update prev_count of event to get accurate values
  KVM: PPC: Book3S HV: Refcount VPA L2 latency counter enablement

 arch/powerpc/include/asm/kvm_book3s_64.h |  3 -
 arch/powerpc/include/asm/kvm_host.h      |  5 --
 arch/powerpc/kvm/book3s_hv.c             | 77 ++++++++----------------
 arch/powerpc/perf/vpa-pmu.c              | 17 ++----
 4 files changed, 28 insertions(+), 74 deletions(-)

-- 
2.56.0


