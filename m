Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6701606A33A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 13:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CYxDZYKk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtx5p6W84z3bhG;
	Wed, 23 Dec 2026 00:38:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797946686;
	cv=none; b=TpinVRgGHA1ayB5pAbFEWoZ7Ekx9q3KWVAlDDdh8cvjKWjCo6Nyc3yNtgHJzqMaBw+kBPHTpfoUqPuNsbfr6/0uzktMyCyYUDYf2fbgZ9sptwI/6gATqlgZ4XpY4wikrAMJPoMbYFcUWZyYRFm82DOf7BohRZ/Fq8u0IIkvseQUGjZ+2kq8Q978A184nxVhSjM9lwEfg5Sg7DhdIiU56B2xrMV1eRgcFgRfWRkP21rui4AbN3KHZkHlZN0rPAJ5OsUvUCQ0eKt0dKQ3OUF/AsbJ0wptdgZHuR3uJPJnHo1yFXfdXe1k4D7sniUKuL/ovDWaT0ej4CoTntMkmbLkXsg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797946686; c=relaxed/relaxed;
	bh=Ec3pTS6snNwqw1aoj4BlUa0VW6s19MzOTQJpa8e8OyY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fC6ohYvimRRVAGJoTyrp/kpE+84DwGskhGK+PpjxEyEhn8aF7mkI8XvwWpsjjVxUFM5DNYOwQytytxVCW1eZlhYg8LwBLDp+FGqePOo3BWTW8x28JMebxrs4k9JPImLvl6ibZfKJRrWCYilyxrmuNgMBSWwrf1fEDmTNYxfAnkuHWavF8bENN/krAcsFWT9nyHXmqs1otjcDChRW7/rZNxnwHPe1GVOmOdQ5g97KdRWO30Sy8rsb8ok14qHAOpfwni+1BgIto4w0GLCVe9C940CygB/0IqrsqKi4CgRvTfL8MrPCSNmsnoD8Kd5h6KCJi3YM/uE/a9aE768m8CjsZg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CYxDZYKk; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CYxDZYKk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtx5p1Gb5z3bgq
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 00:38:05 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXxgG654133;
	Tue, 22 Dec 2026 13:37:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Ec3pTS6snNwqw1aoj
	4BlUa0VW6s19MzOTQJpa8e8OyY=; b=CYxDZYKktm+L+Q4pGxYcfV086crgCzi4p
	j577CaHtgSx7w7NRLwWzSCTQUUTapPMN+pfdPsBVBaAriDyfAw22no32R2812oHP
	dqr+nAlGf4kXKyP8vcxSEVNm+3zJq9/8XtwOcviv7PajixxrIqVcEN+yjycsiIYN
	QDsulTf5Pe05Fqqgwk7LHy1+934+vFTZgqlOQYmyIq0i6RnHYYOFHgb3u+xu5/BF
	8dJTwlw4ojgXrU3+sjwOLzETq1JL+Nzg1rDYnYpH1/61ZAfrSt/u7bDOkynkLOw3
	tlpBeqU3yBbue9pgeRU0x9qU0mJUrf6BoDsdlhpXGs/eOI5EECNvQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2ueu942-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:48 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYVcH3904302;
	Tue, 22 Dec 2026 13:37:48 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg0qqt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:48 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDbl9b28377796
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:37:47 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 41C8758060;
	Tue, 22 Dec 2026 13:37:47 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 26E695803F;
	Tue, 22 Dec 2026 13:37:44 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:43 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 04/11] ppc32/mm: Remove stale agp_special_page
Date: Tue, 22 Dec 2026 19:07:19 +0530
Message-ID: <20261222133726.206675-5-sshegde@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfXyxYfgkr4RD15
 4ykMlfQVX3ShLCGmxGQY4+Kj38iRwmKkdkoCQ3p6is1yhymt3TY3cbvjAKyST14obCvouXyi40C
 KXxx+XDzc05XRkDFK87XkXVITgZbwqWM07Dg3Xgt+pNuXa8fZoTFjW6E3J7lw+hyjrGEPODFjiN
 Zr9799N7+Yh/5Kn8sCy9wKO/7J+1AGyJZAf9HxRn6v79OMJmYFV0UaCo8P8FYzfE6qRje/U7uwS
 +twRO/LVsGBYmxFBWVVSReFrNzOiVsL76J0iuaa+We5+pfVcySl9NwQC0z0nLN8RPxCJ9ro75tK
 +73TobGn5Fqqu/C6WSOzlMZRTPl6729c0LdXGvUuR/FBC2HbxpHVBaNIqYNJgJX4VyG1SzjYe15
 mBT+e5m5ebLBI0nKCbP7DTouQSAIAybt5TYO6RloKfV9AnZyBOyS4li8HeRLFJ/NMkxI3cKJc/7
 1OMcTarkfIDwrAdSAXw==
X-Proofpoint-ORIG-GUID: NnTUrzALEOdezbP6dORWmNpcAyZK6z1S
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2a7d2d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=HaTaVBUSR5HbWRb2OVgA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfXzX1JLRGbF0xs
 IpxS3tWFjIHCsLu749kvzEzM7vG3Y5uMATMN/CFibQjzxQQGDGK6aq7d0A7va9veAaG9EisV3tg
 5/gEdJuzqkfxiqO8RVolc7HjSCNSwfg=
X-Proofpoint-GUID: djimJ_ICw1AHpQmc9zjDdsQgjVL9ak7V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

agp_special_page is defined and exported when CONFIG_PPC_PMAC is
enabled, but has no remaining users.

commit 7c8c6b9776fb ("powerpc: Merge lmb.c and make MM initialization use it")
removed the usage of it and it has been unused since past 20 years.

Remove the unused variable and its export.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/mm/init_32.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/arch/powerpc/mm/init_32.c b/arch/powerpc/mm/init_32.c
index 4e71dfe7d026..bd19bf97fbdd 100644
--- a/arch/powerpc/mm/init_32.c
+++ b/arch/powerpc/mm/init_32.c
@@ -63,11 +63,6 @@ EXPORT_SYMBOL(virt_phys_offset);
 phys_addr_t lowmem_end_addr;
 
 int boot_mapsize;
-#ifdef CONFIG_PPC_PMAC
-unsigned long agp_special_page;
-EXPORT_SYMBOL(agp_special_page);
-#endif
-
 void MMU_init(void);
 
 /* max amount of low RAM to map in */
-- 
2.52.0


