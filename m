Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017EA606A68B
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 01:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WT9OOBD2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh9f93Tg4z2ylm;
	Sat, 05 Dec 2026 12:25:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796433921;
	cv=none; b=d8Fk8buENeb3X3MXT3KdaYKlei3wWXzi5B1BdRTfS34hyzsns2R4rIa8hN3vL2vSckeqsS6t05RfD9hzu8KvvXCwan/N70FMW1nBUmSAfGnSSPPeZ5pr/kINSxUiQxPbc2O/lMINX1DBcNYduN4Avv+cHhrVC7nw23vQYwxM4g+72aM6vw6oa6BDPluEUsWK5djq+dXkcgsEX04HukP4+QEsWJLzAE+pGJX2xIF8sn9fICDwrhjkrRmUXuvHNTNl+NBxnuyU9P7RiIXxk8c7UbARxoMC1Wc662ebQD5KOUO4bNhGECzF6RRH0mH3ALnhC4bmrdPtW7RqCF9/MOYc+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796433921; c=relaxed/relaxed;
	bh=/7U0hgxARFnE+H27qw8JNzb4/AFjqkuuXPs0ldlv+XU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=jhGFdUuySNcbX0n+VA/Tw/FCWBkXs/Cj+wTHCivw7WzoDDChGlxHBxfiEANYaormKr/1N8jvRX4rFWOwZ6otUC2ZQZCHY/B2luqotznnCwdDXGg/qwrXy8YE4MFMyE+NBj6YC1q5MO+xvgg/w6/j/TP0EeEGVhqFkKZ05Qeei44tCRumcVQvQKuxl9uCUmKsP5nNqLuXi7s5FkkQkIoVYl5Et3JPtKDwUbHgozmMpSKHAVzL2148w87Fla+6VfXe0AspTVfDOsGXjTlgq/7Dw2Xq85RjvDLt/VhXBWUy6s41Ryy3itusRcPhqkW/nA4Kqhq+ku/SXACFMysWyI7tNg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com; dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WT9OOBD2; dkim-atps=neutral; spf=pass (client-ip=115.124.30.113; helo=out30-113.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.alibaba.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=WT9OOBD2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.alibaba.com (client-ip=115.124.30.113; helo=out30-113.freemail.mail.aliyun.com; envelope-from=jiangtianfeng@linux.alibaba.com; receiver=lists.ozlabs.org)
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh9f64BTGz3bc6
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 12:25:18 +1100 (AEDT)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796433913; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/7U0hgxARFnE+H27qw8JNzb4/AFjqkuuXPs0ldlv+XU=;
	b=WT9OOBD2uVbJOHUUygXB2VGBPCPXc5w1J463bZ8fBvdxdOT7EDbbWju9WkZVFnVJno6xO+zOnZChnnJVVfOzCum97sRZKrS5PkBgrjIestFseFoPO4OSDJy5CBs+PViAJcwj5zf7oFljz1ld6S4lv7/ZCDq9rc6K8uWS8tJHMXc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=73;SR=0;TI=SMTPD_---0XGISF7Q_1796433908;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGISF7Q_1796433908 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 09:25:10 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	akpm@linux-foundation.org,
	rafael@kernel.org
Cc: mark.rutland@arm.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	nikumbh.adi@gmail.com,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	lenb@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	tianruidong@linux.alibaba.com,
	tongweilin@linux.alibaba.com,
	baolin.wang@linux.alibaba.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	ljs@kernel.org,
	surenb@google.com,
	shivankg@amd.com,
	wangkefeng.wang@huawei.com,
	xiangzao@linux.alibaba.com,
	ying.huang@linux.alibaba.com,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	ziy@nvidia.com,
	tujinjiang@huawei.com,
	mgorman@techsingularity.net,
	kaitao.cheng@linux.dev,
	chengkaitao@kylinos.cn,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	kees@kernel.org,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	glider@google.com,
	ryabinin.a.a@gmail.com,
	vincenzo.frascino@arm.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-acpi@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linuxppc-dev@lists.ozlabs.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v16 4/9] arm64: enable recover from synchronous external abort in kernel context
