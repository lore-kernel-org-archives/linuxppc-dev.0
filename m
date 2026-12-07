Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40AB606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZKLnm0ie
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjddw3BQtz2xLq;
	Mon, 07 Dec 2026 21:30:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796639412;
	cv=none; b=B+kFjBHOlUtvgHcvWAzEk7UlwbXTKw9M/GwUj+eB+7gCkHF08n7NZEgaPuQgg+F5pYTcEh1S34U46Esbc3iNRjmwBbLjWjt9pCeqtnBp1ytaLEAvyD/lfOblgtq4AJ6m1TiyOltNT2duPn1sj7D0NQmTKDlGWiZ2VgUiTGLwsyzi/sh6lfYeWKjx5J2zDoqblnoUif1Bq/BDh5iPrK7Ts0cKBhltVdXzcq6lbzdV+vxvFRjl8uwtvY1byH/piZQNa3pfDeOCk6pwYe3+EpeUVIBrUj1psFlodwV3KXzpQbDW3j7c6Gzu7EV7Sy4fqVC0w755QN2IjXqNCHvXDCi2RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796639412; c=relaxed/relaxed;
	bh=l3UOLW8ZboZsvuN4dWgdE6FUZYyc0xnW6bJ2nBhl6ig=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=VZIN+qKO2inV2+H6vRnBKs3TWZZLxr85Q8/gu2I3P464HxPph/gax/k/dYHkP2hnLrox94ApeMW9R2mvwBjNZkRdsCkafL4lQatQrr30lEtgXA5uYI7wROpx+T89KF5WuXf3MYBzNZmRezOmVqyYVXSzRnZrAv7joWbz57wtnDEo+JW1OYsbTjEn661/++ysv/Xn0q5MJmkGxt+CCFyGHWuBcvhgnzoCVYAxr6Fw5wL3yU2lhPPjuCD48K3+EQYSR3jpybmChthgDU+eiEWuh1LDuWbA4QFdP3ogUVdA50P/ZAgTp8oxfxPPEpx1Pj+fZEwZR21nR7af2Un5NOqomw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZKLnm0ie; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZKLnm0ie;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjddv4kZXz2yDm
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 21:30:11 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770GmF209498;
	Mon, 7 Dec 2026 10:29:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=l3UOLW
	8ZboZsvuN4dWgdE6FUZYyc0xnW6bJ2nBhl6ig=; b=ZKLnm0ieylKrR3VRYwWa3k
	Bzml4c3jSFpVAU25BuDEieYh8FwXiltyZQG84gOZ5++NdFObXtNNrtWZXxtmNxg/
	0e1429S9Iv5K8uDi4YS3LES0arQ4vcHczP3Z2ppk7wr3gJBCukLurr90WkNyqNgq
	cPL/Y3SDRjW02V7sb/pPtHEqnO9a86Mmc39BQzm/J3RDTvHmtY0WAe/b2BvLZxtX
	TmAyULfiRzQi2atWIF4K53HJoX4lV9Eo19Xcrp2UI6IHCcAKTFkycHL5RYl8jemR
	UKyNnSiBDE6FVlv+GtmewM6ApwLs2LJB30HLZHab9gchnWR1O1ZBrST23uF0sXZA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7ddbw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:45 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nH722149944;
	Mon, 7 Dec 2026 10:29:45 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxmddm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:29:45 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7ATiFI38076954
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:29:44 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 097DD58058;
	Mon,  7 Dec 2026 10:29:44 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1AAE958059;
	Mon,  7 Dec 2026 10:29:33 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.32.167])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 10:29:32 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, sshegde@linux.ibm.com, ojeda@kernel.org,
        boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com,
        lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com,
        tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com,
        tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
        linkmauve@linkmauve.fr, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
        "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>
Cc: FUJITA Tomonori <tomo@flapping.org>
Subject: Re: [PATCH V6] powerpc/bug: Add ARCH_WARN_ASM and refactor _EMIT_BUG_ENTRY for Rust support
Date: Mon,  7 Dec 2026 15:59:31 +0530
Message-ID: <179663924639.701723.17274182913362118145.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260922054311.906816-1-mkchauras@gmail.com>
References: <20260922054311.906816-1-mkchauras@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX3X0xg0IOphin
 Q0MoGKbFIaWrJbReXKbnF2vpJwBtM95uFkODEC7EzrAMg46SyuMx1h1UOUUr2lhMpdVc+iGqqub
 XEIOP4mBbnTIOUmR0Rjb3zJnD6YV6fY0MGfmLblEiHppMWkRzqpmDbbdZzaiu56PVgoHFg0V7va
 CWbGZsTvlnmUmdf7JvVnOdP+xwiKVaqWbYm1kjA35D8is99WYsgwUzlYxWYX1C/sRz2fuM2jBEi
 rQi59tAZNTfF+lPghSSVdiYxoiyihRZZbuBGp7ECafHFY5cDWn3FNPVtu6PulN83rgf937pMK9J
 Lg2XYpc7VhCl5mRAVO5NP4nKC3kolSLWV/8nL0V+kt3m1IjTfebNUHh+stpHDRHNIuFoja/IrGD
 SZRtfnfsSxmeRfjmN0/Jfj5GjrmQfVfkKTsIs4rhf4ze9woy33Z6snqIgdMNnjZp2rCFmkWKQYT
 VJxu0tUSNg+b4ji+0ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX7fqzXLt6n2AA
 FPksJoA79mN1QKjbssupYITVF9ZJhX4gc4dS+fWTh9xP+2ZC5mLTddLRPE3xQqSA/fuc0fFQUGc
 gwA0aCQ0Zp7c9xw2F2ifmQ43TwH+TTE=
X-Proofpoint-GUID: chfWtJSX_3iy2KDq5CIP9B6-OkFS9sSm
X-Proofpoint-ORIG-GUID: iA4NrUjFQ1pMOVwX2FEGOYMW_S9z0axQ
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b168a9a cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=sPnrolecBOqBi_mIJUgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Sep 2026 11:13:11 +0530, Mukesh Kumar Chaurasiya (IBM) wrote:
> The Rust kernel infrastructure generates inline asm for WARN() via
> ARCH_WARN_ASM(file, line, flags, size), expanding it through a C
> preprocessor pass (generated_arch_warn_asm.rs.S) to produce an
> arch-specific asm template string for use in Rust's core::arch macros.
> 
> powerpc currently lacks ARCH_WARN_ASM and ARCH_WARN_REACHABLE, causing
> Rust builds to fail on powerpc with
> ```
> error: no rules expected `ARCH_WARN_ASM`
>    --> /home/linkmauve/dev/linux/wii/rust/kernel/generated_arch_warn_asm.rs:1:28
>     |
>   1 | ::kernel::concat_literals!(ARCH_WARN_ASM("{file}", "{line}", "{flags}", "{size}"))
>     |                            ^^^^^^^^^^^^^ no rules expected this token in macro call
>     |
>    ::: ../rust/kernel/lib.rs:279:1
>     |
> 279 | macro_rules! concat_literals {
>     | ---------------------------- when calling this macro
>     |
>     = note: while trying to match sequence start
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/bug: Add ARCH_WARN_ASM and refactor _EMIT_BUG_ENTRY for Rust support
      https://git.kernel.org/powerpc/c/4b9cbcd41908d6077837dbcb33c044778d0ffe8f

cheers

