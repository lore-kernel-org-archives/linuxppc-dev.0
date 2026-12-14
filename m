Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DBD606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PDX+d7zv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0kb049Cz2xqt;
	Tue, 15 Dec 2026 00:04:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253462;
	cv=none; b=W63K0plojJjibUH/JpGNpHIDRs2oOhLrXq1YlNoMe3bwltS3nkwpZ/7nU4IftYQldGfZ8THmMM1BC8FesrnRo2tHvOb3inziHjDcxGrGLAQbqw9GewJwf3BWqNQ8UIGK0uTzCELpjHIlW7L+IM4j2T60m7GJ/IThgzMPQpel0Sxg5lxgVU/BlG2g4hilvyOf2i0AOkTi9uLGQaDmlkdpYw8wxQXz7hcdGB7KMv3UdFEm4S2/Kx9EOn3wN2fikXTqeWFAFIgkgLJKmcP+HIv/YyUqACcDbTcw/naP/5xFOLLv+04eT3UDndpsaYOgqTK76nwAPvk40e7ANCaHNPAylg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253462; c=relaxed/relaxed;
	bh=jr9l+m47Lbyn+ooMi7hHrm4gp5bBymATVzZ4pB3QjMI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Yz/oFYHoTKYjIz1esHxUvF3UauMvjg0MHQrNxI96kTkXG3bbRYm4IALhV8PUUR+hiBpe9ad1iyJIwOVA2K97do0L/BqIR2in9rIR/QpjLp0P6cC9qeRNdDE0SXnHYCpvbAFa4t+CAbsggdQigRrwNGIwRWFH3oo1JXORSZqwkvQ/cWG33cDiK0HsfZxycBx84xtdei3Q3n+D6tIxH92XmniEqkCgo3TGOOD3CCfMSidI+o2MvlBckIM5aAPjoRoBkTFQMN3ggRxJU8FAMVvFwl5z3nz1rCwT9/OUVAQ5WaTn9az21eWodxVv/VpbD7PNIqC5IcLCHE//dWijqaeNOQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PDX+d7zv; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PDX+d7zv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0kZ1C67z2xpt
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 00:04:21 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUGND3997158;
	Mon, 14 Dec 2026 13:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=jr9l+m
	47Lbyn+ooMi7hHrm4gp5bBymATVzZ4pB3QjMI=; b=PDX+d7zvG++034YqGkiAPH
	MHCJoYT6YQZv/D/i66qxzRkd+B7R8X4lCqLsChidBTXu93vtBUI0EkPZYe+qF9LT
	7U46icu/5edYRpoHxYupFiAqA/Zei+grFxa7FRtjdbFHOi8Zy1RlL6mn7048ZNLk
	AQhGs4cXQvxlgu1OS8+vJZ8LHozH/zCPp3KuxIJuS6d8dvbiZRQSrbgleAL7UdE+
	gPfSCzEueTKwEMP3vdmCM8Qns6C0tcSkS8sFgtw3X9VsaGIcteDwDqOQwsHOHP5e
	D0lCjB9dKF76LXfK0qshFv3sCJTp7ArsM3yRD9Wy66vtfViWu6WnyILlyiv+2q9w
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem99r9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:06 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJcAq2256620;
	Mon, 14 Dec 2026 13:04:05 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjmyrc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:04:05 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED44rX34013890
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:04:04 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 86C5058052;
	Mon, 14 Dec 2026 13:04:04 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 22EC25805A;
	Mon, 14 Dec 2026 13:04:00 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:03:59 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Benjamin Herrenschmidt <benh@kernel.crashing.org>,
        Jean Delvare <khali@linux-fr.org>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 0/3] macintosh/windfarm: Return -ENOMEM on allocation failure
Date: Mon, 14 Dec 2026 18:33:58 +0530
Message-ID: <179725330885.40760.1197699883140581467.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129125037.1173191-5-blum@kernel.org>
References: <20261129125037.1173191-5-blum@kernel.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXzY9kT3X1szYC
 M8XX/0b0A9FmG+6QY4CflL5zNhENKYmjIaJB+oH6zjnejAgbo9jsO3BVwXZbVlIP3CH44lIWQe7
 O8sXr+X4i87p3K2wrZf8n33CR/kvVIE=
X-Proofpoint-GUID: qub8dsxkDAPqITf3nKbco6K65gLhJa8y
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1fe946 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=hn9dwpzhR7gj3WJNGdwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ZhoVWBpTDQY-cqLbtCY7L1_AYG6wHH4o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX4ern+aoOx0uA
 erNk/opuoE2QkekTUZaFyCC74m+9OWZm1/UNV6gGc9hih9IZTb9/bZu9gHv1A+rUs1stNStc1I0
 M5awZEwuo61VnYM6VaXcuLjj7+DAI2i6/yu8mxAr0yKv80lMYOpegkEEFTCIU4kYruOg90Kd5/v
 nmYSD3hbVjoQnQWqPMzUvncamiL9OgVsaaVqNkDpYhscPJcUbZWDGs4f3x50SRS6f7K+nbn2zNY
 bDN5Bdp6xyovi65cQJW1N1pqtoXqevKZYkC3frpK2mNGFHF1Ox/4SCp93+Xb9KRWBHvF15i4+nc
 RWbeJ/OTfJjn9MHW2v8lu5kO8psXdNEBPHYUfqEdlu80I/gcyegxKM4Q2MYvmrzqv9kjUk8V2iR
 QOzRbEiRPH6jwhodrh/5+StmZkuxQ9wwpgqQcHG+RB2H/abbFDajzT8n+XhTSFRj0WNlIy1jt6d
 69WJF0OckEF/gzgrIWQ==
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

On Sun, 29 Nov 2026 13:50:37 +0100, Thorsten Blum wrote:
> Several windfarm drivers return -ENODEV when kzalloc_obj() fails in
> probe. Return -ENOMEM to correctly report the allocation failures.
> 
> Thorsten Blum (3):
>   macintosh/windfarm: Return -ENOMEM on AD7417 allocation failure
>   macintosh/windfarm: Return -ENOMEM on LM87 allocation failure
>   macintosh/windfarm: Return -ENOMEM on LM75 allocation failure
> 
> [...]

Applied to powerpc/next.

[1/3] macintosh/windfarm: Return -ENOMEM on AD7417 allocation failure
      https://git.kernel.org/powerpc/c/da6c6d524fa9a27108d1d51d5f95452474669d9e
[2/3] macintosh/windfarm: Return -ENOMEM on LM87 allocation failure
      https://git.kernel.org/powerpc/c/4decfdd32aa25ee474a56f9a987fc467d1ceb29f
[3/3] macintosh/windfarm: Return -ENOMEM on LM75 allocation failure
      https://git.kernel.org/powerpc/c/8d4c4e53d1645b64821a8df191c32979f2d58321

cheers

