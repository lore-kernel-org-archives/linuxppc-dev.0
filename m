Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4DE606A33D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 07:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pVb+FBwe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdFP036nlz2yPq;
	Mon, 30 Nov 2026 18:03:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796022228;
	cv=none; b=eLb82N9r+WPptM7rQlCk/YlgtickwZnIj7eVhYSARxNlK3PdM6HIH6v8tbphVuiUF/OM3hd2T2nUvrQnc3oZwFFtGXBlCWQG+d/PUIGJ0SyrvUvkvMHERtznmyVgG17B5jbzzv6dfTHYT8TVoV5bvVEsWfJ7kmuXpHhXeIf0i184bFQ/ZdPVPOEJu3/1yeyW09ALSgRN6bMaMzk0eYlqNBVe0PmUbFy/LNP2W/h6RMiFjCAJJu9+0cIXcwzfDs07FUmDFi0tmuPu83xwdfN6U6686ZnvnbmJYR9aNKPl/CyvUbTKLyVZ2Lvpztpur3KVVBr7KiJooDS6GEdnmB532A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796022228; c=relaxed/relaxed;
	bh=Czn8fYKblcbUbiqRv1Cukcy7jgakDe6Sm5ow9YIvciQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bS6tJjH+UObMW43fo/jo9fxGRNM8rj+Ib0l21cz8yK8yoaPw0bZWRHl3PTBMo27xG0YNOLX3M1GooVaZv4eSbyAlG3DYll4ScuPyOPon8363sEPiDKpS5LNDLZAALBdZuMkWtMguz1wldeBJsziYRGZIcthPekqIa8qtsi3QeV6LRJnYd5nv3jHse1HjJDVL4V58I7dKD+E6fm1pofjjVYWTihT10DxD4fZSb4a8+PzLhQS/NNPeWJgu/V8raiAF4+YgdRRGn98FAWCSnqAf1BoMWABkODJ5HxKCqfVfl9vwyMCOEMpwMf7gs/jp0ZVwgvb48CphCJJFmdZiPM8vQw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pVb+FBwe; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pVb+FBwe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=shivani@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdFNz4dVBz2xNT
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 18:03:47 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Ylg71064199;
	Mon, 30 Nov 2026 07:03:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Czn8fYKblcbUbiqRv
	1Cukcy7jgakDe6Sm5ow9YIvciQ=; b=pVb+FBwebafZZ6yQQGMP3KzGubAqK3XF2
	YDBZjQUghYCtiK28yEF9+8a6mNIxGkjuE3JLyynOp5FW6AU4a7cw6s2g8RCUgWrD
	0yxvFlQ2fxKgl8e7lgVygA6X/lF0hsStfIVvONZ5iOqoHn2KlbAN3PGCBnUWlhB9
	MmZL6EZrx+nHIPmFC1KpnGzyHLPEug3Nz6Q8wKm61Zd0RvmDUddeaH56yAq8Mja/
	29o2a94CRmJoK6CU5VSSHQSWvjDNUK3g7jmHISnoUoTXxCZeDN53zkZ3V5D8+hiq
	MZEFArDeOgpFp9/9KIc2sddYS2o10069k3Ij2c2VWh1nJpKb0YkTw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchec1m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 07:03:18 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5JO8x634116;
	Mon, 30 Nov 2026 07:03:18 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgktxd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 07:03:18 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AU73ERB28967570
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 07:03:14 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 229E520040;
	Mon, 30 Nov 2026 07:03:14 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E02E32004B;
	Mon, 30 Nov 2026 07:03:11 +0000 (GMT)
Received: from li-1f41034c-3387-11b2-a85c-e9b9dc24f310.bl1-in.ibm.com (unknown [9.123.2.4])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 07:03:11 +0000 (GMT)
From: Shivani Nittor <shivani@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, hbathini@linux.ibm.com, chleroy@kernel.org,
        ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
        eddyz87@gmail.com, shuah@kernel.org, bpf@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] selftests/bpf: Add callx tests for PPC64
Date: Mon, 30 Nov 2026 12:33:07 +0530
Message-ID: <20261130070307.126765-2-shivani@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130070307.126765-1-shivani@linux.ibm.com>
References: <20261130070307.126765-1-shivani@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfX11G5IcIcAIoQ
 h3wQQXGrVG7Fr7k7qNi/sRgT59140u95Q1TA1nUr7ax2ASrdn3mvyA6L4pb7hm2FMtvfcEbJ31D
 hW4tKzusIAYZExm/alxF3lRifpvfO/QeXvhnHFYB201E5Tn7X4wz9nsSOlsXQzRVxQ25Wg0/TJ2
 LwDoai31idjE0HatbRpcor0RuqorRdhOkq8MpNv9Go1swdb1spMOzBEetzJYPifBV7qgPlJlQzN
 2pALNvH754KhAFyObgpGTJH6wHu1Kamzm12vATqJV5sSFieVs6fshxXKRGrZyTK1VhT2hM5rUTw
 iIbT3W/gv3ACtg5GAdLL60Qu53YuM5uWjwkXhgNjAMb2xnR3bJ+Cd93Yc5cmhHCcMMQnbKKOMpd
 Y8Pc17pL7kTSEXQiTDKM8I8cHaSncV+ByhqJKCx1p0hNuQtwiRXeefZtMxlpbDj1VxyZa4V4cnu
 fhc/acRR/gfn2jQanbw==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0d1fb7 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=BlJ_2VJjLSZJ9O1IrtYA:9
