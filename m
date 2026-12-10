Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D774606A330
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tq/YRa5W
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlNrg4Lzsz2yfp;
	Thu, 10 Dec 2026 18:00:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796886035;
	cv=none; b=XdeaHenE0EA3vJk+gAFWpkUcarajlaA6GiH2Ei2FSC/FGXxvvHHILeusTX7gHRdJNEHHyjQaKzDWTS/cGLiKmv3AaXzHI9HQFnbn7747XiZdhNArcyHklbd//U0e3mT9HQgfvs9I6HoJ6S76PzEw6Zt9egvJRydRUmb4/sjgl42TUjLpkU/sFeuCVkU5v1+LCx/xlqOjDQC2peLDMCurUI3cy4WyNIxyh39lTI0BRrbBWX2Tm7+sE0C0KrykqpCOGhSJThNfPpYl+GJEypheABb8/m+XRC6zsV8LJOVs60SkZkMYjfuQWnkWEu1/O0UU1ikwFQXfdwE+bvvaKkXxZw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796886035; c=relaxed/relaxed;
	bh=3y49fM+gXQElUlkVUqjQ4q1rTnYVefYO+jMozFG/yaA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=F6gIzXoWeDvVyMsfoOPPh416pzlV5B20ee44CwPnJL9hbmoyzZpWUafPvL2fwQRMXQ7ZBwV2YnroFXlqFy6Ox+fhwgV3apVjjta4x+XJmumOPs2iYZt0ZJF8LHgPUIPCi1i1O5sMAnp1pymnHbDQieRsSovDH8q9usnHAqCegao/wwyM572bP1lesw1VTck8Af59s0t/1ShjAwf37yqhWmq/447bwq8gE0iCFWDOEVU6S5F7QXfnXNUS0eOkQ5IadQGDmAe7+xhRz1N4wnWktYpgcfeF5zcGjdEePwWi9QIS20OUSN6CVl2Yjd3X+UkEtozeoTWGmQ3gpI3attaUAA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tq/YRa5W; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tq/YRa5W;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlNrf6cr4z2xlq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:00:34 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA61uqQ073185;
	Thu, 10 Dec 2026 07:00:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=3y49fM
	+gXQElUlkVUqjQ4q1rTnYVefYO+jMozFG/yaA=; b=Tq/YRa5Wb9Iuyd4u1Nw9vA
	oBxCmrZDz97NNmMh+58X8/nTnLlgnP77pZBcDBjwNb0/n2Aw6bvAYaGtNd8OZSv1
	EGt34ro/zdyBUhULEFWdFI42TWGxals7NxtJHiaQDSrw4QhZrQbSLpOZKhGGoJwa
	/aWeD6yJj0+f7cFtuZlLl0u+Zfv7Y7GAZceFhF04KGzDIsVWRBr8ZsvH7URi2Yud
	o8EHMwfItwfVjxQB4FqlylT64KkyfOyIl/XdOLlk/COyv81khbaSR58EjUr8C6Q+
	x66xwqAufBV/VXGeq3ZJJJxt5AJ50K+Bw9PEh25a4JwpmLfKCC4bQ0gkD02WAs2Q
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43g1fy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:25 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA22RGA3523621;
	Thu, 10 Dec 2026 07:00:24 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxurtu8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:00:24 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA70ORR14942862
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:00:24 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 78F3058059;
	Thu, 10 Dec 2026 07:00:24 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 27F7E5805C;
	Thu, 10 Dec 2026 07:00:20 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.115.185])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 07:00:19 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Julian Braha <julianbraha@gmail.com>
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, sshegde@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/powernv: cleanup dead opal-tracepoints.c
Date: Thu, 10 Dec 2026 12:30:18 +0530
Message-ID: <179688591765.472712.5166398300817522434.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203184304.2549750-1-julianbraha@gmail.com>
References: <20261203184304.2549750-1-julianbraha@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfXw0wpOd40zrGB
 zh5d88al0qTxEWzIsiEeKc/DC7eO3KBA9ABxReFbevvEFKVCyyBekYmCSFA1WNb7qhoJqTnO3bd
 E5pVJiwMVySgVvleThV/S+pAeuPjQ6BLxvsHB84JtlRoqW+ivtbuZHvsnAEPKiVtpimAuXeWBwB
 d/k8GHOFYUbdopgrah3ayD6N8Vf1RbjVxrhK48sdmQCGrNfBRPrGx7mV8jQ8mCbHwi+T25KQqyG
 cQ44a2sYzZTun5rCenAOtMR09aTChO7ohephLJxsZXNSkd6esFNk2zUsVlJos+X//gG/N0G70UD
 8W0uyrvm1nUt2Jn5eNUJAIMt0Mjpl6C+3HVimoZyU+vQhno/qPfKgAaXDCc0o0d1IzLF6g/r8XE
 2uCGiAM8mPX2KlwECIl1h1eamtk7f38zLBpIo10cSGnHWF0zKPyzz2ydwaT7ar5Uq4cest47YJN
 YG5kixWo3Cd06k0cBIA==
X-Proofpoint-GUID: _CdsNYwM_5gdvlCyHexMsQJDirB8MvYW
X-Proofpoint-ORIG-GUID: 4NC77IyXw-KsDt6qUj7eM_QWpbIF7GKU
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a4e0a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=6azR9fJvL6q_WNXp4X8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNyBTYWx0ZWRfX9hz7DEuy9nEj
 x+yvsKD/LQ8+84VxYN74cvjwKfmGCOTCcTOECXXYKyFMDazmQPLl/inIH/UVT9jeKwc3w7fPJb/
 g71cn6f0oYf2glU5FhyS9ojp22kfm/k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100027
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 18:43:04 +0000, Julian Braha wrote:
> opal-tracepoints.c is currently dead code.
> 
> Commit 75d9fc7fd94e ("powerpc/powernv: move OPAL call wrapper tracing
> and interrupt handling to C") removed the Makefile rule to build this
> target, but missed the file itself.
> 
> Let's remove this dead code.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/powernv: cleanup dead opal-tracepoints.c
      https://git.kernel.org/powerpc/c/8f2313779e81e8a19bb997aa33523b27c004e470

cheers

