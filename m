Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EAB606A32D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g7vj9FUx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlYpY0DQhz30hg;
	Fri, 11 Dec 2026 00:44:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910260;
	cv=none; b=XXX2ABhsx4OQZApOstyhz5oy/A5HO7396lZEIQnN82DOrbYvRFekT1s2DUQQAJlLyQ3+GzL6w5rMuy1fpD2l7j+G/OpXItNb17e7FLjk6OXEGUpsb+kKwJqtRl1H6ByUbSclBmJ/spAjGDUCtUSRPmPCkVpkbQRY556hocb3RFCSxy8PyE7v0VuTRB/NEvXp7oKAmVFTvaTzcMQXDtmZTwiVC5BMpY0TAM8QiJy+LPMqWNY3sFgaqDSRCcIIuKM69vv21jVkxIW3t4Ur6V2KOY3zDpCasTjcMIMiHvw2bFUJuWkj7wDlhEw0e8SNxIi7OgwiWtf/RdasTrRZ5X9Hdw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910260; c=relaxed/relaxed;
	bh=B7NFduOiaEfdaHmPWc5GotFpSmKKX5/daxKfbWyjKKU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kfzDYHdJyRXGoh2VyDnRlB+NeBMVz5SPOFK6d7XCxqM2QjEhhVLZSP6+jll5KBus9+YX/BBUCquAhB7httI5rjBW8VJWDXSbJzzPlUGKox/MFFq9U1YD+KS9ikXnthmC+M4CTNPQLoTPwe7Bw2S/AtKRSm4HIJaA4aHsKFkcYmlft9OHaUGA2jObQCKe32ndCRdGJgW5phIPGtUh32jGUluMIjg+3up9yQdMSiQZhRHH4akYilEPunsW6DaGv8qTYcIN50CuiBgwdVrfBgd/MXX0W8EUb9CZtkHkyhRobBJnfWYFbUhaWvdlucLXFeNj9uLLis34zC1rnuu/0rAxvA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g7vj9FUx; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nysal@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g7vj9FUx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=nysal@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlYpX1hJ8z30gp
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:44:20 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADYW6N3495317;
	Thu, 10 Dec 2026 13:44:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=B7NFduOiaEfdaHmPW
	c5GotFpSmKKX5/daxKfbWyjKKU=; b=g7vj9FUxEY6PCx620dVT4h0n42GvZBeSG
	fLBsaHgnsAbYLUwztz2dt5NHcjNyyZD72wa81wCg2mgfesRr+UPTOUgtcryBBEfO
	G8gIrbEow0ADM2SW4H9EIWOmeC9PmYyPnSQMUq1ozVSLMwJXTsFlr/tjFxuEx+Uf
	dg3S9pzeyKcYIr6hZb1GUjGhQOsb/MQY51OxhPCKTRwFwB7W0fIfjFR7PXIoVXjv
	Gziytde41kQHmCIVXmPEFRfGugCG5ehsNRSbU9vDoIEiRKjmsZZ7rES4mu7suUxT
	4op8qCIFV2Q0daKzPWoKTUn2eeyYcMIilaf/DVwq2MzAlynnPhf9w==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78unek3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:44:01 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABvsRJ1803881;
	Thu, 10 Dec 2026 13:44:01 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6se24-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 13:44:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BADh5iZ31064602
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 13:43:06 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 10D1858063;
	Thu, 10 Dec 2026 13:43:59 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 710F858058;
	Thu, 10 Dec 2026 13:43:50 +0000 (GMT)
Received: from li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com.com (unknown [9.43.84.74])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 13:43:50 +0000 (GMT)
From: "Nysal Jan K.A." <nysal@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
        David Laight <david.laight.linux@gmail.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-mm@kvack.org,
        "Nysal Jan K.A." <nysal@linux.ibm.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        "David Hildenbrand (Arm)" <david@kernel.org>,
        Kevin Brodsky <kevin.brodsky@arm.com>, SJ Park <sj@kernel.org>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        Usama Arif <usama.arif@linux.dev>, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
Subject: [PATCH v2 3/3] powerpc: Enable lbarx/lharx for Power10
Date: Thu, 10 Dec 2026 19:11:49 +0530
Message-ID: <20261210134202.1595683-4-nysal@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134202.1595683-1-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX9A2jXDh8UkiJ
 kwEeICb6XkBGX2c61HQDIwbiLUfa3U4Zz7aR3zoPE/K3+Tl7R05t9vweJcZ1qFujl99DWxgaunv
 zKBTuigWts/PfwR2uYkGroOmi4kEOgNs00AaKiEQ3huphJi35UdIQgObqthvP78DjYs9JtWm5jt
 j9gghm/PLQTJfPWASD4x9xLtRDDERZlV4xPzdM/j7ButqrV+ZBCh4UxIX3Dgw2tonexuqqfKCld
 +8p6F/dEA7kSXvvnSVutytrUh6xfSWS0QSKDCLlmrGio/h3U1fCW2Ra0+JJM6EDR1qlC7GhIiHw
 mWsI73/qyzN3BjvXw0v9N+9lY72GNhaFb9/0a3spS0VHj0iQKFlyggNn7lVyr/GgdMD2K/e1oCa
 jaaYmn++31CIW76Ko5UcyqvUGqXeEIrTzT1nfc+mPP8YOSEHx+iQNZUfXtNlmuZtRZKEIZsMQdG
 tCSXQxI53ojXeOWHcrg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1aaca2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=Evex6xRZPpu2fT-j4YAA:9
X-Proofpoint-GUID: wd9pczMeuf-nTI-LQFU0Yx1ahecIutwK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX9Yx2HBODEtr4
 tha6N0xrYILW9yq3c1TnxtGaaLlTFTntMOJGNeW7HeCk1Qx9ADGw9Kex6Ogr6XlByttA61SXgkx
 S0pya7n5WGNNha5qpNZeaK5eYhFc6mo=
X-Proofpoint-ORIG-GUID: rvwexTzwcqUHQND6s-7OlTnZF-C6IBSP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100053
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Byte (lbarx/stbcx.) and half word (lharx/sthcx.) atomic instructions
were introduced in Power ISA 2.06 and are implemented on POWER7 and
later CPUs. Select PPC_HAS_LBARX_LHARX for Power10 as well.

Fixes: 4b2a9315f20d ("powerpc/64s: POWER10 CPU Kconfig build option")
Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
---
 arch/powerpc/platforms/Kconfig.cputype | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f9b5e22dba36..a99264ccb2e0 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -179,6 +179,7 @@ config POWER10_CPU
 	select ARCH_HAS_FAST_MULTIPLIER
 	select PPC_HAVE_PREFIXED_SUPPORT
 	select PPC_HAVE_PCREL_SUPPORT
+	select PPC_HAS_LBARX_LHARX
 	select PPC_HAS_LQARX
 
 config E5500_CPU
-- 
2.52.0


