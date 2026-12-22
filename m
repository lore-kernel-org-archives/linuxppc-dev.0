Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC59606A692
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 13:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X+4Oc88c
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtx5l3529z3bjW;
	Wed, 23 Dec 2026 00:38:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797946683;
	cv=none; b=KPm5L0e++p+3PRdsz8I+lF9Nvkn8pciGPx6vgDm2UBReQvFI0MpeJtKYkF/u9z9QsMFnsUN/VRiS534A18K0NPCVCsCiOgE5VGOuXwh9+3PHwkZF9l+C5/B3XlBUh5tI2qy1hYSkh2waT+hN0koGXAlUMcv7EFEq9Z9kQ1KrcDjLdZw7eNKsy/a0ajWxMevM5ONKsn4KUuL3WxrY4efZ7qCErzDQnnHgLeoHLiIJandGwou/rQ6CXvB4LL3FnwuwEPz0V2OroKvEGTNk4l8BDaNFsnaKbZcW/vVjv0vtmIaKS1IKwljkNBObDtZ+aO1nOdZ0JH0gop++8YGapD7DYw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797946683; c=relaxed/relaxed;
	bh=xksCskK99M1Bmrkiirg4yaGRD/ehB11uJ2dbjIsMFBo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=m6A0qi+GYWQuCO9HLiBx/mwOhWv8zsunpOkbF0K4TxxSasMhbn8Xyk7fFBaTKlCCYnx0J2FsoJUqX8BJqOHucIWPIgjEt7hxmMAHCQz+aoeSuzpxqBO0mJHi4xVLtit2ZGRv9qmkVo1GaxGArClcMiZt5eeBsCFFaAgVnh2shm9ZNkdsabm2VEmbi3XSo1Lbp5ihfDOco+sLr88WdoKVz4M0KNQLjvOJQUCMjDawmtnsQI+TjnYBt7GTbkmJwL1LvZcwYnOulwVkAIujgpNPQ81/z1/lBggGewQx3wuFXrFeNi4JdnNBqYs85OpWSbj6jGl6FHFoAcY+hK0qdwldKw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X+4Oc88c; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X+4Oc88c;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtx5k4TRyz3bbW
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 00:38:02 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXbkJ612062;
	Tue, 22 Dec 2026 13:37:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=xksCskK99M1Bmrkii
	rg4yaGRD/ehB11uJ2dbjIsMFBo=; b=X+4Oc88c9WqDTKNW6XLVY7ftVDSw3sjYe
	ltAtEk//oW+fNEqnJjx8y6h7p90SgXBss6nOICCB8d1+6wvl0NRQ4plG9QLD13aB
	xU8KkkrKZ3/8LEqxGcpzfL+glVBFI4vM/W9RmLDVTfWO+RcA3sGicQpAZeyw4FOG
	wjcheCSzPAwAuBUDRzewxf/UDwKIFtGjFBkSpWHuGJDeMWIIQJ8a2s6XTQwpLCnp
	MSz11g9N0jrKivdd8wLFFOG2ohukH6+LHCdNRfL0qBKQVyylU8lI1hIZjvSIu+I/
	bSJj5pxlP+5L07th4VYKubYLERmGPdsIX3a7KAUprsndZD9batSIg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkdxuf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:45 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYRlR2328631;
	Tue, 22 Dec 2026 13:37:45 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19g91b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDbhaQ19202682
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:37:44 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 88E6B58061;
	Tue, 22 Dec 2026 13:37:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2C87358064;
	Tue, 22 Dec 2026 13:37:40 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:39 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 03/11] powerpc/setup: Remove stale ppc_do_canonicalize_irqs
Date: Tue, 22 Dec 2026 19:07:18 +0530
Message-ID: <20261222133726.206675-4-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222133726.206675-1-sshegde@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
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
X-Proofpoint-GUID: ilv3xFru4Kiw_cwzdXji96dRbQlnJK6k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX3sC4ZNcg8KRv
 PJY8ufxnuvygMXfBxqFfKPp+/8aTTO09eJDNKwjZdVCD2UrTqzfcrnMCH9sDkl84dkX0dGmb1Ba
 Ra2leDUOigrTkT4JzF5ASO6hiEa83D4=
X-Proofpoint-ORIG-GUID: y_0m3M7sZQrvykzpcS3tecWWfbLXUTwn
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2a7d2a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=-1fteCIwb7mBOtmrHM0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX48fnpL0odUup
 B5lPRbuvjgVZZJP3DeRhZgQoZZfcWRZ8Oet3ayA7S7+QSbVxBkGchf2AyS6a2Nsx3gRip/FoOFI
 2CNAgnifPHm/gOA2JU5WdCvx2Tf1K2cWDXmhxAo2UxBzhWgmFspoGvEkIGxDKdw74JSCAb/bgZW
 t+vMb10SQ1xh4zo3UQHSUZ0Y7pNEaQFzQjQVk83VtzCmN5kGNwropzK6sEuNLNoIFuu6jumNtte
 CSM8CQnupcRLe9U32Q7vd+PeRxFFPRMpbeYosHokEvqqlYCZrI4yWlBDDxkoNUZYXj460VsZIOa
 83fooC0mUY/H0cThmp3hSwsexjrmUXUACQr3hu6I5UA8RvSlPPVBgrAgg9iUkPTwUZUO0HPgXGU
 tIe4+xSDvbzd6470UhcQcGhprISPU/WTd/Gv+52GW5U62qmiX0ZpQZozqO3WxPv2V6IIVA2uRqA
 UkvWP+BOOnluXsxpH2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ppc_do_canonicalize_irqs is defined and exported under
__DO_IRQ_CANON, but has no users.

Remove the unused variable and its export.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/kernel/setup-common.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/arch/powerpc/kernel/setup-common.c b/arch/powerpc/kernel/setup-common.c
index 4afaba19b586..11c637edb3e1 100644
--- a/arch/powerpc/kernel/setup-common.c
+++ b/arch/powerpc/kernel/setup-common.c
@@ -106,12 +106,6 @@ EXPORT_SYMBOL_GPL(of_i8042_kbd_irq);
 int of_i8042_aux_irq;
 EXPORT_SYMBOL_GPL(of_i8042_aux_irq);
 
-#ifdef __DO_IRQ_CANON
-/* XXX should go elsewhere eventually */
-int ppc_do_canonicalize_irqs;
-EXPORT_SYMBOL(ppc_do_canonicalize_irqs);
-#endif
-
 #ifdef CONFIG_CRASH_DUMP
 /* This keeps a track of which one is the crashing cpu. */
 int crashing_cpu = -1;
-- 
2.52.0


