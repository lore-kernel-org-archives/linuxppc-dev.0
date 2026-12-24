Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C47606A324
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 20:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDkeXeJe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwLkC6l1Lz30Vs;
	Fri, 25 Dec 2026 07:56:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798145763;
	cv=none; b=SpEMsKbVzh4IyHQ0Ug2RZs37gVDYIKB39pwci9OkFs5RF0FCI8ofRmQFhHCkY3EvmzKlmpLZrRXAqTJ/XJ6x56jVyDGmPl70i4yXUygHCx2GJbda/UXlKnc5Kd0ME2peARv7mXEQJlfSueF4kKFzBR0JV/rpdjFI3pKRoQ3IJOktkqC3uV/I/TH+a9JBrCZDbdM90x9XmQ1IN8gyf++9xXq+L1gxImBceLPjQ2Zbs/a8j2/YfejByw0uOHAvfH2KczCzAMkjb0fw8ocS0sRqk72OR8RDm8/WK0oMLR6ql4TqOC67baWAnaLd5E4cWgcYDMQCAcLv5A6ELIReH/t9ew==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798145763; c=relaxed/relaxed;
	bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ixlMsGsTYvzGk7U+TlrjMi/4pc+wa+JHWm+r8tSiZtriBhNBveNcfZX/TIVQ5OwkqrUl8Gwu82M1XnRmwjSKZRuy3LkG0T4pj5yQkVVWnEN5OB7F28pUcJnBFoHZjcKSecAvuJ/kOANC/MSW0L5yfJM7TkVMQR57griEYZK7QDUFBrRKG6LuPGQ047ThwZG4qZNNpKgQPpyRWNIFJJlW9IGeuZSWTjTPiwXGDSQqQhyyEzdPUezIUAJY7fAydJJgARVD7u0J4WLXLRP3lFURTw9c7VvGXm/jWdvoAezvsY9qUB+rCiQl0Y1qf3pccxUqZeWi/EqZPZ90ZVAER73itQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDkeXeJe; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDkeXeJe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com [IPv6:2a00:1450:4864:20::32d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwLkB0gKxz2yjm
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 07:56:01 +1100 (AEDT)
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so24056325e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 12:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145759; x=1798750559; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=XDkeXeJebvIhrUiwXLOYMav6JLjGebUUA1v9ELo8ru41UmoumwYDhLS3my2flFlaew
         lB6zhpA7Vp7UkHNMaCiYeQbrWAsJadVX8D4UlpjoMbkb787kq+B2OChTVLYg8Futv5JW
         mh94JrlpPEOHz6OjJTGzjZw2zR9+F4XEWskELAk1kEweQ4a2YXWXQ9k/WrwuBk4IhZC3
         63j3lLT+dsu5TD2cjYHZ2xN61e9uXvgN1FEx4c+rUoLHBAMmpcbj34ftxQjX84ZOxFuL
         +V+yu3PF1Uq9giKgV6hJy1OVwhVwjn72RJhtdiRzhVz2v92qS4oCx0anNjQH/qdSstsN
         edkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145759; x=1798750559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=cch/VueXl74X2ZcWAogEpgt172t2UhNysnEQFzXQddNTJoBG0xE6AGoMd0iAhf3Zty
         Vs38iIxSvHje2Ms30W580QdnbjmzosIV+kudFg0B3jBab1eb0afWIf/pphPHANQD5of5
         nKPdHiXWbNHl97Cbj0oeYgAzadnOM7GUoafX1ITwRNmE+Y5cnl2m7P228N52KNMiIApV
         tRFHfyl6ntbAZN09dpsahACcWIFFgFuTR+glvS42ukn3yr9mHmZdj2VmBda7CJR1L4i2
         4Aiaue4HNStKoAOAR25C685WRbtZNwEvnQjMwMtaz+Pq72GB95q4vABD1ND3RonvjtXX
         xCYw==
X-Forwarded-Encrypted: i=1; AL+hErGxUgDozDePqTKCE9QyYh5cXFIZ7xIg1rR5CXJKTnXTRMCpQunRXQQyu+2Ps5UY8Um/r7wDAsGgXb46HqQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG9a4g6fIBPwOYYjHwv1KwKZyVvkYJmruIMsFOBb+8M2jq3AwzT
	/tYXPHKBgaMjYgkqvvmGktwnW49va9R0VI0JdQe8FExeL/XC9FO/w6UO
X-Gm-Gg: AZFdTZdBq5Q2IGAc0byuQmr3YXM72+mN9yheMLSj1yNnW4COt9h0xwnSiW9HU0A3QFn
	poHiaWAahwvC/qD85AnJS/ycarCpmbScuGALZfKsxoHgAeSpP0JsQyyEe7cq6ArYjAMumGog/Rs
	7L/B9Qfg+hwGJ8+DEWl+bxNSryCZs/g4hQsz0TsT9Sxr2UXyJzp0X3LKkf7jbAXSx2HlaBpZskL
	ZEngtnNZNSEdZLl9SyenV+PtEyUZbTI6G0DDHy0Pz+ylqC0lXmPcYH5I0cK1ozydbhyHFMkAv6/
	pYZtAEpCGly9zW/HRPLi+fMN6rVTMJH8/0kwLy8a0BxR+XyA5BG6I8Wg9RC+Dekfup1l2T9syrH
	2flPJ9VcEHZFlhR2cG2S9ojl2upNZkuxgvyKCYUzlZ3inChH+ZF6U7Qd40YE+mKRwZlC6Z4PAo+
	IctnMYEROd2QG4Tbd4lcQ1kphnm2k4QIJe5OyWUVIl9Sz5j9BkAnfqD4BQG60Vi9A1HYRcF20+J
	IZAlmcaJj7VTd0/mBpnRYhh/NbdPKbiSXwdiLkU+9yaykQzDc636qUquS6Vy3QB24JL6JQhR0uI
	HAhwLvoBtCnKkktA0TghQ3I9YHtGQlQYhIox3aXt15ha4DQSFWJ8YQQDTIY7/nuZ9jXOljNaQmw
	Tk7EShL7T/TMLskb6++k81Hw/nabvzeUHIeItaYPCBOqy1bGzJnmwkX8m8lE3TiXl7opvTcLQty
	aW8FhazZQUOzeWRJmOp/PqWImDUusZ94ppW4/6sWXfCRZiNc38XTOsnGLZx+4JWCzqXTuwxHFmd
	C1y0MRevNsOb0uimAWu6CNZ
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr189708795e9.30.1798145758581;
        Thu, 24 Dec 2026 12:55:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:58 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] powerpc/module_32: Set the type and the flags of the .plt sections
