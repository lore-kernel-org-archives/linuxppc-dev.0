Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3D6606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 06:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DZOeoDkW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlNqq1cy6z2xmV;
	Thu, 10 Dec 2026 17:59:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796885991;
	cv=none; b=mmnfYDTnDDWmx0WnCR9CbjGnN08e2DbG7wpf3qoeqKv05goj1PANacuF53Lpvzzw+EuRB5aB0iWzht1YARzfpInDObdHbnUTldk8zBQDsN/r0aclQM41QJMk488WIrKYkU4BxABY9Nd01Hjhoxh7fbp0uxqmjYsoqOA1rilrZi/RUIFfC7wmqXWcnlkAaBmmsNPi5sYoAzhymrPoaUzaktveGiPDf56mrKJm1la/0uSoFUbt2vXAQtLcsqlUbgUSb/wUMFC57AA6LPpcbVIaYxLC8Zqs9Q4Ep19TJM5PxeBPhDPUuAGoajIFh4e0FBXBkNFw8MI7AF6ZYauXzJHZDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796885991; c=relaxed/relaxed;
	bh=qrQ2An2o1km535Mj82trgOx+HW1VudfhL+s/AqVojHI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=FnQYg3sNRgPKMRi4kei/mwWxR0U1uXFKmrxJVoSqLX19igEmjfy4AYwTRkGCMgeRmR+UXjzESFUQ+sqpXawXpyC/NW5pUkwqwCQ67WFugrRDNeuHUhZ4rezNRt1mPHNLbTq4klheqWwqD2X9Yjqh3qjua7cNSpTxZtLu4mWPe924+Mq6XMyOL/DIb/AoWMO/V6p/zFZmuBZKBKyxv8dqtxOkc7tXDqs0NvnQbJvPildUdeijy4g6DDcvMN7U9Vq/RTmk3D3YTp2P4YCs6ovvaY/li8l1Sffh4U9eNFF+Pwh7f8zHr168TzlIbKJ7b6WsCqrvqHCvXHXDWjA4mewnPA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DZOeoDkW; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DZOeoDkW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlNqp1GXBz2xlq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 17:59:49 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA60UfV4142276;
	Thu, 10 Dec 2026 06:59:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=qrQ2An
	2o1km535Mj82trgOx+HW1VudfhL+s/AqVojHI=; b=DZOeoDkWCXl9GRwaUb1ce5
	Nz+/G0/lD7uy11YYRI4vkv7UdRVKqV/9+S1stWyT0bxcaX8dmPLUm5bX1GGqlOPa
	bXpQ8K5zZCafSxAjGOZ6GdKhVsvTbeB34T7UuWlbGMueSjZkTUsbScqgZFqHu9Gz
	Bv282lZG5wHUVJZXF9Nyq+r/aLQTrqLufKortZ67g7zp/Ze7YjLdCYvtFTEV3IX7
	Jzv7JfnDxf7TCTPtCTRHB9B7uhOy64No+2SU0v6GeB4SvjrM4rzvVzx3YujsGMWi
	ZJuwa97gnvVKuUBaNRFM7ycqG5H4rp7XrBvcyShtrIAWhGWNGqN0vBlPcZAkufew
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab47vn1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:59:39 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA22hfh1052946;
	Thu, 10 Dec 2026 06:59:39 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6cqn8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:59:39 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA6xbPa55312664
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 06:59:38 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CB26658058;
	Thu, 10 Dec 2026 06:59:37 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EC3F15805D;
	Thu, 10 Dec 2026 06:59:33 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 06:59:33 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Yuwei Chen <2522445001@qq.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] powerpc: fix device node leak in proc_ppc64_create()
Date: Thu, 10 Dec 2026 12:29:31 +0530
Message-ID: <179688591770.472712.4327970454511270355.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_916651711436EA3FB7229259B356CA4A5D08@qq.com>
References: <tencent_916651711436EA3FB7229259B356CA4A5D08@qq.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX5rnN4V69JcVt
 RpyPWaFy9gByCxQCvGklmGgHhkHcRMKObfW4Bcn2vjFc9YXCl1juQUnnGxBcFjjTWN1K5Hcj6Hx
 YbEUIVGD05hqhOf40XG26HvV413rLS63Auyf3fKULT93uWxmBxdS///SVSB0dZurzsbtotrVPii
 QIBp/bAk6B4olrD66+hy14W4knqybcgmu2uUjN0N+MINpH5dBiDQVcwr2TQ4DsSHJMe314a/4J9
 /GcodmC8hIzxTo1NFvpjf8EdTFHXtKdN6s/Lj9/4Y7jta1VfSxuUPc4VJyUI6wqjmLDaMLczEVh
 vFlzoeO79oiyYFUVWNSlYKYGWKRwQQ8qwMYnDcw/+qR47Z8rY7tGgIeYRc+jo8HwxVTKJqFzQ7m
 Bz3S+///TVEVFXjxAP4kdj9sEAx1c49auCxfd8vL53cySsfKziKMXS9I1mjfF7TTZzOoyNwOvoc
 ITIxZHuQ5SE8O8DERSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX+S1MGYE8f1TX
 V7LEUP/Ds7k4KXc/SDMv2L09fK8H8qgxt0cU4ANXEZdnFne9hvtIFkRwnclXhnfyyAXdsLblu+n
 rUFhDqv8saEPY7ByjQ6cCxvZAv7JqLY=
X-Proofpoint-GUID: erUdHh7CZst7o4Wc6lLZCkGd6Trbe4VS
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1a4ddc cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=8JhyaSIAc-BxiKDFJIEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Ght1yOcotV85TkBqYJFlDIVj3gyOT8v7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 20:36:49 +0800, Yuwei Chen wrote:
> proc_ppc64_create() calls of_find_node_by_path("/rtas") only to test
> whether that node exists. The lookup returns a reference, and the
> pointer is discarded on every path after the test.
> 
> That call replaced a machine_is() test and never dropped the
> reference. It was later moved from proc_ppc64.c into this file.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc: fix device node leak in proc_ppc64_create()
      https://git.kernel.org/powerpc/c/30d8283e334c670844e08e1d364d4204fbe7a685

cheers

