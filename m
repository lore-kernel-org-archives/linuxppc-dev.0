Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818C2606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h/225tGF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0l72GTpz3bnr;
	Tue, 15 Dec 2026 00:04:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253491;
	cv=none; b=Hr9Cr5j34bYzmwY+k8LrTDFl3W8hichEjWZGrg5VnVj/8dx6hc9aCdER2DXVpGhe/xT1AZKeZ7/AQGTURgC26nJofCQpzjFDrSK2HWj0xPMiSyK4oEZYPmRbumu9S1hkM7E9kEKig5z8mgpFxjHK1PiLdCDsQEL8xN4t5KshLGmnp/ojsYAuYiRANU+C7+fTqEoCyqMPE2WItypVc6NEkqxJiZPnsbpKiLbXVbYZeOqZKCHmrUqu/5kkYkNWKs2obOS8ccuMTaGvpgQ3clbGm0QlVv7DC708FnMpGsKvyhZF5cCXILzgo5YQEi2Md9nf7YdiHBavU+FohXpzSgGBTg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253491; c=relaxed/relaxed;
	bh=ddhv0t8qkwiYE/3VPQCE+7cfgeviuGaokn2UDaMkjFo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=dGtETAA7zRpNCg5U1MbNjPSirQvT75ovs75XKoiy81EnPRt2Xrm8QSIAgdX1c9oefWiYTIGgS8W8C7BoS57lG9dbvUoPnS3P5J9zpW3Rm49n9fzjhMUubDBUAuzh2jM+iIhGvhirZ3UcWP6eGkI2Z1QFi8Pm/PIeZc5tmFWlBkfUrqf5xlVw1n8XUuGSLSvxRT2/rnBR0u4LFlalRrgtUFPeKv4KbyVH5dkceDHZR90yqw3Xc9rg9GEcoIRYEG9mwuBr2UMQw0Hpz4fnpp6Y1gyXW65UV/sR/Zwhnt542nAdOJP7bRWhz1V5B6ayCHDNRfqq3fxdRD6exmoOvKNhng==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h/225tGF; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h/225tGF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0l64zBhz2yDm
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:04:50 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUCZk1612962;
	Mon, 14 Dec 2026 13:04:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ddhv0t
	8qkwiYE/3VPQCE+7cfgeviuGaokn2UDaMkjFo=; b=h/225tGFRPd5fuBIDdhuYp
	kdmjNx9riRKG88laKo97jw5T7houQfRyruUv15c4VTpxXgvo/6Ij5D4/nmxGyuoH
	mXdF3ZLvN4VsfcEFxr4IeLM2qYBsy2mQ6coMgPIivN0uK0Biva2dvpu+Lc85xef9
	S/fGqSQZ7wEjsqG/JxrZDPmnTKkhMs4oWtDVDPLjAXVa5F3IcIweHjvMkgX2sbnW
	lo5WNb5HGulCvaFtiMJ/g2EGQ0eZfnom5S3sl/qFAnYw7ptQownzf3nX0PyJ/GIQ
	4wEW/yrlbFj+Mbn/9rAQBPl34zNIDLm3N8r23urcRHCg892RNqX9irhTwvwboTVg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpdrdm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:39 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJOnp2256225;
	Mon, 14 Dec 2026 13:04:39 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjmyu8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:39 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED4cSx26673912
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:04:38 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A67D758059;
	Mon, 14 Dec 2026 13:04:38 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BBDBA5805C;
	Mon, 14 Dec 2026 13:04:34 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:04:34 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Benjamin Herrenschmidt <benh@kernel.crashing.org>,
        Paul Mackerras <paulus@ozlabs.org>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] macintosh/windfarm: Zero-initialize cached fan value
Date: Mon, 14 Dec 2026 18:34:32 +0530
Message-ID: <179725330886.40760.9637746660736913615.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125183712.312766-2-blum@kernel.org>
References: <20261125183712.312766-2-blum@kernel.org>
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
X-Proofpoint-GUID: 2ZIJneNk_c5jdHEKZUl86bCagGpVWun2
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1fe968 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=L-r5nyGgLxtBhkh0rOcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX4EeElq6J0qaK
 q39bSbkxIulEZXvRqAYD42w7CY2OCMQgJWgGWX7/KR+YpPYXxi2V8ZMeZd2rLMZXqTgs2nDSovg
 RyvMWMGijTaqjsyFeYxJ0UGIcx+vAwk=
X-Proofpoint-ORIG-GUID: 1rpKoR0Y9MfDRC-GEf_wj8sM1AXkQgZW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX4L+pvzWBQ0F8
 a2viF7vFj5WeT136EXm1DPVJWn1Wg+57LYnzDHt1Hv6dpDBFiYLZ9oGo2YWDZOPD6F0g4nW8+TM
 /MC3WYJ00kv3a5flW+OFXqqiLIBJBG22jzEyRDyofH96vezBqpSrt+nHOIxJT2WM9oBizGMx6l+
 P4SL3rz/dq/aAe+hKp6Ttw59Lq/Yq4+dwYQ1M9y9xggz9Zz5ker5++iMJKYjN65Txbd88kXyzTH
 BJ1bGJiP6XwaaQCRpvpnqTZ1ktyTv+HvVJNCvtj9Ohl+Z49MHrx4rqCrKSxyfjEHdfx49M9H0dF
 RL8OlXP9R3oJV7S24gO2DjSuaPSm9iGHq5LxrsUz5igcoRTGUX6cdAp8xq67ygEfxK68m6TcDZn
 xoYsg9SuLjPZO01XR8nqSz6TRJTiRx+FKR8AvIbxea+mbtgEBOSg5HaFdNRasRz5jzEBPFD8jxd
 iCNGa1WMB4YWzvCuIDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 19:37:10 +0100, Thorsten Blum wrote:
> smu_fan_create() allocates the control with kmalloc_obj(), which leaves
> fct->value uninitialized. Once the control is registered, reading the
> fan control via sysfs and smu_fan_get() before the first call to
> smu_fan_set() can therefore expose uninitialized heap data.
> 
> Use kzalloc_obj() to zero-initialize the control instead.
> 
> [...]

Applied to powerpc/next.

[1/1] macintosh/windfarm: Zero-initialize cached fan value
      https://git.kernel.org/powerpc/c/3ac0f994691b710d24f94e9d34af97368f050a59

cheers

