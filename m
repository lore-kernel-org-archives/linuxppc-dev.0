Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D84F606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GN+37exg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdzhg1DxLz3cF6;
	Tue, 01 Dec 2026 22:49:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796125795;
	cv=none; b=CS760Jh8n/i9m8SUXQstN/Q8qK/00pEW1xA2HaX/VS8+FJhIAclFboio4HtSPHPC8PnhjvNtBDs9awB2ic5WD2YVX/lAQ7iKPGFGIawx9hMXGxsbTMFy8kwqquBaO2a25El5JzGKoLxzjbY5V1WL+A8rdlgFVHamtzCEGLjq+LZoKaemuDrdmyN6/9SSjJgAbmfUj5V/ccsbeTbefnum5+oVmIrGXKiHKB3RAJmM49dKZHpci7BIzj/BXGfso5iJRjUR1IoPhAzybgk0aNXoEqrGojhd+CRFpeyzvcLh68p+gcBSQU4JGAWT39E8ZNBXCy9SqQHjRKqeVzAhQIq3cA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796125795; c=relaxed/relaxed;
	bh=wB7sObj2eXWU5OUFLwdVr7fPFbADt2XWdr4r+VKlnQ4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=G2w+ho4eHU+pvH1w6Ubx67CnntTgxWLtPXFGg21I777WVFlQ6mX770VSs0sUd1HPB55i+aMO2o2dbMOrFrmXWuDAS/hCoKToVA2qB+1W3+gsP/pgN5Wty2nth6MC+dNm9/QqeJ4pLEDCYxyVySyvOXFne2mSStm6JTvCdqQokRlPVjE9rbG39KNlH8BdPUcE1z/jPzQMQ8qDDHm1bBaZSOGjA/G3WuEk/zty4r8GJ4s1hzo3rNRn7eOKfinoNnCm1CZjkhhF7LRLsJadufulPEhazMf6zAJJWMhu02rWbYvt8CrVgDxcoKuELmj5d+HMzXQ6ZGrDx+BpUaHj/ps9hg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GN+37exg; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GN+37exg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=gautam@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdzhd4LFJz3cDf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:49:52 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AZHD51537348;
	Tue, 1 Dec 2026 11:49:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=wB7sObj2eXWU5OUFLwdVr7fPFbADt2XWdr4r+VKln
	Q4=; b=GN+37exguuZ+H6/8ltTXR+/Mwrz0TrCnL+/piNkZBu+9iC5eSA2tDoMlD
	bsBahADVcK0uER2nWOZkpI/QvOfzaMsX/PQTk9Xsu+efjPutZ7gZCZRhLC8W0Fxs
	mwVVc2pf3OOvC9zoUR17uqi/ANsnFFIeh8qbooW7I/LrZXK997igW2xNbiSTMw5m
	lfecYCXv/oo0L4ZI1+EoqQMZVR+pxIm8Oxqx9hIRgqhRwWsdZp0MYFfMnl17/HlE
	yydBR5qQy/HaHZkoi3GSY2w/tQ8iQdQ+5f7GavHsHT9+Ety0B+KBXElVTsmrhtFT
	ZPeAlqfxhV1h/4e7Ul/NP2L+WcWiA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckc63g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:49:33 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYM5s2530006;
	Tue, 1 Dec 2026 11:49:32 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgrwp2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:49:32 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1BnSaW36241802
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 11:49:28 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 227BF20043;
	Tue,  1 Dec 2026 11:49:27 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 047DA20040;
	Tue,  1 Dec 2026 11:49:25 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.bl1-in.ibm.com (unknown [9.123.6.5])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 11:49:24 +0000 (GMT)
From: Gautam Menghani <gautam@linux.ibm.com>
To: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        atrajeev@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/trace: Print hcall names instead of opcode
Date: Tue,  1 Dec 2026 17:19:17 +0530
Message-ID: <20261201114918.480380-1-gautam@linux.ibm.com>
X-Mailer: git-send-email 2.56.0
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
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NiBTYWx0ZWRfX1ANN29adF/ka
 y+YoJzT66zT7yuHNoHLAv9lx10i+unC8j/MoJCxp/eiywmIMY9f0VIwJyjMRNdL0I14mXk40oCv
 pk12Jo6HezVBylvH0zjvPFK57zuVe/I=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0eb44d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=VBv3aYHjNWtMV_GC_1MA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NiBTYWx0ZWRfX3Y+91KVwWiJ6
 zBP/zEeeZNQtA/TaACGKUJZ0JEAQ4nbbrUhQKgAYbihD7b/RQSyKkxgNJSnqdZXg6UXjHEqC2ti
 xnOiQQJSzEu2HhQOk9SRDb6JJysZNWfpJGpAL41/eQCGxZxRJskzjBRhYLcAvCbWGCkGQUiF+D1
 ZTYbdpWR5m7lRPMKoDVcja8awwXuxshgEgBIohl2s2y8q3wlak1/dNx++kA3rMzXAitxzJJqH9w
 Y641G1edx/i8WH10TmpLwVNBcv9EWTLyxZuZ6qts7hoJLZLN59+P9KGufgUWlE6FdNLwoolON31
 A6GY5OFQP2kMjYafBKaD4RxNkDr0tR9MP66454uwD9oXG2osQdN0gQDavjxKhelha1yT4Ze36pz
 rqeZ0Gqxk92SWtIi+aFFNe0UgK0pA9WOncSz0fzK8jFn5Jh/A6kdAWtsHt+AbsvX1+du7exmtp1
 /bV/tDh85WqKPGbFSvw==
