Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4880D606A332
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 05:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NjNRKJcN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhH8Z5ZcNz2xwP;
	Sat, 05 Dec 2026 16:33:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796448814;
	cv=none; b=HOdfH+29HHF8pEq9D6lzeNa/SRMcKlh70yvA7TGroZJG0FeqTt9AAKDn8T4eN8NqCufBFa2HoySIRuWLG3wOzKVswtEJqVu8qj54uJMp2RHYr5FgxEM1ZtFGRW2G66y02jyncTEfj7qs0PpEMKPWJ+E5cFd12ikCkz+NrLWkv5uzQBLseG7sfNyZTS3Dma7u/yivyU1yZRgV2ScmmPeMcNpMNZ45xKx51/f4VybLFGpyVWEELTWSi6rCTIxGa8FXAVGmUDBMTD/cLlEgANjKoek4c2RAahC4uLIHoU7mLCboABu00/du4hPupkW7PX45/uUN4Mz28lPccXTMpFx+3g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796448814; c=relaxed/relaxed;
	bh=AAVrxummM/Pw/bTp70sKQmDJSVAbuvxmlAeWfctN9es=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=FFatnBzp9lRH7KnHbbPRr2GPAO5VcIfb/F5aGKrIS70dUSFJAN8uR4dUmFf3VEiRCIbQj9KAibtZipgy3UgcLRjlDxJvVIYVF5cAq17uqRpH70N3IvT+8tIIZGNw6niH28mn5TudfJMHAU9PuagndaDBO2rszDLy3c1D/ibMTEVOVT2mYGsc8O+EkWNZLMw7XOdgH86iFFZ/cGekANirveMWgRe9DWLpApmNbVWsICo2Y/uw0bs8rWrANswi9mEQTztGxNJxuVP47JlwQeO3BTHPLLfRRtWtXI6FC2a+dqZwLaFWLOCUoiptFuKZEGqBsz2tq3j87hPb4Rz+mPlyIw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NjNRKJcN; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NjNRKJcN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=nnmlinux@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhH8Y65yvz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 16:33:33 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55UGGs150543;
	Sat, 5 Dec 2026 05:33:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=AAVrxummM/Pw/bTp70sKQmDJSVAbuvxmlAeWfctN9
	es=; b=NjNRKJcNucC1Wi/Vzfa0wWfZLoknSv9vYke78FvjnmC3lAjgaWGTV/ESd
	imp5qcmq9WrSaY1454vhD/Oh2oTkyU1HbIbLUHSFoMgmSV1IvaaZjFF8WTRv6IQI
	kmCfDsd9uTmDkEXhll/2m24T53mf5vGDczL6lsje2KWZTg2lMwartX4KwSmJ54dn
	FbJ3OhShsgv8ky5ZU9OtrH2+A9UDI0W8wCT8t1tZwLUI2cfmOqp50hvWADBoAMuJ
	jlMH+fFtBoVT3f5f3LlyrUov8IhKnXthgHQ0zkasLXz/eTxtGiab0mGL9dc9djPg
	FrCfFFWJdSpxiBGqI8fS718cLNhPA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca42rbbt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 05:33:23 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55JE8r3122269;
	Sat, 5 Dec 2026 05:33:22 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1rhm3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 05:33:22 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B55WSYc24838896
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 5 Dec 2026 05:32:28 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B499D58051;
	Sat,  5 Dec 2026 05:33:20 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7A2FB5805A;
	Sat,  5 Dec 2026 05:33:16 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.21.207])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat,  5 Dec 2026 05:33:16 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: sourabhjain@linux.ibm.com, maddy@linux.ibm.com
Cc: oohall@gmail.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: [PATCH v1 1/1] powerpc/eeh: Fix NULL pointer dereference during EEH event handling
Date: Sat,  5 Dec 2026 11:03:03 +0530
Message-ID: <20261205053302.59009-2-nnmlinux@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyMSBTYWx0ZWRfX2YDsFBMqMJfC
 XgiWl3EDTBLruPmWLmfKy4FvgPyr0IJTrKYRh895Nq9zY/U+wlbz/bKQ/6s1n5OuQw5MJZjjrRT
 NO5bbqDOMW1iwkI8WNN3QxcrKrOxibF2FIUmz2UGNvRoQtUPmpf+633x0V0FIyhxFql7cVD8GaJ
 uhqSRevgVejzAqtp7aivIuAJhP+CdyHusTIfNZnae5e7JHh8t200KXPJ5ZftCHLPgVPCmrfMUct
 YXe1fir7SRt1hzP4po8dLkDrII4+ApsdqnTBZ8sfjws/+wGAC7Qy2WgQrvEpFvWJ8VjdktGRuA1
 IvEIaAOTa8y9D4ehpgA4BGYXoTy2kB15Nsa8hMo7vU4ddNZj3DXdmtb/y3JNiUonqwq+p2sFQf5
 +tAim4J01zGuMypFrWRUKIg2O9L+fWPecyIAD4lyMD1yjFqwEQ40YyjteiFXQa/op2hN381Sf+k
 m6cMu8s9OSxz/84N12g==
X-Proofpoint-GUID: sJUPpq0lNKJBRoZwpgTnRQU5kadTD7a6
X-Proofpoint-ORIG-GUID: CH3pwMPJnFhuGAck3sjTrZUKNTbDjdDy
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b13a223 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=fI_YNAHTypYLIAtRZWcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyMSBTYWx0ZWRfX3xIgCS1mYYgJ
 B8PHJa9hq2FU+MAIhVnsulIZix+QjGGHa8Nx5fpJPw1dN0iFgl3dJrp9ru4M/kTBYeIquboaarv
 1Qf6+EMk9EoqcOVfK8iB5jRWrW/J3e4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050021
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During EEH event handling, eeh_pe_report_edev() may be invoked
with a NULL result pointer when the caller does not expect a
PCI error recovery result.

If the associated PCI device is no longer available, the error
path unconditionally dereferences the result pointer to set
PCI_ERS_RESULT_DISCONNECT. This results in a NULL pointer
dereference, causing the kernel to crash during EEH recovery.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 arch/powerpc/kernel/eeh_driver.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/kernel/eeh_driver.c b/arch/powerpc/kernel/eeh_driver.c
index d64cce17a4e0..0e183214f1ab 100644
--- a/arch/powerpc/kernel/eeh_driver.c
+++ b/arch/powerpc/kernel/eeh_driver.c
@@ -262,7 +262,8 @@ static void eeh_pe_report_edev(struct eeh_dev *edev, eeh_report_fn fn,
 		get_device(&pdev->dev);
 	if (!pdev) {
 		eeh_edev_info(edev, "no device");
-		*result = PCI_ERS_RESULT_DISCONNECT;
+		if (result)
+			*result = PCI_ERS_RESULT_DISCONNECT;
 		return;
 	}
 	device_lock(&pdev->dev);
-- 
2.54.0


