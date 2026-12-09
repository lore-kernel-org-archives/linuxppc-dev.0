Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1FA606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 21:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9S/oVAV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl8mb4jxYz30NF;
	Thu, 10 Dec 2026 08:56:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796845746;
	cv=none; b=II6KDAHtfr2Ii8RgnUMuHrkDfrh2eOHfZjTK2tLhsDvi9+29an/s2MAlo1ynrS/OJUm4C44/h4YcEVJ3HtcpW4Gtg/BBcqpmmI6S4dkDtggyz2dmEIoz6t5RHFUGslr4Xn/f7ITiHURn6fLIS4vS+kgb/UiwP6FbXEr+bvaqYNfsWNdJaeAJZ2kStGSTuoFHN8aFl9rWenEbYYR4gBbH9IwjvxAMLOtecMDHqVs3dlPVnfUSkLZ0tvLvzCe7zYmSJwMJjiNOD86pdlDaUa/B6o/SpKwlkhIIqZV0yAD02/I3PJVmNDfktwY/3SSbwLiixwcMzpI0sfFDWBJ18YAWkg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796845746; c=relaxed/relaxed;
	bh=OPC4ml6Vvk5KXxHr567smFWjAwP7oV8vUpwHpIpAtTY=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=ZO3OkYV4CFH0sAzXBDUBudG3Z5yEd8weIKoWbmwjUXfa5PSuEvtxF6RwwZShs5OuKYDNx9wEHHQW9cZbJZXU+C4Vr91EIJ0x1jLTICT2QD3RLbFz7DnZbBbpW/pXlqgrriqRa1kvPZaDFzs80oJ3p2+6TBiQDj+Uck1exSOJrbmE697uGwxlPUJRCn1F+SnCCJdjZQ29KhwCpWUU5NCYz5jAsqqZKcAUIuysUWbvwpA6YEsVeTvPbiAEC5Jpb2rrLV5r4NYMQU14XkdaktJtj3AK2dayVVyuiBUxDYqiDX0DJ8LBxDCis8rkVkBABkB3Fyagxbu1sTTw2LrhcOeXXA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9S/oVAV; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=mason@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9S/oVAV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=mason@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl5xt1DhGz2xsW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 06:49:06 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A20B43BB2;
	Wed,  9 Dec 2026 19:49:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01EB1F00A04;
	Wed,  9 Dec 2026 19:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845744;
	bh=OPC4ml6Vvk5KXxHr567smFWjAwP7oV8vUpwHpIpAtTY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=d9S/oVAV/iX5rbw6Op6uDnqDlnuJjhbTzfpOhYQ/4G6xTFiCXV6tRn1qCFrqlpjyU
	 1ctR+oXSt7Hu1ykfFpk3qqaWZ3tf8cnsZ9mvK+KoqeaeNjYXXkOfs79Dd5tHHPtZQF
	 VGXMtZegYmHhdnqU2JAY/zRIvdF+M4DTtFmRutoNnHGAZBTkpQMxfLBT7DfTgq9uIi
	 9zlIcOrr0QTaQvHZYw+u2ETSrSk8Xsy/OefR5xHsOdqwV3DpwvESCE+gydzITX1ipn
	 Sd0X3PQWvRwKPBHw9taasKb/god7xQNUQURYhieQeprjyw5Fl0HHh/YSO+X7i8/Ur4
	 KU3zhtC9PloNA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 33253780043;
	Wed,  9 Dec 2026 14:49:03 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 14:49:03 -0500
X-ME-Sender: <xms:rrAZa6YGAGAfBeWbLEkPFhaJKOUjI7aEoKbLIf0-4tCFY4vZicYa0w>
    <xme:rrAZa4PMktYxfICuNcCcjdEhuDQYzQJh58B9jbDvJkRn_sUBhoR1cTrF2Pu6CPN4B
    1rSa6Pwaiy5BTAixYudR5mEsJxspjOe4oBqJCbzQp2HvltQ1UFNSRU2>