X-Proofpoint-GUID: A-O01UnmFR-FmGHLgA0B_1xxSeLauE-I
X-Proofpoint-ORIG-GUID: _8dKuiY65vlUoGpORXBTO-bK1WviBw8F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010046
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UPPERCASE_75_100,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The tracepoints for hcall entry/exit currently dump the numeric opcode,
which is hard to decipher.

 # perf record -e powerpc:hcall_entry -e powerpc:hcall_exit -a sleep 2
 # perf script | head -n 2
 qemu 909223 [009] 410908.006287: powerpc:hcall_entry: opcode=1136
 qemu 909223 [009] 410908.006345: powerpc:hcall_entry: opcode=1148

Introduce a single mapping that can be used by powerpc:hcall_{entry/exit}
and kvm_hv:kvm_hcall_{enter/exit} tracepoints to print hcall names.

 # perf script | head -n 2
 swapper 0 [054] 921.499724: powerpc:hcall_entry: opcode=H_RTAS
 swapper 0 [054] 921.499742: powerpc:hcall_exit: opcode=H_RTAS retval=0

Signed-off-by: Gautam Menghani <gautam@linux.ibm.com>
---
 .../powerpc/include/asm/hcall_trace_symbols.h | 205 ++++++++++++++++++
 arch/powerpc/include/asm/trace.h              |   9 +-
 arch/powerpc/kvm/trace_hv.h                   | 139 +-----------
 3 files changed, 214 insertions(+), 139 deletions(-)
 create mode 100644 arch/powerpc/include/asm/hcall_trace_symbols.h