Date: Sat,  5 Dec 2026 09:24:29 +0800
Message-ID: <20261205012435.1406255-5-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
References: <20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruidong Tian <tianruidong@linux.alibaba.com>

For the arm64 kernel, when it processes hardware memory errors for
synchronize notifications(do_sea()), if the errors is consumed within the
kernel, the current processing is panic. However, it is not optimal.

Take copy_from/to_user for example, If ld* triggers a memory error, even in
kernel mode, only the associated process is affected. Killing the user
process and isolating the corrupt page is a better choice.

Add new fixup type EX_TYPE_KACCESS_SEA to identify insn that can recover
from memory errors triggered by access to kernel memory, and this fixup
type is used in __arch_copy_to_user(), This make the regular copy_to_user()
will handle kernel memory errors.

[Ruidong: modify subject and rename EX_TYPE_KACCESS_ERR_ZERO_MEM_ERR to
EX_TYPE_KACCESS_SEA]

Also reject EX_TYPE_KACCESS_SEA in insn_may_access_user(). These entries
mark kernel source accesses, not user accesses. Treating them as uaccess
could route a TTBR0/PAN fault through user fault handling instead of
preserving the kernel-access checks.

A successful GHES claim is not sufficient to skip a kernel instruction.
Only an exact EL1 data abort with FSC_EXTABT, no S1PTW and SET=0 is
eligible for an explicit SEA fixup. SET=0 means UER on RAS systems and is
RES0 on non-RAS systems; UC, UEO and other encodings are rejected. UEO
support is left for a separate RAS-version-aware change with
fault-injection coverage. Instruction aborts, table-walk/parity errors and
faults without a suitable handler continue through the existing failure
path. Do not use the SError-only AET encoding for this decision.

Pass the real ESR to fixup_exception_me() and handle EX_TYPE_UACCESS_CPY
with the existing direction-aware handler. The SEA-only path additionally
accepts copy_to_user's kernel source read, matching its scalar path;
copy_from_user's kernel destination and all ordinary translation faults
remain unchanged. MOPS usercopy faults bypass the single-byte try-harder
path so a zero-progress fault cannot repeat the same access.

This bypass applies to ordinary MOPS faults as well: a zero-progress fault
may return the full residual instead of first retrying one byte. This is an
intentional conservative change to avoid repeating an SEA. Scalar faults
retain the existing try-harder behavior.

EX_TYPE_KACCESS_SEA accepts source reads only. In particular, a MOPS
destination write is not implicitly recovered by annotating the whole copy
instruction.

Qoder, an AI coding assistant, helped review the extable type usage and
TTBR0/PAN negative path, restrict the recoverable SEA/SET conditions, and
review the MOPS uaccess direction and repeated-fault paths.

Signed-off-by: Tong Tiangen <tongtiangen@huawei.com>
Signed-off-by: Ruidong Tian <tianruidong@linux.alibaba.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 arch/arm64/include/asm/asm-extable.h |  5 +++
 arch/arm64/include/asm/asm-uaccess.h |  4 +++
 arch/arm64/include/asm/extable.h     |  1 +
 arch/arm64/lib/copy_from_user.S      |  6 ++--
 arch/arm64/lib/copy_to_user.S        | 16 +++++-----
 arch/arm64/mm/extable.c              | 47 +++++++++++++++++++++++++---
 arch/arm64/mm/fault.c                | 38 +++++++++++++++++-----
 7 files changed, 96 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/include/asm/asm-extable.h b/arch/arm64/include/asm/asm-extable.h
