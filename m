Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C44606A334
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Iu3IrijU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpVxx4wXcz3c9j;
	Tue, 15 Dec 2026 19:45:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797324357;
	cv=none; b=EQWZQt+Xh9DC4I8/EQAymfxD60QfyqnVhMza0fbgvvgcQHVxZskmqFSdRYmvn3KzZ6Yw/ECblcsmQP39BqLnESk8H+wc7s7uaScuj+Z9qczL5qhvcqyHjxpgJYeeZKlspF+XLmkJG/gvisXj9IP9I5zsxXHzuZHdNS7iLr1Mfs9LtdzWETRquljI+P4L4Ip8RkzodUIuPtO0yBAueGzr9Rh73nZ1nPvctfNhJuydRi4THDjPyQYEgCRG3Of/RSJPOdentxXPOQd4fgEt0YztUgMZYa1Tj/Xe0PPOF1WlUy9myv12fJLFJqr7HI0SKmzSmWJMioxVFfqA7OrkN5yOSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797324357; c=relaxed/relaxed;
	bh=oulgISQK78WxQfPsDoA7EkiYbp3yN4JMFqMvoY6n87A=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mUuvkxlKU+7SvBfWB1eM9J/2LaFHJXqBUlLhnCL6vfMssbuDkb9sj9VsRD9Cnyg24G3AoocCm5PyHer9LjFM7tilwMR/ZcgCDAhZYhAStIhQUa1Du9zVn+0ci9ZFPUPhoFbr0yuWwKesvtOioSstC+TlyTPklOcXJR/lNHLeF4bcuGgaom3ZrVgvMBiTSMeifKcSgxTO+7BiidF//aDR90DUhZh4Wb9z3WE7uBLqRx2AxDR+SOdvBqDy+7EzeUV4sXFvR3nQTA1AnFcXStZLbkv4BTi/H7dYV3H4BvFHlpyiiBue4+qySY+bfNomFLccJRzB9RDuk6fJo/r+bDeZ+w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Iu3IrijU; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Iu3IrijU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpVxw5G6pz30DY
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 19:45:56 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UF0g3625138;
	Tue, 15 Dec 2026 08:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=oulgISQK78WxQfPsD
	oA7EkiYbp3yN4JMFqMvoY6n87A=; b=Iu3IrijUzbJQSEj4WjK50KiTo1XP2fUVv
	KlWUpLHvx2vnpxMxy/p/Nw9tFctoWGqf6o9NRPIwznKhTyodcq6PAl9dQpagiiUJ
	2fMvzz0CKi0V+lkzF8W9CpG9LmGFm92p9841jEfHtHvm2yFytVP46U2uQPOcZL4N
	m7AkrSjb1WW3lYPTD2hU9Kh+GxAIKQ/0uopkoC9o3eP+JL/xM3YBHME5f7DnRNnD
	2YFlG1C09dSQc46nmU2IqncNf68aqzvoT/M/7DfsLPz5sT5EinG3pZH5t7hwv1nl
	DfCEEzTlRvEOIXSO8ofPzDkLYnJ3AwFPpCL8ECYnhXKaMQGyCswhQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpjts7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:45:43 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8FpGS2976915;
	Tue, 15 Dec 2026 08:45:42 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h0j79-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:45:42 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF8jfBf21365492
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:45:41 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CB1455806D;
	Tue, 15 Dec 2026 08:45:40 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BDA735805A;
	Tue, 15 Dec 2026 08:45:34 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.122.238])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 08:45:34 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v7 2/9] keys/trusted_keys: fix PKWM output buffer cleanup
Date: Tue, 15 Dec 2026 14:15:09 +0530
Message-ID: <20261215084516.445037-3-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215084516.445037-1-ssrish@linux.ibm.com>
References: <20261215084516.445037-1-ssrish@linux.ibm.com>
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
X-Proofpoint-GUID: -ikrvv13CXlNrVFjKdhQckds2-m0hY94
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b20fe38 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0K-bQ7w7VnYq07X3RDEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX34BAyRKg3iHJ
 kRdWfgyneo4KoJNqIFGgMu9VxWyAUYmc74FFCKEXqG2I9SMS+/ffJp2tG2e/pg5a5J7TP+aS2PA
 zEMxzLTPstwfcstMTZ/1Z+hRg60tFcI=
X-Proofpoint-ORIG-GUID: tCMneEbhYA2Gr5QqUmYShc8ljgTCvAzn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX0H7hAOK+OZJd
 A7X4aqK0IwI0DK71vhnoqDjaexlQzGZuHPPfw3PMMsnb+j1U7QGoF92/AU21yeeHk3+uXSV5v0S
 gt2yIrc+2xQIVHWdFFy8tOeMtddNVZwD/nEWU7trPhh5LCJFaiEvjXASIivWY1rQWYEqM+cBJvC
 FwMmwwfiBLZZxkVD9c8EEKFV3kEodIYA67sHXQIW8O89W1Qn5PaqPrDF9I/Pqb3lWQcEuRc5vEd
 n1TTddXJoQL0AaPJr0bHOfWXri+qC0TqG2I0TJJcpPF+LSG1EtuoATCCcgXZvFRYAG1Voojupxw
 MQNTz1yHBLiqiACvxv4ZwO/Y/wFIczkkTUXJIr9iB6U5DC0zrsIVsgr4DVG1ujihEDn08y2OXvE
 NVtuLpPs5dAvrzwV8g0U0vp6qU3QBV23V/VPMTNTiLk+DkHYSmlUqIV4lqo2aJ7L1JeD4pJxY4K
 caACYGZHNwWKjZlygmQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PKWM seal and unseal paths unconditionally free their output buffers,
but the PLPKS helpers can return without initializing those pointers.

Initialize the output buffer pointers to NULL to make cleanup safe on early
failure paths.

Fixes: c99fcb0d735b ("keys/trusted_keys: establish PKWM as a trusted source")
Cc: stable@vger.kernel.org # 7.0
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Srish Srinivasan <ssrish@linux.ibm.com>
---
 security/keys/trusted-keys/trusted_pkwm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_pkwm.c b/security/keys/trusted-keys/trusted_pkwm.c
index 422f752598e1..97ffec0ce1b7 100644
--- a/security/keys/trusted-keys/trusted_pkwm.c
+++ b/security/keys/trusted-keys/trusted_pkwm.c
@@ -82,7 +82,7 @@ static int trusted_pkwm_seal(struct trusted_key_payload *p, char *datablob)
 {
 	struct trusted_key_options *options = NULL;
 	struct trusted_pkwm_options *pkwm = NULL;
-	u8 *input_buf, *output_buf;
+	u8 *input_buf, *output_buf = NULL;
 	u32 output_len, input_len;
 	int rc;
 
@@ -129,7 +129,7 @@ static int trusted_pkwm_seal(struct trusted_key_payload *p, char *datablob)
 
 static int trusted_pkwm_unseal(struct trusted_key_payload *p, char *datablob)
 {
-	u8 *input_buf, *output_buf;
+	u8 *input_buf, *output_buf = NULL;
 	u32 input_len, output_len;
 	int rc;
 
-- 
2.52.1


