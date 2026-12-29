Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C90606A68E
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 22:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6xpBWGy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzSt13XJcz30fh;
	Wed, 30 Dec 2026 09:43:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::52f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798584217;
	cv=none; b=nm3bkszWa/+gR5wLH8reml+26xoKoctOhPC6NZuVVmY8Ba7GD/oJNDmNBSvEsmvFanrUUDnC9PP9eVzepponyDqmRCKSsyUDjoWFLrya4rYZNR2sNHlOKXsmBKDVvemt8MowqTpLBwe5zAkHLoi5r8jDdh8bwPjvlFgbeDRfjLentsuJH+fHEy1OUWwatGSB4E5PKLyB8T87z5lu/g+NclgYQKRWROXob3cJ9U+cTB98yjDxSLKSl5qGfz3Io4EuF/2Scc1w+x5q6Ksqamc1AS2kMfmZmtPgBymZFDp7Xk6BgK3Y9P1gQkyv24Ytw4LOpOmZ14ZKN20Ry8XrMBySgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798584217; c=relaxed/relaxed;
	bh=g0vb0DyKsBqrgwcWIipqL3NK7voUaqs7AEmVWeR0Vh0=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=Ocy74vX4v3Cr79JLLG0GYBtomuOUHlFLaWEXZp8vP6YOFl33UgrZNqShEb2pR3/qiT/X4+LYVEXfbEDRezSLsLY0T+JDNGGZkegZFpp/cna6jcwP9P3z+IRRV3S0efZIoC0ocFcE7lcAH5fS6Y31MaNj1+hXgtdSSHckY8x5Bveyk+INbQ2RvWKdmiDchDaRqZs+7T+MFPM0Rno06XH8hlc0cQtOsOT356hIItQZ/wMiWUccwdmHKUOiQ2+V3RJ9+6UA2LctE7/0X9/KiFqDpTPKU5YHDDFiXOTH5N/CZKLnRv+Iq5OSc5gyZ6oeibpKj+GdUzGLo0eN011IZmGgVA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6xpBWGy; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6xpBWGy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com [IPv6:2a00:1450:4864:20::52f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzSt04vTjz2yQn
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 09:43:36 +1100 (AEDT)
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so8679117a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 14:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584212; x=1799189012; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g0vb0DyKsBqrgwcWIipqL3NK7voUaqs7AEmVWeR0Vh0=;
        b=x6xpBWGyJXwU8OdJKMXxObdUP30B1mV+K/4zAio9FwyjqOH4I1dWJB0XgfAiN3sh9c
         xkzg9sr+2/LiefGa6fCeHMv+PfEFdTWf8eQmlOiVrYr52cEk37UZiLKZWPrXQaJ/BHE9
         7YMQFuv8QUGLOqErAYY9hNGNZSnt0e0nqDC+GHJB2et9YwhVYTJgRU0Ua8VeqdyBpNKn
         bElhIShM9ANuBYwFNKdcleYM8Mcuc4pL/703RuoiGajfU9mA5QnTr3CbobSxmjLXRr5l
         tbuOKX4hpzhv6QQSBOM6uQUtGXw/Bidl87Ph09tG6IWeCOSQlT+IEhklivOmUW9EXXQC
         19dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584212; x=1799189012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g0vb0DyKsBqrgwcWIipqL3NK7voUaqs7AEmVWeR0Vh0=;
        b=ggjs6GvB7PCJhGanV4j/72pc861WrAaeVn9pspPPiYHKSMQ/KQNoZPpgfUNzjDzi1v
         gR+kQ1708eCVHD1kIvrNSnJT+zWMCexkxOMUoz3jWY+RB9gZ4hH4FI6LV1lGU00P35eS
         SsQWjMNtP/+I+kJ1zowG4FaZhv4IM4ueBiyhY2vqYIb4yXEjtPNEfLXAVV6qsJqmpVDh
         LfZOxMAuXnNiJGTAJeYxoV9Tp38i1QkoA6+NgKEkBLOuJONam48RsJWnj8YCw7h/Tf/r
         aJsar64FNkDJmM6Ctr30maP7/1YOTeUfM6P5iSWzZzjGgeS0St6hH/A5caIoTFc7fwzx
         wV+w==
X-Forwarded-Encrypted: i=1; AL+hErH/3DsXL4bdUQF84+qZPZFld0pb6FG7imvdGkvhbj1Q2l1ePAGAFZwjui0teyBZ6VycXU0ZuyQ7sRPf+xk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHvpeJLtZ/hHI6nXl/haZ18qGWiPlxD/njiW4btYE4e8lUmYAUG
	jNG+G+NX9CXwh0AS6OID2ip2j6AAAMODIP8Qh9Ne2l7H7agcWLFkH/p9
X-Gm-Gg: AZFdTZczcP1lPeQzekr1z2jjEHj49XoMdu4Rvhkvhu8dssARDB/51QF9K2Fpr+81P3X
	ywWTNzX5F0t3oVq3ItCzO0gnQZgi7YHuMDEAzmLwV+soCtBZxYHDiCchQczJAaH4G0eTO+wuTQR
	fex38U0WlQcdqN0n8v0lupy8QKGt1a+y7CYTpJQMIipJG473omJ5btcq4ea954lzpFGD0/ZOQvA
	GZ/06WJzmm82WE49NdaRkhNiBxG0+NjcoY6lEA/Eag8bjG73PaeAW9VNG0WGu6y7g5EkBhsXNGj
	DATmNPC59Zj4ClhGYhgoDrF56SqOLiCZIAqn6lu631FIg9mI/P+yu3r0/V49F4GkVezKbULwpl7
	4cU9mfdv1Vn75EDScqag08ZNRJNImg4FUePd+NJ29Ju7jC4oJu1Dm59UcVeW0/DfLf0JUa92w0c
	as7hv/px43Fl5njeJg1H+1vlynj9idgRsuCgbx8zMsLGSKy1E6jmfIe7YsB2jv6eYei8LRvv/1I
	MRqP4amGikYPlBQzOQ8tAz9ckdN+RSOFtx/l7JYvYNJYIi9Xov497BndzzkrQmLEcZxHJ4FRJ2i
	LViaZU5YsxWHm8EZp+UeoDp/NZtVr11BeWj3btaZd+gnkI8ZOWnK8Qt3nh819FZyHVZy0VWBVB/
	szVLfV54LezoefCWs8GUgifdxkDEzlxArD0HkRN6WqXrRzGil8sS8MUtUw2z6wJnIMK0RyTP78h
	tpKo44x6XIMOgMBjzWzbAUdto688oCu2porliq4iA3x0BCdSJvJLwYv/IqUR0QWw==
X-Received: by 2002:a05:6402:1a2f:b0:6d0:8094:f19e with SMTP id 4fb4d7f45d1cf-6d25b63beecmr9606068a12.0.1798584211405;
        Tue, 29 Dec 2026 14:43:31 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm8084924a12.25.2026.12.29.14.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:30 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	hbathini@linux.ibm.com,
	chleroy@kernel.org,
	naveen@kernel.org
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 1/3] bpf, powerpc: Fix division and modulo by a constant on PPC32
Date: Wed, 30 Dec 2026 01:43:21 +0300
Message-Id: <20261229224323.1656722-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229224323.1656722-1-utkuerol71@gmail.com>
References: <20261229224323.1656722-1-utkuerol71@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BPF_ALU64 | BPF_DIV | BPF_K by a power of two always shifts the high word
with srawi, and negates the dividend for a negative immediate. That is
neither of the two divisions BPF defines:

 - The unsigned division (off == 0) needs a logical shift, and a negative
   immediate is a divisor close to 2^64.
 - The signed division (off == 1) must round towards zero, not down.