X-ME-Proxy-Cause: dmFkZTEXC6Mt2DnNE2e55gqLp6C4UjlShKFe4AhdCtgCermjHR9LRALYF/qmH0NAFPyvhb
    7T6ZYsxWjbOvYeXoGVZJczoLE2SFriPdnddndUM2D5EIOz+4AXC8Fp2XVVgn7fenUjFz/t
    wBXZPLir8wWX+UfdJPc0jzgie5GUJFOeGaMzmjNGC7nsvSmiLsXZyrDmlWAoVThx+USCM9
    Jd+beMjBdGPJqA4BnQmSYH9pCIxc34wsA+zWpLxXHrgJ1hMs8PN6Rx4jHh3tQU6yZTtABn
    vYgSTyEmzX9SYGh2La5sBRUTwICQljoyzbkQaIrJQq+9oPzdTrocI6qiXzh+KAAuPBTWPM
    ecQg8l2PYbJ1UU7/sIwGBPymwFQP3XhE2D61wUlDSYiWoJhldiZ6aQ1ijKAyJI54EbebUw
    I6S1SgM+sToHgKzAD+11y8K6Jyb3xcC98h8TMlkpPqGQ/Ap77+ug4S3lUDz4eV/W5vqHJX
    zf0sZxm2PYTm96LpuaFX7+VjSqEkTvg6E13YExRtRHH9kLjEZSNnMITeSsbBJr9pjy9vOo
    YWFEl33+QdhGV44WefoH9OzWGmoXh2fjvpym5RSl7I2xtsGEQ6Tj5gX/B244cq9Fht4CDy
    ItiBIYXgs3YPhGKyUAhqGV3HJ3LaNJMwJHmtiEfPNEMZtan/Pr0vluRlL1GQ
X-ME-Proxy: <xmx:r7AZa53qxyR4G1PttsprKlB0iqIIn2G2yhjt0XnjsbHt1Sxj7X8t3A>
    <xmx:r7AZa-vmUyXvWCNBeuB5aSeNvEO9fVJqNseZ7aqT_M1sJ_ceVfM__g>
    <xmx:r7AZa5gDjzVYpqxaqneiiXQYXv6KrGfsy9DaQfTHQfXmt0oPoa6c6Q>
    <xmx:r7AZa9B4yOsrgNAQ7o38M_2eGxWo7wnzuDGKjzeb52UWKvIYXOTqHg>
    <xmx:r7AZaxXoTHB9xl_XNhbyBi7OmPbBRc9rR2nTD3ljT6eawrOVug7qONCH>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id E4611F60088; Wed,  9 Dec 2026 14:49:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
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
X-ThreadId: ARGbHQpDctHN
Date: Wed, 09 Dec 2026 14:48:41 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, jolsa@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, catalin.marinas@arm.com, will@kernel.org,
 mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 hpa@zytor.com, arnd@arndb.de, linux-arm-kernel@lists.infradead.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-arch@vger.kernel.org
Message-Id: <20261208213303.15984-3-mason@kernel.org>
In-Reply-To: <20261208213303.15984-1-mason@kernel.org>
References: <20261208213303.15984-1-mason@kernel.org>
Subject: [PATCH v3 2/2] fprobe: Remove asm/fprobe.h
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These headers encode fprobe pointers for the shadow stack, and nothing
uses them now that it has IDs instead.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 arch/arm64/include/asm/Kbuild       |  1 -
 arch/loongarch/include/asm/fprobe.h | 12 --------
 arch/powerpc/include/asm/fprobe.h   | 12 --------
 arch/riscv/include/asm/Kbuild       |  1 -
 arch/s390/include/asm/fprobe.h      | 10 -------
 arch/x86/include/asm/Kbuild         |  1 -
 include/asm-generic/fprobe.h        | 46 -----------------------------
 7 files changed, 83 deletions(-)
 delete mode 100644 arch/loongarch/include/asm/fprobe.h
 delete mode 100644 arch/powerpc/include/asm/fprobe.h
 delete mode 100644 arch/s390/include/asm/fprobe.h
 delete mode 100644 include/asm-generic/fprobe.h

diff --git a/arch/arm64/include/asm/Kbuild b/arch/arm64/include/asm/Kbuild
index 31441790b8082..5af30d772a8d0 100644
--- a/arch/arm64/include/asm/Kbuild
+++ b/arch/arm64/include/asm/Kbuild
@@ -8,7 +8,6 @@ syscall-y += unistd_32.h
 syscall-y += unistd_compat_32.h
 
 generic-y += early_ioremap.h
-generic-y += fprobe.h
 generic-y += mcs_spinlock.h
 generic-y += mmzone.h
 generic-y += qrwlock.h
