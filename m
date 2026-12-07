Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04106606A697
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AvkPtQF6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjddz3xmzz2ylm;
	Mon, 07 Dec 2026 21:30:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796639415;
	cv=none; b=TrknN8axrR/PgWn6+TUa78jOijZP9Temq8iFtuLlmGFfhDN0fpNZ/tLIzXPyWbHls+CyzxdZBiwptrSryWreOGwq6GJP0cQYTMlIyb6/i3yauOKusOTen1a8pJBo65Emd8awfbNT4KjT/z5bC1BiYyXGv23+EOrgfLp8bQME2z2b3XQiOaEVZOs8c0hBr0tr26MPPJM+kPU+U9vNePBg4xI8fZszG5jyS+Eo8qz55z9mCk5ATXnrDQxJjoxknfhwPCgioghPWM6p2CQEpHh06Ahqd3l/cTKH4qsPV5Muej6gPniMevsEDCrO09JvqcMmtIUynNxE6IZCz9CHwjyzNg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796639415; c=relaxed/relaxed;
	bh=C8fBbMYVA8CQZBMhTbavYZhQnSn57lYcmuU76kryRXc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=d/+2v5pKq1f0axj4QMHDz0lxhKh+FdzyX8XQv4n1FjVnIVIs2SM9PP4gwxQitqIYe70YT7Tk0jTgYBszQLplmvJiOr+x7hkK8nMYDealjca/s8Sp7XldA+Q6U9Nqhr2KDSJFOTue5kcLg/noZt7cZn2xzWmMneCLOhIatueDX0Yrkbp4X3VfBUrG8cD2FHHxUYixI/TS4AiQA51Ngl9Cme6DexTT10WR3KjV2KnsmLFVLw4zsajyxHL0lYRSyYfhmgbNSKQTXnNN1DlU3J6xM7ZFS11QWqBN+G/C/OhHJR/mPSOZGN7ljNkxVvCaU0h/3jNm73KUrIHHZhpX+Ylp+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AvkPtQF6; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AvkPtQF6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjddy3fM6z2yDm
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 21:30:14 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770MHZ1488481;
	Mon, 7 Dec 2026 10:30:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=C8fBbM
	YVA8CQZBMhTbavYZhQnSn57lYcmuU76kryRXc=; b=AvkPtQF60HHRjHFwUl2hRo
	vJGv7L6Xyu15Y3otq6/a2xgxB3QFKVg24NFbrRVhu8btzLdLxuINhZ5KxOw8iOSr
	wPpiaIvGgP7KeoaFtWbYaFoJdmmpD8qa/VkNnToltj4XlRPHKVDN2c6Y5QaWGKh8
	7KGz59NlDjKyqdkHmj7rAWtcPeQPs/e4CCAfuKm0jJJmQy1zZCbcppvHELGIJBIc
	rbEqBjPavLcddMojkACAQJWMxRPBWTznRSvffd0ZMYplKxeqe8OfBYDMRkVcqtf2
	h3VsWbjaKUrqW9cENE4uZxbpyvqOpO2MPtlkDI8s7q6BoQ3VKm3xJKqLrS+2anYw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s03k1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:30:00 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nQAN2034579;
	Mon, 7 Dec 2026 10:29:59 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpmu54-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:59 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7ATwZg26935926
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:29:58 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 600D35805B;
	Mon,  7 Dec 2026 10:29:58 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 593E758058;
	Mon,  7 Dec 2026 10:29:54 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.32.167])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:29:53 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
        linux-kernel@vger.kernel.org, chleroy@kernel.org,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: Re: [PATCH v4 0/4] powerpc: kprobes insn page fixes
Date: Mon,  7 Dec 2026 15:59:52 +0530
Message-ID: <179663924630.701723.8698424142542667072.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795666663.git.ritesh.list@gmail.com>
References: <cover.1795666663.git.ritesh.list@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b168aa8 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=psEh4Xr9WQ7xz7TqZPoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: _UdhJfXT42uj8oy8T1RMvAbgfTYE3f7M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX3mtP6FPmg+7C
 mdCY8cAcnRQnKZ2HOJbcUaoBVJWM27SLdhmE2DWBUSzXpgH07LSbsiPuzYrWqCp6ah9lvi7bRRq
 FMVrpI1/gVUlvTfY92NZ7hF2b4E4CCwK/8d8Fp0UR5YoRkDEz/qPreBgdzQkLtPVlAVtr/yXxOT
 /ww4b7jFC0fspfdvVSFDswxZoMZ9gt/luz/LB7Vro5L6r2siDVr4BPlJN3Jv0ko0/iLMJXPevoW
 /uNpUolNkND9LyB9zR3u9CTTRY/PxNUBVJX6baSVgGb0BBa6tGDNA551AQHhtyeX84TXXjh40Li
 acriRdT7VCsNK/fyj8jrgbXpmvRsXrHWsvMC9WFUv3k5aFroyRouEkDvWK+u51hSxnQrvWkHWIv
 uILhys15fPJnVyh6Mom44Gxq2cJArnrHpRetlE3FZU01/Bf6PDhwwPKfbp1zvwa9F4OaaF+M/N5
 APWVTmjQ4Y/8yPjOWHg==
X-Proofpoint-ORIG-GUID: qUCQNz_sNLEjz6xdYX4xtdpO0cQuzxmh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX1f+1oay3Nkvm
 TwlGONWGpQdXUu/oAcJ6gbokBqukGQvAT/jVCZITxIsEE55rpY18w0qtf0NgeZsqX2Qpulvlh8v
 jicIDSL5wR6BMpkJvghbshUG/58zNAY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070031
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 09:55:58 +0530, Ritesh Harjani (IBM) wrote:
> Misc few fixes that came out of looking at a W+X warning at boot with
> KPROBES=y and MODULES=n.
> 
> v3 -> v4:
> =========
> 1. fixed the commit msg and added details for book3s/32 and 8xx in patch-2
> 
> [...]

Applied to powerpc/next.

[1/4] powerpc/execmem: Don't leave kprobes insn pages W+X when CONFIG_MODULES=n
      https://git.kernel.org/powerpc/c/752c9ceb70f2cfc36bf3e7f3d19cfabee0dc932a
[2/4] powerpc/execmem: Allocate kprobes insn pages from the modules area on book3s/32 and 8xx
      https://git.kernel.org/powerpc/c/0842948a8cb1a788e684a7d478783dbf868b3884
[3/4] powerpc/ptdump: Show the exec flag of kernel mappings on e500
      https://git.kernel.org/powerpc/c/d229705cff900dfce9521b3fa5825e6601bf28ae
[4/4] powerpc/mm: Drop PAGE_KERNEL_EXEC
      https://git.kernel.org/powerpc/c/cf68ef4af42679369be8c0e5b75bf4cc594414fd

cheers