For the unsigned division of a value loaded from a map:

  r6 = 0x37486f8a0000000f; r6 /= -128
    verifier: 0 or 1               JIT: 0xff916f20ebffffff
  r6 = 0xffff800000007fff; r6 /= 0x40000000
    verifier: 0 to 0x3ffffffff     JIT: 0xfffffffffffe0000

So the result can leave the range the verifier computed, and a dependent
access can be out of bounds. This was not demonstrated with an
out-of-bounds access yet.

BPF_ALU64 | BPF_MOD | BPF_K has the same problem with a negative immediate
when unsigned, and the 32-bit signed division by a power of two also
rounds down.

Use a logical shift for the unsigned division, and add the rounding bias
for the signed ones. Leave the unsigned 64-bit operations with a negative
immediate to the interpreter, like the other 64-bit divisions which the
JIT does not support. Do not use a shift for a 32-bit signed division by
INT_MIN.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-ppc
(mac99) with BPF_JIT_ALWAYS_ON=n: 2405 test cases for these operations gave
a different result before, and none after, in each of three boots.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 46 ++++++++++++++++++++++---------
 1 file changed, 33 insertions(+), 13 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index b27e418b3b82..f83787234474 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -501,11 +501,13 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				return -EINVAL;
 			if (imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
-			} else if (is_power_of_2((u32)imm)) {
-				if (off)
+			} else if (is_power_of_2((u32)imm) && !(off && imm < 0)) {
+				if (off) {
 					EMIT(PPC_RAW_SRAWI(dst_reg, src2_reg, ilog2(imm)));
-				else
-					EMIT(PPC_RAW_SRWI(dst_reg, src2_reg, ilog2(imm)));
+					EMIT(PPC_RAW_ADDZE(dst_reg, dst_reg));
+				} else {
+					EMIT(PPC_RAW_SRWI(dst_reg, src2_reg, ilog2((u32)imm)));
+				}
 			} else {
 				PPC_LI32(_R0, imm);
 				if (off)
@@ -542,9 +544,12 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_MOD | BPF_K: /* dst %= imm */
 			if (!imm)
 				return -EINVAL;
+			/* Unsigned: a negative imm is a divisor close to 2^64 */
+			if (!off && imm < 0)
+				return -EOPNOTSUPP;
 			if (imm < 0)
 				imm = -imm;
-			if (!is_power_of_2(imm))
+			if (!is_power_of_2((u32)imm))
 				return -EOPNOTSUPP;
 			if (imm == 1) {
 				EMIT(PPC_RAW_LI(dst_reg, 0));
@@ -565,23 +570,38 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_DIV | BPF_K: /* dst /= imm */
 			if (!imm)
 				return -EINVAL;
-			if (!is_power_of_2(abs(imm)))
+			/* Unsigned: a negative imm is a divisor close to 2^64 */
+			if (!off && imm < 0)
+				return -EOPNOTSUPP;
+			if (!is_power_of_2((u32)abs(imm)))
 				return -EOPNOTSUPP;
 
-			if (imm < 0) {
-				EMIT(PPC_RAW_SUBFIC(dst_reg, src2_reg, 0));
-				EMIT(PPC_RAW_SUBFZE(dst_reg_h, src2_reg_h));
-				imm = -imm;
-				src2_reg = dst_reg;
-			}
 			if (imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
+			} else if (imm == -1) {
+				EMIT(PPC_RAW_SUBFIC(dst_reg, src2_reg, 0));
+				EMIT(PPC_RAW_SUBFZE(dst_reg_h, src2_reg_h));
+			} else if (off) {
+				int shift = ilog2((u32)abs(imm));
+
+				/* Add 2^shift - 1 to a negative dividend to round to zero */
+				EMIT(PPC_RAW_SRAWI(_R0, src2_reg_h, 31));
+				EMIT(PPC_RAW_SRWI(_R0, _R0, 32 - shift));
+				EMIT(PPC_RAW_ADDC(dst_reg, src2_reg, _R0));
+				EMIT(PPC_RAW_ADDZE(dst_reg_h, src2_reg_h));
+				EMIT(PPC_RAW_SRWI(dst_reg, dst_reg, shift));
+				EMIT(PPC_RAW_RLWIMI(dst_reg, dst_reg_h, 32 - shift, 0, shift - 1));
+				EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg_h, shift));
+				if (imm < 0) {
+					EMIT(PPC_RAW_SUBFIC(dst_reg, dst_reg, 0));
+					EMIT(PPC_RAW_SUBFZE(dst_reg_h, dst_reg_h));
+				}
 			} else {
 				imm = ilog2(imm);
 				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 32 - imm, imm, 31));
 				EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg_h, 32 - imm, 0, imm - 1));
-				EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, imm));
+				EMIT(PPC_RAW_SRWI(dst_reg_h, src2_reg_h, imm));
 			}
 			break;
 		case BPF_ALU | BPF_NEG: /* (u32) dst = -dst */
-- 
2.34.1


