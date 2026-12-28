Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB25606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 12:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8JnhAgF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyZgP52GSz30Ng;
	Mon, 28 Dec 2026 23:01:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798459281;
	cv=none; b=eVXUzZwrJ+s+P3p+WyqGTwD4xvoQAGW/uV5MbbB5kw7ivknnZsvV1I5EuEaW6vD0Wi3avCV+4rWiIwznZOlM46uWp5JO01gAjUZJj343EEPlS7a68eM08s6Yr2gO5Pp2tPIbiLW+8rVNkbopQ/hYDdLsqtjj8avWfw/jf+oW0+4ryFGsL1/rMHdlzKWWJyKBOBvjwN844lG0IZJRLMykn5KG+2LdW8OtZRqMe7wBdPy4s01gv3BWgK7HVv1JD36wLQUlJLuEjMaosmKTMhxkxJWhUlB29LPs/bd8GMGXObbz0VmK/0gzYX+Sg3wvd77F2GrU1QuplzsqPd1xPfKZig==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798459281; c=relaxed/relaxed;
	bh=a7nZi3/fj7+/9qOVsAG40/m47mP6fgI/qqqUsVwmQvs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=nh0j4mD9DGQBsUvBtYoNEEq4tPEx+lYKBtwUhT5qCnTTm8V+k/BK4JZe9ILfS7q6NcuV8xmd9XYwNVSiyGUxqVMfqPjp+nD4xBIPObFImjz8CCUc/osr2Tg/SFpGYIMO6/m1b+eXNaDIBK4Ho/Fc/AIh6ku0rzEVkHAtMkwIiBzI2YjOrvsCWvunQP+1R9MR3Tw6HnMTsIPfomXupLz9c4WgYx+/cgOedEN0HzNR9nU6lycmw24Y1tyIdCmXlI82xguqvWmtn8YjJU5ZVTPuGbmHtrbDF96KuFcsF5zJKWIVhkyFKqLlNOFrGG6cmEsYl/NpN735ZVrb1DEIWCozCg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8JnhAgF; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8JnhAgF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com [IPv6:2a00:1450:4864:20::32f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyZgN4T1Jz2ykX
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 23:01:20 +1100 (AEDT)
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so48242055e9.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 04:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459277; x=1799064077; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7nZi3/fj7+/9qOVsAG40/m47mP6fgI/qqqUsVwmQvs=;
        b=i8JnhAgFh/Ky9DKhWoRcTyEhueRwhIHthiEgbVfp04q/QYzq+wtEgArGyJ8H8lE2lp
         xy9gzOkvaspZmJGx461oWkDQIiG9h9e4pp9Fyd6xUcbpdFOCRkRj9DQoF7n+sJU5O639
         AdKbxYRNPYpEm9yWAP2+QN5g4s22U/vfWUm2yyzSo72VwT/UN83+4N5/VaLDC7EH63dj
         XXxtiMs4Ui6++RN4Vx+JFpJwmY66Gf8u4H8RqgwaHx/B7IorNYMtiyknGSbqMIoPT3XH
         jV8wirS3pinOskM+QCcRAOaKXvOdvGa93UfpQGXeJQTbDV8GDyOvWJCN2HgfkW6v1S2M
         gEtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459277; x=1799064077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a7nZi3/fj7+/9qOVsAG40/m47mP6fgI/qqqUsVwmQvs=;
        b=u3uuurNpMtMqph57nGANbBZ+jybmIL1os+jc03VpsAH3+NUwhLmdFeF6Opu1simaR3
         4+SqFSbaCFwUL3SxW5gqTklBOYgfpLXQV53jv7/v/cW5memuE67JvooMr55Pgt9tCmRf
         IZARdNzG38TsJF8AqUTCQOgGlHCQpvXd7s7KjfMvi54SMPdoKzcHwhmI9QMz2iczOOt7
         7l0NCR4h8GBVIUS/dqA8Q2uiNhuWHHZBqkOWj3KUuC5oFGmj/Qh59ukVaSOkRX3miYkw
         qdLdYwr5Ni7OTizBwJhBkyM7TMUDkp2IM8FohE4pII5yAcn1u1Bo+FMTbCM8lqt3J/+e
         9VXQ==
X-Forwarded-Encrypted: i=1; AL+hErEsLBp8GMA5TW/OYOfW52bZ6gcLTg9qh84faXo9mga8d2R0U1faTxaN5NnTmgQ+9i8uVTdYIG2GrARdBKA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGQRiENYqQ/jKF4TZaL/mU4huqGzC0NCabe2f2IVLW2nnY8HUqL
	ine1DkwdK5yteqcvOLQgAa3BwcxfkawdS8hUvveaVDVh1UvqdeNm97Ob
X-Gm-Gg: AZFdTZeXPGJMRgRrOyvIsCRqL7qlDtLmAy6o8oXI4iYt4fFFmhEQ1mNXix1pnU8g5wv
	3ok8DEdUDY4hHeMvUYSzDhPZDytWMX3Cp9qBvw15EfzJmT6krPhza4BSdCGREntglfMjEwSPeSu
	sJzR79GNP+DrD0RzlnLdfReZ2L421OE57l7Kkv7BnI4StqUe1cTXJv7PzbY8BySP5rlUgkeZUVv
	GL4DhsxGPvDisQ2XQrvBBwccrFbPHLCImV2e6T3rKDZL/xqVPZvEK7xIdgu54LW26dA+NhEegHl
	BAK8EJGPvxCKWaFL1aEGPFmY4J5c7SIbSV03lNw7TJDL5mSZzjOVP2zvyZiFdqe0K73Bbo3IwUo
	lsuxoMnH2RiBvK/K17x/xFsZTBAVSK2AR/u4XzLyDCsJ56spigXHHDyczrFktt+wy2NoiEa7k2Q
	We6X20pIiejvxqdM0/IZGnguX775qV/bvTq+n1BOwGMYcuGo2eg7xSbIRosUkw5CENHTNlfU3I8
	ZZozPeIf85jSrk/kiH/nIpwzfncD0uZdZFEWsKEUAa5kNJAaeBju/WiODeHlkuUJqwLFK0wIm7A
	cCcheXbu1dK4581JrO9YOUTmazjY3ndLS8l03Q/zSFu38di6P5/u8KN4/M08/cVOko4hEg4Ti0O
	0iQu4KQevbhj4hVPLk/KJprqZfOBKAoV4JJmSNOlbUh58K0uJ5crgudTX/eSrmzS5jHm8nl3eXv
	Mie/HGkakHJP9GuBnE7EZ9E+lCBQWRISL6bXafBOZFhlOyjSjirwfbPY02r/uF49VddS2Ay8/DO
	gLOT6R6RVa01N2HI2q4k3PW
X-Received: by 2002:a05:600c:3485:b0:4bd:c354:3886 with SMTP id 5b1f17b1804b1-4bdcf8e79fcmr294531095e9.34.1798459276949;
        Mon, 28 Dec 2026 04:01:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] powerpc32/bpf: Add exception table entries for BPF_PROBE_MEMSX loads