index 06b19023939b..8450ec5a3af6 100644
--- a/arch/arm64/include/asm/asm-extable.h
+++ b/arch/arm64/include/asm/asm-extable.h
@@ -10,6 +10,7 @@
 #define EX_TYPE_ACCESS_ERR_ZERO		2
 #define EX_TYPE_UACCESS_CPY		3
 #define EX_TYPE_LOAD_UNALIGNED_ZEROPAD	4
+#define EX_TYPE_KACCESS_SEA		5
 
 /* Data fields for EX_TYPE_ACCESS_ERR_ZERO */
 #define EX_DATA_REG_ERR_SHIFT	0
@@ -76,6 +77,10 @@
 	__ASM_EXTABLE_RAW(\insn, \fixup, EX_TYPE_UACCESS_CPY, \uaccess_is_write)
 	.endm
 
+	.macro          _asm_extable_kaccess_sea, insn, fixup
+	__ASM_EXTABLE_RAW(\insn, \fixup, EX_TYPE_KACCESS_SEA, 0)
+	.endm
+
 #else /* __ASSEMBLER__ */
 
 #include <linux/stringify.h>
diff --git a/arch/arm64/include/asm/asm-uaccess.h b/arch/arm64/include/asm/asm-uaccess.h
index 12aa6a283249..27bf8edbf597 100644
--- a/arch/arm64/include/asm/asm-uaccess.h
+++ b/arch/arm64/include/asm/asm-uaccess.h
@@ -57,6 +57,10 @@ alternative_else_nop_endif
 	.endm
 #endif
 
+#define KERNEL_SEA(l, x...)			\
+9999:	x;					\
+	_asm_extable_kaccess_sea	9999b, l
+
 #define USER(l, x...)				\
 9999:	x;					\
 	_asm_extable_uaccess	9999b, l
