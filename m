Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1F6606A333
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 07:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DK3w93o2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq5Ps0gyHz3cM8;
	Wed, 16 Dec 2026 18:38:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797406721;
	cv=none; b=QfsWQxvXpFoBNAEB5MXNVbzMv4J8f0CIiNIyBD9V047Mz5yFtitsa6zlZXEoexjnAVxLEY+QquvKwXtIrhMNbOfqiwE7776Zw33npREEeVFGnFZ6+6GCj33Lok/XyI3ffhB14eLTF6j+MANeRijoKN8sMjyxrz8rvcSfDdEcKW+JUKvv4AMG8KZBHLEnxdDWGTULpPUMJtk67jUQBexrce/AgnKLq/wB7jnGzUvn0LActJQJEuyiZBQTORYMkqpiOvZDRSk6jqhUugSV+XZ7/FXfllqeigswDoHWDH5w1pBqiVfYyIuSp29LZSHPkQau/7aKHYuXUTyXP8QVj6qHqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797406721; c=relaxed/relaxed;
	bh=C/isC0tO4rhReHw+IRZ8ChYLYDsQAiMorJUA7Qj28e4=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=hlH6Z5aLXQjfNEKyQ2V0I6GimG8tyayc0xThdb4BWjM6yc8tP4nzX3Tkq/OwF+OkH1x2Ti41YeR/983eB/4fDE8+7NTN44c21lcpkg+xBFn3OmqIWOPO/RfWkvfUy3pQfgTVtf9//Waoq/YY71Bw0eNuApoKn1TPZlDY7TRuuKREkr659Tp7/9+NuXH8k533vrCqPyy9qZAYzVZyGuoGaBIovaNTgpAoPI+5whyA0Hnq1f2+jwWV3bDfxtFjkGPCicpjC4JDSTSVUbEKM/dk3EcrosSBTGjZdrjVgyW3JLs+/BD3Se4LdN69ZvB1huSaY+ze+ytIwEKbpjHP/2kvrg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DK3w93o2; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DK3w93o2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq5Pq5XLwz3cLj
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 18:38:39 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20HbW2476551;
	Wed, 16 Dec 2026 07:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=C/isC0
	tO4rhReHw+IRZ8ChYLYDsQAiMorJUA7Qj28e4=; b=DK3w93o2MPaekRxDo83xwi
	C/3WDsl08qwT9u2A60cV6A5b/SNkLtXecCr6rxdP5BZAvZJtCwsKsyjzfnTNQ36P
	QPdlaFRo5M5b1TbI/hMsn3KDS81jy4LuvdEgzEbb7G61bUb9NuyUqGmgyixBq2FQ
	KwOZDO6tiIKzipqZhJEky/+RscM72vzlfhlh39C9DdGQANvZPKn+RFdIz41F3KKh
	Tk1ZhNtNXFqbmJLrXU6BQAfiKBjASq7VVTCXUTBt0/BlBwaZliFOenCqpSz+nMyF
	XBNavWv/7OgiXlA2ljcP+rBpZ1GxLQ+twVkeM3HJt//SaAjb7JgNKedOKZNMzFwQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjps5y9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:38:15 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7AoAO2257197;
	Wed, 16 Dec 2026 07:38:14 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcb9snm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:38:14 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG7cCCn23724660
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 07:38:12 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B82615804B;
	Wed, 16 Dec 2026 07:38:12 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DE1E458055;
	Wed, 16 Dec 2026 07:38:02 +0000 (GMT)
Received: from [9.124.218.215] (unknown [9.124.218.215])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 07:38:02 +0000 (GMT)
Message-ID: <07a7961d-9707-45b5-b944-7680e8db0313@linux.ibm.com>
Date: Wed, 16 Dec 2026 13:08:00 +0530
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] powerpc: Implement cmpxchg128()
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
        David Laight <david.laight.linux@gmail.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-mm@kvack.org,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling
 <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        "David Hildenbrand (Arm)" <david@kernel.org>,
        Ryan Roberts <ryan.roberts@arm.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        Usama Arif
 <usama.arif@linux.dev>, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, linuxppc-dev@lists.ozlabs.org
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
Content-Language: en-US
From: Shivani Nittor <shivani@linux.ibm.com>
In-Reply-To: <20261210134202.1595683-1-nysal@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: GzRin_8WG5iIQyfogh_URh5xNrcg3r7p
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b223fe7 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=NEAV23lmAAAA:8 a=mDV3o1hIAAAA:8 a=N6iGPqatvn0fOt08pU4A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfX5fce98/PN2P5
 VaP+XaZeHsJoPqx11pN9VE5ouYMwCCPEnRbM4NQ3/bYSt2ssA+C3O1mx82+kiGyQZWsu7yKc1nT
 3D5l+uMiDZ4EAd4RQlBkwkTz4JB8cHE=
