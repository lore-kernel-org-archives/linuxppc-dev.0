Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AB0606A322
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dKSf0H0V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjdd65xb9z2ySV;
	Mon, 07 Dec 2026 21:29:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796639370;
	cv=none; b=FnX7zbSHwxgLxLL6lW6y2a+hmCV1i0hdbt97DuJVP2BqWlG/4Z/+ys4U2dYRIfImIfPy/Zqi8J3ir66zvB4IN3XhNtX+p443beLegCgB9zWazky0p69k8427gsLZlae7+qzjMD6rIeQzw3PkITbYlcbRi3hK0PTNJVsF/guDYVxYHXtcdxlr2mN228wv1gzQmLCS0398ZftSNqxan0bUGL1rWHsp/trFkbB9N61zkd3XJzh+5eQLOInv/MY3mV4Co5RoWOu+/g5gx39YquxHXEJFirMfNnyDP9FoRBlWmVMYXIibugF4zfCJVsBCVtJSzVTIUWpCvdQTtxpUgRINBA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796639370; c=relaxed/relaxed;
	bh=o6SPsmMfRD4/qBFB0xMk7I83DJurRGyuQYt9O+6syrw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=lHwewiL0xRAuu56gJ378hcpWaPbdd9jOgqVYrQqdkafPEgwkclZP0VLVEwzEaBYc5kjVRxnOEZ8fa3kkUY/eCU5VMh/gV86yJDbEo0ubWSO7PetUsYmEWo09SnaHpkuTuiuUlqfg1M9/cAMFGBUJwnu/kWBXaWvMV0bgsfbcBb6guGC6rZx5AdwhXCeqt6x4kpeE6BAtAx5VXceVw81byHs5pZFxeOQ/Y5dLgadgY9819uZU5tITCUXoQ10CG+J9GoFYw9eK975mNAinlIc755AYPsJ6glnRjUHfwtgcPh5+6SlC6USnZnHugv5sfppcLE6X8on4v8VSCgVz7580Ng==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dKSf0H0V; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dKSf0H0V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjdd565YHz2y7r
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 21:29:29 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770Gv41501066;
	Mon, 7 Dec 2026 10:29:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=o6SPsm
	MfRD4/qBFB0xMk7I83DJurRGyuQYt9O+6syrw=; b=dKSf0H0V2TwGgYiOiFbF8R
	SnZmHlsJdJbvHa7+VCGWqXq97n6MS7XZJuRUDsfSMueulrR4SK0YJYoCXQVGIjeU
	9aCZuuKRTK6XWMIEA6RW/P85L0B7/V85RfhXaPccZsTHauK6ZaV0tgDcBeEPuaTF
	dGoJd9nXIfVB7+OgcA0PKuJ0KmyYG+FwmqIePKD1RFccI9gjZ/Ej3/lrGlqsIJsA
	fqudkT0ueUp6oxWFJ0oTNd8p8/9aSXGVtDKdW9IM6NB+y+id5JTon/PzRwpOqM06
	LoCfxtNNHcf1rPglsy/t0vW3I95qvjuD+QJfwENxxkOQT8UF8H5JbW/RB77Z9kIQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3r6mu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:21 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nQUX1397501;
	Mon, 7 Dec 2026 10:29:21 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavmrqj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:21 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7ATKl513697602
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:29:20 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5DC7358059;
	Mon,  7 Dec 2026 10:29:20 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8C26C58058;
	Mon,  7 Dec 2026 10:29:18 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.32.167])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:29:18 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] Documentation/ABI: hv_24x7: Fix the catalog_len attribute name
Date: Mon,  7 Dec 2026 15:59:16 +0530
Message-ID: <179663924640.701723.15539716494146889380.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260905103027.43239-1-kmehltretter@gmail.com>
References: <20260905103027.43239-1-kmehltretter@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX9BkCEuDwYKOg
 x8kncxbdEmDfB6UE1cx0gSc2exmgnVwDVoRakAOuMhCBMc5+FY1Ivy7rYqL71drW/xoWZJj9K8q
 cWG9ZWV9ESL8OFSQh5vW36iOmguDIK+4l7pGIwzq817LQyRbRZcKNbAl02fMDDvnkVlNRnvRm8L
 4gI6W/w8yswa709+ID4znsG2kRVMCp2W3rf1y6j1QH7M2oXYW0ksDp7aRcsyXa/UBcWK0rfhk/2
 5P2dnyHDlxAydNbF33DxfhvT3qgf1Vo5FgZoS3jOT2fqKGyiFSEOWIEHqUVYfYW0xeZ04zbTwWs
 p3VW/L/+03OqEPwUDpIO5KgEnCp48NE/q0QLMU7DwjHhLnLnEKhLimL/H0l6Q9JZFZbX/exSp7a
 sN7uoXaY9Ceji7SCk6BGkJtPdJUJmQGkZufQNv+69QvvEAZ9ZL+jUMj7q5twxeudZjTxsqNh/nI
 Ed4uCfJkP5/oFKtMhjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX9d61VnMkRF0h
 b84c3HQcSK3/Xfsl19N0tD99QBvbfCgW7J2Isql2MEqc+aYGmbUV1s71jBA82BGTloU0ofWpFu3
 o7lP+HHxZsu52ToCedjFxsrj1DjeIiM=
X-Proofpoint-GUID: eaVykReU3qCedl6xoz7T6e7nJADzfVTA
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b168a82 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=RZkjTLGiQ5XXx4iAilIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: m9zDPwWe-FfaO1TqUGbjclQdH8rOFXJr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Sep 2026 12:30:27 +0200, Karl Mehltretter wrote:
> arch/powerpc/perf/hv-24x7.c creates the attribute as catalog_len
> (PAGE_0_ATTR(catalog_len, ...)); the ABI file has documented it as
> catalog_length since it was written.
> 
> Use catalog_len.
> 
> 
> [...]

Applied to powerpc/next.

[1/1] Documentation/ABI: hv_24x7: Fix the catalog_len attribute name
      https://git.kernel.org/powerpc/c/5dd2db6514d298948e72acdd21b768c3af7f3cfb

cheers

