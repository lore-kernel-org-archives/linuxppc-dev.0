Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9850B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MEWQjxt1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jntnj2Rztz309L;
	Mon, 14 Dec 2026 19:36:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797237401;
	cv=none; b=lFDpX8EecLMCE1CZpyx50ABZA6eR4i1JzY54H334CAPW7kcznQCYNau/UHlKvR5ruO54R4mNHHm9vHdjya42tg0dKmKGrVCDTqhGEDVHWoQZQNIUjTEim+3ucbgwOu2E/kwbp+4eE6uk1BGF7M9/mQ/vjvtu2LRmZFokDXUSsGaG4Vm6+7w+6P61JVu8KiUJSxNO7j5dRAouvfkFTH8tB6nLX1ljP6inG5b1lcx9wkBMTAVBX6lyX7ixmmCsfAMhVzWsMCeu82HwTuJDG999CQFRhd7jEyXwcYTPrQYzYBCoJaZZG/0bdnABK7BZKqIvhq+G+7HxAVuLT0cSMqHwYA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797237401; c=relaxed/relaxed;
	bh=6HAfbkGOsf98mUm3RWZNHf8OuTcqdqyLEDcEfL36VOo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=e1UV8xxJNmq0ZWlCcFKqNCLUVcoXoQABCWFEkGC3xSSgFV5QlrnK7ZxoeLPxYKodrtnSClJ9EBoI2/W7N3Gjlgt0H3q2uA++iZPKwPua5adt1tv53XDA9sHSlqBy49G3Z/V3FzFQ4edqRjz11kapRcIdmPLri3jNpCISubRUd7GLx8FYHi6PCfI4B/0WGAofea/OyX4V85FadLKddDmnFCV8Dq5OTOP+Ey0TevGsrKrkQ3+JO8ptLDwRx6hZ91v/qRolUZ4004oeoURYf7OK02xGL74B6M0OuH7KjUlkcWH/3y0JgQOPNXVfAgzpn8Po+44qrzaodHDyk0EZ5ES6VA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MEWQjxt1; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MEWQjxt1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jntnh2xRMz30P3
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 19:36:40 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UWxr965164;
	Mon, 14 Dec 2026 08:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=6HAfbkGOsf98mUm3R
	WZNHf8OuTcqdqyLEDcEfL36VOo=; b=MEWQjxt1nsQLlk1WjuyUuKhPZ5f+F9YB6
	3h0w/906UaeSF9ybTYukgSQZ0EiU2CrD/ACtaYj2jTP2OG74Wr1PkitzjaAX3GoN
	//Q08Q/tjl+4L8WwxebZUuQp/ID0BD0HyoF1zpLgCUT3YEx5ZVPL8tFfCI5If6vO
	Oj6ogZFwZF4FJ48VkMUKbjRUdJzHJ7oonLfL1LCyBlaWqUCIy/nzV515sCwqTQcU
	dlWMhlPYLdqpUCRhKWu6lMz1YeeBmsAtPGS5clQBMDoePqqXWngmXFcquz1p2sfe
	ozhiZWeyJpuysdWuwlhNZ5vHijN1iErU2SL1tzlSHSHOn9Zv/lCTA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm7wds-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:36:17 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YJjR451760;
	Mon, 14 Dec 2026 08:36:16 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpm9d0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:36:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE8aFQD50397530
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 08:36:15 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 77C5F58052;
	Mon, 14 Dec 2026 08:36:15 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9F40A58062;
	Mon, 14 Dec 2026 08:36:07 +0000 (GMT)
Received: from li-4f5ba44c-27d4-11b2-a85c-a08f5b49eada.ibm.com.com (unknown [9.43.92.98])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 08:36:07 +0000 (GMT)
From: Sourabh Jain <sourabhjain@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
        hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com,
        venkat88@linux.ibm.com, stable@vger.kernel.org, haren@linux.ibm.com,
        kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org,
        akpm@linux-foundation.org, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH v4 2/4] powerpc/rtas: Add support for 64-bit RTAS
Date: Mon, 14 Dec 2026 14:05:41 +0530
Message-ID: <20261214083544.156366-3-sourabhjain@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1faa81 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=DK_zCW-mUeN1pVogSN8A:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-ORIG-GUID: 1ZzNs2J_CTAUPWHZ4cNH5YaNs9Ea6mkh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX+rcNvx8jWnrU
 KcISL3Bp7edQ4z4gScByOUNAVEiNVIjlhtYP6RvbRCour/snPEXws61pk86GEHGtkNt6nMpAzko
 sniGlCaaM72IPN1wZbVGMQf4HwLran8=