diff --git a/arch/powerpc/include/asm/hcall_trace_symbols.h b/arch/powerpc/include/asm/hcall_trace_symbols.h
new file mode 100644
index 000000000000..d1225c0b2026
--- /dev/null
+++ b/arch/powerpc/include/asm/hcall_trace_symbols.h
@@ -0,0 +1,205 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_POWERPC_HCALL_TRACE_SYMBOLS_H
+#define _ASM_POWERPC_HCALL_TRACE_SYMBOLS_H
+
+#include <asm/hvcall.h>
+
+#define hcall_trace_symbols \
+	{H_REMOVE,			"H_REMOVE"}, \
+	{H_ENTER,			"H_ENTER"}, \
+	{H_READ,			"H_READ"}, \
+	{H_CLEAR_MOD,			"H_CLEAR_MOD"}, \
+	{H_CLEAR_REF,			"H_CLEAR_REF"}, \
+	{H_PROTECT,			"H_PROTECT"}, \
+	{H_GET_TCE,			"H_GET_TCE"}, \
+	{H_PUT_TCE,			"H_PUT_TCE"}, \
+	{H_SET_SPRG0,			"H_SET_SPRG0"}, \
+	{H_SET_DABR,			"H_SET_DABR"}, \
+	{H_PAGE_INIT,			"H_PAGE_INIT"}, \
+	{H_SET_ASR,			"H_SET_ASR"}, \
+	{H_ASR_ON,			"H_ASR_ON"}, \
+	{H_ASR_OFF,			"H_ASR_OFF"}, \
+	{H_LOGICAL_CI_LOAD,		"H_LOGICAL_CI_LOAD"}, \
+	{H_LOGICAL_CI_STORE,		"H_LOGICAL_CI_STORE"}, \
+	{H_LOGICAL_CACHE_LOAD,		"H_LOGICAL_CACHE_LOAD"}, \
+	{H_LOGICAL_CACHE_STORE,		"H_LOGICAL_CACHE_STORE"}, \
+	{H_LOGICAL_ICBI,		"H_LOGICAL_ICBI"}, \
+	{H_LOGICAL_DCBF,		"H_LOGICAL_DCBF"}, \
+	{H_GET_TERM_CHAR,		"H_GET_TERM_CHAR"}, \
+	{H_PUT_TERM_CHAR,		"H_PUT_TERM_CHAR"}, \
+	{H_REAL_TO_LOGICAL,		"H_REAL_TO_LOGICAL"}, \
+	{H_HYPERVISOR_DATA,		"H_HYPERVISOR_DATA"}, \
+	{H_EOI,				"H_EOI"}, \
+	{H_CPPR,			"H_CPPR"}, \
+	{H_IPI,				"H_IPI"}, \
+	{H_IPOLL,			"H_IPOLL"}, \
+	{H_XIRR,			"H_XIRR"}, \
+	{H_MIGRATE_DMA,			"H_MIGRATE_DMA"}, \
+	{H_PERFMON,			"H_PERFMON"}, \
+	{H_REGISTER_VPA,		"H_REGISTER_VPA"}, \
+	{H_CEDE,			"H_CEDE"}, \
+	{H_CONFER,			"H_CONFER"}, \
+	{H_PROD,			"H_PROD"}, \
+	{H_GET_PPP,			"H_GET_PPP"}, \
+	{H_SET_PPP,			"H_SET_PPP"}, \
+	{H_PURR,			"H_PURR"}, \
+	{H_PIC,				"H_PIC"}, \
+	{H_REG_CRQ,			"H_REG_CRQ"}, \
+	{H_FREE_CRQ,			"H_FREE_CRQ"}, \
+	{H_VIO_SIGNAL,			"H_VIO_SIGNAL"}, \
+	{H_SEND_CRQ,			"H_SEND_CRQ"}, \
+	{H_COPY_RDMA,			"H_COPY_RDMA"}, \
+	{H_REGISTER_LOGICAL_LAN,	"H_REGISTER_LOGICAL_LAN"}, \
+	{H_FREE_LOGICAL_LAN,		"H_FREE_LOGICAL_LAN"}, \
+	{H_ADD_LOGICAL_LAN_BUFFER,	"H_ADD_LOGICAL_LAN_BUFFER"}, \
+	{H_SEND_LOGICAL_LAN,		"H_SEND_LOGICAL_LAN"}, \
+	{H_BULK_REMOVE,			"H_BULK_REMOVE"}, \
+	{H_MULTICAST_CTRL,		"H_MULTICAST_CTRL"}, \
+	{H_SET_XDABR,			"H_SET_XDABR"}, \
+	{H_STUFF_TCE,			"H_STUFF_TCE"}, \
+	{H_PUT_TCE_INDIRECT,		"H_PUT_TCE_INDIRECT"}, \
+	{H_CHANGE_LOGICAL_LAN_MAC,	"H_CHANGE_LOGICAL_LAN_MAC"}, \
+	{H_VTERM_PARTNER_INFO,		"H_VTERM_PARTNER_INFO"}, \
+	{H_REGISTER_VTERM,		"H_REGISTER_VTERM"}, \
+	{H_FREE_VTERM,			"H_FREE_VTERM"}, \
+	{H_RESET_EVENTS,		"H_RESET_EVENTS"}, \
+	{H_ALLOC_RESOURCE,		"H_ALLOC_RESOURCE"}, \
+	{H_FREE_RESOURCE,		"H_FREE_RESOURCE"}, \
+	{H_MODIFY_QP,			"H_MODIFY_QP"}, \
+	{H_QUERY_QP,			"H_QUERY_QP"}, \
+	{H_REREGISTER_PMR,		"H_REREGISTER_PMR"}, \
+	{H_REGISTER_SMR,		"H_REGISTER_SMR"}, \
+	{H_QUERY_MR,			"H_QUERY_MR"}, \
+	{H_QUERY_MW,			"H_QUERY_MW"}, \
+	{H_QUERY_HCA,			"H_QUERY_HCA"}, \
+	{H_QUERY_PORT,			"H_QUERY_PORT"}, \
+	{H_MODIFY_PORT,			"H_MODIFY_PORT"}, \
+	{H_DEFINE_AQP1,			"H_DEFINE_AQP1"}, \
+	{H_GET_TRACE_BUFFER,		"H_GET_TRACE_BUFFER"}, \
+	{H_DEFINE_AQP0,			"H_DEFINE_AQP0"}, \
+	{H_RESIZE_MR,			"H_RESIZE_MR"}, \
+	{H_ATTACH_MCQP,			"H_ATTACH_MCQP"}, \
+	{H_DETACH_MCQP,			"H_DETACH_MCQP"}, \
+	{H_CREATE_RPT,			"H_CREATE_RPT"}, \
+	{H_REMOVE_RPT,			"H_REMOVE_RPT"}, \
+	{H_REGISTER_RPAGES,		"H_REGISTER_RPAGES"}, \
+	{H_DISABLE_AND_GET,		"H_DISABLE_AND_GET"}, \
+	{H_ERROR_DATA,			"H_ERROR_DATA"}, \
+	{H_GET_HCA_INFO,		"H_GET_HCA_INFO"}, \
+	{H_GET_PERF_COUNT,		"H_GET_PERF_COUNT"}, \
+	{H_MANAGE_TRACE,		"H_MANAGE_TRACE"}, \
+	{H_GET_CPU_CHARACTERISTICS,	"H_GET_CPU_CHARACTERISTICS"}, \
+	{H_FREE_LOGICAL_LAN_BUFFER,	"H_FREE_LOGICAL_LAN_BUFFER"}, \
+	{H_POLL_PENDING,		"H_POLL_PENDING"}, \
+	{H_QUERY_INT_STATE,		"H_QUERY_INT_STATE"}, \
+	{H_ILLAN_ATTRIBUTES,		"H_ILLAN_ATTRIBUTES"}, \
+	{H_ADD_LOGICAL_LAN_BUFFERS,	"H_ADD_LOGICAL_LAN_BUFFERS"}, \
+	{H_MODIFY_HEA_QP,		"H_MODIFY_HEA_QP"}, \
+	{H_QUERY_HEA_QP,		"H_QUERY_HEA_QP"}, \
+	{H_QUERY_HEA,			"H_QUERY_HEA"}, \
+	{H_QUERY_HEA_PORT,		"H_QUERY_HEA_PORT"}, \
+	{H_MODIFY_HEA_PORT,		"H_MODIFY_HEA_PORT"}, \
+	{H_REG_BCMC,			"H_REG_BCMC"}, \
+	{H_DEREG_BCMC,			"H_DEREG_BCMC"}, \
+	{H_REGISTER_HEA_RPAGES,		"H_REGISTER_HEA_RPAGES"}, \
+	{H_DISABLE_AND_GET_HEA,		"H_DISABLE_AND_GET_HEA"}, \
+	{H_GET_HEA_INFO,		"H_GET_HEA_INFO"}, \
+	{H_ALLOC_HEA_RESOURCE,		"H_ALLOC_HEA_RESOURCE"}, \
+	{H_ADD_CONN,			"H_ADD_CONN"}, \
+	{H_DEL_CONN,			"H_DEL_CONN"}, \
+	{H_JOIN,			"H_JOIN"}, \
+	{H_VASI_SIGNAL,			"H_VASI_SIGNAL"}, \
+	{H_VASI_STATE,			"H_VASI_STATE"}, \
+	{H_VIOCTL,			"H_VIOCTL"}, \
+	{H_ENABLE_CRQ,			"H_ENABLE_CRQ"}, \
+	{H_GET_EM_PARMS,		"H_GET_EM_PARMS"}, \
+	{H_SET_MPP,			"H_SET_MPP"}, \
+	{H_GET_MPP,			"H_GET_MPP"}, \
+	{H_REG_SUB_CRQ,			"H_REG_SUB_CRQ"}, \
+	{H_FREE_SUB_CRQ,		"H_FREE_SUB_CRQ"}, \
+	{H_SEND_SUB_CRQ,		"H_SEND_SUB_CRQ"}, \
+	{H_SEND_SUB_CRQ_INDIRECT,	"H_SEND_SUB_CRQ_INDIRECT"}, \
+	{H_HOME_NODE_ASSOCIATIVITY,	"H_HOME_NODE_ASSOCIATIVITY"}, \
+	{H_BEST_ENERGY,			"H_BEST_ENERGY"}, \
+	{H_XIRR_X,			"H_XIRR_X"}, \
+	{H_RANDOM,			"H_RANDOM"}, \
+	{H_COP,				"H_COP"}, \
+	{H_GET_MPP_X,			"H_GET_MPP_X"}, \
+	{H_SET_MODE,			"H_SET_MODE"}, \
+	{H_BLOCK_REMOVE,		"H_BLOCK_REMOVE"}, \
+	{H_CLEAR_HPT,			"H_CLEAR_HPT"}, \
+	{H_REQUEST_VMC,			"H_REQUEST_VMC"}, \
+	{H_RESIZE_HPT_PREPARE,		"H_RESIZE_HPT_PREPARE"}, \
+	{H_RESIZE_HPT_COMMIT,		"H_RESIZE_HPT_COMMIT"}, \
+	{H_REGISTER_PROC_TBL,		"H_REGISTER_PROC_TBL"}, \
+	{H_SIGNAL_SYS_RESET,		"H_SIGNAL_SYS_RESET"}, \
+	{H_ALLOCATE_VAS_WINDOW,		"H_ALLOCATE_VAS_WINDOW"}, \
+	{H_MODIFY_VAS_WINDOW,		"H_MODIFY_VAS_WINDOW"}, \
+	{H_DEALLOCATE_VAS_WINDOW,	"H_DEALLOCATE_VAS_WINDOW"}, \
+	{H_QUERY_VAS_WINDOW,		"H_QUERY_VAS_WINDOW"}, \
+	{H_QUERY_VAS_CAPABILITIES,	"H_QUERY_VAS_CAPABILITIES"}, \
+	{H_QUERY_NX_CAPABILITIES,	"H_QUERY_NX_CAPABILITIES"}, \
+	{H_GET_NX_FAULT,		"H_GET_NX_FAULT"}, \
+	{H_INT_GET_SOURCE_INFO,		"H_INT_GET_SOURCE_INFO"}, \
+	{H_INT_SET_SOURCE_CONFIG,	"H_INT_SET_SOURCE_CONFIG"}, \
+	{H_INT_GET_SOURCE_CONFIG,	"H_INT_GET_SOURCE_CONFIG"}, \
+	{H_INT_GET_QUEUE_INFO,		"H_INT_GET_QUEUE_INFO"}, \
+	{H_INT_SET_QUEUE_CONFIG,	"H_INT_SET_QUEUE_CONFIG"}, \
+	{H_INT_GET_QUEUE_CONFIG,	"H_INT_GET_QUEUE_CONFIG"}, \
+	{H_INT_SET_OS_REPORTING_LINE,	"H_INT_SET_OS_REPORTING_LINE"}, \
+	{H_INT_GET_OS_REPORTING_LINE,	"H_INT_GET_OS_REPORTING_LINE"}, \
+	{H_INT_ESB,			"H_INT_ESB"}, \
+	{H_INT_SYNC,			"H_INT_SYNC"}, \
+	{H_INT_RESET,			"H_INT_RESET"}, \
+	{H_SCM_READ_METADATA,		"H_SCM_READ_METADATA"}, \
+	{H_SCM_WRITE_METADATA,		"H_SCM_WRITE_METADATA"}, \
+	{H_SCM_BIND_MEM,		"H_SCM_BIND_MEM"}, \
+	{H_SCM_UNBIND_MEM,		"H_SCM_UNBIND_MEM"}, \
+	{H_SCM_QUERY_BLOCK_MEM_BINDING,	"H_SCM_QUERY_BLOCK_MEM_BINDING"}, \
+	{H_SCM_QUERY_LOGICAL_MEM_BINDING,	"H_SCM_QUERY_LOGICAL_MEM_BINDING"}, \
+	{H_SCM_UNBIND_ALL,		"H_SCM_UNBIND_ALL"}, \
+	{H_SCM_HEALTH,			"H_SCM_HEALTH"}, \
+	{H_SCM_PERFORMANCE_STATS,	"H_SCM_PERFORMANCE_STATS"}, \
+	{H_PKS_GET_CONFIG,		"H_PKS_GET_CONFIG"}, \
+	{H_PKS_SET_PASSWORD,		"H_PKS_SET_PASSWORD"}, \
+	{H_PKS_GEN_PASSWORD,		"H_PKS_GEN_PASSWORD"}, \
+	{H_PKS_WRITE_OBJECT,		"H_PKS_WRITE_OBJECT"}, \
+	{H_PKS_GEN_KEY,			"H_PKS_GEN_KEY"}, \
+	{H_PKS_READ_OBJECT,		"H_PKS_READ_OBJECT"}, \
+	{H_PKS_REMOVE_OBJECT,		"H_PKS_REMOVE_OBJECT"}, \
+	{H_PKS_CONFIRM_OBJECT_FLUSHED,	"H_PKS_CONFIRM_OBJECT_FLUSHED"}, \
+	{H_RPT_INVALIDATE,		"H_RPT_INVALIDATE"}, \
+	{H_SCM_FLUSH,			"H_SCM_FLUSH"}, \
+	{H_GET_ENERGY_SCALE_INFO,	"H_GET_ENERGY_SCALE_INFO"}, \
+	{H_PKS_SIGNED_UPDATE,		"H_PKS_SIGNED_UPDATE"}, \
+	{H_HTM,				"H_HTM"}, \
+	{H_WATCHDOG,			"H_WATCHDOG"}, \
+	{H_GUEST_GET_CAPABILITIES,	"H_GUEST_GET_CAPABILITIES"}, \
+	{H_GUEST_SET_CAPABILITIES,	"H_GUEST_SET_CAPABILITIES"}, \
+	{H_GUEST_CREATE,		"H_GUEST_CREATE"}, \
+	{H_GUEST_CREATE_VCPU,		"H_GUEST_CREATE_VCPU"}, \
+	{H_GUEST_GET_STATE,		"H_GUEST_GET_STATE"}, \
+	{H_GUEST_SET_STATE,		"H_GUEST_SET_STATE"}, \
+	{H_GUEST_RUN_VCPU,		"H_GUEST_RUN_VCPU"}, \
+	{H_GUEST_COPY_MEMORY,		"H_GUEST_COPY_MEMORY"}, \
+	{H_GUEST_DELETE,		"H_GUEST_DELETE"}, \
+	{H_PKS_WRAP_OBJECT,		"H_PKS_WRAP_OBJECT"}, \
+	{H_PKS_UNWRAP_OBJECT,		"H_PKS_UNWRAP_OBJECT"}, \
+	{H_SVM_PAGE_IN,			"H_SVM_PAGE_IN"}, \
+	{H_SVM_PAGE_OUT,		"H_SVM_PAGE_OUT"}, \
+	{H_SVM_INIT_START,		"H_SVM_INIT_START"}, \
+	{H_SVM_INIT_DONE,		"H_SVM_INIT_DONE"}, \
+	{H_SVM_INIT_ABORT,		"H_SVM_INIT_ABORT"}, \
+	{H_RTAS,			"H_RTAS"}, \
+	{H_LOGICAL_MEMOP,		"H_LOGICAL_MEMOP"}, \
+	{H_CAS,				"H_CAS"}, \
+	{H_UPDATE_DT,			"H_UPDATE_DT"}, \
+	{H_GET_24X7_CATALOG_PAGE,	"H_GET_24X7_CATALOG_PAGE"}, \
+	{H_GET_24X7_DATA,		"H_GET_24X7_DATA"}, \
+	{H_GET_PERF_COUNTER_INFO,	"H_GET_PERF_COUNTER_INFO"}, \
+	{H_SET_PARTITION_TABLE,		"H_SET_PARTITION_TABLE"}, \
+	{H_ENTER_NESTED,		"H_ENTER_NESTED"}, \
+	{H_TLB_INVALIDATE,		"H_TLB_INVALIDATE"}, \
+	{H_COPY_TOFROM_GUEST,		"H_COPY_TOFROM_GUEST"}
+
+#endif /* _ASM_POWERPC_HCALL_TRACE_SYMBOLS_H */
diff --git a/arch/powerpc/include/asm/trace.h b/arch/powerpc/include/asm/trace.h
index a7b69b25296b..303e2c3255c0 100644
--- a/arch/powerpc/include/asm/trace.h
+++ b/arch/powerpc/include/asm/trace.h
@@ -71,6 +71,8 @@ DEFINE_EVENT(ppc64_interrupt_class, doorbell_exit,
 #endif
 
 #ifdef CONFIG_PPC_PSERIES
+#include <asm/hcall_trace_symbols.h>
+
 extern int hcall_tracepoint_regfunc(void);
 extern void hcall_tracepoint_unregfunc(void);
 
@@ -90,7 +92,8 @@ TRACE_EVENT_FN_COND(hcall_entry,
 		__entry->opcode = opcode;
 	),
 
-	TP_printk("opcode=%lu", __entry->opcode),
+	TP_printk("opcode=%s",
+		  __print_symbolic(__entry->opcode, hcall_trace_symbols)),
 
 	hcall_tracepoint_regfunc, hcall_tracepoint_unregfunc
 );
