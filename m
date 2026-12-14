Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E11E606A329
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W915U5jQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0ln5PWQz30Lw;
	Tue, 15 Dec 2026 00:05:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253525;
	cv=none; b=Hr8K65bIyY47ncp26rxvxo3oYvgtIQMOifHz05bZQYz+tyNF2MXoBQ/BOyLlB+/e6OwMqbgvgaAG+W4MGRSYWs1/RxVstiWJROzb0s2mey3m+KtiVT/p6Kk1WOpjvefOlN2832dJfUiltlZMAGGGSVUr12DPHVnQJilyz/5ZWe7+biVbP9gR08bZDNlwsylrvVWGFYiuNseBKCrfLbeQlHWvVX0STOegsyUf27k0N+m3+BvnsQlsIw6mD7kLnjcE78ZY/dNkvD49+dkK+dwLjkDJ4ET+ht0N7JexTfg5/9zT31EY7iggIUO0mllFA4GRA3oUP6+NYSN+xqZROzloZg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253525; c=relaxed/relaxed;
	bh=gSyX/blFKrevR5iA7p9WsWFI+tm/goVjvQ64b2neEe0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=RySrblS8tjZCo9xkjBDE6FtUJeH/oEWl/Em+28JlY08p0294++fWdXrismZ/hziTP3LPBtYqWAAy82DxFtAg/C3UESRM7pDXg0lX9ysRmiy5/k5NORpcGxfSBmEcs75RwCJmjdLOQFNFKnBUOA6UpUxtJaOq4LB8i6hrSUer3qCfIaUlDorUDqT5a/4Q6YkKDGZdpgk4NKEM7wMvv62OKnxHRPfIHpeqmhZ9KD1uG4xVywZRRDzlCXhPDHWyvmIlwDJ7bUAhJTMIyaCYAVYYZEQB1ed8I+y+kBxdj/B9J73l1JnSHGZ4M3BsLL0rCwILL9dP973z7sL4ubKICDSjUA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W915U5jQ; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W915U5jQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0ln0TbSz30DH
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:05:24 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUbLG3997428;
	Mon, 14 Dec 2026 13:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=gSyX/b
	lFKrevR5iA7p9WsWFI+tm/goVjvQ64b2neEe0=; b=W915U5jQppx808AigwSivZ
	hEqz2EAyDbfAUL6y9RMVngaD9lBxXQFK3mYUPnz0t5XtV2yTo7Y4ZVvDAKM9BzaT
	8djMUfUTsiFKv9oo6U90akMLKuQFVHeLlWF8Kv4VR3B46GHw6ID0zbbHkenE2+AJ
	7rif6sg0PwhWFDPOI8Gc+1dYtcXcG/3jZ0qPK7aXosLaHRJ07jguD3hX/3BOpdX2
	ixUzdiGIVfQcQzEl39gXl/L51oJXO0VNl+7GKXrynSp+60xRkUUT3uWUQXH5iXAk
	UOGl3d1RtEX6AW8varnSAZUnhk+QwnCiinE+XO4kfyYAyaw0ttWmfCc5Lcu25+pg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem99wv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:11 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJNdG815566;
	Mon, 14 Dec 2026 13:05:10 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ycq7g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:10 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED59J41966830
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:10 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C0EF458055;
	Mon, 14 Dec 2026 13:05:09 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 982D55804B;
	Mon, 14 Dec 2026 13:05:02 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:02 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        "Rob Herring (Arm)" <robh@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>,
        Randy Dunlap <rdunlap@infradead.org>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/wii: Remove redundant 0x prefixes
Date: Mon, 14 Dec 2026 18:35:00 +0530
Message-ID: <179725330882.40760.3448630863122641004.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261103170305.455444-3-blum@kernel.org>
References: <20261103170305.455444-3-blum@kernel.org>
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX2m1NkrmOvsIL
 E4rXb9ZYrK+6Waj/gSkxqWqdtdqpHEFOmSnDv54F3VU0zkVBQqR2OAAKfJQuaYuorqh5LFz+bpH
 uy+d65H+ydxh8qEUq+7KdKmpF+DILsE=
X-Proofpoint-GUID: wPsLsddjLqf_G2uF9SUjqLB7pXUZ6IuH
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1fe987 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=LclfTXndaNzHOPvC3mYA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: hJNMzJZdC_LeFQyNRlynwcIwbq2Dtpfq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX9LElkUm0eUFg
 wiHcRYEnZEA765ghhP3klSDnbk+A08lEAbzf6heiNP4DrVaBFIWIyTX9w7sIKFg7cDBkcrgbPxF
 1k8cD+qcLOmfDx/zSvBElKqj2zOm5oE/hjvU2qF7UplHg9gSAp6GZspBl8Uodwn4EjHDmpSLMF8
 5sRf5UHZkCo0ZPFyfJq24OlDoOHvmzMtnQeaS4bym58c0HGMwv/1MWRy/RYt+8LhC9K+E5IbVmA
 1p26g3hLq7rtAPQN9tPILBSFV7Uxy1TZ0CU6G448yjdigbUrru/yyGTWbqr/DMoapfIkzj465Gi
 n7maeWiTxejrLujLD7q0QOWP9aqIPjgvJSp/7P64rn9RB+PVH7Xp8kxeos0SYf8Z4ppvpG6EJaD
 Nx6wPkH+CvoKCvr/Q2qwnOJvzY7H3W/r+8PF0YuMCJIpeOa2YdeY4LbqQSHpOolNiq5xWVrkHjT
 X0iYHRO48iLlNSK5jUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1011 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 03 Nov 2026 18:03:03 +0100, Thorsten Blum wrote:
> The %pa format specifier already includes the 0x prefix. Remove the
> redundant prefixes to avoid printing 0x0x.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/wii: Remove redundant 0x prefixes
      https://git.kernel.org/powerpc/c/2cd2fb08ba168e4f3ff28cc38b9a9f20539f9273

cheers