X-Proofpoint-ORIG-GUID: LG_WVvbdZQfrY7YZhX0HTTAESxvZb28N
X-Proofpoint-GUID: Sm_jjTfWbYCvByaRcRaQKCS4A5E_egkk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfX9zDH+9Y9DDzp
 kBbx5e2piSzw4fq4FeCawoyH/sz6fNMe9PaYQo9SFHdXvbgECSqWhZFUekeI3ek/6vbFIvxi2Ul
 lOpG0aNeez7tuQhO6Tw3J2lE/Qr5YpI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300026
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend the existing BPF CALLX selftests to support PPC64.

Enable the callx_func_ptr_map and callx_rodata_lskel tests for PPC64
by adding a PPC64 ELF ABI v2 condition to their architecture checks.
The gate uses (defined(__powerpc64__) && defined(_CALL_ELF) &&
_CALL_ELF == 2) to ensure tests run only on ELF ABI v2 builds,
where JIT CALLX support is enabled, and skip cleanly on ELF ABI v1
builds.

Also enable verifier_callx and verifier_callx_rodata for the PPC64
BPF target by adding __TARGET_ARCH_powerpc to their architecture
checks. This allows the verifier tests to exercise indirect calls
through function pointers, including pointers stored in read-only
data, for the PPC64 BPF target.

Signed-off-by: Shivani Nittor <shivani@linux.ibm.com>
---
 tools/testing/selftests/bpf/prog_tests/callx_func_ptr_map.c | 3 ++-
 tools/testing/selftests/bpf/prog_tests/callx_rodata_lskel.c | 3 ++-
 tools/testing/selftests/bpf/progs/verifier_callx.c          | 3 ++-
 tools/testing/selftests/bpf/progs/verifier_callx_rodata.c   | 3 ++-
 4 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/callx_func_ptr_map.c b/tools/testing/selftests/bpf/prog_tests/callx_func_ptr_map.c
index cc63b84e4d94..ddb488708b94 100644
--- a/tools/testing/selftests/bpf/prog_tests/callx_func_ptr_map.c
+++ b/tools/testing/selftests/bpf/prog_tests/callx_func_ptr_map.c
@@ -9,7 +9,8 @@
 #include <bpf/btf.h>
 
 #if defined(__x86_64__) || defined(__aarch64__) || \
-    (defined(__riscv) && __riscv_xlen == 64)
+    (defined(__riscv) && __riscv_xlen == 64) || \
+    (defined(__powerpc64__) && defined(_CALL_ELF) && _CALL_ELF == 2)
 
 #define CALLEE_INSN	6
 #define DATA		0x1234
diff --git a/tools/testing/selftests/bpf/prog_tests/callx_rodata_lskel.c b/tools/testing/selftests/bpf/prog_tests/callx_rodata_lskel.c
index f6ef67c3141e..80f029f358e1 100644
--- a/tools/testing/selftests/bpf/prog_tests/callx_rodata_lskel.c
+++ b/tools/testing/selftests/bpf/prog_tests/callx_rodata_lskel.c
@@ -4,7 +4,8 @@
 #include "callx_rodata.lskel.h"
 
 #if defined(__x86_64__) || defined(__aarch64__) || \
-    (defined(__riscv) && __riscv_xlen == 64)
+    (defined(__riscv) && __riscv_xlen == 64) || \
+    (defined(__powerpc64__) && defined(_CALL_ELF) && _CALL_ELF == 2)
 
 static void run(int prog_fd, int expected, const char *name)
 {
diff --git a/tools/testing/selftests/bpf/progs/verifier_callx.c b/tools/testing/selftests/bpf/progs/verifier_callx.c
index a12bc421e75c..b99eab7b3725 100644
--- a/tools/testing/selftests/bpf/progs/verifier_callx.c
+++ b/tools/testing/selftests/bpf/progs/verifier_callx.c
@@ -8,7 +8,8 @@
 
 /* gcc doesn't support indirect calls */
 #if defined(__clang__) && (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-    (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64))
+    (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+    defined(__TARGET_ARCH_powerpc))
 
 #define CALLX_INSN(DST, SRC, OFF, IMM) \
 	BPF_RAW_INSN(BPF_JMP | BPF_CALL | BPF_X, DST, SRC, OFF, IMM)
diff --git a/tools/testing/selftests/bpf/progs/verifier_callx_rodata.c b/tools/testing/selftests/bpf/progs/verifier_callx_rodata.c
index 6cf58ca9ac5b..56be21e7bbcd 100644
--- a/tools/testing/selftests/bpf/progs/verifier_callx_rodata.c
+++ b/tools/testing/selftests/bpf/progs/verifier_callx_rodata.c
@@ -8,7 +8,8 @@
 
 /* gcc doesn't support indirect calls */
 #if defined(__clang__) && (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
-    (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64))
+    (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64) || \
+    defined(__TARGET_ARCH_powerpc))
 
 /*
  * Read-only data with pointers to functions, where the compiler puts tables
-- 
2.52.0


