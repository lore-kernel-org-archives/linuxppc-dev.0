Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6CA606A325
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 06:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A0pPKuGE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfT210l3Qz2xlq;
	Wed, 02 Dec 2026 17:51:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796194297;
	cv=none; b=QHcKU2F+UuNCDEssii+Jt7sjGnUv5zB1BCiJ2T9JXhQysN460F2miXSaeHKO1XEnvcObOG71dIV2UNxvBUeknJjRFsWLd7ZOBCDz122KSY9SDyJAJl0E08PaS0daGASqm++7VUoKab/QhXfFg8ydJpJnhbhoz+5Iwixqe+BZgBQQqFS/xvy8ztupLFsH2NGcAXA9NPD69ok02nAAlaEvXnxXpPhGzPRxJZk4M2puLmeYiPABgyaiqSRS0kCVh+5eq3bfyyb/Sxw37Ub6HxR14IO34mZkZ5SRMHJ7afD5tMVBXjDe8MUjtX76i+eJzMA6jFslub7vHA5ZbyAns0V+nw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796194297; c=relaxed/relaxed;
	bh=ZqKqUWZ0+S1gxYVCpgli05xlhFEYEehnUd2J7Cfi6ps=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=iMkZO9NSjuc3Fm+P4tv3DQV/fMVg0lrI/xql6vnXGJdO/V7Pnlup//Oi27UWOt+caf898md2wa7gqaBYkJA/8F3m1w2zGFDVs680A2ga/qZD/A00Rhz+furFnvcZjGBf8WI/gFW7nZoNoZ8BSSWnlh5eErazYqxy8VDjBlVEFVprHLITMYlxOjnnE4NRiY43ovg3e+mXYKaZ6QBgIr1H1vPrXek48vfOsRk/bZ+Pp7EN80lqyZlyULrd0AdyPk4iWRopLldQBMEqF2P4qQFxLvzulXT3eGwcPfAVNt3eWfaTQoFchl2fSucRLNTwmHpejAKLRq122JlyvIEO6VzbYQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A0pPKuGE; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A0pPKuGE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfT1z5VYCz2xlP
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 17:51:35 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B234vIP3569220;
	Wed, 2 Dec 2026 06:51:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ZqKqUW
	Z0+S1gxYVCpgli05xlhFEYEehnUd2J7Cfi6ps=; b=A0pPKuGEtueKYHzq5t3zvR
	EBUonBv6IqGZBsYK2fEFhCfi0cPGie1xcTGYj4azwg3+gm2td9qqAMB0x/QMLO7i
	9cwr8udY5qSyOWIOcqq1Hh0NzHgNxkK1xBaiG03MxXOQznVdWOIvGOof0Fx6kia4
	zJK1obKcnxu3LC2lkQ4tpupAI4BA0CE88qISsvD+WcFcS0l2sSKp2rrQr7Xmyasp
	wmeFdTDhj0TVTUjkwJ8QOeXrO/pErs3TsMCjh+rkzIYWGi3BhZCQhZ8BIOYVdTKP
	fB683euBn3henCSnf00weGlv5vLl6Gr9guu4sNi3U9za251XWpXB13cWZs2yDYzQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp60f5r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:51:24 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nFhK2799573;
	Wed, 2 Dec 2026 06:51:23 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w3w1t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:51:23 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B26pJkj39452978
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 06:51:19 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C1AD220043;
	Wed,  2 Dec 2026 06:51:19 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 280AD20040;
	Wed,  2 Dec 2026 06:51:16 +0000 (GMT)
Received: from [9.124.209.81] (unknown [9.124.209.81])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 06:51:15 +0000 (GMT)
Message-ID: <f416b460-df8f-4b83-8caa-b80e9ded5e03@linux.ibm.com>
Date: Wed, 2 Dec 2026 12:21:14 +0530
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
Subject: Re: [PATCH] powerpc/trace: Print hcall names instead of opcode
To: Gautam Menghani <gautam@linux.ibm.com>, maddy@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, atrajeev@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201114918.480380-1-gautam@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261201114918.480380-1-gautam@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 3qudGruvoc5hkLz9EwEjR-GLriwFyCUS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNiBTYWx0ZWRfX+VYQDAqDKBr8
 aNJs1fTc24KNkFPSisfD+B6O3mc/jD5gCtId/2Ep+koNugMQl2X6hml975mkQ6c9b6qCzNe+wa6
 nWhaSqza88TyIoglNDq0+hC+i7P+WD0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNiBTYWx0ZWRfX6M3R1kzaUmTQ
 nGG/eakdV+BC1Bn12C55reY6N4O8uLm9tvfsty+I52Zt1/fA60x53Fq9VQUWq5Lpfoj8/rzweWb
 /6vMtv0ifFkj2DPamsUSTmxYrNscLGCplwfZHXt31bP3CANcVt8d+U5TQYiCyrFpFY3v3V2D/qk
 rM5idAJYWbriRr6Uw0DodbSLq7OtBiGaK5cbmUgWovq6OH+J2vaDZvFYD6q4Z/bV0RIv1FW8Wmy
 FrilywcQPEfFmC+JPSy2fIA8cA6qV4I8tCQ6aPPycV2sVOS0PNJT8lNHThh/sgiIjZYoZMMrUIt
 U5Jsism+SqgaUjbc3wEyUA8ckik7N4TBVBbQl5/7DxjEiUkq1dNhaXjLAR8iBjd0uxvYySORg6A
 e+GB/UlXjIR3LbfDN/rJ32xuVqCe82ozloe3nBTmeJlWMVEEASvJQc4N/hUlw3ogG1Oo93cuF3O
 uOpGrtWJJAYr21+XHHQ==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0fbfec cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=YpwTgVVN1qc7p3vuI-sA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: AOT4uLIj7f7bVxh7HuXgwYuqUvhtot6e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020026
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UPPERCASE_75_100,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gautam,

