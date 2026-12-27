Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167DA606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 13:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw0eu1wv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jy03W2JnTz2xtC;
	Mon, 28 Dec 2026 00:01:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::333"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798376503;
	cv=none; b=bkntAUloycX2X301p9sBZJPdUUMjznfmZoGU3GYa8kwoM1WuijeeEYYy+yaot3IQ8OKB0BdwEXqRAtW8nwIApwoLNgeoBw1GdS1rrqNKDOWxy6fJ0V75nzxk/Pw7gR0IhpnbrOjaEx5syrfUm0cs8bDio3OqoroeuLzzOs3dRd0czwX6/cvcXhLTemaCcSoSrIyhGlKeeX8iVX65u7ZPMOTwGa8qNaxbSCWIhomBuqtkmp5OU1FatmuNatdIijFt3myi/Pc7qO99IbLEdTyQoS/Un7ekF9G/aRd5kMieAD8pTUiOjTXZtPBHUkmGYbxkMN1d7i16qBt1S9tJtU9zXA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798376503; c=relaxed/relaxed;
	bh=JiR8Y0AwMV/PvKw8HPxVn/6R2AFHPam35r3zd3s69Ek=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=BhQbdTH1pt61mmgxjrNybhYzRQdQdxJM0kRjy/CaZFlfj5wqLnSmxMTalGGF9UNA4AQ7LTPLcKx5ZzBw+zcy1MGcmIaNyJp6kpgTBsFum4YwcxSmrYFkvIApdxZ7jb+LCDdSlqHb9Bs6FofnUqdMjcyuPFE1qZ54G9L5gC7JZM9r43EgKT05lvESdxGpv2tziEME+FTLOttPhik7PfYAHWh9646V1JKa8NEjU8MV8rGP5gRKkoLWM9oYAto0wOVxnqHnJD2ipUQmsgKoI740vIHKIYCM1iZT7Pr1GbiMDV7MHdxFC9gZTYylQ0Zi/lyiHdDaynDI7NPdq/98GIA2EA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw0eu1wv; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw0eu1wv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com [IPv6:2a00:1450:4864:20::333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy03V0LxBz2xlq
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 00:01:41 +1100 (AEDT)
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso38240125e9.3
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 27 Dec 2026 05:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376493; x=1798981293; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JiR8Y0AwMV/PvKw8HPxVn/6R2AFHPam35r3zd3s69Ek=;
        b=bw0eu1wvFH8q6VAs026ZeUDkbZgIXZcuGKzN95Q1nODvgboIh3g7mdOlAq4q0T+LTl
         5t6MRIpnAhHcwRoC45H4AAJd8SsLryKV5yFlc0/0YJVMtYnvvL+ar+3xI8m1K8tWU+W1
         05gKaBgNylJwmuzoXPgBIT9z6OQyur8gvwcs8UwiLL7y5ft3SejrHNa8wowKK0iXh1ew
         R7ry+zRg5iOPJ61iP6OfpV2y5WxBWEGwQ9TWxrJqkbeKt7ztV0RjLzqNgCdbqLBqSWC7
         91QcCu+TRdCP4JySZvfqBTmQcFY5O/uDoBuDvJqU1SRhRUrh6rbjDpIXXpN2I61PY74g
         R03g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376493; x=1798981293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiR8Y0AwMV/PvKw8HPxVn/6R2AFHPam35r3zd3s69Ek=;
        b=mxbHRMhfggTsAdfAK4Ze5y8nfjdIu3qKAEJge5B3oq4V3BGqieg+1ZYQKet9Xcpoo6
         Odm19sZR0uoW+wyMt4EWvD8SJto1BkrNIIYEMC8tIC6asu2xHrQeOoaHp6qLBUWzBGXT
         hYxvcICah/ERMe8/2jtVRAakiB23m7vFA0Uy1aZ8Hwrwl2bimRite/WWplxW8P2SZNkg
         u9nW2yW5Pp9O1fep+vdh0uiVVu39Rs9/099NC3c99Gt8nCF19sCu6kc7RvGXIZkwv2LN
         lihKngGqNN9PEPDMLYemfQeSu2ozB9Tyz7zf2EmAZR4Noqi5nJ4Hc8m4p1GouptzGcQF
         9ZZw==
X-Forwarded-Encrypted: i=1; AL+hErE1yXWlEdnF/aXQCzFFW9vm+CVZ1VbLa5loPtK0b/pQxzHy8ytqNVy8y6LMtVZj+WU6NnVxf+5fJM+DJuc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHqsFt5F3Ac6VUF/k7LWFkxARduzCR0xXlj2Tn4OCaWgK/fju2J
	Kt70RoZDTG+wr0r4WebSSeZe5o4Wl8ChClnA1Aw9FzIopCFXCvcVUx4R
X-Gm-Gg: AZFdTZeb+8/0uj90/fLgEaYX7ILAF/SBM3rdmg6bO8VbigthK2sGIUykhrMyu3TgROb
	mT7J7Jq1T4Xyu8A0XP2ZFX108rQvMNIeQelB2A4NJDvI/H67idld1jPYGuE/AJn1+QHbgop8KN4
	E65IyDTAtagOkhQ1r+KVpLnDFGMJmDunNABjiOMomjRqX9jsh8Al2tNWzulnH23M2E7aNqlfQJR
	E01Y6JrlpSYCO8ep4Fj1/FTFnv1rjf/rnflhrZE4NiJPL08HF7BwboyANmr4cYwMQxeAuXr94QG
	7Jnht4Ir0K2FjgYZBrt+MlYt0eMJMY3UronHp5H1qxdKCD/+ceL8iHaO8aNBQI4rbqpxiEIJviv
	DsHRwA0EwLGnL2T3V7SubtQwPEBPmNlNImB6hbVnzHH3eTuSk//3UI3x7pIA2CzgIrtT6cUMhPM
	+BEAz+BHg/v1snTPpGHa7s+e3DmG92u2ksCx1rT9079sTyhNjVGDRsEtnZco6XaCaKqVic6Z3Mr
	nCsLAE73ngnASnk7+pAUhjfZFbVZIE68DbTaMLThV+FQojWsXm8f5ZGKMNZQfO/RPLlzoUPQZ4T
	wgSEg2P3ahdIRVGvHdR7qqW2ujZM9Xq6DMrgUO/vQa4hjzGqB8fCXuqr76+CZydAP5wAl2REcKX
	Pe3usXzORyOAJBaf7ht7DpgEgRFtRT0Nx9QGq4UK9Vjs4DWKTjmL4Kf4KzDb9IezZqwXJOamJ31
	rquro6kq8FPkOuV06pmA4y+0ppUtVjGm8wgvJiLOPq3g3AQZgLANkMB1uht2gd1zJhhF85oXVaV
	ckIQHO7miQDmdaXLhy/dlU=
X-Received: by 2002:a05:600c:4705:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdcf85c81amr290470685e9.4.1798376493515;
        Sun, 27 Dec 2026 05:01:33 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm54622164f8f.17.2026.12.27.05.01.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 05:01:33 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/64e: Align .text to 4 KiB
Date: Sun, 27 Dec 2026 14:01:32 +0100
Message-ID: <20261227130132.31195-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The .balign 0x1000 directive in exceptions-64e.S gives its input .text
section a 4 KiB alignment. On 64-bit Book3E, the linker script uses
ALIGN(0) to place the output .text section right after the 256-byte
.head.text.

The vectors themselves are correctly aligned, but LLD warns about the
address of the output section:

  ld.lld: warning: address (0xc000000000000100) of section .text is not
  a multiple of alignment (4096)

With CONFIG_WERROR=y, this breaks the build. GNU ld lowers the alignment
of the section instead and does not warn.

Align .text to 4 KiB on 64-bit Book3E, leaving 3840 bytes of padding
after .head.text. Update OPEN_TEXT_SECTION() in head_64.S to match, so
that ABS_ADDR() computes the correct offsets during early boot.

Reported-by: Nicholas Piggin <npiggin@gmail.com>
Closes: https://github.com/ClangBuiltLinux/linux/issues/1867
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested with LLD 23 and GNU ld 2.47 on 7.3.10 (corenet64_smp_defconfig
with CONFIG_WERROR=y and CONFIG_FRAME_WARN=2048) and on 6.18.68 (the
OpenWrt config for QorIQ boards, also with CONFIG_LD_HEAD_STUB_CATCH=y).
All six kernels boot in QEMU (ppce500 with an e5500). The two 7.3.10
kernels also boot when they are loaded at 64 MiB and have to copy
themselves to 0. I did not test on real hardware.

 arch/powerpc/kernel/head_64.S     | 2 +-
 arch/powerpc/kernel/vmlinux.lds.S | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kernel/head_64.S b/arch/powerpc/kernel/head_64.S
index a54f6f979..63e2eb224 100644
--- a/arch/powerpc/kernel/head_64.S
+++ b/arch/powerpc/kernel/head_64.S
@@ -203,7 +203,7 @@ CLOSE_FIXED_SECTION(first_256B)
 #ifdef CONFIG_PPC_BOOK3S
 #include "exceptions-64s.S"
 #else
-OPEN_TEXT_SECTION(0x100)
+OPEN_TEXT_SECTION(0x1000)
 #endif
 
 USE_TEXT_SECTION()
diff --git a/arch/powerpc/kernel/vmlinux.lds.S b/arch/powerpc/kernel/vmlinux.lds.S
index 8fc11d656..84db2c1e9 100644
--- a/arch/powerpc/kernel/vmlinux.lds.S
+++ b/arch/powerpc/kernel/vmlinux.lds.S
@@ -86,9 +86,12 @@ SECTIONS
 #ifdef CONFIG_PPC64
 	/*
 	 * ALIGN(0) overrides the default output section alignment because
-	 * this needs to start right after .head.text in order for fixed
-	 * section placement to work.
+	 * .text has to start at the offset given to OPEN_TEXT_SECTION().
+	 * On Book3E that is 4 KiB, the alignment of the exception vectors.
 	 */
+#ifdef CONFIG_PPC_BOOK3E_64
+	. = ALIGN(0x1000);
+#endif
 	.text ALIGN(0) : AT(ADDR(.text) - LOAD_OFFSET) {
 #ifdef CONFIG_LD_HEAD_STUB_CATCH
 		KEEP(*(.linker_stub_catch));

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)


