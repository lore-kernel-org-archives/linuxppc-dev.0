Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF126606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rQH0lMF+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0l24Hd0z2y7p;
	Tue, 15 Dec 2026 00:04:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253486;
	cv=none; b=YRlE6IMrbkeYmWCfrlvMgfBXkgCgxCnEcLuYSCugZQjRUwwRtOxS8SIvbpMEL7XSTf6GORO86Qbw+2aPS+F2uNK9U2+8iSnijljJ5EfUrbyhZIZ3W3aRVyBQ9D3Sj78fnZVV69Kh1xld5w+8NoFOpIyMC3mwzzUTi2d7pWiFAsjk5iHblES01u+y4SBtbW3Qc5eqmi7EqS0EYyayy+F6DoCXDMTCbYxxqQzFl213nwHJpkO17TrOlJU7sCvd1NIdJxJi80SY6xJ3AQFuW/e8jnULZy4aVckXhfnOnjgmVUkNiA+/9Ozl9qlKFY32c48fyiVp6OSuwx/8fKuam9416A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253486; c=relaxed/relaxed;
	bh=EuiTvQ1GBdbOiLEVuHN2Q0ErO1rNEHfsSpQAm9U9jYs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=XlscJG2zpaHruHZn80atWgDRTODnoUXO3C8X1Hs/EnYXhv/Bi4aNUz/b2u0gPfCC4GtVAxGEBBRmv8osqlUGqUbp4TbUIW/g317x5FjgHsAIS+wwtI8/CMnKDaQ+sLVvgzpYxdur+hoaBHbXiFNasqg/u4T3agwJovDRc2ZIJKLglE/OSS5IfOdxGAI7k6JXpC5HwzO/em8jn2xftcao39oXULFI86lFmoTAh4jB7PJBn4PXFi2VrQQWCxwEs3nbHOFMvQSGFAKrtU1yT3Cdbhro8DHu2dLKkRb+IQR6WivPySZiRWGsgylH9xwLGi0415zhFQGdNtK6GXFytb8MLA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rQH0lMF+; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rQH0lMF+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0l162Gwz2xtC
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:04:45 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUdxw1537703;
	Mon, 14 Dec 2026 13:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=EuiTvQ
	1GBdbOiLEVuHN2Q0ErO1rNEHfsSpQAm9U9jYs=; b=rQH0lMF+W/o/SN0ndOP5CT
	OmQrBaAGpCy00M0VVyk5UY2zSSQaPaqJtJNQfhiACXtZqj/ttTGzCyRClxnGl4Se
	lWseYfNzXk2aPE493otuRLCnHHWRpodEKCbzFYBwV3P1g8CNZs7oXQENj5gggqky
	a5TaYTCkD1Fsd2qSaAW598x/EvMQFLwTGASsxTS29uar3vJjGcR7EA5oup7YEJ/S
	kwkv9XiE+setX+2mR7wPLfalzvJwZ6qqwbJ1Ptg7d6zZZd/4PrACF1NQ0HEDS0mx
	QbnEvwOTO5tdJkwZ8zz+0oxLR9df70GoanABjq704OVZ8lWzL/7igqL49nFDaPdA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm8w3t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:33 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJNd4815566;
	Mon, 14 Dec 2026 13:04:32 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ycq41-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:32 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED4WC119923680
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:04:32 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3317D58058;
	Mon, 14 Dec 2026 13:04:32 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4D83E58059;
	Mon, 14 Dec 2026 13:04:28 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:04:27 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Benjamin Herrenschmidt <benh@kernel.crashing.org>,
        Paul Mackerras <paulus@ozlabs.org>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] macintosh/windfarm: Fix fan ID bounds check in smu_set_fan()
Date: Mon, 14 Dec 2026 18:34:26 +0530
Message-ID: <179725330885.40760.546912738650129190.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125105737.273342-2-blum@kernel.org>
References: <20261125105737.273342-2-blum@kernel.org>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1fe961 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=y09kRc2gJd6nZpuYIW0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: MojiAR-5gtjX4Fy37iAHopst-Od4GUkV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX4tMpppIboPV6
 Di03hnsnEz7Vvhncr/NSGmIrteie4PKZvjT7nCUcVfhASxPC/NSfK/GUDjHzAIRX5VHOKl6BAx5
 W3o/7Wq5gQZLrw/mdFmphKc6CBbsieM=
X-Proofpoint-GUID: Uu5Euhz339yrNJ_gDjYb2Wdc25NJST_g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX0Ykvgpku59qk
 mvWcKx9UfkUXvt2Qs9ZBixUYsOQEITnDz0aeV9wl90/2X3SFlMZBw55ZwY11kt6NfjewkI1bm+p
 i75yAF4ffYMZwl+k0mOikxO3AAYWDFZgHrNMfE6oZUrUgR2W6MY6V4xJt1o+cgK/5uzEFvsiX1G
 en7/YwjkJQZ++TWhFtr7k5moeNX6gW6i5EF0jzmAswJ1q59zYxJEj3XUVDd2fa1OGeFDxVAXcnB
 8HPXzfltnarpSmt+jRUu++Yjp+SCD8SUuku9oiHUCYKSDO4+Fp1KKcK7iLQb/WFXnHhCpKYy4kY
 U4ZjQU3qcrjJRK8Kl32gr33AQd9fQZXLTEPhSWDQA72q+Qx0IziFCcLTj4wnDp/ZECL9Q5h2b0c
 xAp7ppMRizvSBUQC0Lj6dmeLBUnMjokEBufIO29kT6xT9mKZw7O+ZTGuiqK7632F2voy7cei2dj
 +xUYkfWAdEc9dtUCtRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 11:57:35 +0100, Thorsten Blum wrote:
> The 14-byte legacy fan payload contains 2 control bytes followed by 6
> 16-bit fan values. However, the existing check also accepts IDs 6 and 7.
> 
> ID 6 stores its value in the last 2 bytes of the buffer, but outside the
> transmitted payload, while ID 7 writes beyond the 16-byte buffer.
> 
> Reject IDs greater than 5 for legacy fan commands.
> 
> [...]

Applied to powerpc/next.

[1/1] macintosh/windfarm: Fix fan ID bounds check in smu_set_fan()
      https://git.kernel.org/powerpc/c/50c899ef7b6ce965380099644248d13bf782952b

cheers

