Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DEC606A325
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a8N68SqL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdNZ76Sk1z2yLH;
	Mon, 30 Nov 2026 23:27:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796041631;
	cv=none; b=U1QgLaVwZlTYJTxnJsXYBBi28Gxhau6h4cylr3njUwqWrwGG72s5n6Cbq6wPt1UsadmGSSy4W3tgD0jAc4BWY92N0pCNvuEIKUD0prHNMr9i1vFbdQ1N582cI6TGJCnQopA9BXCdEyorl3b/A7OEQtrrJOAzyF5kF1N5XEyqYVEqLM2vxLqy6U/ieo8/IP6z6IgpMprN83Uq8Si/fdVs+g5ShA7Llc45WJLNJX1aJSwVHsG79XRIL7hDYstMcSoR/WTpdj0hSum6dIHvuN9LtY7w2UakHyt96vC0wnEcUkXZCMtkA6rsBq1kPazRbwn+wG5g8tUrRGSbX9wbtOGoUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796041631; c=relaxed/relaxed;
	bh=iUmHwqYqqErZjCy9PzLoSePchEIU92M85RjWLGdLjDs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=YcFL7CpUzozRqFVrJ+jSW2Cef7oBBbVCN9bN3XpiWvIxL0YQQJPle46cpr0T82t2ZPiUv7FYPetegoDG4kAkewxmlze6o/FG8rKQVS2hg5hX59ZQrA96O0mgz2LXb/O5gfFCggf4QTh5e/Qe/bu1JTtyFrqSZkF1FfF+hdMx5YAVGl3m9x+ixGf9QRSJSCzDfojj8l0Nkc9KPPgXUsRWFxla3T+QQmEX456uErufaLom1cV0z7Wh7d2t5XZJ33zxsinS2nPc9oXoDsuBlHBw+KWEN128XSQnkY8pS0vLH2u+rHNaYuqp17kthFEZhmSMrriEt92K2rEuQgjn4sQGaw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a8N68SqL; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a8N68SqL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdNZ710ttz2yHD
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 23:27:10 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YiLN2800062;
	Mon, 30 Nov 2026 12:26:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=iUmHwq
	YqqErZjCy9PzLoSePchEIU92M85RjWLGdLjDs=; b=a8N68SqLvR1bpGWxcRwb3v
	sILu0BN6IXubWQA5LATiVIp+jUN87+eMWcGXtCCbARmPF77yafqmtvI2s9mkcPAY
	DAvRnQt3VmSNZEvVBKiK00IA63aePSIY6MVxVTMSKLNJvDtTZVgE5l8wkbeucpiQ
	6eP2/xt1QxeS7/ZEuOgFPWEquKD21sRfuMKD8/VkEqAA5WdQeUGg7x4eNv7+JM7b
	w4kx2k6aW1JIvh1qRKuSTz6qEd9euZ2JUVqRWqYIvWq8O55I7EBJPmA5ObXFubf6
	wP816xE6r+p9AGkxmcoQPX0tDPq/q1iobkEa+f0bX/YHKoAosjMdWIJy3YYpjr4w
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5qq2b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:52 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YROH3289293;
	Mon, 30 Nov 2026 12:26:52 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvcxnw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:51 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUCQmmr32309634
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 12:26:48 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EA17820043;
	Mon, 30 Nov 2026 12:26:47 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 968BF20040;
	Mon, 30 Nov 2026 12:26:45 +0000 (GMT)
Received: from Linuxdev.ibmuc.com (unknown [9.43.87.11])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 12:26:45 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
        linux-kernel@vger.kernel.org, chleroy@kernel.org,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: Re: [PATCHv3 00/19] powerpc/mm, pseries, powernv: Enable clang context analysis
Date: Mon, 30 Nov 2026 17:56:44 +0530
Message-ID: <179604151704.510846.10351959125286033732.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795147055.git.ritesh.list@gmail.com>
References: <cover.1795147055.git.ritesh.list@gmail.com>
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
X-Proofpoint-GUID: cberSUXvLnJcRxJspyRbtd3brGOjwpum
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXzC/fWuiUSinr
 Mfu+6Qn7KxUMlmO87MVbu7wFLgnvzxypChSgNBzXJxHghwqCFD3wAIQ/vj4FruF1GW7y69YN1dI
 PR1IxZW0lcIUcOgS4Gj2cmNIx+nL6+0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX0/keKFDYIBXu
 ea5aXOpcNVv77uCawDIdNKNtH4IYutiR8luVCmqLDkVrZH94IcYSGSdVsVqHSIrICdjXjpdfkcK
 +ft5KUuCTxDG9Ml5V1Bjo8If3njjMVS+qHyB4QhtC//oLRK+VeulzIqoyHq1RC7OuG3S5ao2sjE
 ztzOogYKnAxTWzmkZGeeOx1nKY9uMXBfN8FOwd0k3on+sGygXiX20zGgTnmtOEhqnKsyCvv6E3I
 oBFFI5ibVDXou/oU3+lOI5Tp26Z8A/r6PrfhhJjr7e978Mr6VQPZO+dOMWKdiGuVb78aOiTWryX
 k6YceydYLAE3Vwar8q8kSIRHKUPe2HNHRQGojAhkyhWw8rhYPac6OvNxKc7bDmeBsVptUHMQBzx
 kpChzjMcydoClxvUlDWdP6WI3KIexzzJs0onhPIjkOtCXIKoDDVUTrnyl+UXeqOUW2MgJMH39ar
 AuSGzwQD3ha01eVaJHQ==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0d6b8d cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=9zWaVFnyQGDlAAbWz_wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: YI3ZyPVOe-8llnys2RK48pkZIetECh1-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 09:32:59 +0530, Ritesh Harjani (IBM) wrote:
