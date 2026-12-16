Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6E4606A33F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 03:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K1zNIgIc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpzdT46psz3cPq;
	Wed, 16 Dec 2026 14:18:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797391101;
	cv=none; b=aB0uXbyhYwo7kUDN+sofJURBkDR1+JeNG2WBalMu4HqK2tGfKRQQ7lHft+3PkaeulL2jf0/93NErLEQEtwJs8S2ayKOYVk+3cObm0HkMIG+4tSvV+f122cRwB7kOScmrn4QMd5wUlM3Ly6BJfVxazdNa7tcq53TGnz+5RRu02XrVMEPxGlv0/3GoE9OyiylCcEBTgmhym/FPVIUo/6tVMJP7lSco0fErmx/shSrsTpBZKoH2H4CrHtMO19cHjg72n+uOdY9AqL2rFlAQsarI1l0jA2ka7zZQE+DDAF/UZSM51VFaDtsXWthxq+Yzx/xIkaMT6usUgwRsYT+7zMRPzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797391101; c=relaxed/relaxed;
	bh=LINYlMLVqYZ78g3UU9cQp0MdIRe8EGhet/YHOjlOJNk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=IQfIRpEgxLLcZkJMc9wKgV0ovStsuQr3ozmcAaa5yc9oRpoasDToUxKbwq4ykQDdubWJ+SGuLXxiINwvVJlAMIh53EwpWsFAOnSK4QL+Lzskizu7sg1yrdXGwh0nifezHAruhhVCvlViuPkxkFc+KKC3WGUFl5951rr+HdoF0vvZG00oLwLIXzsw6S4d+vXTM2mxjwpGM7BFQoFcwxj6xionNojZ6kNX+daZCv6tjY9H3Q73RAcmmFJzW+9HHIfuIbR9Xl3dhq2q+Vd0NZDbxOx9/DJbpi13WLW42Cch3PKAQhz3I6Mh4omWAX0xqmEVm4r8S2V8zM4S2Lb7DuK6hA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K1zNIgIc; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K1zNIgIc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpzdS4dxsz3cPN
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 14:18:20 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20OU82395871;
	Wed, 16 Dec 2026 03:18:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=LINYlM
	LVqYZ78g3UU9cQp0MdIRe8EGhet/YHOjlOJNk=; b=K1zNIgIcS5cS4jgkFK36/8
	B7wRZVjZczHpU5HDyF6m6Y/eLFRMUGBmsyhDiDuY0D9mF4vVGFEPfyzT5OYgw9TI
	O27oXWK/mpg3oYg8h6f8NfLCTwz+9/gXZCy18mGHTMNlnY95NYjT4Q2y5QjUbsFx
	cOc9dWglJ1XKru+bNjqPBju4h6yqBihygoe4YsJ8y9uDt3oS8T4jaFvR4vFhh2ib
	byBV3FOYAPysb9EjUS8ZDNklVR8XHF9wxXeaJvl2Z2t3GDQ8iNK1vUDNuKr7RUMa
	9CPjmRadx2Fq2TXuOhxRB625MzyByKrBasFUCZ5kdeh01ZBfeHW8MAUinxw1jCYA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmkb5a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:18:10 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1ndRn2257645;
	Wed, 16 Dec 2026 03:18:09 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcb927n-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:18:09 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG3I8ne18875062
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 03:18:08 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2CCEC5806F;
	Wed, 16 Dec 2026 03:18:08 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7C64758068;
	Wed, 16 Dec 2026 03:18:01 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.48.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 03:18:01 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>,
        Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
        =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
        Andrew Lunn <andrew@lunn.ch>, devicetree@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] powerpc: dts: turris1x.dts: Describe switch PHYs on the MDIO bus
Date: Wed, 16 Dec 2026 08:47:59 +0530
Message-ID: <179739038674.235156.10176914810459128574.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261018015311.4822-1-pepe.schlehofer@gmail.com>
References: <20261018015311.4822-1-pepe.schlehofer@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b2202f2 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=jLwNSzrLI3J3wEE-Nw4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 8xeAY2lol68GIUV2eCboRJj6_Gxq3tV_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxMSBTYWx0ZWRfXzXLJPgfEIu6z
 F8gt9ZULRM5koiENZPIxpyU8OY7E+qypWi+GNb7rw7XEX9US5Vb5OgrNsromcv0t0xmbSWpUBsq
 Hrv5EuHxWS8e8nGENhqBdE+XVkd/e4U=
X-Proofpoint-GUID: xolzgdHxoJgMznbr1Me-bMoW57DZ7ftL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxMSBTYWx0ZWRfXxeZOtMv1Wc1+
 zcmHrbh5WY8QjoLinVOV1bW11uiRSetn4zb47bSYisa9UZAEQQ4yI/UQdWQ1BUhDoTnbSYy2hiq
 PQvhy2F0b0isQ/JFaSZwX2L3bhWXpjQ7ZKfO5D7Ms0WRI5ZWgxoU+oCEoTs/++Npzuhvs81oZjZ
 4LQ6o8hYSqE1WnXIgQwXOusuPrdNOpzSteLOa73APNRnTgAcCyVWHgA4TVeV/zjg93peQ7XCsoV
 2iAaS4t1QAWkMTbitbYWFRVbYKcJAbGmxS6sBcRE/10m2a3TeG1gZu6jn3CnIiHxdzV0cVmLJtJ
 F0Xr74ngq3GevXSjNvb6eyuk2Sr2Dbv5WjxYPAijSQch1HVEduvHgDijhVCnjjFXbEz02N9xChz
 pgEAIb3DUvNt3nwsEiOl1YYVDGIo6iR5/A413n1Vssb8i08EqlN2yS5VlmScO27aYUoGERWDT6R
 clf6TWstC4q046afsAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160011
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 18 Oct 2026 03:53:11 +0200, Josef Schlehofer wrote:
> The QCA8337's integrated PHYs are visible on the same MDIO bus as the
> KSZ9031, at addresses 0–4. Since they are not described in the device
> tree, qca8k accesses them through the switch's MDIO master.
> 
> Describe the PHYs and reference them from the switch ports so phylib
> accesses them directly through the MDIO bus. This fixes intermittent
> WAN link recovery failures on Turris 1.x.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc: dts: turris1x.dts: Describe switch PHYs on the MDIO bus
      https://git.kernel.org/powerpc/c/4db0ccf57cab7e34694d26a346c5793a7586a1b1

cheers

