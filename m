Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72264606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mnna+Vls
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq9gq1JY6z3cdZ;
	Wed, 16 Dec 2026 21:51:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797418263;
	cv=none; b=X8JzNik9qd6VQXx1/2t/97u5Ux5NwuZHxO2ePx93YaMeLw6mMI+J0vP45bY+8eaXQTZ9YIqnFCGpFnZKBQORXPpwdzarRmy9bFuqawECL9wnqdCOyHkY313ASO68AxVyw63gI35DydOKxuDCsd6RRm7hfPw6Vm3MoToRUIsX4Nuf5p0ycWpy06GtNumk7nu2F+F6ASF08YCgo6QfewDz9WKDgYShJjilQ/QqH6KDqiGuPaAOjXOVFgKWH+xQcmIBJT7YiW5vN8Kb3xCmlldJh2SrbjbcB48jB0lHCjExeZJ/BJj9ykh0dCmS2fu+zNURZZtgDXMMLVnql9adiYobfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797418263; c=relaxed/relaxed;
	bh=oulgISQK78WxQfPsDoA7EkiYbp3yN4JMFqMvoY6n87A=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MCNDp5SG9VWFrUyU5rdfMOBYx6N8VolVQHds63qZMxITGMg8k/7j4VxHSMLlghj8kkaGWUpjFD4GiSRQmb2K48chJLYwIJvfVi23yV5nFsuQPMk+mpO40qCHIF0hnSKOktV9W2DKO6aQ+DRhl2FcF0iQw4RdMXYKguuwfIJFR4Y0mC0Quji1ZGEo23auBc7ztPnhHI+F+hbqeqHJ5eFfcSJFKKo7dxUZ6zUPWSjP8BfDuY9kdx8AXmcybUqm2Zu4kyHjsBCeYCEOaBYPSNnASHnXZ9X+EKK9LbwpTOElLfCLcd94AIdaW8CxMPaIpZOJRedMxjWplrBtQ5m1Ylql3w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mnna+Vls; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mnna+Vls;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=ssrish@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq9gp2P9xz3cdD
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:51:02 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8URrt3252353;
	Wed, 16 Dec 2026 10:50:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=oulgISQK78WxQfPsD
	oA7EkiYbp3yN4JMFqMvoY6n87A=; b=mnna+Vls84k67rbBxxM2Jm/ZLom15yVXA
	aYvBA3E6iYH6wo3JzOgcnswEUEnPm9qI6N+qTBAwrSDMFU/cE9oQrYfUL3+gxBkq
	MS06Ja2PJ3WEePPLg8Ap0O5kt0HdItM2xHdMVxWktkvdGV1acNe4XmtHV6/X8pW5
	amVcZs/3SUgeo/1bziRXJ0J8epRY19Dj22oRpt95hQR15Vl+sRh8tGvrgr5fU+qp
	m5JohdZQuS4mOCQHeob3UaOStJ+4Tr36VNL+SAoTPITAbfJY0AoiGSWcKXYBG5/s
	Le3SF4NBRfZFhKhg+ii00+vOsCMLc+SNtEk2bH21uxJf6lsTkZaaA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmmq09-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:50:46 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JI7l714837;
	Wed, 16 Dec 2026 10:50:46 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h5xy6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:50:46 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGAoip414484060
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 10:50:45 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BFC475805D;
	Wed, 16 Dec 2026 10:50:44 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 92EA858063;
	Wed, 16 Dec 2026 10:50:38 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.109.149])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 10:50:38 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v8 2/9] keys/trusted_keys: fix PKWM output buffer cleanup
Date: Wed, 16 Dec 2026 16:20:12 +0530
Message-ID: <20261216105019.981823-3-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216105019.981823-1-ssrish@linux.ibm.com>
References: <20261216105019.981823-1-ssrish@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b226d07 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0K-bQ7w7VnYq07X3RDEA:9
X-Proofpoint-ORIG-GUID: hMLdD8Ste4-tno0x-P3JsE-tMt3tuV2c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX/72qXu4y9xRE
 89CUZlyDFfK8J0ZSvak2uGBFyRYygqiDnaujoijfWtCIKjDhw7mBGg2gFCP0x2dLO150E1xh6Xk
 MYO9sBFOXD5di7LVF/GlkzyfhgZLzMI=
X-Proofpoint-GUID: NVgeyRS6lNPvDqYowoFv6rlwYD7yspPo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX59YNMBGIcbBH
 +1UjH8f83mjD2kcz7dZDAn73uYl5MgfECkmOCtnGvemTxudGYD9XiIcfxI59sALAGSRVep33rqo
 CtWIO42FT4ntD7Z+bRSqAh9q0H6U2ET7Owe/njLtled80SMQtF6h8N6opyfpROF4QBxsSCMVl8z
 nwYA+PJMn0EyssK7tfemcu79jdhMYCGcopERzcRm3dxOw9XkrWX6WzJEpdu8PHbwCHAyGVsu//8
 4b7wUFYpQcx4WiKN/3pWLcugVwgILcKfBjZ8KIngvOa3eCeKfNopt66YVhoWuv+uynypcuroQs+
 HwnC81Q8OrGa6Z+O9FOa2I7RppUm/3S2mNClaiQqBDyiJojxJizVVXIDXuF5lw65JRa2WB5Q9ak
 rhoviqD+z2CQm7uqbdm1y10lOuaisD6jIAk+RoHJ8cVnu16Vc5h1FmVl8aKBc8oKqHKRRjMgMVd
 xyUJ4K9ka61VSHbYmfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160041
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