X-Proofpoint-GUID: iJYPO2kTzaxbhRkQ2mm9RtzCvyEwNeoC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX6TzmPyrnIB72
 flj32iWaN+A2x+3URb82hPuIHHLdZmDDau0IStkL6dT91SjKGMRlpgSXuaiXFgfa6h8AOLbrLbJ
 zQQxCel/+z2zFDKggLG7mb7baHex+RU4gKv043pWj3qDcSCAAOP6AZqmNph/McMb2WMvUTpA+/x
 cJz1Z72MgSs366p50kh/cMfoKDNWi5Sadp09TAHs+1wXs4MwOWhwFdRPyRQtHKWope60Xo2ozdd
 eed8hup/puku8NTDQ+6ULpWps8VZvqVyV5v0tAIEDce5PcdOWo8VXfHa2e2EmLnZxaxsjNCapVl
 969eXIsqPG67Md2ZgyNYJeYeZCtoTOkSe6kmlTxrFgWB4byt0bhPxMHw8nUdVONhY+PrEH8mvMe
 cdoXIjcAxrAf9eh5egXavWR33NoRtLBIG3i/HSlsVaOLmPhMISthEtrCpOK2CWnTkapYquqPHs+
 whBjups968Y32dFvufg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140033
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kernel currently uses 32-bit RTAS even when running in
64-bit mode. This limits the kernel's ability to execute RTAS
calls when loaded at addresses above the 4 GB boundary.

Upcoming patches in this series introduce support for split
crashkernel memory reservation, allowing kdump kernels to be
loaded at higher addresses, including above the 4 GB boundary.
To support this, the kernel needs 64-bit RTAS support. The same
requirement also applies to regular kernels loaded above the
4 GB boundary.

The problem occurs because the kernel clears the SF bit in the
MSR register (switching to 32-bit mode) before entering 32-bit
RTAS. Consequently, RTAS treats the return address as a 32-bit
value and cannot preserve its upper 32 bits. When the kernel is
loaded above 4 GB, the return address gets truncated, preventing
RTAS from returning to the correct kernel address and potentially
resulting in an exception and kernel panic.

Use 64-bit RTAS on systems where firmware advertises the
"ibm,rtas-64-capable" property. This allows RTAS to preserve
the full return address and return correctly to kernel addresses
above 4 GB.

The implementation includes:
- Detect 64-bit RTAS support using the firmware-provided
  "ibm,rtas-64-capable" property.
- Instantiate 64-bit RTAS using "instantiate-rtas-64".
- Pass RTAS arguments using a 64-bit argument structure and
  convert return values back to the existing 32-bit format.
- Set the SF bit in MSR when entering 64-bit RTAS.

If 64-bit RTAS is not supported or initialization fails, the
kernel falls back to 32-bit RTAS. High-address kdump kernels
will be restricted in this case by upcoming patches.

Signed-off-by: Sourabh Jain <sourabhjain@linux.ibm.com>
---
 arch/powerpc/include/asm/rtas-types.h |  8 +++++
 arch/powerpc/include/asm/rtas.h       |  2 ++
 arch/powerpc/kernel/prom_init.c       | 17 ++++++++--
 arch/powerpc/kernel/rtas.c            | 48 +++++++++++++++++++++++++--
 arch/powerpc/kernel/rtas_entry.S      | 17 +++++++++-
 5 files changed, 85 insertions(+), 7 deletions(-)

diff --git a/arch/powerpc/include/asm/rtas-types.h b/arch/powerpc/include/asm/rtas-types.h
index 5d40d187b965..8a54647a87f4 100644
--- a/arch/powerpc/include/asm/rtas-types.h
+++ b/arch/powerpc/include/asm/rtas-types.h
@@ -14,6 +14,14 @@ struct rtas_args {
 	rtas_arg_t *rets;     /* Pointer to return values in args[]. */
 } __aligned(8);
 
