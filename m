Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C61606A6A7
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UNYBKnKj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjdd5520cz2xNC;
	Mon, 07 Dec 2026 21:29:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796639369;
	cv=none; b=C0LlJl4dt0huPtQLiM8MkWljqnNRHgZA7rnDymxslpD4faVNKPXxHni0qNywG5xy+BWKYJ2SKr8m1jOjnDhHQssEIgx1Qo/DTu/5dWCbpl2lpYzzKEzG1EN3dsUhLjt6Tn9SETrX2fysQGjzEUKNaCN7w1Xyvzf06+7OnRbvU/OQBWSFeJ9aHySGs37ziY1exo4PPUc64nMhOi+lZtQMmytPsHbpX3aZs2hPw96LQcYDq7KSBQcIWsy+fwqfNFwtyBb2dl+fuVXN33livgMNwWhQKXcwcIt+RR11caAYO7ib4+xzAIb0fN/yC7bSjqemIoE/Nym2e7VgrDw6Sp2IDg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796639369; c=relaxed/relaxed;
	bh=q9+bmXNes+xH3c/VxVxU4HzNj+JduCtLqcyBznYuj7k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=NaYbTt/b+BSXxvFxIEa3t0htwURZN+2MLvBwLZeJGl3PFdfHW545SFF5PN4C8dL6NqUqToEcwF47Vhlw9RfKTZjLB79MxfAxnwPAmWff5zvIrgUiC+uPW+28C8Karlt8mkLX0sKkhMKIXDwglG+LWrYZsn4L+VzWG9z33frNVw8F844Zg1GYq7aViz0ZTPVU16eV5EaAR7qUP5gp41nKGtiqAUOArCHi2AsJFwcSZqYFvitol7+kgV6c57mMDL4mDRkIULOup29svmCU8KvGJ/DSZr1FunEyWnK7g/9rxIzCzU9/J2alAPXric3Dx4ikmhsFj+R6LM/3TFh7i2ts4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UNYBKnKj; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UNYBKnKj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjdd441ccz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 21:29:27 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7709dN4036779;
	Mon, 7 Dec 2026 10:29:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=q9+bmX
	Nes+xH3c/VxVxU4HzNj+JduCtLqcyBznYuj7k=; b=UNYBKnKjaEyDK12yx/2wrV
	bq3AsZid0uADjada8z1xw2g8+hfMvUrFMTkfyDwCd9YNlQkIg2Pp2/NFnYHUJT1n
	utrA7iX75gPIj1tteQZTTOKOyT0PcLQWIO9uHMeHd02J7u2KO845+L+ebLhjrq8k
	IegK2Mjo4DR35l5wkKrXh5a6VZP4NUsyZQH+vDucF3nEJIjfN6F39o2dK2KHx4vI
	cyWCqCQEu7GpN0C9SrhuRV9Dae5kYEnPtwUigdW6RH/7kdvaYmPIPEJ94wlkE30G
	OO+04d4qQL2I50byFdAaNhS35yPoB4OjPH545l4ZaUgYeNa+2BsfPxid52MPffjA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qg8e4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:17 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nEMc3554259;
	Mon, 7 Dec 2026 10:29:16 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk4pdk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7ATGhM29819612
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:29:16 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 138125805E;
	Mon,  7 Dec 2026 10:29:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6076258056;
	Mon,  7 Dec 2026 10:29:12 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.32.167])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:29:11 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Yury Norov <ynorov@nvidia.com>, Thorsten Blum <blum@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] powerpc/64s/hash: Remove redundant 0x prefixes in htab_initialize()
Date: Mon,  7 Dec 2026 15:59:10 +0530
Message-ID: <179663924632.701723.10544738982945590946.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122184854.24251-2-blum@kernel.org>
References: <20261122184854.24251-2-blum@kernel.org>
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
X-Proofpoint-GUID: F2bNI1EdRbES7XDH2y3rY76D0RSA8ynO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX9fQiyPa3bTpz
 sgpx8VQqOLx3kvdYweexDqowEKMCVMl669I1L//Ew9GY1p1PNU+vZENrczeqR16xRJYdeMVmWLM
 Es3KkMlzf5qKXUPUwGNnlWDoIiXaqJsYgWSvaD37bKrSXjD+btIBiYxafhtWc4Fx2ttzF94ZEu9
 0BTyaDh2ZDLO+MmpLHbVtkJ1L52X567j/DJBB7r9IMtR++o+LAv/kOQvqbisgfUf3E2jIJ3C7yW
 sS0PwRUkJr08poD8yUl4x7sxTKMuGM+D3ivXW2t/rqkGd+XId468dSZIOxLdBHkQZyK43CZVH63
 tfjsk2XEpaCHMr7dxNhu7IZ2C/Ue40a1Q7PLG/d851rT9Mgx/tC+cgLBJPQcwvllXZic7Fh2dQy
 /ekSXrJKjywnzgdKY3ivdFzBmT+YaTjVV52KjkifMxmvcy38pMBGtqYR+rtZGM6wv3kNSyjkYlP
 sEKD1zLujysU+BBBEiQ==
X-Proofpoint-ORIG-GUID: F92AL7JhpS0QQCNebp7N_6VO5h9o0Ki9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX10XsNqpMX0dZ
 Pl+J3xRjHBifU1I5xz/yzFA2tEC5TKt4aTCXTvX5IlSHNtS0Weylu46VUdQrV13TH0uh5npOJmu
 yRtb9DWEXTsjAwj1qrdkExUL3XB+AUA=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b168a7e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=LclfTXndaNzHOPvC3mYA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026 19:48:53 +0100, Thorsten Blum wrote:
> The %pa format specifier already includes the 0x prefix. Remove the
> redundant prefixes to avoid printing 0x0x.
> 
> 

Applied to powerpc/next.

[1/1] powerpc/64s/hash: Remove redundant 0x prefixes in htab_initialize()
      https://git.kernel.org/powerpc/c/f3e0b53c73ebe98bc08b26b8eb9b54861d092d44

cheers

