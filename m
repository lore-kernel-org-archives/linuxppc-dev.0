Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87959606A321
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 08:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MCZPhQH0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZhK0bmKz2yqx;
	Mon, 07 Dec 2026 19:17:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796631425;
	cv=none; b=frXjnU7BsvxK1WW71izhIgYRSHdpNctWy+Q+SRcLZde00JRPWE4dLis3DN8wCrUtp5FMMfSpAAMx6UYUOTcBFxnRE4QayQ3/lhf0trkPXZJFsTpPWRfFsvOJ4DUdArVh2y24+3B3SwuIPsO18VPqumFRehQAM55491PiG9GdFAquWiN1rQ9v6sysCLiTG2Nsqy2olV9SSP40QtY7+lfX/gz8sNa4Vdh7wlRk6MJZ9rgh4rWeYTYuJj/gOlfp65VCF7wkxc7ZZIlbOvm5iGQYMIDgJ9NSGTQ/6HuTuy21omRzGMlj1OAipHXvsnOb8NAujlIjWDVJveW5MRZGEdRuNA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796631425; c=relaxed/relaxed;
	bh=P9C90PFkRWahNi6bbYfgz4r2uTL3ip+Do0SGaejlUgg=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=htxEq26vG9tZuaPs+lEXZz7u87zJLZK7Qxkz9UlyIakyyQQ5IGZl+varuwWGPmZyu/ml2jpFC+oKko58oUp0gUMmr+pxsdNk0weOV4HUl9s9e+wj8oQUH6itwWTANjuGOPWbZRjQ1uxtXM1MGboShGbmgnk3yopBtX9ob242GtVZPhvygGeHtZEEGCrkO67V8g9kvgpQhaiR2xLcSpZtFYjZcne1VVzE+yLXrBZcMDgIak/OWKlJU87x6Rnd8vKnkVBltNHPULTt03eQcurW1UwWRMA70CajL/fuGEL+ame3izEkjp2yk8lqqi1zcWPZ5rLCoKKtb4agpQlFUpKTHw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MCZPhQH0; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MCZPhQH0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZhJ05G6z2yDm
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 19:17:03 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770NNB209614;
	Mon, 7 Dec 2026 08:16:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=P9C90P
	FkRWahNi6bbYfgz4r2uTL3ip+Do0SGaejlUgg=; b=MCZPhQH0u7Rqq0AduAskAd
	tzTkopjqspUHCW2XzNS1vsn6GLJdCBeaW5jdHG9jCK50PG6cbFtlQ8Fkvh9gusSO
	NlbOOOxnEOkrMoGmdG+uRq00eNjJcxU8Pij9gaFNGID8Zcdt8xb7S9Tf4wTlxkAF
	70tchLuV7kQ+/jzPi3szNu5cq7mjJu6hwhjHGg5YrjpEfMs7UiZ0nv44J/1dBAA1
	hFFL7Uv125bR50nGeF5ilyvWNgYIbvvV4seHlX7slFCPKQIaJb4NirFENMrDtdi3
	AJGT2l/TY3u4YjnCdvQn5/hpzTJapKdwf1T0YfvLt5er/IpFXNpRGFrixc/dr8pQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7cyw7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:16:52 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nMMw3554359;
	Mon, 7 Dec 2026 08:16:52 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk4a36-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:16:52 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B78GoXo58327312
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 08:16:51 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BACCE5806A;
	Mon,  7 Dec 2026 08:16:50 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4994C58068;
	Mon,  7 Dec 2026 08:16:46 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.213.170])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 08:16:45 +0000 (GMT)
Content-Type: text/plain;
	charset=utf-8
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH v2] powerpc/trace: Print hcall names instead of opcode
From: Athira Rajeev <atrajeev@linux.ibm.com>
In-Reply-To: <20261203133921.1080661-1-gautam@linux.ibm.com>
Date: Mon, 7 Dec 2026 13:00:57 +0530
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <475D1358-38C5-401C-B68F-7CE5568CACA7@linux.ibm.com>
References: <20261203133921.1080661-1-gautam@linux.ibm.com>
To: Gautam Menghani <gautam@linux.ibm.com>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXzor4q/2DP4e3
 51aIeGxsBmp0qDCxIcwdl1as11/ORHRCk1l5J+wkfljLjytsI2Oi3iZPZ2U15xXXJ+XL1+AFuS/
 Yfr9p//oYgK2y8t2lM82whRKJGuSvZsUv71OE94D++BqZY5+pHwHmgvIbq7M/3hDWY/Zu4wZwNu
 Dq79hPkQ+azooXkT9wG+s2+eWgbUbbmz7NdwWNH3e8lmiKGh2msAXb8Gt7/CZWAmbf9+ZhKUyWe
 V7qUyxngE3mTaRIzTzq9E1J36B3LSTeHlqBWuQCPlhOmdTgsoMp+2JFGVJC1Vr5XiROmFMxC4lS
 VgS/y8QEuBYzyz5ork0z8U1tRx+Tlt1K0Q4O/d44/+1bJnkE5c79lPZXYSHrGCOydyKA+K/OWur
 1wkvWm8RHmQaPEoggoKDA5s9ea5JovJHYda5/K2kINm6B0kzSs4kMDMPNFS7uASaQSe0JCPzTaO
 3Y5B26E00kdswSqekuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX3BX30QpCEmxy
 xpOkifTN0amWze5p+pd/KKYdZxA99+/9d0dMxQsus6S+b+LRnStiHY6F+ERXGOsIu5IRm8Q1hOp
 4cBzlyIxRUdf9qrFbSbzUTbjhEW1pDk=