+struct rtas_args_64 {
+	__be64 token;
+	__be64 nargs;
+	__be64 nret;
+	__be64 args[16];
+	__be64 *rets;     /* Pointer to return values in args[]. */
+} __aligned(8);
+
 struct rtas_t {
 	unsigned long entry;		/* physical address pointer */
 	unsigned long base;		/* physical address pointer */
diff --git a/arch/powerpc/include/asm/rtas.h b/arch/powerpc/include/asm/rtas.h
index d046bbd5017d..aaa4c3bc1d61 100644
--- a/arch/powerpc/include/asm/rtas.h
+++ b/arch/powerpc/include/asm/rtas.h
@@ -10,6 +10,8 @@
 #include <linux/time.h>
 #include <linux/cpumask.h>
 
+extern int rtas_64;
+
 /*
  * Definitions for talking to the RTAS on CHRP machines.
  *
diff --git a/arch/powerpc/kernel/prom_init.c b/arch/powerpc/kernel/prom_init.c
index e8e071024da5..da3eb25f45f4 100644
--- a/arch/powerpc/kernel/prom_init.c
+++ b/arch/powerpc/kernel/prom_init.c
@@ -1865,6 +1865,7 @@ static void __init prom_instantiate_rtas(void)
 	u32 base, entry = 0;
 	__be32 val;
 	u32 size = 0;
+	u32 rtas_64 = 0;
 
 	prom_debug("prom_instantiate_rtas: start...\n");
 
@@ -1889,15 +1890,24 @@ static void __init prom_instantiate_rtas(void)
 		return;
 	}
 
+	/* Check for rtas 64-bit support */
+	if (prom_getprop(rtas_node, "ibm,rtas-64-capable",
+			 &val, sizeof(val)) != PROM_ERROR) {
+		rtas_64 = 1;
+		prom_debug("Node ibm,rtas-64-capable: %x\n", val);
+	}
+
 	prom_printf("instantiating rtas at 0x%x...", base);
 
+	const char *method = rtas_64 ? "instantiate-rtas-64" : "instantiate-rtas";
+
 	if (call_prom_ret("call-method", 3, 2, &entry,
-			  ADDR("instantiate-rtas"),
-			  rtas_inst, base) != 0
-	    || entry == 0) {
+			  ADDR(method), rtas_inst, base) != 0 ||
+			  entry == 0) {
 		prom_printf(" failed\n");
 		return;
 	}
+
 	prom_printf(" done\n");
 
 	reserve_mem(base, size);
@@ -1917,6 +1927,7 @@ static void __init prom_instantiate_rtas(void)
 	prom_debug("rtas base     = 0x%x\n", base);
 	prom_debug("rtas entry    = 0x%x\n", entry);
 	prom_debug("rtas size     = 0x%x\n", size);
+	prom_debug("rtas 64-bit   = 0x%x\n", rtas_64);
 
 	prom_debug("prom_instantiate_rtas: end...\n");
 }
diff --git a/arch/powerpc/kernel/rtas.c b/arch/powerpc/kernel/rtas.c
index 8d81c1e7a8db..9d56c503c9e5 100644
--- a/arch/powerpc/kernel/rtas.c
+++ b/arch/powerpc/kernel/rtas.c
@@ -45,6 +45,8 @@
 #include <asm/trace.h>
 #include <asm/udbg.h>
 