@@ -113,7 +116,9 @@ TRACE_EVENT_FN_COND(hcall_exit,
 		__entry->retval = retval;
 	),
 
-	TP_printk("opcode=%lu retval=%ld", __entry->opcode, __entry->retval),
+	TP_printk("opcode=%s retval=%ld",
+		  __print_symbolic(__entry->opcode, hcall_trace_symbols),
+		  __entry->retval),
 
 	hcall_tracepoint_regfunc, hcall_tracepoint_unregfunc
 );
diff --git a/arch/powerpc/kvm/trace_hv.h b/arch/powerpc/kvm/trace_hv.h
index 35fccaa575cc..68b6beae6fc2 100644
--- a/arch/powerpc/kvm/trace_hv.h
+++ b/arch/powerpc/kvm/trace_hv.h
@@ -5,147 +5,12 @@
 #include <linux/tracepoint.h>
 #include "trace_book3s.h"
 #include <asm/hvcall.h>
+#include <asm/hcall_trace_symbols.h>
 #include <asm/kvm_asm.h>
 
 #undef TRACE_SYSTEM
 #define TRACE_SYSTEM kvm_hv
 
-#define kvm_trace_symbol_hcall \
-	{H_REMOVE,			"H_REMOVE"}, \
-	{H_ENTER,			"H_ENTER"}, \
-	{H_READ,			"H_READ"}, \
-	{H_CLEAR_MOD,			"H_CLEAR_MOD"}, \
-	{H_CLEAR_REF,			"H_CLEAR_REF"}, \
-	{H_PROTECT,			"H_PROTECT"}, \
-	{H_GET_TCE,			"H_GET_TCE"}, \
-	{H_PUT_TCE,			"H_PUT_TCE"}, \
-	{H_SET_SPRG0,			"H_SET_SPRG0"}, \
-	{H_SET_DABR,			"H_SET_DABR"}, \
-	{H_PAGE_INIT,			"H_PAGE_INIT"}, \
-	{H_SET_ASR,			"H_SET_ASR"}, \
-	{H_ASR_ON,			"H_ASR_ON"}, \
-	{H_ASR_OFF,			"H_ASR_OFF"}, \
-	{H_LOGICAL_CI_LOAD,		"H_LOGICAL_CI_LOAD"}, \
-	{H_LOGICAL_CI_STORE,		"H_LOGICAL_CI_STORE"}, \
-	{H_LOGICAL_CACHE_LOAD,		"H_LOGICAL_CACHE_LOAD"}, \
-	{H_LOGICAL_CACHE_STORE,		"H_LOGICAL_CACHE_STORE"}, \
-	{H_LOGICAL_ICBI,		"H_LOGICAL_ICBI"}, \
-	{H_LOGICAL_DCBF,		"H_LOGICAL_DCBF"}, \
-	{H_GET_TERM_CHAR,		"H_GET_TERM_CHAR"}, \
-	{H_PUT_TERM_CHAR,		"H_PUT_TERM_CHAR"}, \
-	{H_REAL_TO_LOGICAL,		"H_REAL_TO_LOGICAL"}, \
-	{H_HYPERVISOR_DATA,		"H_HYPERVISOR_DATA"}, \
-	{H_EOI,				"H_EOI"}, \
-	{H_CPPR,			"H_CPPR"}, \
-	{H_IPI,				"H_IPI"}, \
-	{H_IPOLL,			"H_IPOLL"}, \
-	{H_XIRR,			"H_XIRR"}, \
-	{H_PERFMON,			"H_PERFMON"}, \
-	{H_MIGRATE_DMA,			"H_MIGRATE_DMA"}, \
-	{H_REGISTER_VPA,		"H_REGISTER_VPA"}, \
-	{H_CEDE,			"H_CEDE"}, \
-	{H_CONFER,			"H_CONFER"}, \
-	{H_PROD,			"H_PROD"}, \
-	{H_GET_PPP,			"H_GET_PPP"}, \
-	{H_SET_PPP,			"H_SET_PPP"}, \
-	{H_PURR,			"H_PURR"}, \
-	{H_PIC,				"H_PIC"}, \
-	{H_REG_CRQ,			"H_REG_CRQ"}, \
-	{H_FREE_CRQ,			"H_FREE_CRQ"}, \
-	{H_VIO_SIGNAL,			"H_VIO_SIGNAL"}, \
-	{H_SEND_CRQ,			"H_SEND_CRQ"}, \
-	{H_COPY_RDMA,			"H_COPY_RDMA"}, \
-	{H_REGISTER_LOGICAL_LAN,	"H_REGISTER_LOGICAL_LAN"}, \
-	{H_FREE_LOGICAL_LAN,		"H_FREE_LOGICAL_LAN"}, \
-	{H_ADD_LOGICAL_LAN_BUFFER,	"H_ADD_LOGICAL_LAN_BUFFER"}, \
-	{H_SEND_LOGICAL_LAN,		"H_SEND_LOGICAL_LAN"}, \
-	{H_BULK_REMOVE,			"H_BULK_REMOVE"}, \
-	{H_MULTICAST_CTRL,		"H_MULTICAST_CTRL"}, \
-	{H_SET_XDABR,			"H_SET_XDABR"}, \
-	{H_STUFF_TCE,			"H_STUFF_TCE"}, \
-	{H_PUT_TCE_INDIRECT,		"H_PUT_TCE_INDIRECT"}, \
-	{H_CHANGE_LOGICAL_LAN_MAC,	"H_CHANGE_LOGICAL_LAN_MAC"}, \
-	{H_VTERM_PARTNER_INFO,		"H_VTERM_PARTNER_INFO"}, \
-	{H_REGISTER_VTERM,		"H_REGISTER_VTERM"}, \
-	{H_FREE_VTERM,			"H_FREE_VTERM"}, \
-	{H_RESET_EVENTS,		"H_RESET_EVENTS"}, \
-	{H_ALLOC_RESOURCE,		"H_ALLOC_RESOURCE"}, \
-	{H_FREE_RESOURCE,		"H_FREE_RESOURCE"}, \
-	{H_MODIFY_QP,			"H_MODIFY_QP"}, \
-	{H_QUERY_QP,			"H_QUERY_QP"}, \
-	{H_REREGISTER_PMR,		"H_REREGISTER_PMR"}, \
-	{H_REGISTER_SMR,		"H_REGISTER_SMR"}, \
-	{H_QUERY_MR,			"H_QUERY_MR"}, \
-	{H_QUERY_MW,			"H_QUERY_MW"}, \
-	{H_QUERY_HCA,			"H_QUERY_HCA"}, \
-	{H_QUERY_PORT,			"H_QUERY_PORT"}, \
-	{H_MODIFY_PORT,			"H_MODIFY_PORT"}, \
-	{H_DEFINE_AQP1,			"H_DEFINE_AQP1"}, \
-	{H_GET_TRACE_BUFFER,		"H_GET_TRACE_BUFFER"}, \
-	{H_DEFINE_AQP0,			"H_DEFINE_AQP0"}, \
-	{H_RESIZE_MR,			"H_RESIZE_MR"}, \
-	{H_ATTACH_MCQP,			"H_ATTACH_MCQP"}, \
-	{H_DETACH_MCQP,			"H_DETACH_MCQP"}, \
-	{H_CREATE_RPT,			"H_CREATE_RPT"}, \
-	{H_REMOVE_RPT,			"H_REMOVE_RPT"}, \
-	{H_REGISTER_RPAGES,		"H_REGISTER_RPAGES"}, \
-	{H_DISABLE_AND_GET,		"H_DISABLE_AND_GET"}, \
-	{H_ERROR_DATA,			"H_ERROR_DATA"}, \
-	{H_GET_HCA_INFO,		"H_GET_HCA_INFO"}, \
-	{H_GET_PERF_COUNT,		"H_GET_PERF_COUNT"}, \
-	{H_MANAGE_TRACE,		"H_MANAGE_TRACE"}, \
-	{H_GET_CPU_CHARACTERISTICS,	"H_GET_CPU_CHARACTERISTICS"}, \
-	{H_FREE_LOGICAL_LAN_BUFFER,	"H_FREE_LOGICAL_LAN_BUFFER"}, \
-	{H_QUERY_INT_STATE,		"H_QUERY_INT_STATE"}, \
-	{H_POLL_PENDING,		"H_POLL_PENDING"}, \
-	{H_ILLAN_ATTRIBUTES,		"H_ILLAN_ATTRIBUTES"}, \
-	{H_MODIFY_HEA_QP,		"H_MODIFY_HEA_QP"}, \
-	{H_QUERY_HEA_QP,		"H_QUERY_HEA_QP"}, \
-	{H_QUERY_HEA,			"H_QUERY_HEA"}, \
-	{H_QUERY_HEA_PORT,		"H_QUERY_HEA_PORT"}, \
-	{H_MODIFY_HEA_PORT,		"H_MODIFY_HEA_PORT"}, \
-	{H_REG_BCMC,			"H_REG_BCMC"}, \
-	{H_DEREG_BCMC,			"H_DEREG_BCMC"}, \
-	{H_REGISTER_HEA_RPAGES,		"H_REGISTER_HEA_RPAGES"}, \
-	{H_DISABLE_AND_GET_HEA,		"H_DISABLE_AND_GET_HEA"}, \
-	{H_GET_HEA_INFO,		"H_GET_HEA_INFO"}, \
-	{H_ALLOC_HEA_RESOURCE,		"H_ALLOC_HEA_RESOURCE"}, \
-	{H_ADD_CONN,			"H_ADD_CONN"}, \
-	{H_DEL_CONN,			"H_DEL_CONN"}, \
-	{H_JOIN,			"H_JOIN"}, \
-	{H_VASI_STATE,			"H_VASI_STATE"}, \
-	{H_ENABLE_CRQ,			"H_ENABLE_CRQ"}, \
-	{H_GET_EM_PARMS,		"H_GET_EM_PARMS"}, \
-	{H_GET_ENERGY_SCALE_INFO,	"H_GET_ENERGY_SCALE_INFO"}, \
-	{H_SET_MPP,			"H_SET_MPP"}, \
-	{H_GET_MPP,			"H_GET_MPP"}, \
-	{H_HOME_NODE_ASSOCIATIVITY,	"H_HOME_NODE_ASSOCIATIVITY"}, \
-	{H_BEST_ENERGY,			"H_BEST_ENERGY"}, \
-	{H_XIRR_X,			"H_XIRR_X"}, \
-	{H_RANDOM,			"H_RANDOM"}, \
-	{H_COP,				"H_COP"}, \
-	{H_GET_MPP_X,			"H_GET_MPP_X"}, \
-	{H_SET_MODE,			"H_SET_MODE"}, \
-	{H_REGISTER_PROC_TBL,		"H_REGISTER_PROC_TBL"}, \
-	{H_QUERY_VAS_CAPABILITIES,	"H_QUERY_VAS_CAPABILITIES"}, \
-	{H_INT_GET_SOURCE_INFO,		"H_INT_GET_SOURCE_INFO"}, \
-	{H_INT_SET_SOURCE_CONFIG,	"H_INT_SET_SOURCE_CONFIG"}, \
-	{H_INT_GET_QUEUE_INFO,		"H_INT_GET_QUEUE_INFO"}, \
-	{H_INT_SET_QUEUE_CONFIG,	"H_INT_SET_QUEUE_CONFIG"}, \
-	{H_INT_ESB,			"H_INT_ESB"}, \
-	{H_INT_RESET,			"H_INT_RESET"}, \
-	{H_RPT_INVALIDATE,		"H_RPT_INVALIDATE"}, \
-	{H_RTAS,			"H_RTAS"}, \
-	{H_LOGICAL_MEMOP,		"H_LOGICAL_MEMOP"}, \
-	{H_CAS,				"H_CAS"}, \
-	{H_UPDATE_DT,			"H_UPDATE_DT"}, \
-	{H_GET_PERF_COUNTER_INFO,	"H_GET_PERF_COUNTER_INFO"}, \
-	{H_SET_PARTITION_TABLE,		"H_SET_PARTITION_TABLE"}, \
-	{H_ENTER_NESTED,		"H_ENTER_NESTED"}, \
-	{H_TLB_INVALIDATE,		"H_TLB_INVALIDATE"}, \
-	{H_COPY_TOFROM_GUEST,		"H_COPY_TOFROM_GUEST"}
-
-
 #define kvm_trace_symbol_kvmret \
 	{RESUME_GUEST,			"RESUME_GUEST"}, \
 	{RESUME_GUEST_NV,		"RESUME_GUEST_NV"}, \
@@ -374,7 +239,7 @@ TRACE_EVENT(kvm_hcall_enter,
 
 	TP_printk("VCPU %d: hcall=%s GPR4-7=0x%lx,0x%lx,0x%lx,0x%lx",
 		   __entry->vcpu_id,
-		   __print_symbolic(__entry->req, kvm_trace_symbol_hcall),
+		   __print_symbolic(__entry->req, hcall_trace_symbols),
 		   __entry->gpr4, __entry->gpr5, __entry->gpr6, __entry->gpr7)
 );
 
-- 
2.56.0