X-Proofpoint-ORIG-GUID: Dzl1bugM0KKRdshMDgh3JWBJXzjtvQgy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfX/n+Mjw3sbkDZ
 bIpsi2IWZ7XQ0FKjibIogT6iSLgRI9Jgi9mrHPqcRimqNaBxUVnxl9Jj6j5s3j8Q7b+qdSBME5j
 b26QfEeIgJfRO2hk/WbR7BzqTXT9zQNtVPTnhljjmuspYLK/+z7YGO3VIXiG+hjwFEXb0me9Rr1
 PIDwV9YF2LWMpK6SXyQgEZEkywAJsw8ZyRpGSc8yZKn6viknT2HkGb19L7U+IMfnKtcWDksCWMo
 yw0SJEoc5+X0adButUcbix8Tb3aR4qOGPA6mldfcMO+nbNlbpOGLu7mztftfQ1ATzPigoY/ah53
 YFsOGck4ABhYzCe3HU8Ym2f23/m+9bi1bCzvu0gbR5w70LpzgR1T8/19yq2cb05p0XqqEXSFh7z
 3O85VQ1SQOBYle+VlFRt1zCK1rjTTeDE2S/2X+uLnHxib2QyXII7xMNeYoaySKXlJ1/V/QW+OsB
 1PwBK68Gw96WBSMsPWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160029
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nysal,
I tested the patch series on PPC64 in linux-ppc tree. The following BPF 
selftests, which were failing previously, are now passing with the patch 
series applied:
- arena selftests
- task_local_data
- struct_ops_assoc

Feel free to add:
Tested-by: Shivani Nittor <shivani@linux.ibm.com>

On 12/10/26 19:11, Nysal Jan K.A. wrote:
> This series adds arch_cmpxchg128() and arch_cmpxchg128_local() for
> little-endian POWER8 and later, using lqarx/stqcx. This enables
> HAVE_CMPXCHG_DOUBLE and HAVE_ALIGNED_STRUCT_PAGE, which gives us:
>
> * SLUB's lockless __update_freelist_fast() path (avoiding slab_lock()).
> * kmalloc_nolock(), without which BPF task-local storage creation fails
>    with -ENOMEM, and the selftests task_local_data_race and
>    struct_ops_assoc (timer subtests) fail. BPF Arena kfuncs were changed
>    to be callable from any context. kmalloc_nolock() replaced kvcalloc()
>    in the arena allocation paths because kvcalloc() may sleep and take
>    ordinary allocator locks, while kmalloc_nolock() can run in NMI or
>    non-sleepable contexts.
>
> The lqarx and stqcx. instructions require the 128-bit operand to reside in
> a consecutive even/odd register pair. In the Power ISA, the operand uses
> big-endian register layout where the most significant and least
> significant 64 bits are in the even and odd registers respectively.
> Until now this could not be expressed in inline asm without hard
> register constraints or local register variables [1].
>
> GCC now supports this through the PTI mode attribute [2,3] for PowerPC
> and it will be available in the upcoming GCC 17.0.0 release and has been
> backported to 16.2.0, 15.4.0, and 14.5.0. For older GCC releases and Clang
> there is a fallback implementation with local register variables. A feature
> request to add similar support in Clang has been opened [4].
>
> Additionally, this series enables PPC_HAS_LBARX_LHARX for Power10, which
> was previously omitted in the Kconfig.
>
> Changes in v2:
> - Leave the exchange from Big-endian to Little-endian in C for better
>    code generation
> - Switch to using volatile registers in the fallback case to avoid the
>    save/restore sequence for non-volatile registers
> - Add a comment in Kconfig about compiler versions supporting PTI mode
> - Move usage of PTI mode variable into an anonymous union to work
>    around an issue with BPF self test failures. GCC uses an internal type
>    for PTI mode, which gets included in BTF and breaks BPF program builds
>    with Clang.
> - Select PPC_HAS_LQARX for Little-endian POWERPC64_CPU as TARGET_CPU
>    defaults to power8 in this case
> - Add link to Clang feature request for PTI mode
>
> v1: https://lore.kernel.org/linuxppc-dev/20261125174035.1412724-1-nysal@linux.ibm.com
>
> [1] https://github.com/linuxppc/issues/issues/463
> [2] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895
> [3] https://gcc.gnu.org/pipermail/gcc-patches/2026-April/712831.html
> [4] https://github.com/llvm/llvm-project/issues/246292
>
> Nysal Jan K.A. (3):
>    powerpc: Add support for 128-bit cmpxchg
>    powerpc: Implement 128-bit cmpxchg fallback
>    powerpc: Enable lbarx/lharx for Power10
>
>   arch/powerpc/Kconfig                   |  11 +++
>   arch/powerpc/include/asm/cmpxchg.h     | 117 +++++++++++++++++++++++++
>   arch/powerpc/platforms/Kconfig.cputype |   5 ++
>   3 files changed, 133 insertions(+)
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

-- 
Regards,
Shivani Nittor