On 12/1/26 5:19 PM, Gautam Menghani wrote:
> The tracepoints for hcall entry/exit currently dump the numeric opcode,
> which is hard to decipher.
> 
>   # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
>   # perf script | head -n 2
>   qemu 909223 [009] 410908.006287: powerpc:hcall_entry: opcode=1136
>   qemu 909223 [009] 410908.006345: powerpc:hcall_entry: opcode=1148
> 
> Introduce a single mapping that can be used by powerpc:hcall_{entry/exit}
> and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.
> 
>   # perf script | head -n 2
>   swapper 0 [054] 921.499724: powerpc:hcall_entry: opcode=H_RTAS
>   swapper 0 [054] 921.499742: powerpc:hcall_exit: opcode=H_RTAS retval=0
> 
> Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
> ---
>   .../powerpc/include/asm/hcall_trace_symbols.h | 205 ++++++++++++++++++
>   arch/powerpc/include/asm/trace.h              |   9 +-
>   arch/powerpc/kvm/trace_hv.h                   | 139 +-----------
>   3 files changed, 214 insertions(+), 139 deletions(-)
>   create mode 100644 arch/powerpc/include/asm/hcall_trace_symbols.h
> 
> diff --git a/arch/powerpc/include/asm/hcall_trace_symbols.h b/arch/powerpc/include/asm/hcall_trace_symbols.h

Since there is no short names here, is below better and less error prone?

#define HCALL_SYMBOL(name)	{ name, #name }

#define HCALL_TRACE_SYMBOLS					\
	HCALL_SYMBOL(H_REMOVE),					\
	HCALL_SYMBOL(H_ENTER),					\
...