X-Proofpoint-GUID: tNNMK2r9ZRTdlVeYsDi5WeJapC6jlWMI
X-Proofpoint-ORIG-GUID: ReT0qZuTchGEulGcUk357Pck6QuzL4GJ
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b166b75 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=mxeaDXhdVkarOkAMIpEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UPPERCASE_75_100 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 3 Dec 2026, at 7:09=E2=80=AFPM, Gautam Menghani =
<gautam@linux.ibm.com> wrote:
>=20
> The tracepoints for hcall entry/exit currently dump the numeric =
opcode,
> which is hard to decipher.
>=20
> # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
> # perf script | head -n 2
> qemu 909223 [009] 410908.006287: powerpc:hcall_entry: opcode=3D1136
> qemu 909223 [009] 410908.006345: powerpc:hcall_entry: opcode=3D1148
>=20
> Introduce a single mapping that can be used by =
powerpc:hcall_{entry/exit}
> and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.
>=20
> # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
> # perf script | head -n 2
> swapper 0 [054] 921.499724: powerpc:hcall_entry: opcode=3DH_RTAS
> swapper 0 [054] 921.499742: powerpc:hcall_exit: opcode=3DH_RTAS =
retval=3D0
>=20
> Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>

Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>

Thanks
Athira
> ---
> v2:
> 1. Use a macro with stringify preprocessor directive (Shrikanth)
>=20
> .../powerpc/include/asm/hcall_trace_symbols.h | 207 ++++++++++++++++++
> arch/powerpc/include/asm/trace.h              |   9 +-
> arch/powerpc/kvm/trace_hv.h                   | 139 +-----------
> 3 files changed, 216 insertions(+), 139 deletions(-)
> create mode 100644 arch/powerpc/include/asm/hcall_trace_symbols.h
>=20
> diff --git a/arch/powerpc/include/asm/hcall_trace_symbols.h =
b/arch/powerpc/include/asm/hcall_trace_symbols.h
> new file mode 100644
> index 000000000000..b60d8a7724b5
> --- /dev/null
> +++ b/arch/powerpc/include/asm/hcall_trace_symbols.h
> @@ -0,0 +1,207 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _ASM_POWERPC_HCALL_TRACE_SYMBOLS_H
> +#define _ASM_POWERPC_HCALL_TRACE_SYMBOLS_H
> +
> +#include <asm/hvcall.h>
> +
> +#define HCALL_SYMBOL(name) { name, #name }
> +
> +#define HCALL_TRACE_SYMBOLS \
> + HCALL_SYMBOL(H_REMOVE), \
> + HCALL_SYMBOL(H_ENTER), \
> + HCALL_SYMBOL(H_READ), \
> + HCALL_SYMBOL(H_CLEAR_MOD), \
> + HCALL_SYMBOL(H_CLEAR_REF), \
> + HCALL_SYMBOL(H_PROTECT), \
> + HCALL_SYMBOL(H_GET_TCE), \
> + HCALL_SYMBOL(H_PUT_TCE), \
> + HCALL_SYMBOL(H_SET_SPRG0), \
> + HCALL_SYMBOL(H_SET_DABR), \
> + HCALL_SYMBOL(H_PAGE_INIT), \
> + HCALL_SYMBOL(H_SET_ASR), \
> + HCALL_SYMBOL(H_ASR_ON), \
> + HCALL_SYMBOL(H_ASR_OFF), \
> + HCALL_SYMBOL(H_LOGICAL_CI_LOAD), \
> + HCALL_SYMBOL(H_LOGICAL_CI_STORE), \
> + HCALL_SYMBOL(H_LOGICAL_CACHE_LOAD), \
> + HCALL_SYMBOL(H_LOGICAL_CACHE_STORE), \
> + HCALL_SYMBOL(H_LOGICAL_ICBI), \
> + HCALL_SYMBOL(H_LOGICAL_DCBF), \
> + HCALL_SYMBOL(H_GET_TERM_CHAR), \
> + HCALL_SYMBOL(H_PUT_TERM_CHAR), \
> + HCALL_SYMBOL(H_REAL_TO_LOGICAL), \
> + HCALL_SYMBOL(H_HYPERVISOR_DATA), \
> + HCALL_SYMBOL(H_EOI), \
> + HCALL_SYMBOL(H_CPPR), \
> + HCALL_SYMBOL(H_IPI), \
> + HCALL_SYMBOL(H_IPOLL), \
> + HCALL_SYMBOL(H_XIRR), \
> + HCALL_SYMBOL(H_MIGRATE_DMA), \
> + HCALL_SYMBOL(H_PERFMON), \
> + HCALL_SYMBOL(H_REGISTER_VPA), \
> + HCALL_SYMBOL(H_CEDE), \
> + HCALL_SYMBOL(H_CONFER), \
> + HCALL_SYMBOL(H_PROD), \
> + HCALL_SYMBOL(H_GET_PPP), \
> + HCALL_SYMBOL(H_SET_PPP), \
> + HCALL_SYMBOL(H_PURR), \
> + HCALL_SYMBOL(H_PIC), \
> + HCALL_SYMBOL(H_REG_CRQ), \
> + HCALL_SYMBOL(H_FREE_CRQ), \
> + HCALL_SYMBOL(H_VIO_SIGNAL), \
> + HCALL_SYMBOL(H_SEND_CRQ), \
> + HCALL_SYMBOL(H_COPY_RDMA), \
> + HCALL_SYMBOL(H_REGISTER_LOGICAL_LAN), \
> + HCALL_SYMBOL(H_FREE_LOGICAL_LAN), \
> + HCALL_SYMBOL(H_ADD_LOGICAL_LAN_BUFFER), \
> + HCALL_SYMBOL(H_SEND_LOGICAL_LAN), \
> + HCALL_SYMBOL(H_BULK_REMOVE), \
> + HCALL_SYMBOL(H_MULTICAST_CTRL), \
> + HCALL_SYMBOL(H_SET_XDABR), \
> + HCALL_SYMBOL(H_STUFF_TCE), \
> + HCALL_SYMBOL(H_PUT_TCE_INDIRECT), \
> + HCALL_SYMBOL(H_CHANGE_LOGICAL_LAN_MAC), \
> + HCALL_SYMBOL(H_VTERM_PARTNER_INFO), \
> + HCALL_SYMBOL(H_REGISTER_VTERM), \
> + HCALL_SYMBOL(H_FREE_VTERM), \
> + HCALL_SYMBOL(H_RESET_EVENTS), \
> + HCALL_SYMBOL(H_ALLOC_RESOURCE), \
> + HCALL_SYMBOL(H_FREE_RESOURCE), \
> + HCALL_SYMBOL(H_MODIFY_QP), \
> + HCALL_SYMBOL(H_QUERY_QP), \
> + HCALL_SYMBOL(H_REREGISTER_PMR), \
> + HCALL_SYMBOL(H_REGISTER_SMR), \
> + HCALL_SYMBOL(H_QUERY_MR), \
> + HCALL_SYMBOL(H_QUERY_MW), \
> + HCALL_SYMBOL(H_QUERY_HCA), \
> + HCALL_SYMBOL(H_QUERY_PORT), \
> + HCALL_SYMBOL(H_MODIFY_PORT), \
> + HCALL_SYMBOL(H_DEFINE_AQP1), \
> + HCALL_SYMBOL(H_GET_TRACE_BUFFER), \
> + HCALL_SYMBOL(H_DEFINE_AQP0), \
> + HCALL_SYMBOL(H_RESIZE_MR), \
> + HCALL_SYMBOL(H_ATTACH_MCQP), \
> + HCALL_SYMBOL(H_DETACH_MCQP), \
> + HCALL_SYMBOL(H_CREATE_RPT), \
> + HCALL_SYMBOL(H_REMOVE_RPT), \
> + HCALL_SYMBOL(H_REGISTER_RPAGES), \
> + HCALL_SYMBOL(H_DISABLE_AND_GET), \
> + HCALL_SYMBOL(H_ERROR_DATA), \
> + HCALL_SYMBOL(H_GET_HCA_INFO), \
> + HCALL_SYMBOL(H_GET_PERF_COUNT), \
> + HCALL_SYMBOL(H_MANAGE_TRACE), \
> + HCALL_SYMBOL(H_GET_CPU_CHARACTERISTICS), \
> + HCALL_SYMBOL(H_FREE_LOGICAL_LAN_BUFFER), \
> + HCALL_SYMBOL(H_POLL_PENDING), \
> + HCALL_SYMBOL(H_QUERY_INT_STATE), \
> + HCALL_SYMBOL(H_ILLAN_ATTRIBUTES), \
> + HCALL_SYMBOL(H_ADD_LOGICAL_LAN_BUFFERS), \
> + HCALL_SYMBOL(H_MODIFY_HEA_QP), \
> + HCALL_SYMBOL(H_QUERY_HEA_QP), \
> + HCALL_SYMBOL(H_QUERY_HEA), \
> + HCALL_SYMBOL(H_QUERY_HEA_PORT), \
> + HCALL_SYMBOL(H_MODIFY_HEA_PORT), \
> + HCALL_SYMBOL(H_REG_BCMC), \
> + HCALL_SYMBOL(H_DEREG_BCMC), \
> + HCALL_SYMBOL(H_REGISTER_HEA_RPAGES), \
> + HCALL_SYMBOL(H_DISABLE_AND_GET_HEA), \
> + HCALL_SYMBOL(H_GET_HEA_INFO), \
> + HCALL_SYMBOL(H_ALLOC_HEA_RESOURCE), \
> + HCALL_SYMBOL(H_ADD_CONN), \
> + HCALL_SYMBOL(H_DEL_CONN), \
> + HCALL_SYMBOL(H_JOIN), \
> + HCALL_SYMBOL(H_VASI_SIGNAL), \
> + HCALL_SYMBOL(H_VASI_STATE), \
> + HCALL_SYMBOL(H_VIOCTL), \
> + HCALL_SYMBOL(H_ENABLE_CRQ), \
> + HCALL_SYMBOL(H_GET_EM_PARMS), \
> + HCALL_SYMBOL(H_SET_MPP), \
> + HCALL_SYMBOL(H_GET_MPP), \
> + HCALL_SYMBOL(H_REG_SUB_CRQ), \
> + HCALL_SYMBOL(H_FREE_SUB_CRQ), \
> + HCALL_SYMBOL(H_SEND_SUB_CRQ), \
> + HCALL_SYMBOL(H_SEND_SUB_CRQ_INDIRECT), \
> + HCALL_SYMBOL(H_HOME_NODE_ASSOCIATIVITY), \
> + HCALL_SYMBOL(H_BEST_ENERGY), \
> + HCALL_SYMBOL(H_XIRR_X), \
> + HCALL_SYMBOL(H_RANDOM), \
> + HCALL_SYMBOL(H_COP), \
> + HCALL_SYMBOL(H_GET_MPP_X), \
> + HCALL_SYMBOL(H_SET_MODE), \
> + HCALL_SYMBOL(H_BLOCK_REMOVE), \
> + HCALL_SYMBOL(H_CLEAR_HPT), \
> + HCALL_SYMBOL(H_REQUEST_VMC), \
> + HCALL_SYMBOL(H_RESIZE_HPT_PREPARE), \
> + HCALL_SYMBOL(H_RESIZE_HPT_COMMIT), \
> + HCALL_SYMBOL(H_REGISTER_PROC_TBL), \
> + HCALL_SYMBOL(H_SIGNAL_SYS_RESET), \
> + HCALL_SYMBOL(H_ALLOCATE_VAS_WINDOW), \
> + HCALL_SYMBOL(H_MODIFY_VAS_WINDOW), \
> + HCALL_SYMBOL(H_DEALLOCATE_VAS_WINDOW), \
> + HCALL_SYMBOL(H_QUERY_VAS_WINDOW), \
> + HCALL_SYMBOL(H_QUERY_VAS_CAPABILITIES), \
> + HCALL_SYMBOL(H_QUERY_NX_CAPABILITIES), \
> + HCALL_SYMBOL(H_GET_NX_FAULT), \
> + HCALL_SYMBOL(H_INT_GET_SOURCE_INFO), \
> + HCALL_SYMBOL(H_INT_SET_SOURCE_CONFIG), \
> + HCALL_SYMBOL(H_INT_GET_SOURCE_CONFIG), \
> + HCALL_SYMBOL(H_INT_GET_QUEUE_INFO), \
> + HCALL_SYMBOL(H_INT_SET_QUEUE_CONFIG), \
> + HCALL_SYMBOL(H_INT_GET_QUEUE_CONFIG), \
> + HCALL_SYMBOL(H_INT_SET_OS_REPORTING_LINE), \
> + HCALL_SYMBOL(H_INT_GET_OS_REPORTING_LINE), \
> + HCALL_SYMBOL(H_INT_ESB), \
> + HCALL_SYMBOL(H_INT_SYNC), \
> + HCALL_SYMBOL(H_INT_RESET), \
> + HCALL_SYMBOL(H_SCM_READ_METADATA), \
> + HCALL_SYMBOL(H_SCM_WRITE_METADATA), \
> + HCALL_SYMBOL(H_SCM_BIND_MEM), \
> + HCALL_SYMBOL(H_SCM_UNBIND_MEM), \
> + HCALL_SYMBOL(H_SCM_QUERY_BLOCK_MEM_BINDING), \
> + HCALL_SYMBOL(H_SCM_QUERY_LOGICAL_MEM_BINDING), \
> + HCALL_SYMBOL(H_SCM_UNBIND_ALL), \
> + HCALL_SYMBOL(H_SCM_HEALTH), \
> + HCALL_SYMBOL(H_SCM_PERFORMANCE_STATS), \
> + HCALL_SYMBOL(H_PKS_GET_CONFIG), \
> + HCALL_SYMBOL(H_PKS_SET_PASSWORD), \
> + HCALL_SYMBOL(H_PKS_GEN_PASSWORD), \
> + HCALL_SYMBOL(H_PKS_WRITE_OBJECT), \
> + HCALL_SYMBOL(H_PKS_GEN_KEY), \
> + HCALL_SYMBOL(H_PKS_READ_OBJECT), \
> + HCALL_SYMBOL(H_PKS_REMOVE_OBJECT), \
> + HCALL_SYMBOL(H_PKS_CONFIRM_OBJECT_FLUSHED), \
> + HCALL_SYMBOL(H_RPT_INVALIDATE), \
> + HCALL_SYMBOL(H_SCM_FLUSH), \
> + HCALL_SYMBOL(H_GET_ENERGY_SCALE_INFO), \
> + HCALL_SYMBOL(H_PKS_SIGNED_UPDATE), \
> + HCALL_SYMBOL(H_HTM), \
> + HCALL_SYMBOL(H_WATCHDOG), \
> + HCALL_SYMBOL(H_GUEST_GET_CAPABILITIES), \
> + HCALL_SYMBOL(H_GUEST_SET_CAPABILITIES), \
> + HCALL_SYMBOL(H_GUEST_CREATE), \
> + HCALL_SYMBOL(H_GUEST_CREATE_VCPU), \
> + HCALL_SYMBOL(H_GUEST_GET_STATE), \
> + HCALL_SYMBOL(H_GUEST_SET_STATE), \
> + HCALL_SYMBOL(H_GUEST_RUN_VCPU), \
> + HCALL_SYMBOL(H_GUEST_COPY_MEMORY), \
> + HCALL_SYMBOL(H_GUEST_DELETE), \
> + HCALL_SYMBOL(H_PKS_WRAP_OBJECT), \
> + HCALL_SYMBOL(H_PKS_UNWRAP_OBJECT), \
> + HCALL_SYMBOL(H_SVM_PAGE_IN), \
> + HCALL_SYMBOL(H_SVM_PAGE_OUT), \
> + HCALL_SYMBOL(H_SVM_INIT_START), \
> + HCALL_SYMBOL(H_SVM_INIT_DONE), \
> + HCALL_SYMBOL(H_SVM_INIT_ABORT), \
> + HCALL_SYMBOL(H_RTAS), \
> + HCALL_SYMBOL(H_LOGICAL_MEMOP), \
> + HCALL_SYMBOL(H_CAS), \
> + HCALL_SYMBOL(H_UPDATE_DT), \
> + HCALL_SYMBOL(H_GET_24X7_CATALOG_PAGE), \
> + HCALL_SYMBOL(H_GET_24X7_DATA), \
> + HCALL_SYMBOL(H_GET_PERF_COUNTER_INFO), \
> + HCALL_SYMBOL(H_SET_PARTITION_TABLE), \
> + HCALL_SYMBOL(H_ENTER_NESTED), \
> + HCALL_SYMBOL(H_TLB_INVALIDATE), \
> + HCALL_SYMBOL(H_COPY_TOFROM_GUEST)
> +
> +#endif
> diff --git a/arch/powerpc/include/asm/trace.h =
b/arch/powerpc/include/asm/trace.h
> index a7b69b25296b..3d0079455bc1 100644
> --- a/arch/powerpc/include/asm/trace.h
> +++ b/arch/powerpc/include/asm/trace.h
> @@ -71,6 +71,8 @@ DEFINE_EVENT(ppc64_interrupt_class, doorbell_exit,
> #endif
>=20
> #ifdef CONFIG_PPC_PSERIES
> +#include <asm/hcall_trace_symbols.h>
> +
> extern int hcall_tracepoint_regfunc(void);
> extern void hcall_tracepoint_unregfunc(void);
>=20
> @@ -90,7 +92,8 @@ TRACE_EVENT_FN_COND(hcall_entry,
> __entry->opcode =3D opcode;
> ),
>=20
> - TP_printk("opcode=3D%lu", __entry->opcode),
> + TP_printk("opcode=3D%s",
> +  __print_symbolic(__entry->opcode, HCALL_TRACE_SYMBOLS)),
>=20
> hcall_tracepoint_regfunc, hcall_tracepoint_unregfunc
> );
> @@ -113,7 +116,9 @@ TRACE_EVENT_FN_COND(hcall_exit,
> __entry->retval =3D retval;
> ),
>=20
> - TP_printk("opcode=3D%lu retval=3D%ld", __entry->opcode, =
__entry->retval),
> + TP_printk("opcode=3D%s retval=3D%ld",
> +  __print_symbolic(__entry->opcode, HCALL_TRACE_SYMBOLS),
> +  __entry->retval),
>=20
> hcall_tracepoint_regfunc, hcall_tracepoint_unregfunc
> );
> diff --git a/arch/powerpc/kvm/trace_hv.h b/arch/powerpc/kvm/trace_hv.h
> index 35fccaa575cc..c9f460655fce 100644
> --- a/arch/powerpc/kvm/trace_hv.h
> +++ b/arch/powerpc/kvm/trace_hv.h
> @@ -5,147 +5,12 @@
> #include <linux/tracepoint.h>
> #include "trace_book3s.h"
> #include <asm/hvcall.h>
> +#include <asm/hcall_trace_symbols.h>
> #include <asm/kvm_asm.h>
>=20
> #undef TRACE_SYSTEM
> #define TRACE_SYSTEM kvm_hv
>=20
> -#define kvm_trace_symbol_hcall \
> - {H_REMOVE, "H_REMOVE"}, \
> - {H_ENTER, "H_ENTER"}, \
> - {H_READ, "H_READ"}, \
> - {H_CLEAR_MOD, "H_CLEAR_MOD"}, \
> - {H_CLEAR_REF, "H_CLEAR_REF"}, \
> - {H_PROTECT, "H_PROTECT"}, \
> - {H_GET_TCE, "H_GET_TCE"}, \
> - {H_PUT_TCE, "H_PUT_TCE"}, \
> - {H_SET_SPRG0, "H_SET_SPRG0"}, \
> - {H_SET_DABR, "H_SET_DABR"}, \
> - {H_PAGE_INIT, "H_PAGE_INIT"}, \
> - {H_SET_ASR, "H_SET_ASR"}, \
> - {H_ASR_ON, "H_ASR_ON"}, \
> - {H_ASR_OFF, "H_ASR_OFF"}, \
> - {H_LOGICAL_CI_LOAD, "H_LOGICAL_CI_LOAD"}, \
> - {H_LOGICAL_CI_STORE, "H_LOGICAL_CI_STORE"}, \
> - {H_LOGICAL_CACHE_LOAD, "H_LOGICAL_CACHE_LOAD"}, \
> - {H_LOGICAL_CACHE_STORE, "H_LOGICAL_CACHE_STORE"}, \
> - {H_LOGICAL_ICBI, "H_LOGICAL_ICBI"}, \
> - {H_LOGICAL_DCBF, "H_LOGICAL_DCBF"}, \
> - {H_GET_TERM_CHAR, "H_GET_TERM_CHAR"}, \
> - {H_PUT_TERM_CHAR, "H_PUT_TERM_CHAR"}, \
> - {H_REAL_TO_LOGICAL, "H_REAL_TO_LOGICAL"}, \
> - {H_HYPERVISOR_DATA, "H_HYPERVISOR_DATA"}, \
> - {H_EOI, "H_EOI"}, \
> - {H_CPPR, "H_CPPR"}, \
> - {H_IPI, "H_IPI"}, \
> - {H_IPOLL, "H_IPOLL"}, \
> - {H_XIRR, "H_XIRR"}, \
> - {H_PERFMON, "H_PERFMON"}, \
> - {H_MIGRATE_DMA, "H_MIGRATE_DMA"}, \
> - {H_REGISTER_VPA, "H_REGISTER_VPA"}, \
> - {H_CEDE, "H_CEDE"}, \
> - {H_CONFER, "H_CONFER"}, \
> - {H_PROD, "H_PROD"}, \
> - {H_GET_PPP, "H_GET_PPP"}, \
> - {H_SET_PPP, "H_SET_PPP"}, \
> - {H_PURR, "H_PURR"}, \
> - {H_PIC, "H_PIC"}, \
> - {H_REG_CRQ, "H_REG_CRQ"}, \
> - {H_FREE_CRQ, "H_FREE_CRQ"}, \
> - {H_VIO_SIGNAL, "H_VIO_SIGNAL"}, \
> - {H_SEND_CRQ, "H_SEND_CRQ"}, \
> - {H_COPY_RDMA, "H_COPY_RDMA"}, \
> - {H_REGISTER_LOGICAL_LAN, "H_REGISTER_LOGICAL_LAN"}, \
> - {H_FREE_LOGICAL_LAN, "H_FREE_LOGICAL_LAN"}, \
> - {H_ADD_LOGICAL_LAN_BUFFER, "H_ADD_LOGICAL_LAN_BUFFER"}, \
> - {H_SEND_LOGICAL_LAN, "H_SEND_LOGICAL_LAN"}, \
> - {H_BULK_REMOVE, "H_BULK_REMOVE"}, \
> - {H_MULTICAST_CTRL, "H_MULTICAST_CTRL"}, \
> - {H_SET_XDABR, "H_SET_XDABR"}, \
> - {H_STUFF_TCE, "H_STUFF_TCE"}, \
> - {H_PUT_TCE_INDIRECT, "H_PUT_TCE_INDIRECT"}, \
> - {H_CHANGE_LOGICAL_LAN_MAC, "H_CHANGE_LOGICAL_LAN_MAC"}, \
> - {H_VTERM_PARTNER_INFO, "H_VTERM_PARTNER_INFO"}, \
> - {H_REGISTER_VTERM, "H_REGISTER_VTERM"}, \
> - {H_FREE_VTERM, "H_FREE_VTERM"}, \
> - {H_RESET_EVENTS, "H_RESET_EVENTS"}, \
> - {H_ALLOC_RESOURCE, "H_ALLOC_RESOURCE"}, \
> - {H_FREE_RESOURCE, "H_FREE_RESOURCE"}, \
> - {H_MODIFY_QP, "H_MODIFY_QP"}, \
> - {H_QUERY_QP, "H_QUERY_QP"}, \
> - {H_REREGISTER_PMR, "H_REREGISTER_PMR"}, \
> - {H_REGISTER_SMR, "H_REGISTER_SMR"}, \
> - {H_QUERY_MR, "H_QUERY_MR"}, \
> - {H_QUERY_MW, "H_QUERY_MW"}, \
> - {H_QUERY_HCA, "H_QUERY_HCA"}, \
> - {H_QUERY_PORT, "H_QUERY_PORT"}, \
> - {H_MODIFY_PORT, "H_MODIFY_PORT"}, \
> - {H_DEFINE_AQP1, "H_DEFINE_AQP1"}, \
> - {H_GET_TRACE_BUFFER, "H_GET_TRACE_BUFFER"}, \
> - {H_DEFINE_AQP0, "H_DEFINE_AQP0"}, \
> - {H_RESIZE_MR, "H_RESIZE_MR"}, \
> - {H_ATTACH_MCQP, "H_ATTACH_MCQP"}, \
> - {H_DETACH_MCQP, "H_DETACH_MCQP"}, \
> - {H_CREATE_RPT, "H_CREATE_RPT"}, \
> - {H_REMOVE_RPT, "H_REMOVE_RPT"}, \
> - {H_REGISTER_RPAGES, "H_REGISTER_RPAGES"}, \
> - {H_DISABLE_AND_GET, "H_DISABLE_AND_GET"}, \
> - {H_ERROR_DATA, "H_ERROR_DATA"}, \
> - {H_GET_HCA_INFO, "H_GET_HCA_INFO"}, \
> - {H_GET_PERF_COUNT, "H_GET_PERF_COUNT"}, \
> - {H_MANAGE_TRACE, "H_MANAGE_TRACE"}, \
> - {H_GET_CPU_CHARACTERISTICS, "H_GET_CPU_CHARACTERISTICS"}, \
> - {H_FREE_LOGICAL_LAN_BUFFER, "H_FREE_LOGICAL_LAN_BUFFER"}, \
> - {H_QUERY_INT_STATE, "H_QUERY_INT_STATE"}, \
> - {H_POLL_PENDING, "H_POLL_PENDING"}, \
> - {H_ILLAN_ATTRIBUTES, "H_ILLAN_ATTRIBUTES"}, \
> - {H_MODIFY_HEA_QP, "H_MODIFY_HEA_QP"}, \
> - {H_QUERY_HEA_QP, "H_QUERY_HEA_QP"}, \
> - {H_QUERY_HEA, "H_QUERY_HEA"}, \
> - {H_QUERY_HEA_PORT, "H_QUERY_HEA_PORT"}, \
> - {H_MODIFY_HEA_PORT, "H_MODIFY_HEA_PORT"}, \
> - {H_REG_BCMC, "H_REG_BCMC"}, \
> - {H_DEREG_BCMC, "H_DEREG_BCMC"}, \
> - {H_REGISTER_HEA_RPAGES, "H_REGISTER_HEA_RPAGES"}, \
> - {H_DISABLE_AND_GET_HEA, "H_DISABLE_AND_GET_HEA"}, \
> - {H_GET_HEA_INFO, "H_GET_HEA_INFO"}, \
> - {H_ALLOC_HEA_RESOURCE, "H_ALLOC_HEA_RESOURCE"}, \
> - {H_ADD_CONN, "H_ADD_CONN"}, \
> - {H_DEL_CONN, "H_DEL_CONN"}, \
> - {H_JOIN, "H_JOIN"}, \
> - {H_VASI_STATE, "H_VASI_STATE"}, \
> - {H_ENABLE_CRQ, "H_ENABLE_CRQ"}, \
> - {H_GET_EM_PARMS, "H_GET_EM_PARMS"}, \
> - {H_GET_ENERGY_SCALE_INFO, "H_GET_ENERGY_SCALE_INFO"}, \
> - {H_SET_MPP, "H_SET_MPP"}, \
> - {H_GET_MPP, "H_GET_MPP"}, \
> - {H_HOME_NODE_ASSOCIATIVITY, "H_HOME_NODE_ASSOCIATIVITY"}, \
> - {H_BEST_ENERGY, "H_BEST_ENERGY"}, \
> - {H_XIRR_X, "H_XIRR_X"}, \
> - {H_RANDOM, "H_RANDOM"}, \
> - {H_COP, "H_COP"}, \
> - {H_GET_MPP_X, "H_GET_MPP_X"}, \
> - {H_SET_MODE, "H_SET_MODE"}, \
> - {H_REGISTER_PROC_TBL, "H_REGISTER_PROC_TBL"}, \
> - {H_QUERY_VAS_CAPABILITIES, "H_QUERY_VAS_CAPABILITIES"}, \
> - {H_INT_GET_SOURCE_INFO, "H_INT_GET_SOURCE_INFO"}, \
> - {H_INT_SET_SOURCE_CONFIG, "H_INT_SET_SOURCE_CONFIG"}, \
> - {H_INT_GET_QUEUE_INFO, "H_INT_GET_QUEUE_INFO"}, \
> - {H_INT_SET_QUEUE_CONFIG, "H_INT_SET_QUEUE_CONFIG"}, \
> - {H_INT_ESB, "H_INT_ESB"}, \
> - {H_INT_RESET, "H_INT_RESET"}, \
> - {H_RPT_INVALIDATE, "H_RPT_INVALIDATE"}, \
> - {H_RTAS, "H_RTAS"}, \
> - {H_LOGICAL_MEMOP, "H_LOGICAL_MEMOP"}, \
> - {H_CAS, "H_CAS"}, \
> - {H_UPDATE_DT, "H_UPDATE_DT"}, \
> - {H_GET_PERF_COUNTER_INFO, "H_GET_PERF_COUNTER_INFO"}, \
> - {H_SET_PARTITION_TABLE, "H_SET_PARTITION_TABLE"}, \
> - {H_ENTER_NESTED, "H_ENTER_NESTED"}, \
> - {H_TLB_INVALIDATE, "H_TLB_INVALIDATE"}, \
> - {H_COPY_TOFROM_GUEST, "H_COPY_TOFROM_GUEST"}
> -
> -
> #define kvm_trace_symbol_kvmret \
> {RESUME_GUEST, "RESUME_GUEST"}, \
> {RESUME_GUEST_NV, "RESUME_GUEST_NV"}, \
> @@ -374,7 +239,7 @@ TRACE_EVENT(kvm_hcall_enter,
>=20
> TP_printk("VCPU %d: hcall=3D%s GPR4-7=3D0x%lx,0x%lx,0x%lx,0x%lx",
>   __entry->vcpu_id,
> -   __print_symbolic(__entry->req, kvm_trace_symbol_hcall),
> +   __print_symbolic(__entry->req, HCALL_TRACE_SYMBOLS),
>   __entry->gpr4, __entry->gpr5, __entry->gpr6, __entry->gpr7)
> );
>=20
> --=20
> 2.56.0
>=20