diff --git a/arch/arm64/include/asm/extable.h b/arch/arm64/include/asm/extable.h
index 9dc39612bdf5..87fba582b5a7 100644
--- a/arch/arm64/include/asm/extable.h
+++ b/arch/arm64/include/asm/extable.h
@@ -48,4 +48,5 @@ bool ex_handler_bpf(const struct exception_table_entry *ex,
 #endif /* !CONFIG_BPF_JIT */
 
 bool fixup_exception(struct pt_regs *regs, unsigned long esr);
+bool fixup_exception_me(struct pt_regs *regs, unsigned long esr);
 #endif
diff --git a/arch/arm64/lib/copy_from_user.S b/arch/arm64/lib/copy_from_user.S
index 400057d607ec..04f152ff5b03 100644
--- a/arch/arm64/lib/copy_from_user.S
+++ b/arch/arm64/lib/copy_from_user.S
@@ -54,7 +54,7 @@
 
 	.macro cpy1 dst, src, count
 	.arch_extension mops
-	USER_CPY(9997f, 0, cpyfprt [\dst]!, [\src]!, \count!)
+	USER_CPY(9998f, 0, cpyfprt [\dst]!, [\src]!, \count!)
 	USER_CPY(9996f, 0, cpyfmrt [\dst]!, [\src]!, \count!)
 	USER_CPY(9996f, 0, cpyfert [\dst]!, [\src]!, \count!)
 	.endm
@@ -69,9 +69,11 @@ SYM_FUNC_START(__arch_copy_from_user)
 	ret
 
 	// Exception fixups
-9996:	b.cs	9997f
+	// MOPS faults skip the zero-progress retry to avoid repeating an SEA.
+9996:	b.cs	9998f
 	// Registers are in Option A format
 	add	dst, dst, count
+	b	9998f
 9997:	cmp	dst, dstin
 	b.ne	9998f
 	// Before being absolutely sure we couldn't copy anything, try harder
diff --git a/arch/arm64/lib/copy_to_user.S b/arch/arm64/lib/copy_to_user.S
index 819f2e3fc7a9..451bfeb0143b 100644
--- a/arch/arm64/lib/copy_to_user.S
+++ b/arch/arm64/lib/copy_to_user.S
@@ -20,7 +20,7 @@
  *	x0 - bytes not copied
  */
 	.macro ldrb1 reg, ptr, val
-	ldrb  \reg, [\ptr], \val
+	KERNEL_SEA(9998f, ldrb  \reg, [\ptr], \val)
 	.endm
 
 	.macro strb1 reg, ptr, val
@@ -28,7 +28,7 @@
 	.endm
 
 	.macro ldrh1 reg, ptr, val
-	ldrh  \reg, [\ptr], \val
+	KERNEL_SEA(9998f, ldrh  \reg, [\ptr], \val)
 	.endm
 
 	.macro strh1 reg, ptr, val
@@ -36,7 +36,7 @@
 	.endm
 
 	.macro ldr1 reg, ptr, val
-	ldr \reg, [\ptr], \val
+	KERNEL_SEA(9998f, ldr \reg, [\ptr], \val)
 	.endm
 
 	.macro str1 reg, ptr, val
@@ -44,7 +44,7 @@
 	.endm
 
 	.macro ldp1 reg1, reg2, ptr, val
-	ldp \reg1, \reg2, [\ptr], \val
+	KERNEL_SEA(9998f, ldp \reg1, \reg2, [\ptr], \val)
 	.endm
 
 	.macro stp1 reg1, reg2, ptr, val
@@ -53,7 +53,7 @@
 
 	.macro cpy1 dst, src, count
 	.arch_extension mops
-	USER_CPY(9997f, 1, cpyfpwt [\dst]!, [\src]!, \count!)
+	USER_CPY(9998f, 1, cpyfpwt [\dst]!, [\src]!, \count!)
 	USER_CPY(9996f, 1, cpyfmwt [\dst]!, [\src]!, \count!)
 	USER_CPY(9996f, 1, cpyfewt [\dst]!, [\src]!, \count!)
 	.endm
@@ -68,13 +68,15 @@ SYM_FUNC_START(__arch_copy_to_user)
 	ret
 
 	// Exception fixups
-9996:	b.cs	9997f
+	// MOPS faults skip the zero-progress retry to avoid repeating an SEA.
+9996:	b.cs	9998f
 	// Registers are in Option A format
 	add	dst, dst, count
+	b	9998f
 9997:	cmp	dst, dstin
 	b.ne	9998f
 	// Before being absolutely sure we couldn't copy anything, try harder
-	ldrb	tmp1w, [srcin]
+KERNEL_SEA(9998f, ldrb	tmp1w, [srcin])
 USER(9998f, sttrb tmp1w, [dst])
 	add	dst, dst, #1
 9998:	sub	x0, end, dst			// bytes not copied
diff --git a/arch/arm64/mm/extable.c b/arch/arm64/mm/extable.c
index 402c5db692ff..5ea013a3247c 100644
--- a/arch/arm64/mm/extable.c
+++ b/arch/arm64/mm/extable.c
@@ -30,6 +30,9 @@ bool insn_may_access_user(unsigned long addr, unsigned long esr)
 	switch (ex->type) {
 	case EX_TYPE_UACCESS_CPY:
 		return cpy_faulted_on_uaccess(ex, esr);
+	case EX_TYPE_KACCESS_SEA:
+		/* These entries mark kernel source accesses, not uaccess. */
+		return false;
 	default:
 		return true;
 	}
@@ -55,10 +58,14 @@ static bool ex_handler_access_err_zero(const struct exception_table_entry *ex,
 }
 
 static bool ex_handler_uaccess_cpy(const struct exception_table_entry *ex,
-				   struct pt_regs *regs, unsigned long esr)
+				   struct pt_regs *regs, unsigned long esr,
+				   bool allow_kernel_source)
 {
-	/* Do not fix up faults on kernel memory accesses */
-	if (!cpy_faulted_on_uaccess(ex, esr))
+	/* Only SEA may also accept copy_to_user's kernel source read. */
+	if (!cpy_faulted_on_uaccess(ex, esr) &&
+	    !(allow_kernel_source &&
+	      FIELD_GET(EX_DATA_UACCESS_WRITE, ex->data) &&
+	      !(esr & ESR_ELx_WNR)))
 		return false;
 
 	regs->pc = get_ex_fixup(ex);
@@ -101,10 +108,42 @@ bool fixup_exception(struct pt_regs *regs, unsigned long esr)
 	case EX_TYPE_ACCESS_ERR_ZERO:
 		return ex_handler_access_err_zero(ex, regs);
 	case EX_TYPE_UACCESS_CPY:
-		return ex_handler_uaccess_cpy(ex, regs, esr);
+		return ex_handler_uaccess_cpy(ex, regs, esr, false);
 	case EX_TYPE_LOAD_UNALIGNED_ZEROPAD:
 		return ex_handler_load_unaligned_zeropad(ex, regs);
+	/*
+	 * Kernel address faults (e.g. copy_to_user reading from kernel src).
+	 * Do not fixup here: a translation fault on a kernel address is a
+	 * kernel bug (e.g. NULL pointer dereference) and must oops.
+	 * Only SEA (hardware memory error) should be fixed up, which is
+	 * handled by fixup_exception_me() through the do_sea path.
+	 */
+	case EX_TYPE_KACCESS_SEA:
+		return false;
 	}
 
 	BUG();
 }