diff --git a/arch/loongarch/include/asm/fprobe.h b/arch/loongarch/include/asm/fprobe.h
deleted file mode 100644
index 7af3b3126caf1..0000000000000
--- a/arch/loongarch/include/asm/fprobe.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_LOONGARCH_FPROBE_H
-#define _ASM_LOONGARCH_FPROBE_H
-
-/*
- * Explicitly undef ARCH_DEFINE_ENCODE_FPROBE_HEADER, because loongarch does not
- * have enough number of fixed MSBs of the address of kernel objects for
- * encoding the size of data in fprobe_header. Use 2-entries encoding instead.
- */
-#undef ARCH_DEFINE_ENCODE_FPROBE_HEADER
-
-#endif /* _ASM_LOONGARCH_FPROBE_H */
diff --git a/arch/powerpc/include/asm/fprobe.h b/arch/powerpc/include/asm/fprobe.h
deleted file mode 100644
index d64bc28fb3d3c..0000000000000
--- a/arch/powerpc/include/asm/fprobe.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_PPC_FPROBE_H
-#define _ASM_PPC_FPROBE_H
-
-#include <asm-generic/fprobe.h>
-
-#ifdef CONFIG_64BIT
-#undef FPROBE_HEADER_MSB_PATTERN
-#define FPROBE_HEADER_MSB_PATTERN	(PAGE_OFFSET & ~FPROBE_HEADER_MSB_MASK)
-#endif
-
-#endif /* _ASM_PPC_FPROBE_H */
diff --git a/arch/riscv/include/asm/Kbuild b/arch/riscv/include/asm/Kbuild
index 7721b63642f41..38d204ad0e1a5 100644
--- a/arch/riscv/include/asm/Kbuild
+++ b/arch/riscv/include/asm/Kbuild
@@ -4,7 +4,6 @@ syscall-y += syscall_table_64.h
 
 generic-y += early_ioremap.h
 generic-y += flat.h
-generic-y += fprobe.h
 generic-y += kvm_para.h
 generic-y += mmzone.h
 generic-y += mcs_spinlock.h
diff --git a/arch/s390/include/asm/fprobe.h b/arch/s390/include/asm/fprobe.h
deleted file mode 100644
index 5ef600b372f4b..0000000000000
--- a/arch/s390/include/asm/fprobe.h
+++ /dev/null
@@ -1,10 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_S390_FPROBE_H
-#define _ASM_S390_FPROBE_H
-
-#include <asm-generic/fprobe.h>
-
-#undef FPROBE_HEADER_MSB_PATTERN
-#define FPROBE_HEADER_MSB_PATTERN 0
-
-#endif /* _ASM_S390_FPROBE_H */
diff --git a/arch/x86/include/asm/Kbuild b/arch/x86/include/asm/Kbuild
index 47ef8cb482e3b..8414d0124381c 100644
--- a/arch/x86/include/asm/Kbuild
+++ b/arch/x86/include/asm/Kbuild
@@ -11,7 +11,6 @@ generated-y += xen-hypercalls.h
 generated-y += cpufeaturemasks.h
 
 generic-y += early_ioremap.h
-generic-y += fprobe.h
 generic-y += mcs_spinlock.h
 generic-y += mmzone.h
 generic-y += ring_buffer.h
diff --git a/include/asm-generic/fprobe.h b/include/asm-generic/fprobe.h
deleted file mode 100644
index 8659a4dc6eb6c..0000000000000
--- a/include/asm-generic/fprobe.h
+++ /dev/null
@@ -1,46 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * Generic arch dependent fprobe macros.
- */
-#ifndef __ASM_GENERIC_FPROBE_H__
-#define __ASM_GENERIC_FPROBE_H__
-
-#include <linux/bits.h>
-
-#ifdef CONFIG_64BIT
-/*
- * Encoding the size and the address of fprobe into one 64bit entry.
- * The 32bit architectures should use 2 entries to store those info.
- */
-
-#define ARCH_DEFINE_ENCODE_FPROBE_HEADER
-
-#define FPROBE_HEADER_MSB_SIZE_SHIFT (BITS_PER_LONG - FPROBE_DATA_SIZE_BITS)
-#define FPROBE_HEADER_MSB_MASK					\
-	GENMASK(FPROBE_HEADER_MSB_SIZE_SHIFT - 1, 0)
-
-/*
- * By default, this expects the MSBs in the address of kprobe is 0xf.
- * If any arch needs another fixed pattern (e.g. s390 is zero filled),
- * override this.
- */
-#define FPROBE_HEADER_MSB_PATTERN				\
-	GENMASK(BITS_PER_LONG - 1, FPROBE_HEADER_MSB_SIZE_SHIFT)
-
-#define arch_fprobe_header_encodable(fp)			\
-	(((unsigned long)(fp) & ~FPROBE_HEADER_MSB_MASK) ==	\
-	 FPROBE_HEADER_MSB_PATTERN)
-
-#define arch_encode_fprobe_header(fp, size)			\
-	(((unsigned long)(fp) & FPROBE_HEADER_MSB_MASK) |	\
-	 ((unsigned long)(size) << FPROBE_HEADER_MSB_SIZE_SHIFT))
-
-#define arch_decode_fprobe_header_size(val)			\
-	((unsigned long)(val) >> FPROBE_HEADER_MSB_SIZE_SHIFT)
-
-#define arch_decode_fprobe_header_fp(val)					\
-	((struct fprobe *)(((unsigned long)(val) & FPROBE_HEADER_MSB_MASK) |	\
-			   FPROBE_HEADER_MSB_PATTERN))
-#endif /* CONFIG_64BIT */
-
-#endif /* __ASM_GENERIC_FPROBE_H__ */

