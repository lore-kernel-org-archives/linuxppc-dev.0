Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DBE606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Wsg7ZGU1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlNrr2r2Cz2ygh;
	Thu, 10 Dec 2026 18:00:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796886044;
	cv=none; b=GNJlEzspyN6PZBkYgmo1xC6clrz/On0Axh198lYTcqtgSmYCi5xW99ZCf6XgnE54qnNjfS8thNMkVHXTUASQSFvftei6HHX7XgxUFwTo155AYS53HN9fIzPpA6uB7UyPgu9UgRGVe8fuvP2zjVqH5laxLymwi+aPs8/Bpl4EXv6PQPRcG1U6HlB7DbRhYgNpCLGJSx5BmDulOfQoWcRF/bX/5YokFDIha42t2M/tbs/HUQeJUkz15DqjbUkWb/0+b5uHO1S3oYVZk2WY/mhi7LsoA+wWU/dGEkWHp59QZ03NdhnAXgpXYKGx0wpeE37e1yTawK5xbobUbKvvmSHfLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796886044; c=relaxed/relaxed;
	bh=o/UQiS4HO/DQVK3JbrFSECJgekGymfiLqhQXTT8b8sI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=ScnCW88JP5xublgNxDHwtZEkwHktmz/U/bxPT7gwpwyZO2N2hMsWGdcBOjvA7sjVB12za1tf9B0l5mvqEUBsMDCKROF/1O/pyoOKTJ2L/Occsie61SulBVG8qIoer+JU5umC+btTBkXsw8CRIomjTgQYIDO9/xSFMb6/B4sm3wYYZh7GugIVMl9IGh0erYCXb07e/3MGaZFDjs3ZZ9ypi3NpteO2Nnc4XI2jkxS7SJMxnPrrEq9hwQpGiH32md13Y5/6OL/Q2FSLf586m2ktU2waVTYLOVkBfhWsHmQGDeqdagGSU4CatOW39x4fvxQ7UmjKdxTDe4nxE6tzEmOfwg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Wsg7ZGU1; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Wsg7ZGU1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlNrq2Dwqz2xlq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:00:43 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KO57s3495380;
	Thu, 10 Dec 2026 07:00:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=o/UQiS
	4HO/DQVK3JbrFSECJgekGymfiLqhQXTT8b8sI=; b=Wsg7ZGU1FCbJQhu84snesR
	+tS34QG1vsPWlu7fmuZPnxJDr/h1MT7fM8U3vYQcAxejQOk5ryo6uQ6nojse/PJg
	lfnidujHOEvqS17XDPyWsduQR3BAMxre1Yaa3UN+3WNQf+Lwkg3OzjBp30f8qpwF
	dVMZAOIFI97tkG41iVFtJwz98KTTWPTMZ5pjjBsFrgb+Xqo/UXYOYL+cI+X98//R
	o4yj8K3+HDRTo+Sm9pmJ1XZp/fVCz1pVZAjMgpq0HHpk38WOtK7JYs9CLvUfpv7R
	HZwGZ/O8DxGEzXGJvJLJp7f3v7eA7vdLv1LlaIk1dep74z/+8In4kScogyUvm5xw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78um063-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:33 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA1xpJS1052906;
	Thu, 10 Dec 2026 07:00:32 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6cr00-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:32 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA70VNN14746308
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:00:31 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 81E6358064;
	Thu, 10 Dec 2026 07:00:31 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3820F5805F;
	Thu, 10 Dec 2026 07:00:27 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 07:00:26 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Manuel Ebner <manuelebnerli@mailbox.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc: fix kernel-doc warning
Date: Thu, 10 Dec 2026 12:30:25 +0530
Message-ID: <179688591772.472712.15773797324300138681.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
References: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX0piAWYr+/gV2
 e5F3Fr2LGSPwkJf9WBAzGyK0OqO+g9rEE10ratjWuqHOlpfGSly6qLzw7ooiZViqw5/wAyOtXm3
 pQfgHHGm3IRbYcyy6ftZ3Dwp8jfhjtvOLI00P/eyEwFFahzvF6lxepFgvp/pKD3+onUgpYvYU75
 0UvWDNZkMSk55cX74ADYC3dC8SlsKCL41pEIY8GwZfmuZoTLqENjgrkxTJI3F8beOlKuOg+D2T/
 XgxcCC8Cxsv11mp9SQQUT1sRXrbA65v8euGJjZWsmyQ5DCtaAC00YpD0sfQ9xmLImrqN89lQ3DA
 ysMkbxI5+lgzihA4jDDIAM7mp4UAPrZjN25JGn8xV1irhZ5sR4feivG+zF81kxkapH+basRuLIj
 uy+RzhJyf0iEkf9YYCv3HIjDlKzFC1+lN1fodsi7D1hkmrvUnJBaDg/HHiEeKICM1iJF1WlkkTr
 VVVztBtqyIPYlQkcVxw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1a4e11 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=xGu7Eh7ps--j4mfFvigA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: TbHgefHoBxYJ8DMGBcuSHfAh6VokxhIs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXx52r7te88erM
 IUmBUkhweNdR7OfWF4xXxjbBFYRDcL/dsyhUP3w+xB/27po4EW1REzHn/lxnOVGVK6mmrONhsT4
 kKL81X0a+bEOzd4DEwjpgwkxj7PRh1M=
X-Proofpoint-ORIG-GUID: ANemPy9ovRwNZ6ogOB0u5AEgxZ50HkLf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026 19:23:46 +0100, Manuel Ebner wrote:
> Add 'struct' to kernel-doc to fix:
>   $ ./scripts/kernel-doc --none arch/powerpc/include/asm/hvcserver.h
>   Warning: arch/powerpc/include/asm/hvcserver.h:30 cannot understand function prototype: 'struct hvcs_partner_info'
> 
> 

Applied to powerpc/next.

[1/1] powerpc: fix kernel-doc warning
      https://git.kernel.org/powerpc/c/80bdafc64130aabf2436d97b9cec31481a439aca

cheers

