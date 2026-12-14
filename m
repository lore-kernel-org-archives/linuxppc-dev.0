Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFF0606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bYW40zZ1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0mD2KP3z30Vb;
	Tue, 15 Dec 2026 00:05:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253548;
	cv=none; b=dlEF4rxGWVo3AJxYz/4ubWKZ8Snc/yI8beKLuBKDqaLHKBMmIsb82BgTooMU9k18IrYewtJMinyzDuADZ352ciPMNf1EWltd+lkaFfScQNCLzwDkJvjtjXMAgwNYMSkpVjZ2aE1omqHYKoYq57Z4Hrxsv9R55ZCpC3/dYgKEcnXj+RZPFGah0ts9ZLk9zse821lI5YLbnGgv3c5xJox0JNhmZki/Af3XrPKvmm0GOSw0gcnynm0/vWtJzONJ8wl8+A1Yl2CwYNubn0Q+cL3Z1YwCibUxNrF+uUQkQfEZlV9l7Jmdf/ra9O4hmwM9gJFnUaEMNWNQ9C1X2XmvvWIoCw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253548; c=relaxed/relaxed;
	bh=4yPrjvksJ6HH+DXBAac5nlaluHv2yhOJQ4AaHrkmRdc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=aPEBj+JiZu6v41mRNBCtVLvb+vLBYqcqADVo+N+LkxEZlhP10pizKvlra9vt6mxywu4ExmKZ4KyPLRqtYLZmY5U7oKZDTjxFxb6GAujWI/bPkyF8SBAJyKQ7U3QRDCaGSPB1Qkaal1PR1XCKesOU7AbrXzT12h9PsXiyzeFsEKmwPuhRiAcIQwBuvtq4BwVBqGQQDTq2DuATd6oxYk4jB84WFv4D/h7DTnvtZcTTywKuxi1xJ740qBpPQG+pE6mNCbbvRUc76/GQLobWFqj8W+kKpir+w1doQ8OfPDaD7bCqe4sdYR7edofKVnOfoBCI2tyVYOsuRo+82MB8hJO0Yw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bYW40zZ1; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bYW40zZ1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0mC3ynWz3cF8
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:05:47 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUOFi1537337;
	Mon, 14 Dec 2026 13:05:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=4yPrjv
	ksJ6HH+DXBAac5nlaluHv2yhOJQ4AaHrkmRdc=; b=bYW40zZ1R8+rwKLIgH6DMy
	zr3+Au3fko2W+/VUsUV/yPjH6RedZ3AbOvzV8zD7XJqV7vFd/nFINQjgd1ke/dN6
	BjzDADEndYKkSaHGAp/UdWi87LzDzqIzTT7AG60foTi1Y5izWsLWCdq5MTp6YqyG
	L5TOxAtC8dKmzbT/NyKVyIjlaeVOE5nq6VAS42PLs4S2f7QCoueG2LA3ZSajHiJn
	7rfJcPVaReO6k9S8yrFz3zznbHzVL6doyai2iz2Vk+p6KCPE8BLWyL7Wx8ht9I2F
	J/q+X3w73xvhZbZuV8w4mG8aePlDqM68ABdWBdhMW83fznzjQcoRB8hhPubWu2lA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm8w89-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:24 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJZa73881733;
	Mon, 14 Dec 2026 13:05:24 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgcsk6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:24 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED5NxA30409454
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:23 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 92A9258061;
	Mon, 14 Dec 2026 13:05:23 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2FD1958064;
	Mon, 14 Dec 2026 13:05:19 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:18 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Olof Johansson <olof@lixom.net>, Jeff Garzik <jeff@garzik.org>,
        linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v3] powerpc/pasemi: Remove pasemi_dma_alloc_buf() and pasemi_dma_free_buf()
Date: Mon, 14 Dec 2026 18:35:17 +0530
Message-ID: <179725330890.40760.16287884100286363962.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209140558.84970-2-fourier.thomas@gmail.com>
References: <20261209140558.84970-2-fourier.thomas@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1fe995 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=UF5uX3XVjbjECYjZgMAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: zraBgomLgmoVqyO7X6zD_51LnfffNhLQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX3HTt3rRIwgCS
 pV1VZYYw/O8HkVdMRWfygZyzhkrIbzFOTM1P0EtB2ethlS9zRGMfOFeAa5VfRzWmASBhdLKO2Yg
 H0P6Rs7v3j81/THf1gQk1XbMVg0QqEg=
X-Proofpoint-GUID: Y9zjL3Aq9G8duTwS_2GVoVHcoRhXIVuK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX83od99ONaS1P
 TaL9OeB6rFIUWqS+dBmUuiIZtRFmwVUFlFUDlLOcrCqR0gSdykjcQUJCb62OMJlZxDqRMNwovtn
 WsSz67faTcpv6nFSpY2CeZfCkwkYPCYsWF8PpBRQ1v9Hpw4p9aMBqK7Ev3/p6rxS1nReo8+hOTz
 yupV5FciFEv9LWqcVHLp+kPKLAKaO9fgx6pR+qxRde9aJGr7xcqsvXEP8LQ2Hp2G2Clp35lFAXS
 tZlsf2KFY/xrdOAVhsBob9EnCMO6gg0CFlGhFph6jWccNflPeqxcL4ZVcid2jDgJHA6Bi/CsRNc
 w789lntwPokxStKzO9x0xNoxQcP7o+1Tff9TznWIvYVia9+pPipybv3PU+EwSnqj6IPOAvB6mmI
 icSzNsVzY3SbywUgDm7IsxW8YwlbIAy8H0P7ETF93kXtc/qvb0SQXoMkyBTRPxmT6oHvCMKMx9p
 Zzj/2AJMIuF52ryAz5A==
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

On Wed, 09 Dec 2026 15:05:47 +0100, Thomas Fourier wrote:
> Remove pasemi_dma_alloc_buf() and pasemi_dma_free_buf() as these
> functions are not used.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/pasemi: Remove pasemi_dma_alloc_buf() and pasemi_dma_free_buf()
      https://git.kernel.org/powerpc/c/57aa08e3ce89cf17169125a7d6edc54bf23ea644

cheers