+
+bool fixup_exception_me(struct pt_regs *regs, unsigned long esr)
+{
+	const struct exception_table_entry *ex;
+
+	ex = search_exception_tables(instruction_pointer(regs));
+	if (!ex)
+		return false;
+
+	switch (ex->type) {
+	case EX_TYPE_ACCESS_ERR_ZERO:
+		return ex_handler_access_err_zero(ex, regs);
+	case EX_TYPE_UACCESS_CPY:
+		return ex_handler_uaccess_cpy(ex, regs, esr, true);
+	case EX_TYPE_KACCESS_SEA:
+		if (esr & ESR_ELx_WNR)
+			return false;
+		regs->pc = get_ex_fixup(ex);
+		return true;
+	}
+
+	return false;
+}
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..d8ff65c86728 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -874,21 +874,43 @@ static int do_bad(unsigned long far, unsigned long esr, struct pt_regs *regs)
 	return 1; /* "fault" */
 }
 
+/*
+ * APEI claimed this as a firmware-first notification.
+ * Some processing deferred to task_work before ret_to_user().
+ */
+static int do_apei_claim_sea(struct pt_regs *regs, unsigned long esr)
+{
+	int ret;
+
+	ret = apei_claim_sea(regs);
+	if (ret)
+		return ret;
+
+	if (user_mode(regs))
+		return 0;
+
+	/* A GHES claim alone does not make a kernel exception safe to skip. */
+	if (!is_el1_data_abort(esr) ||
+	    (esr & ESR_ELx_FSC) != ESR_ELx_FSC_EXTABT ||
+	    (esr & ESR_ELx_S1PTW) ||
+	    (esr & ESR_ELx_SET_MASK))
+		return -ENOENT;
+
+	if (!fixup_exception_me(regs, esr))
+		return -ENOENT;
+
+	return 0;
+}
+
 static int do_sea(unsigned long far, unsigned long esr, struct pt_regs *regs)
 {
 	const struct fault_info *inf;
 	unsigned long siaddr;
 
-	inf = esr_to_fault_info(esr);
-
-	if (user_mode(regs) && apei_claim_sea(regs) == 0) {
-		/*
-		 * APEI claimed this as a firmware-first notification.
-		 * Some processing deferred to task_work before ret_to_user().
-		 */
+	if (do_apei_claim_sea(regs, esr) == 0)
 		return 0;
-	}
 
+	inf = esr_to_fault_info(esr);
 	if (esr & ESR_ELx_FnV) {
 		siaddr = 0;
 	} else {
-- 
2.47.3


