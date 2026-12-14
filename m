Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F8E606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HXXC/KB6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0kz1Kgsz2xr2;
	Tue, 15 Dec 2026 00:04:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253483;
	cv=none; b=ZTzKXpAmFEhAvtL9yWnzikd7BF5IedfGWx4UreCI5VkmvOWmiW/YOGaZbNmCOgMSKSfN5w0F3f7G5r6GXpyXBZAv3s2mpaHJK/ROPwSvTV6P7F9gvS5Z+1CY+M7Sgpa0FfZ4r2C978ECALSI1Mz9aH56PlOdF98ulNDtGHOvtCeAdPppDVlqnL+YZXrOts9XCc12J/SUSkybVNcs7oa9ILgnp0UJcidiKGK7deT7FLgOQcVuUKqKYDWXZDkOAALu0zB39c4mDZQVppxrM+lGqUsWIo5jxxuS0AK3gXp/gLkmN9acx9yA8J4Yq6qEbMX9y5DU9giGJlcWu0zFqsjcHw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253483; c=relaxed/relaxed;
	bh=dhxr+IXkwUOuVoUKXrRUDAY60Ol1OyNRtoGyttgnYW4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=c8uOqiGOFAcYsOsOsYT8Y8Wt8R3tkBPdlfIbh+HtjYkUAlHQuvXpMzUTgPsedqm2kVLVLHoRdlVolJP5mqZrMb/w+yirBAUnTTxOEQEpUUSzUUNj10e7EJUjzJMgzCakUd993Pm9dzBctrph8yn13D7pWKNDI+pXqiCEgxcdMTLabUBwQrYc212kcC4i5rseqI8I0zTIkvsuDrU5v9pJX94s3m/DjhB331vTSrEqW7nV8b4gTVkyUBsxtL4gE+9MGV+rkyThcjUPHDvMHYMfM4wGYsHyqVTd+/n4NUJSW0Vs4GxkytqncuDm7XvpufwfuzvnbKtMC/MG8YKSi0MUiA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HXXC/KB6; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HXXC/KB6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0kx49vzz2xpt
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:04:40 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUHt91536859;
	Mon, 14 Dec 2026 13:04:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=dhxr+I
	XkwUOuVoUKXrRUDAY60Ol1OyNRtoGyttgnYW4=; b=HXXC/KB66arDywm2he8IIi
	gP76beQAqPctMsWtdGMnHzbOJfgoCnwLoqobJTSrw5/VAzDBusv1K2ls5lqfJvVX
	5vUyI+ZkDfNOrivpiCSqzvqZ9yY0Q5+mEU2unacaIC6PVMT9VAzVnSshCsIQFEeR
	8aJVVbCjDUagrg81QD6u4FUmXprPg8Cxt3zs5UnBRxH0tAzbCFDdZDTCiC/6dkWO
	tfbgHzRzE8LtPRCftA9zlm7Ehf+707Cce4/qCZboEDEL7ZlmU+Gnf5YLndvOs/5h
	+6fhWxcW9/G7imTdmJCFMvhpL81nYdVm+5HoH8O2zSc7wXmWAPXPLEageTpC90YQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm8w3a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:27 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJbjL3881764;
	Mon, 14 Dec 2026 13:04:26 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgcsdg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:26 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED4Pg630147148
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:04:26 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B12D858056;
	Mon, 14 Dec 2026 13:04:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EEA1E5803F;
	Mon, 14 Dec 2026 13:04:22 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:04:22 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] macintosh/smu: Fix BCD encoding of the RTC month
Date: Mon, 14 Dec 2026 18:34:21 +0530
Message-ID: <179725330884.40760.593999237446560569.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124132342.235824-2-blum@kernel.org>
References: <20261124132342.235824-2-blum@kernel.org>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1fe95b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=oE2zQOM19-otLYeD9h0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Awt3s1pflIFwW7SeaPW3S4BcMLe-WdMH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX7PfA7BoBnEns
 sy7xRsW1pFwfFWJ2jh0X1ub2tX6eZRiLMecZZS9y2iwET6w4/ik/Te/dMu1er+XZSg2M0wB5zO+
 QSM4NYdYqMuiZkq3l+EkA+QFZypjNIM=
X-Proofpoint-GUID: VZPSPzgvKtGhxNxmtGaGW7Me-mdUNc1F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX6eaEFvbAcGu1
 BLrKAsWcVJXCxOFwojzOplUeQESVjUVPgy93j7kkEtMmrTRYFgGuufFrnZLS7YJ7mAzm0SOUJTy
 IKH5NdLjvZV4r2iADImzJyeoZQtSYLkeUdf7O+UUFh4lprufOtiyuJn7BpdWtQAgAMs1LsJSfBY
 b1n7dpHTKK6/fX7bQ4hFgWgD5E6Vb6JiqPJbEpxU3GYoqOmPas/MkB22KGzTfXu6OxZXjSghwO4
 MHfnDQppkFtnjCMYvfhXqQrcbqYk5F2VdMjT7LL2YDSn3biK8egP68Yr6HmaR+Discd3gUFVRpz
 Kh5Q/4SU00HOUJ1j/arwGggtRgsbkvuHIIYqILq5/3C2QX+uf/BGC2XJA90FUD6EbecL9S5sbN8
 oqona48Ts1SFQUpzqOYBnuzJn5Hg5FwICbtPTpfckAjaFae8GW3yn7bcjW9CGh8/gQSVuJHsDzR
 7C9sOVDVIlKHOhUvR6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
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

On Tue, 24 Nov 2026 14:23:38 +0100, Thorsten Blum wrote:
> The SMU expects a one-based month encoded as BCD, while tm_mon is
> zero-based. Adding 1 after converting tm_mon to BCD incorrectly encodes
> October as 0x0a instead of 0x10.
> 
> Add 1 to tm_mon before converting it to BCD.
> 
> 
> [...]

Applied to powerpc/next.

[1/1] macintosh/smu: Fix BCD encoding of the RTC month
      https://git.kernel.org/powerpc/c/dbb2cea4c4bffb282812c00da27f4b181368e117

cheers