Date: Mon, 28 Dec 2026 13:01:10 +0100
Message-ID: <20261228120110.57898-5-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
References: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BPF_PROBE_MEMSX is a BPF_PROBE_MEM load that extends the sign. When its
address is not mapped, the program should get 0 and continue. But the JIT
adds an exception table entry only for BPF_PROBE_MEM, so the kernel
crashes.

Add the entry for both.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index df11a67027fc..a29162d1e5ad 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1115,7 +1115,7 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_LI(dst_reg_h, 0));
 			}
 
-			if (BPF_MODE(code) == BPF_PROBE_MEM) {
+			if (BPF_MODE(code) == BPF_PROBE_MEM || BPF_MODE(code) == BPF_PROBE_MEMSX) {
 				int insn_idx = ctx->idx - 1;
 				int jmp_off = 4;
 
@@ -1129,8 +1129,16 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				 * emitted for BPF_B/H/W case. So, set ex->insn to the
 				 * instruction that could fault and skip over both
 				 * instructions.
+				 *
+				 * BPF_PROBE_MEMSX always needs a second instruction for
+				 * the higher 32-bit and BPF_B a third one.
 				 */
-				if (size == BPF_DW || !fp->aux->verifier_zext) {
+				if (size == BPF_DW || BPF_MODE(code) == BPF_PROBE_MEMSX ||
+				    !fp->aux->verifier_zext) {
+					insn_idx -= 1;
+					jmp_off += 4;
+				}
+				if (size == BPF_B && BPF_MODE(code) == BPF_PROBE_MEMSX) {
 					insn_idx -= 1;
 					jmp_off += 4;
 				}
-- 
2.54.0 (Apple Git-157)


