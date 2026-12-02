Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C01D606A329
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 06:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=arEdRXLD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfS3C66k0z2xsW;
	Wed, 02 Dec 2026 17:07:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796191655;
	cv=none; b=aK+8qBzb5M9NWFld4fa5L+FTYHKMc6c/OHDdhKNeAceAfBQBCuDTky26nNd6i6xwNuHz+rjBGHjoP/X2T1xDVR/bWgtpA6Cj394UUZQ8ryRWe7Q8bPgX2iI+Iw504XdrjpVBfMs+eeZt+OQKWCrkiyQleBcjoX4aekaRwISvFl4T8EJjXsZjIld08WOaLy0JhxCQQjy5mwyIlgKOYu6Qn7IWaEyWHO5Ng5U9ICcIvDcQytQSPO0D9bigAOLUODzVEgha63E5zbgf7ZR7DwY4p9HxxQIk+0q5DvRW9ZK7SLaXv/pc6+1jFdSgZA1R01Z6K1Q87hKMmtgZt4OKgf9/Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796191655; c=relaxed/relaxed;
	bh=KS3x8zCM9F/av93wzGEFVluh9g5qM9FCfwsOVA7QclE=;
	h=Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To; b=GvHwLytm7cLssTVozwwxLwJN0oZYX2Ai+ubNkpy0aPW7Cnj1qfgrdbdy1SzbqF8tZ3LBjYCZ0CIH7FykR5Di5v72Uo64spcjOl7NpPvs99lRNK6XriDBZGoksgdGlXpYwwod8w9SsIL9jbc0pmBDRfncVqux+k6fNAEt8GOWSddGXXa5ukfjxoHYfjj+xyaA+NSvMRUU+QG79pwhXnrBwV4mnKEQ8sYY9N09AUE/DEN/EqpRkg+u84pKd1ZMfgb6r0S0+SUWHCBUIw+gPVE8WHmPSIh/hSx31mYISc+5pm5ZFx5Az/O80QSWpi30D+bD3rHH3xQb6c3yCsoDWqN4Sw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=arEdRXLD; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=arEdRXLD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=atrajeev@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfS3B1sq0z2x9N
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 17:07:33 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B234vTO3569228;
	Wed, 2 Dec 2026 06:07:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=KS3x8z
	CM9F/av93wzGEFVluh9g5qM9FCfwsOVA7QclE=; b=arEdRXLDMtZJkCDsc4C8hk
	cgL7bLkph637d9pabbfJDHtrQkpiKaT4+W1LiUCXfai22tzCUwpIQoSamEos8mcz
	uEi7QRv0iaR+QwfzbHV/6Z3+DY3xsIhd9s1wv1GhaqvNwLaqc1UNb4rJVT2aKh4Z
	U9jzh9VN9t7NJ3DBeht5VFE5C9sFG0SFa9M2/kozRmZS8SyutaLlk0qeYjC68+vY
	lCAOE3DmMrCD9TDTvuMAsvzo5tF30rI4//y4b8NDYH0KiqV9aXf8Y2TDPbGxKj6K
	W6mb7QCe4Djp5/x7ThjQ9M3bXm8JMJwfycrUa6LeJN7O5cDPxzfbRhdOZ26kJ9sw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp60ax9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:07:20 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B234I6k1387377;
	Wed, 2 Dec 2026 06:07:19 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq2sas-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:07:19 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B267FwG42795282
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 06:07:15 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 19A2E20049;
	Wed,  2 Dec 2026 06:07:15 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AE23820040;
	Wed,  2 Dec 2026 06:07:12 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.211.94])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  2 Dec 2026 06:07:12 +0000 (GMT)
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
Subject: Re: [PATCH] powerpc/trace: Print hcall names instead of opcode
From: Athira Rajeev <atrajeev@linux.ibm.com>
In-Reply-To: <20261201114918.480380-1-gautam@linux.ibm.com>
Date: Wed, 2 Dec 2026 11:37:00 +0530
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <6C9F516C-D2A0-4E84-A6A0-99223B3F5BAA@linux.ibm.com>
References: <20261201114918.480380-1-gautam@linux.ibm.com>
To: Gautam Menghani <gautam@linux.ibm.com>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: YGBVks7obWSq79cjV0RARyk815dOY6rB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX6aKWPgJQHK8g
 3pNWdRhicE+GJCFHO99s4UHNSqwfMdR4HvDq8C/PG9CP6t+VG5rFEh8IqxoC2jHFL3+9Qc9aRoe
 9hVEzhp2gTuIPaK0r/DVvqPsmsIBgPQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX2NkLFI1f0/av
 TrFxoMdn9bMcLlUUSBOS3tkF1C6fgsupCK3ksJmiwkHCOsjQ6DWYPHVMaZU5DVy4HEVSzUrof6/
 0xPk+Rc7Z3WZ3aeL4F4LURQfyPCsXLSdht5NhXttyyEY2D0GEuhxXw2AVf07rW1QqnObSmMZOJJ
 LEGhRvAUaa4M806dtE+DYYCLSjLash3eiZfVVimM8dnaETyRRE181HIcO+rLQVEAPFtCy+IiphR
 IPhQToDVDH0NZ+XyWE5ddbVvGVRQTz8w+wzJD4TKvspwRQRew/nEjNubFt0LP9cHBHBgHnc4ksq
 YGDP+6qJLL2NDnwo9YgZTJQ7msSqngXdgpCEi1ZUQgat4UClPcfeLa9JLXZVx3CXfHJLydVcRga
 0qnGxIE0m79AKEvRUq2ZksAhpi5TcOPc6ZNirdw/qEPMCpmoPTrMgKmSaY829jM7QjrtqIGW61v
 u/oc8bbMtd2IGjXqM2w==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0fb598 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=aRg_FsYOiMK8MKYXdi4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: dIR_IXEs2XOrFmbl906KY4B7ysUtpUnl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020024
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UPPERCASE_75_100 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 1 Dec 2026, at 5:19=E2=80=AFPM, Gautam Menghani =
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
> # perf script | head -n 2
> swapper 0 [054] 921.499724: powerpc:hcall_entry: opcode=3DH_RTAS
> swapper 0 [054] 921.499742: powerpc:hcall_exit: opcode=3DH_RTAS =
retval=3D0

