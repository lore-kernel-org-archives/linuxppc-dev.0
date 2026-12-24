Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749B0606A327
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 20:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DL8Drn/e
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwLkC3MF7z30V6;
	Fri, 25 Dec 2026 07:56:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798145763;
	cv=none; b=HarHSB1qZzZ75mizihqMxuwtvNB6PviCLyRXZAOpFjp1rtVHNQgTl0K2XChCXAwW/gYmV/eaUSEOvvhtkdXiyhUtQXbptKflqzCvrq3CtnsXFVU5ELrOLoYA9/0Z8PMrDVz5oL+NT+go7ftj1YGAQherMscq4rsaP49n2uGBIVjF06JsffuPJpy64RYikHoPMCmISCrrXAfdDikrO6+7rX/mKk2f2C7LnkEN0eGHW3afxXWNQiBXx3zljmPZ2WnhRYZtk3P5MZZKlFsyAJs5e50NoeellTFn51U12qWJIVV8o9/TmOTtGYPEa99O9xgWwtTgywK7iuQ3CPTh9sn31g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798145763; c=relaxed/relaxed;
	bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Uf57b81J7kr6e5F6mUUEKo8G4fBF794OpopLlbcbmWJMpK9BAkSAIw2QFNJ7REc8PWMw5ayNxoU3ubdAKi+p3pkh4DTf0aD7ibYcOgmeZ5oBUc+1Ogg5/vmrjC6V1BPvZaiUOB46LCP/fNOBO78JzER/PDHrfI4P//rld3qnhUKmid6qEG606QRvwnpLGBVRmLAM3nXDMvZomjNWFSSooZvuvmJHs5ae56d62GIacpXOsLGBEpJrYvcOZj4cYRva9E3PHQx87UKs5wzxK4s/iE1DWZEqs/AtRgC21+t9NClkiA2xih1/aj0uZujk0EMB2eyNj2C9YdfZLcLnGXlK0A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DL8Drn/e; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DL8Drn/e;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com [IPv6:2a00:1450:4864:20::42f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwLkB0l9Qz30TL
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 07:56:01 +1100 (AEDT)
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1818183f8f.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 12:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145758; x=1798750558; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
        b=DL8Drn/exUKIZPMpXSl8MtUVerMlTXjrtRQeHJDYiAp+govTxg0rV/4JMw0U93O0hn
         4zrovjw/JG2jB4hOmFJ6u8oVc+SheYIgUmlD5LWjd5UaGUN9jqzFTxL7eN/AYvxhHTE3
         M7/Khh1DfAePeCv5VaCOY7B4NHDMi0Imcg39Q33wPBBb8Gf98Fqq5SidaA1ovSR7bdBF
         R724NuVQYtxytCzk+h4TOpVIWUv+ifRhy9eQ3cwTuZBsR5x7S7xsnb5u46wpNinu0quJ
         +kBkq6LKSFCqa/eq4Vmso2kWowQmDgFjIZCs2TPQ3czXqx1sm3qlt45oev4SONtwm0yX
         AHog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145758; x=1798750558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
        b=bHNvrFmLxLGzIYhT5ClaNy9jmWOO+rrpCoFfrpMNM4nfs6Vo74Mt2o3noj5xMiaMJn
         bB/Vz6z1L68aqUbDNhOifNPjjODSuRlsd5EWLPEOG6tdMCR8tUY6RyJO/n8zGd+JCkNJ
         43GwAJ3es5NmkePHTGCwYcSGRXmvJsp1wUSL5/UW0SazW+W75bsfq6AaFRBjrCUy63V7
         j5nm9XtOdGPpbTLBrG97himHLmtgXlFAq/NNQn+BT5bDyafO/dWdci4HfNrd8udhpVzq
         +TwuGPqwuc6dyEwdSIAF4ZMXhVQMcL/TAfANkV0+0Vt+16zHRozPw9SnvXN+Loq5KfQK
         OmKA==
X-Forwarded-Encrypted: i=1; AL+hErGTPTiHsE79XTWkr0CiI9rgVDhGG1gXxuT578XH3T9P33uC+4OHmGJvHa89mevDYOnlmWvQXqA0wpxgA40=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHP3xI4aZzYAGae8Piv0weWKAzPLrsC7UOB/GKt8kbCxlhHbVjl
	0b6AC05PaIcHhjd5buBoKWBThvT4ikvXsOpYSSz8Z1u2uNCOQV30sDE0
