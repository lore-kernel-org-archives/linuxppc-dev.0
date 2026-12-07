Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C407606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eLK5zPCy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjf1j09y2z2xNC;
	Mon, 07 Dec 2026 21:47:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796640440;
	cv=none; b=kSR3mbOMjGFiC9cG1KK2d4MBBL6q/WNwy+aEVfSCVHZgwasl3dL+gZy7oFPuTauJH+k2kMAxHT5Zd4HJ90dEPmOtzOghPSAMd78N6PKFOrzVibQiarmG8zvq1GxDgz9v3H8Ql3uJAyBr9dMQx1qAcUHDXt4c1XMy3/Qgl+8kGDlf22qCn6OpjaM92mGNZOfyKMuH1LKD4XqMF09sR7PxazeNzAFOcABHkpD1bWYQl2O5xCWsWeh5wHt9Yzb6T13SJldMgM/lxxZfnGv5WhUB7B/lvmGgsuf5wcNl8e7XpN61QlJ4UiXnvHANdYf5m3Q8Og7qdaFEAlZ5ntLAqJ3YoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796640440; c=relaxed/relaxed;
	bh=UOvHQBkmw2ffHX5i6C8Qc5MQfbTj7MV7VR1RxDsnkk4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JlJPy/Jgxqt/mdcSK9e31jDxcEKf32BQjJENQWtMJSAUa1ibZ7M5nOZkYPUJBwBQyJ3PEc65xKXtLOEYQ4EWFS7cyxRLsB+5nw7pn+x7HJNXc1TZY3OSl/SFq6oSJKHNUPI4TlqgnpsbeRiBs18aZoaQt8+xxrm9YhPAoFezhvjlLeU3+PtGTCX4aSofBUROsaPvsUlOfibKmlymsr9EkHzLPRiTDyyTeSOnIWvSKusE5o1VR6nEPX91GqZCuImnROja2i6KDIo5Lk0sK3QO9JFYSj5hBNm1PBzhAc6ntyb8VFvubywldstNDtiHzhYmoGmBmB8jqnP29W/lTcw7pw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eLK5zPCy; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eLK5zPCy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjf1h22GBz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 21:47:20 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUmwf2049834;
	Mon, 7 Dec 2026 10:47:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=UOvHQBkmw2ffHX5i6
	C8Qc5MQfbTj7MV7VR1RxDsnkk4=; b=eLK5zPCydOQIfDCsjxZsqm2YeVcsOtIWl
	S82H+/IYx+qUSBmJHmUQCwpKzL8LDx/ESjCE5QjjmcJKxR3NIyF3iFVbe+7eRSjl
	DDr/QWxNYuSUX1RlWQt9F225XbZxDzDE9PazeyWUd5QyBSqgqFe75l++KCm3Ss+v
	kaRixzWckExoup3Ok4tb5IJubxvquTfKkKooireevxaUQJefnFdkGh3CUmz9Hjny
	+LN9IOi7NcrP0oLVoyZ+LGmiWrTjby1dcj4cA+esyLsq86QEfmu9SPfwQ2f46ipQ
	sR/6uOWBcGeOjt9nFKwRfCWg3XS5ZJPzmRrfiIe9olE+yrLipDXCg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca430bw6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:47:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYMwQ1243062;
	Mon, 7 Dec 2026 10:47:01 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gvj91-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:47:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7Al0jg17826430
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:47:00 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A5FC95805A;
	Mon,  7 Dec 2026 10:47:00 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 368665803F;
	Mon,  7 Dec 2026 10:46:51 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.bl1-in.ibm.com (unknown [9.123.0.66])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:46:50 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
        Bjorn Helgaas <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, Radu Rendec <radu@rendec.net>,
        sbhat@linux.ibm.com, harshpb@linux.ibm.com, gautam@linux.ibm.com,
        Nam Cao <namcao@linutronix.de>, Nilay Shroff <nilay@linux.ibm.com>,
        Vivian Wang <wangruikang@iscas.ac.cn>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        "Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
        Jonathan Cameron <jic23@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Farhan Ali <alifm@linux.ibm.com>,
        Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>,
        Yuanhe Shu <xiangzao@linux.alibaba.com>,
        Vidya Sagar <vidyas@nvidia.com>, Hans Zhang <18255117159@163.com>,
        Miles Krause <mileskrause5200@gmail.com>,
        Randy Dunlap <rdunlap@infradead.org>, linuxppc-dev@lists.ozlabs.org,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] powerpc/pseries/msi: Release RTAS MSI state with unused device domains