Hi Gautam,

Changes looks good to me.

With changes:
   ./perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
   ./perf script | head -n 10
     swapper       0 [010]  1263.026377: powerpc:hcall_entry: =
opcode=3DH_VIO_SIGNAL
         swapper       0 [010]  1263.026382:  powerpc:hcall_exit: =
opcode=3DH_VIO_SIGNAL retval=3D0
         swapper       0 [010]  1263.026389: powerpc:hcall_entry: =
opcode=3DH_VIO_SIGNAL
         swapper       0 [010]  1263.026391:  powerpc:hcall_exit: =
opcode=3DH_VIO_SIGNAL retval=3D0
    sshd-session    1053 [010]  1263.026417: powerpc:hcall_entry: =
opcode=3DH_SEND_LOGICAL_LAN
    sshd-session    1053 [010]  1263.026426:  powerpc:hcall_exit: =
opcode=3DH_SEND_LOGICAL_LAN retval=3D0


Reviewed-by: Athira Rajeev <atrajeev@linux.ibm.com>
Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>

Thanks
Athira
>=20
> Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
> ---
> .../powerpc/include/asm/hcall_trace_symbols.h | 205 ++++++++++++++++++
> arch/powerpc/include/asm/trace.h              |   9 +-
> arch/powerpc/kvm/trace_hv.h                   | 139 +-----------
> 3 files changed, 214 insertions(+), 139 deletions(-)
> create mode 100644 arch/powerpc/include/asm/hcall_trace_symbols.h
>=20
> diff --git a/arch/powerpc/include/asm/hcall_trace_symbols.h =
b/arch/powerpc/include/asm/hcall_trace_symbols.h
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
> + {H_REMOVE, "H_REMOVE"}, \
> + {H_ENTER, "H_ENTER"}, \
> + {H_READ, "H_READ"}, \
> + {H_CLEAR_MOD, "H_CLEAR_MOD"}, \
> + {H_CLEAR_REF, "H_CLEAR_REF"}, \
> + {H_PROTECT, "H_PROTECT"}, \
> + {H_GET_TCE, "H_GET_TCE"}, \
> + {H_PUT_TCE, "H_PUT_TCE"}, \
> + {H_SET_SPRG0, "H_SET_SPRG0"}, \
> + {H_SET_DABR, "H_SET_DABR"}, \
> + {H_PAGE_INIT, "H_PAGE_INIT"}, \
> + {H_SET_ASR, "H_SET_ASR"}, \
> + {H_ASR_ON, "H_ASR_ON"}, \
> + {H_ASR_OFF, "H_ASR_OFF"}, \
> + {H_LOGICAL_CI_LOAD, "H_LOGICAL_CI_LOAD"}, \
> + {H_LOGICAL_CI_STORE, "H_LOGICAL_CI_STORE"}, \
> + {H_LOGICAL_CACHE_LOAD, "H_LOGICAL_CACHE_LOAD"}, \
> + {H_LOGICAL_CACHE_STORE, "H_LOGICAL_CACHE_STORE"}, \
> + {H_LOGICAL_ICBI, "H_LOGICAL_ICBI"}, \
> + {H_LOGICAL_DCBF, "H_LOGICAL_DCBF"}, \
> + {H_GET_TERM_CHAR, "H_GET_TERM_CHAR"}, \
> + {H_PUT_TERM_CHAR, "H_PUT_TERM_CHAR"}, \
> + {H_REAL_TO_LOGICAL, "H_REAL_TO_LOGICAL"}, \
> + {H_HYPERVISOR_DATA, "H_HYPERVISOR_DATA"}, \
> + {H_EOI, "H_EOI"}, \
> + {H_CPPR, "H_CPPR"}, \
> + {H_IPI, "H_IPI"}, \
> + {H_IPOLL, "H_IPOLL"}, \
> + {H_XIRR, "H_XIRR"}, \
> + {H_MIGRATE_DMA, "H_MIGRATE_DMA"}, \
> + {H_PERFMON, "H_PERFMON"}, \
> + {H_REGISTER_VPA, "H_REGISTER_VPA"}, \
> + {H_CEDE, "H_CEDE"}, \
> + {H_CONFER, "H_CONFER"}, \
> + {H_PROD, "H_PROD"}, \
> + {H_GET_PPP, "H_GET_PPP"}, \
> + {H_SET_PPP, "H_SET_PPP"}, \
> + {H_PURR, "H_PURR"}, \
> + {H_PIC, "H_PIC"}, \
> + {H_REG_CRQ, "H_REG_CRQ"}, \
> + {H_FREE_CRQ, "H_FREE_CRQ"}, \
> + {H_VIO_SIGNAL, "H_VIO_SIGNAL"}, \
> + {H_SEND_CRQ, "H_SEND_CRQ"}, \
> + {H_COPY_RDMA, "H_COPY_RDMA"}, \
> + {H_REGISTER_LOGICAL_LAN, "H_REGISTER_LOGICAL_LAN"}, \
> + {H_FREE_LOGICAL_LAN, "H_FREE_LOGICAL_LAN"}, \
> + {H_ADD_LOGICAL_LAN_BUFFER, "H_ADD_LOGICAL_LAN_BUFFER"}, \
> + {H_SEND_LOGICAL_LAN, "H_SEND_LOGICAL_LAN"}, \
> + {H_BULK_REMOVE, "H_BULK_REMOVE"}, \
> + {H_MULTICAST_CTRL, "H_MULTICAST_CTRL"}, \
> + {H_SET_XDABR, "H_SET_XDABR"}, \
> + {H_STUFF_TCE, "H_STUFF_TCE"}, \
> + {H_PUT_TCE_INDIRECT, "H_PUT_TCE_INDIRECT"}, \
> + {H_CHANGE_LOGICAL_LAN_MAC, "H_CHANGE_LOGICAL_LAN_MAC"}, \
> + {H_VTERM_PARTNER_INFO, "H_VTERM_PARTNER_INFO"}, \
> + {H_REGISTER_VTERM, "H_REGISTER_VTERM"}, \
> + {H_FREE_VTERM, "H_FREE_VTERM"}, \
> + {H_RESET_EVENTS, "H_RESET_EVENTS"}, \
> + {H_ALLOC_RESOURCE, "H_ALLOC_RESOURCE"}, \
> + {H_FREE_RESOURCE, "H_FREE_RESOURCE"}, \
> + {H_MODIFY_QP, "H_MODIFY_QP"}, \
> + {H_QUERY_QP, "H_QUERY_QP"}, \
> + {H_REREGISTER_PMR, "H_REREGISTER_PMR"}, \
> + {H_REGISTER_SMR, "H_REGISTER_SMR"}, \
> + {H_QUERY_MR, "H_QUERY_MR"}, \
> + {H_QUERY_MW, "H_QUERY_MW"}, \
> + {H_QUERY_HCA, "H_QUERY_HCA"}, \
> + {H_QUERY_PORT, "H_QUERY_PORT"}, \
> + {H_MODIFY_PORT, "H_MODIFY_PORT"}, \
> + {H_DEFINE_AQP1, "H_DEFINE_AQP1"}, \
> + {H_GET_TRACE_BUFFER, "H_GET_TRACE_BUFFER"}, \
> + {H_DEFINE_AQP0, "H_DEFINE_AQP0"}, \
> + {H_RESIZE_MR, "H_RESIZE_MR"}, \
> + {H_ATTACH_MCQP, "H_ATTACH_MCQP"}, \
> + {H_DETACH_MCQP, "H_DETACH_MCQP"}, \
> + {H_CREATE_RPT, "H_CREATE_RPT"}, \
> + {H_REMOVE_RPT, "H_REMOVE_RPT"}, \
> + {H_REGISTER_RPAGES, "H_REGISTER_RPAGES"}, \
> + {H_DISABLE_AND_GET, "H_DISABLE_AND_GET"}, \
> + {H_ERROR_DATA, "H_ERROR_DATA"}, \
> + {H_GET_HCA_INFO, "H_GET_HCA_INFO"}, \
> + {H_GET_PERF_COUNT, "H_GET_PERF_COUNT"}, \
> + {H_MANAGE_TRACE, "H_MANAGE_TRACE"}, \
> + {H_GET_CPU_CHARACTERISTICS, "H_GET_CPU_CHARACTERISTICS"}, \
> + {H_FREE_LOGICAL_LAN_BUFFER, "H_FREE_LOGICAL_LAN_BUFFER"}, \
> + {H_POLL_PENDING, "H_POLL_PENDING"}, \
> + {H_QUERY_INT_STATE, "H_QUERY_INT_STATE"}, \
> + {H_ILLAN_ATTRIBUTES, "H_ILLAN_ATTRIBUTES"}, \
> + {H_ADD_LOGICAL_LAN_BUFFERS, "H_ADD_LOGICAL_LAN_BUFFERS"}, \
> + {H_MODIFY_HEA_QP, "H_MODIFY_HEA_QP"}, \
> + {H_QUERY_HEA_QP, "H_QUERY_HEA_QP"}, \
> + {H_QUERY_HEA, "H_QUERY_HEA"}, \
> + {H_QUERY_HEA_PORT, "H_QUERY_HEA_PORT"}, \
> + {H_MODIFY_HEA_PORT, "H_MODIFY_HEA_PORT"}, \
> + {H_REG_BCMC, "H_REG_BCMC"}, \
> + {H_DEREG_BCMC, "H_DEREG_BCMC"}, \
> + {H_REGISTER_HEA_RPAGES, "H_REGISTER_HEA_RPAGES"}, \
> + {H_DISABLE_AND_GET_HEA, "H_DISABLE_AND_GET_HEA"}, \
> + {H_GET_HEA_INFO, "H_GET_HEA_INFO"}, \
> + {H_ALLOC_HEA_RESOURCE, "H_ALLOC_HEA_RESOURCE"}, \
> + {H_ADD_CONN, "H_ADD_CONN"}, \
> + {H_DEL_CONN, "H_DEL_CONN"}, \
> + {H_JOIN, "H_JOIN"}, \
> + {H_VASI_SIGNAL, "H_VASI_SIGNAL"}, \
> + {H_VASI_STATE, "H_VASI_STATE"}, \
> + {H_VIOCTL, "H_VIOCTL"}, \
> + {H_ENABLE_CRQ, "H_ENABLE_CRQ"}, \
> + {H_GET_EM_PARMS, "H_GET_EM_PARMS"}, \
> + {H_SET_MPP, "H_SET_MPP"}, \
> + {H_GET_MPP, "H_GET_MPP"}, \
> + {H_REG_SUB_CRQ, "H_REG_SUB_CRQ"}, \
> + {H_FREE_SUB_CRQ, "H_FREE_SUB_CRQ"}, \
> + {H_SEND_SUB_CRQ, "H_SEND_SUB_CRQ"}, \
> + {H_SEND_SUB_CRQ_INDIRECT, "H_SEND_SUB_CRQ_INDIRECT"}, \
> + {H_HOME_NODE_ASSOCIATIVITY, "H_HOME_NODE_ASSOCIATIVITY"}, \
> + {H_BEST_ENERGY, "H_BEST_ENERGY"}, \
> + {H_XIRR_X, "H_XIRR_X"}, \
> + {H_RANDOM, "H_RANDOM"}, \
> + {H_COP, "H_COP"}, \
> + {H_GET_MPP_X, "H_GET_MPP_X"}, \
> + {H_SET_MODE, "H_SET_MODE"}, \
> + {H_BLOCK_REMOVE, "H_BLOCK_REMOVE"}, \
> + {H_CLEAR_HPT, "H_CLEAR_HPT"}, \
> + {H_REQUEST_VMC, "H_REQUEST_VMC"}, \
> + {H_RESIZE_HPT_PREPARE, "H_RESIZE_HPT_PREPARE"}, \
> + {H_RESIZE_HPT_COMMIT, "H_RESIZE_HPT_COMMIT"}, \
> + {H_REGISTER_PROC_TBL, "H_REGISTER_PROC_TBL"}, \
> + {H_SIGNAL_SYS_RESET, "H_SIGNAL_SYS_RESET"}, \
> + {H_ALLOCATE_VAS_WINDOW, "H_ALLOCATE_VAS_WINDOW"}, \
> + {H_MODIFY_VAS_WINDOW, "H_MODIFY_VAS_WINDOW"}, \
> + {H_DEALLOCATE_VAS_WINDOW, "H_DEALLOCATE_VAS_WINDOW"}, \
> + {H_QUERY_VAS_WINDOW, "H_QUERY_VAS_WINDOW"}, \
> + {H_QUERY_VAS_CAPABILITIES, "H_QUERY_VAS_CAPABILITIES"}, \
> + {H_QUERY_NX_CAPABILITIES, "H_QUERY_NX_CAPABILITIES"}, \
> + {H_GET_NX_FAULT, "H_GET_NX_FAULT"}, \
> + {H_INT_GET_SOURCE_INFO, "H_INT_GET_SOURCE_INFO"}, \
> + {H_INT_SET_SOURCE_CONFIG, "H_INT_SET_SOURCE_CONFIG"}, \
> + {H_INT_GET_SOURCE_CONFIG, "H_INT_GET_SOURCE_CONFIG"}, \
> + {H_INT_GET_QUEUE_INFO, "H_INT_GET_QUEUE_INFO"}, \
> + {H_INT_SET_QUEUE_CONFIG, "H_INT_SET_QUEUE_CONFIG"}, \
> + {H_INT_GET_QUEUE_CONFIG, "H_INT_GET_QUEUE_CONFIG"}, \
> + {H_INT_SET_OS_REPORTING_LINE, "H_INT_SET_OS_REPORTING_LINE"}, \
> + {H_INT_GET_OS_REPORTING_LINE, "H_INT_GET_OS_REPORTING_LINE"}, \
> + {H_INT_ESB, "H_INT_ESB"}, \
> + {H_INT_SYNC, "H_INT_SYNC"}, \
> + {H_INT_RESET, "H_INT_RESET"}, \
> + {H_SCM_READ_METADATA, "H_SCM_READ_METADATA"}, \
> + {H_SCM_WRITE_METADATA, "H_SCM_WRITE_METADATA"}, \
> + {H_SCM_BIND_MEM, "H_SCM_BIND_MEM"}, \
> + {H_SCM_UNBIND_MEM, "H_SCM_UNBIND_MEM"}, \
> + {H_SCM_QUERY_BLOCK_MEM_BINDING, "H_SCM_QUERY_BLOCK_MEM_BINDING"}, \
> + {H_SCM_QUERY_LOGICAL_MEM_BINDING, =
"H_SCM_QUERY_LOGICAL_MEM_BINDING"}, \
> + {H_SCM_UNBIND_ALL, "H_SCM_UNBIND_ALL"}, \
> + {H_SCM_HEALTH, "H_SCM_HEALTH"}, \
> + {H_SCM_PERFORMANCE_STATS, "H_SCM_PERFORMANCE_STATS"}, \
> + {H_PKS_GET_CONFIG, "H_PKS_GET_CONFIG"}, \
> + {H_PKS_SET_PASSWORD, "H_PKS_SET_PASSWORD"}, \
> + {H_PKS_GEN_PASSWORD, "H_PKS_GEN_PASSWORD"}, \
> + {H_PKS_WRITE_OBJECT, "H_PKS_WRITE_OBJECT"}, \
> + {H_PKS_GEN_KEY, "H_PKS_GEN_KEY"}, \
> + {H_PKS_READ_OBJECT, "H_PKS_READ_OBJECT"}, \
> + {H_PKS_REMOVE_OBJECT, "H_PKS_REMOVE_OBJECT"}, \
> + {H_PKS_CONFIRM_OBJECT_FLUSHED, "H_PKS_CONFIRM_OBJECT_FLUSHED"}, \
> + {H_RPT_INVALIDATE, "H_RPT_INVALIDATE"}, \
> + {H_SCM_FLUSH, "H_SCM_FLUSH"}, \
> + {H_GET_ENERGY_SCALE_INFO, "H_GET_ENERGY_SCALE_INFO"}, \
> + {H_PKS_SIGNED_UPDATE, "H_PKS_SIGNED_UPDATE"}, \
> + {H_HTM, "H_HTM"}, \
> + {H_WATCHDOG, "H_WATCHDOG"}, \
> + {H_GUEST_GET_CAPABILITIES, "H_GUEST_GET_CAPABILITIES"}, \
> + {H_GUEST_SET_CAPABILITIES, "H_GUEST_SET_CAPABILITIES"}, \
> + {H_GUEST_CREATE, "H_GUEST_CREATE"}, \
> + {H_GUEST_CREATE_VCPU, "H_GUEST_CREATE_VCPU"}, \
> + {H_GUEST_GET_STATE, "H_GUEST_GET_STATE"}, \
> + {H_GUEST_SET_STATE, "H_GUEST_SET_STATE"}, \
> + {H_GUEST_RUN_VCPU, "H_GUEST_RUN_VCPU"}, \
> + {H_GUEST_COPY_MEMORY, "H_GUEST_COPY_MEMORY"}, \
> + {H_GUEST_DELETE, "H_GUEST_DELETE"}, \
> + {H_PKS_WRAP_OBJECT, "H_PKS_WRAP_OBJECT"}, \
> + {H_PKS_UNWRAP_OBJECT, "H_PKS_UNWRAP_OBJECT"}, \
> + {H_SVM_PAGE_IN, "H_SVM_PAGE_IN"}, \
> + {H_SVM_PAGE_OUT, "H_SVM_PAGE_OUT"}, \
> + {H_SVM_INIT_START, "H_SVM_INIT_START"}, \
> + {H_SVM_INIT_DONE, "H_SVM_INIT_DONE"}, \
> + {H_SVM_INIT_ABORT, "H_SVM_INIT_ABORT"}, \
> + {H_RTAS, "H_RTAS"}, \
> + {H_LOGICAL_MEMOP, "H_LOGICAL_MEMOP"}, \
> + {H_CAS, "H_CAS"}, \
> + {H_UPDATE_DT, "H_UPDATE_DT"}, \
> + {H_GET_24X7_CATALOG_PAGE, "H_GET_24X7_CATALOG_PAGE"}, \
> + {H_GET_24X7_DATA, "H_GET_24X7_DATA"}, \
> + {H_GET_PERF_COUNTER_INFO, "H_GET_PERF_COUNTER_INFO"}, \
> + {H_SET_PARTITION_TABLE, "H_SET_PARTITION_TABLE"}, \
> + {H_ENTER_NESTED, "H_ENTER_NESTED"}, \
> + {H_TLB_INVALIDATE, "H_TLB_INVALIDATE"}, \
> + {H_COPY_TOFROM_GUEST, "H_COPY_TOFROM_GUEST"}
> +
> +#endif /* _ASM_POWERPC_HCALL_TRACE_SYMBOLS_H */
> diff --git a/arch/powerpc/include/asm/trace.h =
b/arch/powerpc/include/asm/trace.h
> index a7b69b25296b..303e2c3255c0 100644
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
> +  __print_symbolic(__entry->opcode, hcall_trace_symbols)),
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
> +  __print_symbolic(__entry->opcode, hcall_trace_symbols),
> +  __entry->retval),
>=20
> hcall_tracepoint_regfunc, hcall_tracepoint_unregfunc
> );
> diff --git a/arch/powerpc/kvm/trace_hv.h b/arch/powerpc/kvm/trace_hv.h
> index 35fccaa575cc..68b6beae6fc2 100644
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
> +   __print_symbolic(__entry->req, hcall_trace_symbols),
>   __entry->gpr4, __entry->gpr5, __entry->gpr6, __entry->gpr7)
> );
>=20
> --=20
> 2.56.0
>=20


