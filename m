Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CC9606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 22:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCmnNMYb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzSt54pFbz3bf8;
	Wed, 30 Dec 2026 09:43:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798584221;
	cv=none; b=inqEdAny/2MK+QBoX2aaRAFU9H1eKJ/Wua5sQuc7kA8Sm5eX8vtZ3ngPGCC8i/qjNSok5GMJyEPchwGHcDTsWgma0UfwpSQ4tBwRUMTFV48Rh5z7kQjwcaVsC9FL5K63zyzQdA7gc7gcdFu8E07as9HRrkVL6fr9RWr82U6kwnQWDlDfJEaVCe6aaQiQhxPzn4ZxpiO+iNX2zlJVGJdeFjL7MgnPaE5qOUnPi5qnraCy5rdv7WwTka6AfWpkotbglF3e/zHihBkWQ0TCG/7jnuMc/Q0+Sm0AoQDSbRqka6O27NMpws6nuCOXN2A08ltTDEo7NZkFjc/YrgiF1cP8Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798584221; c=relaxed/relaxed;
	bh=CybHvfCMPK3bDZ28ERAzxArnM1pzWKNlCjJXb7sf/3k=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=fPkIgZv6wdJM3Co7gQnoZHvi/sMdu/Ou3Iutxwq5pcINAVa3m/pmlivCZdwuPzIZprt2bZuGF6GfwlWrfO4vCa8qGtwqemqd8YcSVoRnErQWrXCD7B/urZR+KFK2Qeb7ZlyNAJeYFM9lUj8f/XQ/b5AOSoVhu12/SnQODkmXSh5cs0kKjNFJqtlDNBF271hkxMbZeThbtXi9vRFqtfT0wIH+yW89xblFyr3dIbTqJfXQqPSO6h6Ws3hDcNyXo5+qweeWGgZzBGmRh2E+MlLEgAMoCQBYPOYgb+JqK50odN/HGsEvkVEDrdjDTToP6j9HUci10lOG0XA43eMqppajFQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCmnNMYb; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCmnNMYb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com [IPv6:2a00:1450:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzSt4526Vz30hC
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 09:43:40 +1100 (AEDT)
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c521de65d01so894756066b.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 14:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584217; x=1799189017; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CybHvfCMPK3bDZ28ERAzxArnM1pzWKNlCjJXb7sf/3k=;
        b=QCmnNMYbqLR0xHFlYv5srxXhutLn7lcRGAsYZxDnVg8F/aKssWvjtwFIHkxG6ijcju
         uViH02AmAk/sQkXTxUqNxQ1v12X+ACl3/m0Y+wkyRaPSF2942MkXWbfsD+p8LBJzzM4R
         +HiUdW9w4etcHkB/UpxeBCFWEkZ7oDrycjQv1+iPrjalavaz68OMJ4r7l8ihi37pvdJY
         /vtlWC+jvVK+LCEJXC6Y7aGpnkZMG1s3U+SmqjPfgLcc3Si/qeJo0obYbzcw3Oj+KN1K
         JZmJyCDeMhfCOQLsRuJSF44P7CIJ9CTCWkM2d38FBPMOk0fn3uTfomaZE7guHOaJgFp3
         sMyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584217; x=1799189017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CybHvfCMPK3bDZ28ERAzxArnM1pzWKNlCjJXb7sf/3k=;
        b=ZQRsE7z0JEDNpudR/bNlZS65Uz9PlHJNpT97Cuobh8lXZV++lxCjBIgG+2MDlXCB3Q
         1J7u/DUpG57Nzk78NQPzX833Nh6whGZ72x9i5BzaFxCwwiLM/tqOmOF+LRXDToBjKhb6
         qGEVDSqDgQrIx2dKINDkyeCQrIQowrisP4gyxunKP8ztWNi7lXh6+nF52dj+iL7dV73d
         QyZwOlhx6GJ2YNT1eB7EJQe/bC+Int4/+nbvUdTW97IfyVmscv/T6KSh/RCA19RH7z+c
         oE8e8iNHbWRSEm72eKLEAgnJW+g+ajQRMOYo4/q57IMWYhRgmiXRlBdaJNLeyiMI+u+w
         Xw5w==
X-Forwarded-Encrypted: i=1; AL+hErFi/rIUl6Qq4902UT724oLq953OplOLWHfgeatafAtuH0lxNZKchQGHaJ57/zCFAdrZpI/slgkZJ3mksBg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE9zRWZkdRAbR0FQdXKesRHiCWN33U/0Km/halvRIDkviQiQlGq
	pRmwV1CzDtZQvxrV9awUOj35sZFvv7PghuX8ijw7hzFFPYTaID4NvR5w
X-Gm-Gg: AZFdTZfSYi7Flo6eHkYKljqJ7L4dQmg/3VhfQS+aaeHUg9CEsoAGrOwtJNEG8e4kUKo
	FES6CD83yfGSM/K2FcVZI/1lkn0pkDGYHY/JLGeGkC3SGGqxX/G3dHeYzFuSg15MN7oUzXDKSdA
	IfwAVeCSFJoWHsYwdz9GdxrqxOeaipsVKu9AyG6fnr5FtnmzWXU8fnKFZdU9ww/L17xUCwMaC3I
	/7ZNoRjA4fws190IjATqG82X+CU2QIYlqOBDP/fenzRY4fo5UsgyCFp5NfgFMuPwlUV1RUF5S2y
	hxrlBuGun4PaEZoHJYvOwdcdd41XqnRx68pC7XoXMGkjruSkNIdfGPoAHXP0MV10cWpHg0qcbxd
	pNEBxPYYsc5Kq6LzxzB1P7uCbaoTImaFJZIfqUhUWkZtUHgQFbuGLTq148si0ZGUq03qUdUANZ2
	AFcwwT4gvS6XBHgNVZcdwP/Qc/zvV0ajITQmJw8b6bSqt2Y2Vb1JlnAyWid+3q4xewBmvRlKzAz
	mWKPkBoa2/BOZ3gHLxIPgVq/OqvVVKggvYjGdox3hEicPFDPx/i2gQNNzQyFNC0DeBvSX1HMJN/
	CGw8GjplRm+7zKCAFf+a7NkiysU6Ualo9FSutJTroKrO6CQEMd2KtRKy16bYQYTKFWAfM055/vU
	C74501F7YB/LHxTLj77/1UrR0I65t46mpuhwOPbCLN59jqRknU/5o25IzvLBg6/eqBhUSRGj9ES
	ZmIwEBHm4GMpdPKxY/y21/iH8/IE1kmmP/gS6j/I2k
X-Received: by 2002:a17:907:7904:b0:c52:590f:5919 with SMTP id a640c23a62f3a-c59ea803c29mr1518967366b.13.1798584217237;
        Tue, 29 Dec 2026 14:43:37 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm8084924a12.25.2026.12.29.14.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:36 -0800 (PST)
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
Subject: [PATCH bpf 3/3] bpf, powerpc: Always sign extend BPF_MEMSX loads on PPC32
Date: Wed, 30 Dec 2026 01:43:23 +0300
Message-Id: <20261229224323.1656722-4-utkuerol71@gmail.com>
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

The JIT writes the high word of the destination of a sign-extending load
only if the verifier does not insert zero extensions. But BPF_MEMSX
defines a 64-bit register, so the verifier never inserts anything for it,
and the high word keeps its old value.

Always write the high word.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-ppc
(mac99) with BPF_JIT_ALWAYS_ON=n, over three boots each: 240 test cases
gave a different result than the interpreter before, and none after.
BPF_PROBE_MEMSX was not tested.

Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 3acef5dac17c..856727bf97d1 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1099,8 +1099,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_LWZ(dst_reg, src_reg, off));
 					break;
 				}
-				if (!fp->aux->verifier_zext)
-					EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
+				/* A 64-bit result: the verifier does not extend it */
+				EMIT(PPC_RAW_SRAWI(dst_reg_h, dst_reg, 31));
 
 			} else {
 				switch (size) {
-- 
2.34.1