> new file mode 100644
> index 000000000000..d1225c0b2026
> --- /dev/null
> +++ b/arch/powerpc/include/asm/hcall_trace_symbols.h
> @@ -0,0 +1,205 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _ASM_POWERPC_HCALL_TRACE_SYMBOLS_H
> +#define _ASM_POWERPC_HCALL_TRACE_SYMBOLS_H
> +
> +#include <asm/hvcall.h>
> +
> +#define hcall_trace_symbols \
> +	{H_REMOVE,			"H_REMOVE"}, \
> +	{H_ENTER,			"H_ENTER"}, \
> +	{H_READ,			"H_READ"}, \
> +	{H_CLEAR_MOD,			"H_CLEAR_MOD"}, \
> +	{H_CLEAR_REF,			"H_CLEAR_REF"}, \
> +	{H_PROTECT,			"H_PROTECT"}, \
> +	{H_GET_TCE,			"H_GET_TCE"}, \
> +	{H_PUT_TCE,			"H_PUT_TCE"}, \
> +	{H_SET_SPRG0,			"H_SET_SPRG0"}, \
> +	{H_SET_DABR,			"H_SET_DABR"}, \
> +	{H_PAGE_INIT,			"H_PAGE_INIT"}, \
> +	{H_SET_ASR,			"H_SET_ASR"}, \
> +	{H_ASR_ON,			"H_ASR_ON"}, \
> +	{H_ASR_OFF,			"H_ASR_OFF"}, \
> +	{H_LOGICAL_CI_LOAD,		"H_LOGICAL_CI_LOAD"}, \
> +	{H_LOGICAL_CI_STORE,		"H_LOGICAL_CI_STORE"}, \
> +	{H_LOGICAL_CACHE_LOAD,		"H_LOGICAL_CACHE_LOAD"}, \
> +	{H_LOGICAL_CACHE_STORE,		"H_LOGICAL_CACHE_STORE"}, \
> +	{H_LOGICAL_ICBI,		"H_LOGICAL_ICBI"}, \
> +	{H_LOGICAL_DCBF,		"H_LOGICAL_DCBF"}, \
> +	{H_GET_TERM_CHAR,		"H_GET_TERM_CHAR"}, \
> +	{H_PUT_TERM_CHAR,		"H_PUT_TERM_CHAR"}, \
> +	{H_REAL_TO_LOGICAL,		"H_REAL_TO_LOGICAL"}, \
> +	{H_HYPERVISOR_DATA,		"H_HYPERVISOR_DATA"}, \
> +	{H_EOI,				"H_EOI"}, \
> +	{H_CPPR,			"H_CPPR"}, \
> +	{H_IPI,				"H_IPI"}, \
> +	{H_IPOLL,			"H_IPOLL"}, \
> +	{H_XIRR,			"H_XIRR"}, \
> +	{H_MIGRATE_DMA,			"H_MIGRATE_DMA"}, \
> +	{H_PERFMON,			"H_PERFMON"}, \
> +	{H_REGISTER_VPA,		"H_REGISTER_VPA"}, \
> +	{H_CEDE,			"H_CEDE"}, \
> +	{H_CONFER,			"H_CONFER"}, \
> +	{H_PROD,			"H_PROD"}, \
> +	{H_GET_PPP,			"H_GET_PPP"}, \
> +	{H_SET_PPP,			"H_SET_PPP"}, \
> +	{H_PURR,			"H_PURR"}, \
> +	{H_PIC,				"H_PIC"}, \
> +	{H_REG_CRQ,			"H_REG_CRQ"}, \
> +	{H_FREE_CRQ,			"H_FREE_CRQ"}, \
> +	{H_VIO_SIGNAL,			"H_VIO_SIGNAL"}, \
> +	{H_SEND_CRQ,			"H_SEND_CRQ"}, \
> +	{H_COPY_RDMA,			"H_COPY_RDMA"}, \
> +	{H_REGISTER_LOGICAL_LAN,	"H_REGISTER_LOGICAL_LAN"}, \
> +	{H_FREE_LOGICAL_LAN,		"H_FREE_LOGICAL_LAN"}, \
> +	{H_ADD_LOGICAL_LAN_BUFFER,	"H_ADD_LOGICAL_LAN_BUFFER"}, \
> +	{H_SEND_LOGICAL_LAN,		"H_SEND_LOGICAL_LAN"}, \
> +	{H_BULK_REMOVE,			"H_BULK_REMOVE"}, \
> +	{H_MULTICAST_CTRL,		"H_MULTICAST_CTRL"}, \
> +	{H_SET_XDABR,			"H_SET_XDABR"}, \
> +	{H_STUFF_TCE,			"H_STUFF_TCE"}, \
> +	{H_PUT_TCE_INDIRECT,		"H_PUT_TCE_INDIRECT"}, \
> +	{H_CHANGE_LOGICAL_LAN_MAC,	"H_CHANGE_LOGICAL_LAN_MAC"}, \
> +	{H_VTERM_PARTNER_INFO,		"H_VTERM_PARTNER_INFO"}, \
> +	{H_REGISTER_VTERM,		"H_REGISTER_VTERM"}, \
> +	{H_FREE_VTERM,			"H_FREE_VTERM"}, \
> +	{H_RESET_EVENTS,		"H_RESET_EVENTS"}, \
> +	{H_ALLOC_RESOURCE,		"H_ALLOC_RESOURCE"}, \
> +	{H_FREE_RESOURCE,		"H_FREE_RESOURCE"}, \
> +	{H_MODIFY_QP,			"H_MODIFY_QP"}, \
> +	{H_QUERY_QP,			"H_QUERY_QP"}, \
> +	{H_REREGISTER_PMR,		"H_REREGISTER_PMR"}, \
> +	{H_REGISTER_SMR,		"H_REGISTER_SMR"}, \
> +	{H_QUERY_MR,			"H_QUERY_MR"}, \
> +	{H_QUERY_MW,			"H_QUERY_MW"}, \
> +	{H_QUERY_HCA,			"H_QUERY_HCA"}, \
> +	{H_QUERY_PORT,			"H_QUERY_PORT"}, \
> +	{H_MODIFY_PORT,			"H_MODIFY_PORT"}, \
> +	{H_DEFINE_AQP1,			"H_DEFINE_AQP1"}, \
> +	{H_GET_TRACE_BUFFER,		"H_GET_TRACE_BUFFER"}, \
> +	{H_DEFINE_AQP0,			"H_DEFINE_AQP0"}, \
> +	{H_RESIZE_MR,			"H_RESIZE_MR"}, \
> +	{H_ATTACH_MCQP,			"H_ATTACH_MCQP"}, \
> +	{H_DETACH_MCQP,			"H_DETACH_MCQP"}, \
> +	{H_CREATE_RPT,			"H_CREATE_RPT"}, \
> +	{H_REMOVE_RPT,			"H_REMOVE_RPT"}, \
> +	{H_REGISTER_RPAGES,		"H_REGISTER_RPAGES"}, \
> +	{H_DISABLE_AND_GET,		"H_DISABLE_AND_GET"}, \
> +	{H_ERROR_DATA,			"H_ERROR_DATA"}, \
> +	{H_GET_HCA_INFO,		"H_GET_HCA_INFO"}, \
> +	{H_GET_PERF_COUNT,		"H_GET_PERF_COUNT"}, \
> +	{H_MANAGE_TRACE,		"H_MANAGE_TRACE"}, \
> +	{H_GET_CPU_CHARACTERISTICS,	"H_GET_CPU_CHARACTERISTICS"}, \
> +	{H_FREE_LOGICAL_LAN_BUFFER,	"H_FREE_LOGICAL_LAN_BUFFER"}, \
> +	{H_POLL_PENDING,		"H_POLL_PENDING"}, \
> +	{H_QUERY_INT_STATE,		"H_QUERY_INT_STATE"}, \
> +	{H_ILLAN_ATTRIBUTES,		"H_ILLAN_ATTRIBUTES"}, \
> +	{H_ADD_LOGICAL_LAN_BUFFERS,	"H_ADD_LOGICAL_LAN_BUFFERS"}, \
> +	{H_MODIFY_HEA_QP,		"H_MODIFY_HEA_QP"}, \
> +	{H_QUERY_HEA_QP,		"H_QUERY_HEA_QP"}, \
> +	{H_QUERY_HEA,			"H_QUERY_HEA"}, \
> +	{H_QUERY_HEA_PORT,		"H_QUERY_HEA_PORT"}, \
> +	{H_MODIFY_HEA_PORT,		"H_MODIFY_HEA_PORT"}, \
> +	{H_REG_BCMC,			"H_REG_BCMC"}, \
> +	{H_DEREG_BCMC,			"H_DEREG_BCMC"}, \
> +	{H_REGISTER_HEA_RPAGES,		"H_REGISTER_HEA_RPAGES"}, \
> +	{H_DISABLE_AND_GET_HEA,		"H_DISABLE_AND_GET_HEA"}, \
> +	{H_GET_HEA_INFO,		"H_GET_HEA_INFO"}, \
> +	{H_ALLOC_HEA_RESOURCE,		"H_ALLOC_HEA_RESOURCE"}, \
> +	{H_ADD_CONN,			"H_ADD_CONN"}, \
> +	{H_DEL_CONN,			"H_DEL_CONN"}, \
> +	{H_JOIN,			"H_JOIN"}, \
> +	{H_VASI_SIGNAL,			"H_VASI_SIGNAL"}, \
> +	{H_VASI_STATE,			"H_VASI_STATE"}, \
> +	{H_VIOCTL,			"H_VIOCTL"}, \
> +	{H_ENABLE_CRQ,			"H_ENABLE_CRQ"}, \
> +	{H_GET_EM_PARMS,		"H_GET_EM_PARMS"}, \
> +	{H_SET_MPP,			"H_SET_MPP"}, \
> +	{H_GET_MPP,			"H_GET_MPP"}, \
> +	{H_REG_SUB_CRQ,			"H_REG_SUB_CRQ"}, \
> +	{H_FREE_SUB_CRQ,		"H_FREE_SUB_CRQ"}, \
> +	{H_SEND_SUB_CRQ,		"H_SEND_SUB_CRQ"}, \
> +	{H_SEND_SUB_CRQ_INDIRECT,	"H_SEND_SUB_CRQ_INDIRECT"}, \
> +	{H_HOME_NODE_ASSOCIATIVITY,	"H_HOME_NODE_ASSOCIATIVITY"}, \
> +	{H_BEST_ENERGY,			"H_BEST_ENERGY"}, \
> +	{H_XIRR_X,			"H_XIRR_X"}, \
> +	{H_RANDOM,			"H_RANDOM"}, \
> +	{H_COP,				"H_COP"}, \
> +	{H_GET_MPP_X,			"H_GET_MPP_X"}, \
> +	{H_SET_MODE,			"H_SET_MODE"}, \
> +	{H_BLOCK_REMOVE,		"H_BLOCK_REMOVE"}, \
> +	{H_CLEAR_HPT,			"H_CLEAR_HPT"}, \
> +	{H_REQUEST_VMC,			"H_REQUEST_VMC"}, \
> +	{H_RESIZE_HPT_PREPARE,		"H_RESIZE_HPT_PREPARE"}, \
> +	{H_RESIZE_HPT_COMMIT,		"H_RESIZE_HPT_COMMIT"}, \
> +	{H_REGISTER_PROC_TBL,		"H_REGISTER_PROC_TBL"}, \
> +	{H_SIGNAL_SYS_RESET,		"H_SIGNAL_SYS_RESET"}, \
> +	{H_ALLOCATE_VAS_WINDOW,		"H_ALLOCATE_VAS_WINDOW"}, \
> +	{H_MODIFY_VAS_WINDOW,		"H_MODIFY_VAS_WINDOW"}, \
> +	{H_DEALLOCATE_VAS_WINDOW,	"H_DEALLOCATE_VAS_WINDOW"}, \
> +	{H_QUERY_VAS_WINDOW,		"H_QUERY_VAS_WINDOW"}, \
> +	{H_QUERY_VAS_CAPABILITIES,	"H_QUERY_VAS_CAPABILITIES"}, \
> +	{H_QUERY_NX_CAPABILITIES,	"H_QUERY_NX_CAPABILITIES"}, \
> +	{H_GET_NX_FAULT,		"H_GET_NX_FAULT"}, \
> +	{H_INT_GET_SOURCE_INFO,		"H_INT_GET_SOURCE_INFO"}, \
> +	{H_INT_SET_SOURCE_CONFIG,	"H_INT_SET_SOURCE_CONFIG"}, \
> +	{H_INT_GET_SOURCE_CONFIG,	"H_INT_GET_SOURCE_CONFIG"}, \
> +	{H_INT_GET_QUEUE_INFO,		"H_INT_GET_QUEUE_INFO"}, \
> +	{H_INT_SET_QUEUE_CONFIG,	"H_INT_SET_QUEUE_CONFIG"}, \
> +	{H_INT_GET_QUEUE_CONFIG,	"H_INT_GET_QUEUE_CONFIG"}, \
> +	{H_INT_SET_OS_REPORTING_LINE,	"H_INT_SET_OS_REPORTING_LINE"}, \
> +	{H_INT_GET_OS_REPORTING_LINE,	"H_INT_GET_OS_REPORTING_LINE"}, \
> +	{H_INT_ESB,			"H_INT_ESB"}, \
> +	{H_INT_SYNC,			"H_INT_SYNC"}, \
> +	{H_INT_RESET,			"H_INT_RESET"}, \
> +	{H_SCM_READ_METADATA,		"H_SCM_READ_METADATA"}, \
> +	{H_SCM_WRITE_METADATA,		"H_SCM_WRITE_METADATA"}, \
> +	{H_SCM_BIND_MEM,		"H_SCM_BIND_MEM"}, \
> +	{H_SCM_UNBIND_MEM,		"H_SCM_UNBIND_MEM"}, \
> +	{H_SCM_QUERY_BLOCK_MEM_BINDING,	"H_SCM_QUERY_BLOCK_MEM_BINDING"}, \
> +	{H_SCM_QUERY_LOGICAL_MEM_BINDING,	"H_SCM_QUERY_LOGICAL_MEM_BINDING"}, \
> +	{H_SCM_UNBIND_ALL,		"H_SCM_UNBIND_ALL"}, \
> +	{H_SCM_HEALTH,			"H_SCM_HEALTH"}, \
> +	{H_SCM_PERFORMANCE_STATS,	"H_SCM_PERFORMANCE_STATS"}, \
> +	{H_PKS_GET_CONFIG,		"H_PKS_GET_CONFIG"}, \
> +	{H_PKS_SET_PASSWORD,		"H_PKS_SET_PASSWORD"}, \
> +	{H_PKS_GEN_PASSWORD,		"H_PKS_GEN_PASSWORD"}, \
> +	{H_PKS_WRITE_OBJECT,		"H_PKS_WRITE_OBJECT"}, \
> +	{H_PKS_GEN_KEY,			"H_PKS_GEN_KEY"}, \
> +	{H_PKS_READ_OBJECT,		"H_PKS_READ_OBJECT"}, \
> +	{H_PKS_REMOVE_OBJECT,		"H_PKS_REMOVE_OBJECT"}, \
> +	{H_PKS_CONFIRM_OBJECT_FLUSHED,	"H_PKS_CONFIRM_OBJECT_FLUSHED"}, \
> +	{H_RPT_INVALIDATE,		"H_RPT_INVALIDATE"}, \
> +	{H_SCM_FLUSH,			"H_SCM_FLUSH"}, \
> +	{H_GET_ENERGY_SCALE_INFO,	"H_GET_ENERGY_SCALE_INFO"}, \
> +	{H_PKS_SIGNED_UPDATE,		"H_PKS_SIGNED_UPDATE"}, \
> +	{H_HTM,				"H_HTM"}, \
> +	{H_WATCHDOG,			"H_WATCHDOG"}, \
> +	{H_GUEST_GET_CAPABILITIES,	"H_GUEST_GET_CAPABILITIES"}, \
> +	{H_GUEST_SET_CAPABILITIES,	"H_GUEST_SET_CAPABILITIES"}, \
> +	{H_GUEST_CREATE,		"H_GUEST_CREATE"}, \
> +	{H_GUEST_CREATE_VCPU,		"H_GUEST_CREATE_VCPU"}, \
> +	{H_GUEST_GET_STATE,		"H_GUEST_GET_STATE"}, \
> +	{H_GUEST_SET_STATE,		"H_GUEST_SET_STATE"}, \
> +	{H_GUEST_RUN_VCPU,		"H_GUEST_RUN_VCPU"}, \
> +	{H_GUEST_COPY_MEMORY,		"H_GUEST_COPY_MEMORY"}, \
> +	{H_GUEST_DELETE,		"H_GUEST_DELETE"}, \
> +	{H_PKS_WRAP_OBJECT,		"H_PKS_WRAP_OBJECT"}, \
> +	{H_PKS_UNWRAP_OBJECT,		"H_PKS_UNWRAP_OBJECT"}, \
> +	{H_SVM_PAGE_IN,			"H_SVM_PAGE_IN"}, \
> +	{H_SVM_PAGE_OUT,		"H_SVM_PAGE_OUT"}, \
> +	{H_SVM_INIT_START,		"H_SVM_INIT_START"}, \
> +	{H_SVM_INIT_DONE,		"H_SVM_INIT_DONE"}, \
> +	{H_SVM_INIT_ABORT,		"H_SVM_INIT_ABORT"}, \
> +	{H_RTAS,			"H_RTAS"}, \
> +	{H_LOGICAL_MEMOP,		"H_LOGICAL_MEMOP"}, \
> +	{H_CAS,				"H_CAS"}, \
> +	{H_UPDATE_DT,			"H_UPDATE_DT"}, \
> +	{H_GET_24X7_CATALOG_PAGE,	"H_GET_24X7_CATALOG_PAGE"}, \
> +	{H_GET_24X7_DATA,		"H_GET_24X7_DATA"}, \
> +	{H_GET_PERF_COUNTER_INFO,	"H_GET_PERF_COUNTER_INFO"}, \
> +	{H_SET_PARTITION_TABLE,		"H_SET_PARTITION_TABLE"}, \
> +	{H_ENTER_NESTED,		"H_ENTER_NESTED"}, \
> +	{H_TLB_INVALIDATE,		"H_TLB_INVALIDATE"}, \
> +	{H_COPY_TOFROM_GUEST,		"H_COPY_TOFROM_GUEST"}
> +
> +#endif /* _ASM_POWERPC_HCALL_TRACE_SYMBOLS_H */
> diff --git a/arch/powerpc/include/asm/trace.h b/arch/powerpc/include/asm/trace.h
> index a7b69b25296b..303e2c3255c0 100644
> --- a/arch/powerpc/include/asm/trace.h
> +++ b/arch/powerpc/include/asm/trace.h
> @@ -71,6 +71,8 @@ DEFINE_EVENT(ppc64_interrupt_class, doorbell_exit,
>   #endif
>   
>   #ifdef CONFIG_PPC_PSERIES
> +#include <asm/hcall_trace_symbols.h>
> +
>   extern int hcall_tracepoint_regfunc(void);
>   extern void hcall_tracepoint_unregfunc(void);
>   
> @@ -90,7 +92,8 @@ TRACE_EVENT_FN_COND(hcall_entry,
>   		__entry->opcode = opcode;
>   	),
>   
> -	TP_printk("opcode=%lu", __entry->opcode),
> +	TP_printk("opcode=%s",
> +		  __print_symbolic(__entry->opcode, hcall_trace_symbols)),
>   
>   	hcall_tracepoint_regfunc, hcall_tracepoint_unregfunc
>   );
> @@ -113,7 +116,9 @@ TRACE_EVENT_FN_COND(hcall_exit,
>   		__entry->retval = retval;
>   	),
>   
> -	TP_printk("opcode=%lu retval=%ld", __entry->opcode, __entry->retval),
> +	TP_printk("opcode=%s retval=%ld",
> +		  __print_symbolic(__entry->opcode, hcall_trace_symbols),
> +		  __entry->retval),
>   
>   	hcall_tracepoint_regfunc, hcall_tracepoint_unregfunc
>   );
> diff --git a/arch/powerpc/kvm/trace_hv.h b/arch/powerpc/kvm/trace_hv.h
> index 35fccaa575cc..68b6beae6fc2 100644
> --- a/arch/powerpc/kvm/trace_hv.h
> +++ b/arch/powerpc/kvm/trace_hv.h
> @@ -5,147 +5,12 @@
>   #include <linux/tracepoint.h>
>   #include "trace_book3s.h"
>   #include <asm/hvcall.h>
> +#include <asm/hcall_trace_symbols.h>
>   #include <asm/kvm_asm.h>
>   
>   #undef TRACE_SYSTEM
>   #define TRACE_SYSTEM kvm_hv
>   
> -#define kvm_trace_symbol_hcall \
> -	{H_REMOVE,			"H_REMOVE"}, \
> -	{H_ENTER,			"H_ENTER"}, \
> -	{H_READ,			"H_READ"}, \
> -	{H_CLEAR_MOD,			"H_CLEAR_MOD"}, \
> -	{H_CLEAR_REF,			"H_CLEAR_REF"}, \
> -	{H_PROTECT,			"H_PROTECT"}, \
> -	{H_GET_TCE,			"H_GET_TCE"}, \
> -	{H_PUT_TCE,			"H_PUT_TCE"}, \
> -	{H_SET_SPRG0,			"H_SET_SPRG0"}, \
> -	{H_SET_DABR,			"H_SET_DABR"}, \
> -	{H_PAGE_INIT,			"H_PAGE_INIT"}, \
> -	{H_SET_ASR,			"H_SET_ASR"}, \
> -	{H_ASR_ON,			"H_ASR_ON"}, \
> -	{H_ASR_OFF,			"H_ASR_OFF"}, \
> -	{H_LOGICAL_CI_LOAD,		"H_LOGICAL_CI_LOAD"}, \
> -	{H_LOGICAL_CI_STORE,		"H_LOGICAL_CI_STORE"}, \
> -	{H_LOGICAL_CACHE_LOAD,		"H_LOGICAL_CACHE_LOAD"}, \
> -	{H_LOGICAL_CACHE_STORE,		"H_LOGICAL_CACHE_STORE"}, \
> -	{H_LOGICAL_ICBI,		"H_LOGICAL_ICBI"}, \
> -	{H_LOGICAL_DCBF,		"H_LOGICAL_DCBF"}, \
> -	{H_GET_TERM_CHAR,		"H_GET_TERM_CHAR"}, \
> -	{H_PUT_TERM_CHAR,		"H_PUT_TERM_CHAR"}, \
> -	{H_REAL_TO_LOGICAL,		"H_REAL_TO_LOGICAL"}, \
> -	{H_HYPERVISOR_DATA,		"H_HYPERVISOR_DATA"}, \
> -	{H_EOI,				"H_EOI"}, \
> -	{H_CPPR,			"H_CPPR"}, \
> -	{H_IPI,				"H_IPI"}, \
> -	{H_IPOLL,			"H_IPOLL"}, \
> -	{H_XIRR,			"H_XIRR"}, \
> -	{H_PERFMON,			"H_PERFMON"}, \
> -	{H_MIGRATE_DMA,			"H_MIGRATE_DMA"}, \
> -	{H_REGISTER_VPA,		"H_REGISTER_VPA"}, \
> -	{H_CEDE,			"H_CEDE"}, \
> -	{H_CONFER,			"H_CONFER"}, \
> -	{H_PROD,			"H_PROD"}, \
> -	{H_GET_PPP,			"H_GET_PPP"}, \
> -	{H_SET_PPP,			"H_SET_PPP"}, \
> -	{H_PURR,			"H_PURR"}, \
> -	{H_PIC,				"H_PIC"}, \
> -	{H_REG_CRQ,			"H_REG_CRQ"}, \
> -	{H_FREE_CRQ,			"H_FREE_CRQ"}, \
> -	{H_VIO_SIGNAL,			"H_VIO_SIGNAL"}, \
> -	{H_SEND_CRQ,			"H_SEND_CRQ"}, \
> -	{H_COPY_RDMA,			"H_COPY_RDMA"}, \
> -	{H_REGISTER_LOGICAL_LAN,	"H_REGISTER_LOGICAL_LAN"}, \
> -	{H_FREE_LOGICAL_LAN,		"H_FREE_LOGICAL_LAN"}, \
> -	{H_ADD_LOGICAL_LAN_BUFFER,	"H_ADD_LOGICAL_LAN_BUFFER"}, \
> -	{H_SEND_LOGICAL_LAN,		"H_SEND_LOGICAL_LAN"}, \
> -	{H_BULK_REMOVE,			"H_BULK_REMOVE"}, \
> -	{H_MULTICAST_CTRL,		"H_MULTICAST_CTRL"}, \
> -	{H_SET_XDABR,			"H_SET_XDABR"}, \
> -	{H_STUFF_TCE,			"H_STUFF_TCE"}, \
> -	{H_PUT_TCE_INDIRECT,		"H_PUT_TCE_INDIRECT"}, \
> -	{H_CHANGE_LOGICAL_LAN_MAC,	"H_CHANGE_LOGICAL_LAN_MAC"}, \
> -	{H_VTERM_PARTNER_INFO,		"H_VTERM_PARTNER_INFO"}, \
> -	{H_REGISTER_VTERM,		"H_REGISTER_VTERM"}, \
> -	{H_FREE_VTERM,			"H_FREE_VTERM"}, \
> -	{H_RESET_EVENTS,		"H_RESET_EVENTS"}, \
> -	{H_ALLOC_RESOURCE,		"H_ALLOC_RESOURCE"}, \
> -	{H_FREE_RESOURCE,		"H_FREE_RESOURCE"}, \
> -	{H_MODIFY_QP,			"H_MODIFY_QP"}, \
> -	{H_QUERY_QP,			"H_QUERY_QP"}, \
> -	{H_REREGISTER_PMR,		"H_REREGISTER_PMR"}, \
> -	{H_REGISTER_SMR,		"H_REGISTER_SMR"}, \
> -	{H_QUERY_MR,			"H_QUERY_MR"}, \
> -	{H_QUERY_MW,			"H_QUERY_MW"}, \
> -	{H_QUERY_HCA,			"H_QUERY_HCA"}, \
> -	{H_QUERY_PORT,			"H_QUERY_PORT"}, \
> -	{H_MODIFY_PORT,			"H_MODIFY_PORT"}, \
> -	{H_DEFINE_AQP1,			"H_DEFINE_AQP1"}, \
> -	{H_GET_TRACE_BUFFER,		"H_GET_TRACE_BUFFER"}, \
> -	{H_DEFINE_AQP0,			"H_DEFINE_AQP0"}, \
> -	{H_RESIZE_MR,			"H_RESIZE_MR"}, \
> -	{H_ATTACH_MCQP,			"H_ATTACH_MCQP"}, \
> -	{H_DETACH_MCQP,			"H_DETACH_MCQP"}, \
> -	{H_CREATE_RPT,			"H_CREATE_RPT"}, \
> -	{H_REMOVE_RPT,			"H_REMOVE_RPT"}, \
> -	{H_REGISTER_RPAGES,		"H_REGISTER_RPAGES"}, \
> -	{H_DISABLE_AND_GET,		"H_DISABLE_AND_GET"}, \
> -	{H_ERROR_DATA,			"H_ERROR_DATA"}, \
> -	{H_GET_HCA_INFO,		"H_GET_HCA_INFO"}, \
> -	{H_GET_PERF_COUNT,		"H_GET_PERF_COUNT"}, \
> -	{H_MANAGE_TRACE,		"H_MANAGE_TRACE"}, \
> -	{H_GET_CPU_CHARACTERISTICS,	"H_GET_CPU_CHARACTERISTICS"}, \
> -	{H_FREE_LOGICAL_LAN_BUFFER,	"H_FREE_LOGICAL_LAN_BUFFER"}, \
> -	{H_QUERY_INT_STATE,		"H_QUERY_INT_STATE"}, \
> -	{H_POLL_PENDING,		"H_POLL_PENDING"}, \
> -	{H_ILLAN_ATTRIBUTES,		"H_ILLAN_ATTRIBUTES"}, \
> -	{H_MODIFY_HEA_QP,		"H_MODIFY_HEA_QP"}, \
> -	{H_QUERY_HEA_QP,		"H_QUERY_HEA_QP"}, \
> -	{H_QUERY_HEA,			"H_QUERY_HEA"}, \
> -	{H_QUERY_HEA_PORT,		"H_QUERY_HEA_PORT"}, \
> -	{H_MODIFY_HEA_PORT,		"H_MODIFY_HEA_PORT"}, \
> -	{H_REG_BCMC,			"H_REG_BCMC"}, \
> -	{H_DEREG_BCMC,			"H_DEREG_BCMC"}, \
> -	{H_REGISTER_HEA_RPAGES,		"H_REGISTER_HEA_RPAGES"}, \
> -	{H_DISABLE_AND_GET_HEA,		"H_DISABLE_AND_GET_HEA"}, \
> -	{H_GET_HEA_INFO,		"H_GET_HEA_INFO"}, \
> -	{H_ALLOC_HEA_RESOURCE,		"H_ALLOC_HEA_RESOURCE"}, \
> -	{H_ADD_CONN,			"H_ADD_CONN"}, \
> -	{H_DEL_CONN,			"H_DEL_CONN"}, \
> -	{H_JOIN,			"H_JOIN"}, \
> -	{H_VASI_STATE,			"H_VASI_STATE"}, \
> -	{H_ENABLE_CRQ,			"H_ENABLE_CRQ"}, \
> -	{H_GET_EM_PARMS,		"H_GET_EM_PARMS"}, \
> -	{H_GET_ENERGY_SCALE_INFO,	"H_GET_ENERGY_SCALE_INFO"}, \
> -	{H_SET_MPP,			"H_SET_MPP"}, \
> -	{H_GET_MPP,			"H_GET_MPP"}, \
> -	{H_HOME_NODE_ASSOCIATIVITY,	"H_HOME_NODE_ASSOCIATIVITY"}, \
> -	{H_BEST_ENERGY,			"H_BEST_ENERGY"}, \
> -	{H_XIRR_X,			"H_XIRR_X"}, \
> -	{H_RANDOM,			"H_RANDOM"}, \
> -	{H_COP,				"H_COP"}, \
> -	{H_GET_MPP_X,			"H_GET_MPP_X"}, \
> -	{H_SET_MODE,			"H_SET_MODE"}, \
> -	{H_REGISTER_PROC_TBL,		"H_REGISTER_PROC_TBL"}, \
> -	{H_QUERY_VAS_CAPABILITIES,	"H_QUERY_VAS_CAPABILITIES"}, \
> -	{H_INT_GET_SOURCE_INFO,		"H_INT_GET_SOURCE_INFO"}, \
> -	{H_INT_SET_SOURCE_CONFIG,	"H_INT_SET_SOURCE_CONFIG"}, \
> -	{H_INT_GET_QUEUE_INFO,		"H_INT_GET_QUEUE_INFO"}, \
> -	{H_INT_SET_QUEUE_CONFIG,	"H_INT_SET_QUEUE_CONFIG"}, \
> -	{H_INT_ESB,			"H_INT_ESB"}, \
> -	{H_INT_RESET,			"H_INT_RESET"}, \
> -	{H_RPT_INVALIDATE,		"H_RPT_INVALIDATE"}, \
> -	{H_RTAS,			"H_RTAS"}, \
> -	{H_LOGICAL_MEMOP,		"H_LOGICAL_MEMOP"}, \
> -	{H_CAS,				"H_CAS"}, \
> -	{H_UPDATE_DT,			"H_UPDATE_DT"}, \
> -	{H_GET_PERF_COUNTER_INFO,	"H_GET_PERF_COUNTER_INFO"}, \
> -	{H_SET_PARTITION_TABLE,		"H_SET_PARTITION_TABLE"}, \
> -	{H_ENTER_NESTED,		"H_ENTER_NESTED"}, \
> -	{H_TLB_INVALIDATE,		"H_TLB_INVALIDATE"}, \
> -	{H_COPY_TOFROM_GUEST,		"H_COPY_TOFROM_GUEST"}
> -
> -
>   #define kvm_trace_symbol_kvmret \
>   	{RESUME_GUEST,			"RESUME_GUEST"}, \
>   	{RESUME_GUEST_NV,		"RESUME_GUEST_NV"}, \
> @@ -374,7 +239,7 @@ TRACE_EVENT(kvm_hcall_enter,
>   
>   	TP_printk("VCPU %d: hcall=%s GPR4-7=0x%lx,0x%lx,0x%lx,0x%lx",
>   		   __entry->vcpu_id,
> -		   __print_symbolic(__entry->req, kvm_trace_symbol_hcall),
> +		   __print_symbolic(__entry->req, hcall_trace_symbols),
>   		   __entry->gpr4, __entry->gpr5, __entry->gpr6, __entry->gpr7)
>   );
>   