Date: Mon,  7 Dec 2026 16:15:21 +0530
Message-ID: <20261207104518.55726-6-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207104518.55726-4-nnmlinux@linux.ibm.com>
References: <20261207104518.55726-4-nnmlinux@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX+h/Ll8H73Hcn
 TwgOP7dhid549/IaokVLkij/m0cbPd9APaRQiGsX/xY2n82exK9NJKtWnQqfFO3ASvEk38OSPky
 EQ4moeSeKE6ScAN7VfHl5ce00RPmUmoqw8DqbgZWAGnMnLLDv+GTkfqaBWLQtRHDOkScWdrlAG5
 L2ai2CR5xQxO7mncaiKdFEhC/N3Xc9kvj3znrvNoMs3PQjc/IvbzIs6abmACmWB3D3LBcqcoQzK
 s/6DwKNvnntktkqYG+HuXVOuoNpieQDNUIp3ilHpdrsIyjmiLgb2h5DqSBdT75vPDeurTWd+DVj
 99ZJiXyetdmSn54yNnnuO2wU8V0SRYI6ghQA/ykXlRRpsQIpBNuZ0ocLdxDpFg1t6X/wHtPkkr/
 Q2sAa7obSsESGah5uNs3pH5DXCI+VeEUd4c1ivp0w6fPoPFeL+hiNpC0aon8NGKVnaFJ/DDsbCa
 SwDjrnrrSMdyM23UJ4Q==
X-Proofpoint-GUID: WVTvXXfS3WsqXjE5yuJPJm0nRCmE_G7l
X-Proofpoint-ORIG-GUID: dx3eWU7IUiECE8cLZbFLsdTSkLtJzf25
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b168ea7 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=YblganyXgZ3xq8TGKwcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX0vzeQB+gS1tK
 mzJ5ZE8WoxBF4P0BOwAO3OJHnTVmB4ZpWnn7JBlkBZV+axpEe8LlcKswJKGUYEVKoVfBoXtv2PC
 G1qBN+Y3TN51VlMOsZyWHdL2EEMZBxM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before commit daaa574aba6f ("powerpc/pseries/msi: Switch to
msi_create_parent_irq_domain()"), pSeries released RTAS MSI resources
from the MSI post-free callback when all vectors were freed.

The conversion moved RTAS cleanup to the per-device domain's
msi_teardown() callback. As PCI/MSI normally retains the device domain
after MSI/MSI-X vectors are disabled, the firmware configuration can
remain in place and later allocations can reuse the domain without
running msi_prepare() again.

Require removal of unused MSI device domains on pSeries. The PCI/MSI
core then invokes the existing domain teardown on complete vector
disable or terminal allocation failure, allowing the next allocation
to prepare RTAS MSI state afresh.

This restores the intended firmware resource lifecycle without changing
other MSI providers. The issue was investigated with a physical NVMe
controller assigned to a pSeries guest through VFIO; missing guest
interrupts and subsequent timeouts were observed in the failing setup.

Fixes: daaa574aba6f ("powerpc/pseries/msi: Switch to msi_create_parent_irq_domain()")
Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/msi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/pseries/msi.c b/arch/powerpc/platforms/pseries/msi.c
index 8285b9a29fbf..736050fed2d0 100644
--- a/arch/powerpc/platforms/pseries/msi.c
+++ b/arch/powerpc/platforms/pseries/msi.c
@@ -517,7 +517,8 @@ static bool pseries_init_dev_msi_info(struct device *dev, struct irq_domain *dom
 
 #define PSERIES_PCI_MSI_FLAGS_REQUIRED (MSI_FLAG_USE_DEF_DOM_OPS	| \
 					MSI_FLAG_USE_DEF_CHIP_OPS	| \
-					MSI_FLAG_PCI_MSI_MASK_PARENT)
+					MSI_FLAG_PCI_MSI_MASK_PARENT	| \
+					MSI_FLAG_REMOVE_UNUSED_DOMAIN)
 #define PSERIES_PCI_MSI_FLAGS_SUPPORTED (MSI_GENERIC_FLAGS_MASK		| \
 					 MSI_FLAG_PCI_MSIX		| \
 					 MSI_FLAG_MSIX_CONTIGUOUS	| \
-- 
2.54.0