X-Gm-Gg: AZFdTZdy3YnpuUOEL5m45DC8WOYpNaqpdKTwD9fpl/ohEpoKcuri+5q14PzISDz2ceD
	GevBer7UlgEtti6+xSFaih1kvm3oSkP3+OgnTiZrujz3e5wAEDNwhmk8jnnh0m5d/BGPvnSv5zX
	wUt6wSdHUyKhWWG2w6OVqf2s0rmKrlhFbgNoSGj35TLWWVa6z+uO9uXGGXTJV3fQSn+hIJg8Mh1
	iE+b/TSDlOJ7Ivye+sxBEwSvp5Q1KKRgrX3GT4NfuY5orhUDYjAvZow6v0X/3LEK7vLNCX/ey12
	yftOLNbKJ7JeI2+Pr7c4NwTTz5DEdhHmos7oXXlYNZU2yTZL1oTCad9l0jObPHKzuVQGai0cGdl
	FDqW7ZKPezR+OFX03onQfrU249TvuN6z11WGAcByFspUqbmE/QDN6B1Cc6QT3QPf2LhhJhs2ruj
	XHcMbVvkk4K2Vu+vyx1aHy3N0sYXHN5+UcMXfVaUMnBhBei6ZN6yspqALKVaQ+rHViu7TbW9DZT
	NqsRIOBRmMxrMQkkXpxGo7aI1ID6hZrVgZf3yEfZKCOONZN7SKLgtOa2+f/1Ff0CSPmP79TGSXJ
	4joIvT7aIY8Zw6E5feVOW5o8DVuYs151IlEmxBlfmdIWSnGUNd1M5ivh74S0qo7wuMmJ4zURjoX
	WuWklIO2NbG8xPh/z/e8tYLHrtgbXY3WVOcyOykSVk2IjAWpjk/9sI2Kq9hHFZnQQFm6gnZmVNP
	H3oy14ZudnLjEPnnXyj8IXU9cK6rROUBwONKjN9Q/eGuRQ5AKWIHwVPBWNrajcqbwLBRcTIQ1GJ
	vk=
X-Received: by 2002:a05:6000:2381:b0:4ef:855a:4eb2 with SMTP id ffacd0b85a97d-4effb7a5c47mr17610772f8f.2.1798145757724;
        Thu, 24 Dec 2026 12:55:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:57 -0800 (PST)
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
Subject: [PATCH 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Date: Thu, 24 Dec 2026 21:55:51 +0100
Message-ID: <20261224205552.40369-4-pepe.schlehofer@gmail.com>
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

asm/barrier.h uses LWSYNC, but it does not include asm/synch.h, which
defines it. Before barrier.h was split off, asm/system.h got that header
through linux/kernel.h. When linux/list.h is included before
asm/synch.h, list_empty_careful() passes the word LWSYNC to the
assembler.

GNU as takes it as the name of an instruction, and for e500 it turns it
into sync, so this works with GCC. The LLVM assembler makes a real lwsync
of it. The e500v1 and e500v2 cores do not have that instruction, and a
kernel built with clang stops early in the boot on a P2020:

  Oops: Exception in kernel mode, sig: 4 [#1]

The instruction is in finish_swait(). QEMU executes lwsync on these
cores, so the crash does not show there.

With GCC, e500v1 and e500v2 still get a sync in these places, now with an
entry in the table of lwsync fixups like the other barriers. Other 32-bit
kernels now use the same instruction here as in their other barriers.

Fixes: ae3a197e3d0b ("Disintegrate asm/system.h for PowerPC")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/include/asm/barrier.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/include/asm/barrier.h b/arch/powerpc/include/asm/barrier.h
index 9d2f612cf..ec9a3719f 100644
--- a/arch/powerpc/include/asm/barrier.h
+++ b/arch/powerpc/include/asm/barrier.h
@@ -9,6 +9,7 @@
 
 #ifndef __ASSEMBLER__
 #include <asm/ppc-opcode.h>
+#include <asm/synch.h>
 #endif
 
 /*
-- 
2.54.0 (Apple Git-157)


