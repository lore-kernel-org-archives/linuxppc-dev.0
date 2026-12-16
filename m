Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1392606A324
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 03:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MR39GJ+I
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpzdP4Tthz3cHx;
	Wed, 16 Dec 2026 14:18:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797391097;
	cv=none; b=QOFhpKZwH4Oq17NOn47NTmCxvJ8l/GfhN1vY+zZ5RTRAhfrph/xQwT055apkX5fqL+KDsoeNX6MLIyhqJ7SwGoFO06JIgwxMX82nBoFxtTfdurtMGt+b70Qcfpghpi4IHiVVjMVNplM4LDo52pQInw+jJw1OO2GURUuwN7rLVAmKwIWZuucEaEGYo5EDKX+2E/9bJ7dSjcuyipoDPELAt2j3aeXTUFDt4qVMQRdja7wrXcMzUdY02Vpfes3MARRBghIz1kQirpNMHqbSHH+qETqrU5dtuMT3SUdEwe+45h4aRCGuojVCYglJ2Esx/U2H2DKn3L6y44svve6KEbuFpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797391097; c=relaxed/relaxed;
	bh=8zHu+tCNSer+YKE/GKMDvuOSC6mOkLV+k+fy259d1CY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=V7sz5M6tfzUqOhY5D4Z8+h0tWrN1RoAlCBU3EoKfU216z5/WIrnHPys/zdjl0Yr9wofl8xAcZhx3xQ3R1/AwI1cDfWkxYQpHuRQSMRfRp7rgeSvLOIQHmg5Pq7mDNkPLmANip1Yxby/eYJbOvBD6ifGz60NLomjFEoLggkKXQ5PcU+vbZv3owuorhT9nt1U7swejDRDHtVgtSJFqEFYy4pZ444KdqmisKmzwmyJZnfxgURTDJ5MqCD6FmsYh6dj735Ljnei16yJX+8izZNTtfdiCkfawd4FRMRtCwGUqMcXvHZxCcuYsfrAj440FFHrn8pxIbNvvDeGHneWSfOulaw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MR39GJ+I; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MR39GJ+I;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpzdN6rz9z30VQ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 14:18:16 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20BuV676799;
	Wed, 16 Dec 2026 03:18:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=8zHu+t
	CNSer+YKE/GKMDvuOSC6mOkLV+k+fy259d1CY=; b=MR39GJ+ITS7VzNg6USpu+7
	Bz4OUP7Oxtc8//BajDSuOqxopc+1PffXf7uaaPm5pZpjogNIoMd1sgWBwU5XbIrh
	J+oNLEYb7E7AxgLzJ6B0kLxYurWcHUoKAby47BzlON6uEbS3rdviCtuN3d+FnwkX
	8Khz5Y4VS7K71bzN47Xml1x+Xd2SviIAsc/1mFA9d/0eEUYglNt8iN58i5IO39Br
	JEzWP5QEHbphQ1aLh7hH1X6VIzRobvyeM3PadqCdR7RwooAi9p50hAcZBrG8vCCd
	Np4jGrPOVgRh8gteVg9W3WQzr4s8VvERqxgM7HZ9ql4NJ3zie1A7PMZe3FL4ZP0w
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemkyqf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:18:14 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1nJaB2257228;
	Wed, 16 Dec 2026 03:18:13 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcb927s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:18:13 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG3IDE013894146
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 03:18:13 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A7B4458059;
	Wed, 16 Dec 2026 03:18:12 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B2D0658058;
	Wed, 16 Dec 2026 03:18:10 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.48.174])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 03:18:10 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, Rosen Penev <rosenp@gmail.com>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] macintosh: macio_asic: fix macio_add_one_device() kernel-doc
Date: Wed, 16 Dec 2026 08:48:08 +0530
Message-ID: <179739038674.235156.12203010688987479568.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261004234025.524281-1-rosenp@gmail.com>
References: <20261004234025.524281-1-rosenp@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxMSBTYWx0ZWRfXxpT0VLtAxX9v
 LY6wBFaiPrL/cXsHz/a3X7O3A0z0VF8eFoUF16cSA4GTflN2XP/388nrQYhNnh/ah/EcM5CRjsL
 RYM/1OYYegt3L+0Dfhz8XhD4x1HLCX4=
X-Proofpoint-GUID: 1Y2IaNzHfz_Bs6xhEfQhzZ2sU1B9u-Iz
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b2202f6 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=sfL2TY24jDsjuPgrUuYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: hujzPELmYvkt1Qi-06OyASL-tiIw9axd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxMSBTYWx0ZWRfXxIno4tFxefgq
 BZT85wNMlSU2vTqrXb3QDRoqN/blT+o9vGaMnQ4yAz5T2WTx3QviAxw0OsGWUiNpYYUlNeQpuh2
 buJOcNv1SPjCpTLRVmb0LfAt6qrQmHolIIWtMQCDmu/Pv6I5N6AXBqaqmxFrpJ/Z9Nk/PCvIFin
 AOiKtESHrpKnuPi5CVPmABEfgqmui7Ca537a5AH6cs13oDMvUjD3ut7OpL9zEq6ISpYXCFdKRET
 DyaLbBLKRH9RUPGd9ZwaDFx00mMUTOkbhO1gEzqCVCcv9IV66QSMkghcZMZBtNbMbk1EwnVcJUj
 BfOFyRNkXiltw8OD0mE8k2wRFFeVz2ocfN56Zr6dEnEVmfSQiVqwEZoikK3/IYcFbqkmRbdNY4W
 mbTTo0VC4aA6LY6A0hMOD+r6Km/wmr3QEwcGcp1CTlXhTl1N67PbWXBhsjh/1nH/e4HJka7zlRE
 Z8QeEUVwQBLAVJ+bO5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160011
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 04 Oct 2026 16:40:25 -0700, Rosen Penev wrote:
> The kernel-doc comment for macio_add_one_device() does not describe
> @parent and @parent_res or the return value, and describes @in_bay as
> a flag although it is the media-bay device the new device sits in.
> 
> Document the missing parameters and the return value, and correct the
> @in_bay description.
> 
> [...]

Applied to powerpc/next.

[1/1] macintosh: macio_asic: fix macio_add_one_device() kernel-doc
      https://git.kernel.org/powerpc/c/c51088c7e925a64dedbe0b22ff6360385fcee86e

cheers