+int rtas_64;
+
 struct rtas_filter {
 	/* Indexes into the args buffer, -1 if not used */
 	const int buf_idx1;
@@ -569,6 +571,7 @@ static struct rtas_function rtas_function_table[] __ro_after_init = {
  */
 static DEFINE_RAW_SPINLOCK(rtas_lock);
 static struct rtas_args rtas_args;
+static struct rtas_args_64 rtas_args_64;
 
 /**
  * rtas_function_token() - RTAS function token lookup.
@@ -690,13 +693,48 @@ static const struct rtas_function *rtas_token_to_function(s32 token)
 	return NULL;
 }
 
+static void populate_rtas_args_64(struct rtas_args *args)
+{
+	int i;
+
+	rtas_args_64.token = cpu_to_be64((s64)(s32)be32_to_cpu(args->token));
+	rtas_args_64.nargs = cpu_to_be64((s64)(s32)be32_to_cpu(args->nargs));
+	rtas_args_64.nret  = cpu_to_be64((s64)(s32)be32_to_cpu(args->nret));
+	rtas_args_64.rets  = &rtas_args_64.args[be32_to_cpu(args->nargs)];
+
+	for (i = 0; i < be32_to_cpu(args->nargs); ++i)
+		rtas_args_64.args[i] = cpu_to_be64((s64)(s32)be32_to_cpu(args->args[i]));
+
+	for (i = 0; i < be32_to_cpu(args->nret); ++i)
+		rtas_args_64.rets[i] = 0;
+}
+
+static void rtas_args_copy_64_32(struct rtas_args *args)
+{
+	int i;
+
+	for (i = 0; i < (s32)be64_to_cpu(rtas_args_64.nret); ++i)
+		args->rets[i] = cpu_to_be32((s32)be64_to_cpu(rtas_args_64.rets[i]));
+}
+
 /* This is here deliberately so it's only used in this file */
 void enter_rtas(unsigned long);
 
+static void _do_enter_rtas_64(struct rtas_args *args)
+{
+	populate_rtas_args_64(args);
+	enter_rtas(__pa(&rtas_args_64));
+	rtas_args_copy_64_32(args);
+}
+
 static void __do_enter_rtas(struct rtas_args *args)
 {
-	enter_rtas(__pa(args));
-	srr_regs_clobbered(); /* rtas uses SRRs, invalidate */
+	if (rtas_64)
+		_do_enter_rtas_64(args);
+	else
+		enter_rtas(__pa(args));
+
+	srr_regs_clobbered();
 }
 
 static void __do_enter_rtas_trace(struct rtas_args *args)
@@ -2078,7 +2116,7 @@ void __init rtas_initialize(void)
 int __init early_init_dt_scan_rtas(unsigned long node,
 		const char *uname, int depth, void *data)
 {
-	const u32 *basep, *entryp, *sizep;
+	const u32 *basep, *entryp, *sizep, *val;
 
 	if (depth != 1 || strcmp(uname, "rtas") != 0)
 		return 0;
@@ -2086,6 +2124,10 @@ int __init early_init_dt_scan_rtas(unsigned long node,
 	basep  = of_get_flat_dt_prop(node, "linux,rtas-base", NULL);
 	entryp = of_get_flat_dt_prop(node, "linux,rtas-entry", NULL);
 	sizep  = of_get_flat_dt_prop(node, "rtas-size", NULL);
+	val    = of_get_flat_dt_prop(node, "ibm,rtas-64-capable", NULL);
+
+	if (val && *val)
+		rtas_64 = 1;
 
 #ifdef CONFIG_PPC64
 	/* need this feature to decide the crashkernel offset */
diff --git a/arch/powerpc/kernel/rtas_entry.S b/arch/powerpc/kernel/rtas_entry.S
index 6ce95ddadbcd..df776f0103c9 100644
--- a/arch/powerpc/kernel/rtas_entry.S
+++ b/arch/powerpc/kernel/rtas_entry.S
@@ -54,6 +54,10 @@ _ASM_NOKPROBE_SYMBOL(enter_rtas)
 /*
  * 32-bit rtas on 64-bit machines has the additional problem that RTAS may
  * not preserve the upper parts of registers it uses.
+ *
+ * Note: In 64-bit RTAS, the SF bit is set so that RTAS can return
+ * correctly if the return address is above 4 GB. Everything else
+ * works the same as in 32-bit RTAS.
  */
 _GLOBAL(enter_rtas)
 	mflr	r0
@@ -113,7 +117,18 @@ __enter_rtas:
 	 * from the saved MSR value and insert into the value RTAS will use.
 	 */
 	extrdi	r0, r6, 1, 63 - MSR_HV_LG
-	LOAD_REG_IMMEDIATE(r6, MSR_ME | MSR_RI)
+
+	LOAD_REG_ADDR(r7, rtas_64)	/* Load the address rtas_64 into r7 */
+	ld      r8, 0(r7)               /* Load the value of rtas_64 from memory into r8 */
+	cmpdi   r8, 0                   /* Compare r8 with 0 (check if rtas_64 is zero) */
+	beq     no_sf_bit               /* Branch to no_sf_bit if rtas_64 is zero */
+	LOAD_REG_IMMEDIATE(r6, MSR_ME | MSR_RI | MSR_SF)	/* r6 = ME|RI|SF */
+	b       continue
+
+no_sf_bit:
+	LOAD_REG_IMMEDIATE(r6, MSR_ME | MSR_RI)		/* r6 = ME|RI (NO SF bit in MSR) */
+
+continue:
 	insrdi	r6, r0, 1, 63 - MSR_HV_LG
 
 	li      r0,0
-- 
2.56.1