Date: Thu, 24 Dec 2026 21:55:52 +0100
Message-ID: <20261224205552.40369-5-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The module loader expects two empty sections for its trampolines in a
module, .plt and .init.plt, and sets only their size. ld.lld has its own
.plt section on 32-bit PowerPC, a writable table of addresses, and merges
it into the one of the module:

  ld.bfd: .plt  NOBITS    AX
  ld.lld: .plt  PROGBITS  WAX

With CONFIG_STRICT_MODULE_RWX no module can be loaded then:

  nfnetlink: section .plt (index 7) has invalid WRITE|EXEC flags

Without it, the loader copies data from the file into the table instead
of leaving it empty, and do_plt_call() can write new entries past its
end.

Set the type and the flags too, like arm, arm64, loongarch and riscv do.

Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/module_32.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/kernel/module_32.c b/arch/powerpc/kernel/module_32.c
index 61152deff..d367460a9 100644
--- a/arch/powerpc/kernel/module_32.c
+++ b/arch/powerpc/kernel/module_32.c
@@ -125,6 +125,7 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 			      char *secstrings,
 			      struct module *me)
 {
+	Elf32_Shdr *plt;
 	unsigned int i;
 
 	/* Find .plt and .init.plt sections */
@@ -139,11 +140,20 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 		return -ENOEXEC;
 	}
 
-	/* Override their sizes */
-	sechdrs[me->arch.core_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 0);
-	sechdrs[me->arch.init_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 1);
+	/*
+	 * Override their sizes. ld.lld merges its own writable .plt into the
+	 * one of the module, so set the type and the flags too.
+	 */
+	plt = &sechdrs[me->arch.core_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 0);
+
+	plt = &sechdrs[me->arch.init_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 1);
+
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)