> Enable Clang context analysis checking for most of powerpc/mm, pseries & powernv
> platforms.
> 
> Lock acquire and release checking used to be done with Sparse. That support was
> removed [1] and replaced with Clang context analysis [2].
> 
> Note that enabling this caught a real locking rcu bug in arch/powerpc/mm
> (Patch-1). Note, more invasive checkers to check what each lock protects
> is deferred for later enablement.
> 
> [...]

Applied to powerpc/next.

[01/19] powerpc/mm/book3s64: unlock RCU before returning from mm_iommu_is_devmem()
        https://git.kernel.org/powerpc/c/d8a6f573d2e41f7780966d433fe6c66d79a6930c
[02/19] powerpc/mm/book3s64: Rework tlbie() to remove conditional locking
        https://git.kernel.org/powerpc/c/649a01e51a587293351c0fe7e26ad888856239fd
[03/19] powerpc/64s/hash: Reference all arguments in the 4K pte_iterate_hashed_subpages()
        https://git.kernel.org/powerpc/c/32f3ad73a01243d819aec542be634cce71b55539
[04/19] powerpc/mm/book3s64: Rework native_flush_hash_range() to remove conditional locking
        https://git.kernel.org/powerpc/c/c159e25b1565528a3f66edf0aee5b9e06f6d4ba7
[05/19] powerpc/mm/book3s64: Annotate the subpage-protection PTE lock
        https://git.kernel.org/powerpc/c/bed9247d45f30b16c474cd265c8c5852ac16f231
[06/19] powerpc/mm: Rework nohash TLB broadcast locking
        https://git.kernel.org/powerpc/c/65424ff9efd6f1adf60dc2376ddefe84b031afc7
[07/19] powerpc/mm: Enable context analysis
        https://git.kernel.org/powerpc/c/87ef3133325bfbe13a16a244199ebe664bb19636
[08/19] powerpc/pseries: Drop inline from hugepage invalidate
        https://git.kernel.org/powerpc/c/2663a5d2ce312eb57c53008c2ad0f861231ae72d
[09/19] powerpc/pseries: Rework hugepage invalidate to remove conditional locking
        https://git.kernel.org/powerpc/c/9ef129cddb7c64144ce4e224fc49f9ea1fa3fe5b
[10/19] powerpc/pseries: Rework hash flush to remove conditional locking
        https://git.kernel.org/powerpc/c/1d39eacbdddacd53e2d5b95c63b660c2d3bb89b5
[11/19] powerpc/pseries: Add context annotations for the DTL worker lock
        https://git.kernel.org/powerpc/c/196ad45c594bb46310661d77446a427b6f8d1b4e
[12/19] powerpc/pseries: Annotate the VPD sequence lock context
        https://git.kernel.org/powerpc/c/e0b1d91610a688ad1f8adff33962f00fae176845
[13/19] powerpc/pseries: Annotate the RTAS indices sequence lock context
        https://git.kernel.org/powerpc/c/23ae8c49d986fd998db0e4d581512a7950fe29e0
[14/19] powerpc/pseries: Annotate the RTAS physical-attestation sequence lock context
        https://git.kernel.org/powerpc/c/dc032ac72d240354a8b11f56e234927f6b250945
[15/19] powerpc/pseries: Annotate the DTL debugfs read lock context
        https://git.kernel.org/powerpc/c/f40d8b9c6efb73b93af952be612e9a6c46f852a1
[16/19] powerpc/pseries: Disable context analysis for the CMM hotplug notifier
        https://git.kernel.org/powerpc/c/5bf31ab770fc4b714c25fb29a89dd383a17369ba
[17/19] powerpc/pseries: Enable context analysis
        https://git.kernel.org/powerpc/c/dc3641bd40c73b346b4dfb9a6af18d5a19c0a5ef
[18/19] powerpc/powernv: Rework OPAL console write to remove conditional locking
        https://git.kernel.org/powerpc/c/eb917a9846aac7cb470293ce89f08d6eec2c5524
[19/19] powerpc/powernv: Enable context analysis
        https://git.kernel.org/powerpc/c/57f7a692020a3511f884ded876bbf37025927502

cheers

