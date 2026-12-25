Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1805D606A321
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 00:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2jcBMvP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwS6f26KCz3bf2;
	Fri, 25 Dec 2026 11:59:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798160346;
	cv=none; b=Q8dpAK/dkMuWiwAZ+Wftxj3Qoq1CayiSfI1lpvYz9jVLuyeGQzlosC91EMf/WUMd69/GfpmYkOZUT8Wahk6XPVYzhFrFlrSAgo+a7JvYMTXM7gh8otwWRazU/VjzsUMwwq48JZi79zSvkBIJcqadhNmExBx6Zl97qLklZ+0W6AiYh/Zgu9ZW7KAeqDCcCIhS0IhDdIu1TNP/qML3W6LLo+PqfF4pq3iVDLQQaxgXftVSF/KOBu7v/If9W259mbmGDIts07hRQA9UXh30P2lJjFje5EcPAMyOE4uVmznmAeozYRiiBsqGqXybw9UqAt0cW56DboW14/b+thEiACNrgw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798160346; c=relaxed/relaxed;
	bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=T/C/ynVegekGLzapERstYPS/Irv0j9yC2rL3h1Bvai7FoxA0RnBUEq7sL5vGPf6DfTFuWrvWBQONYxG6wZg6tni49ARbgfEPUDHyqFQbo0m++AW8mY2XXWW49FVymB/1dTPWs2Jdesp94HWUh5HgVDMPd5Ih0+i2phj4XJbqKpHI1ahp7FYKNXvA8y98Aoq6ukFZT2oQ0Topugv4R/d1PyHj0tYJFokgB82MA72vQ0nNf0y9qxqUDDFxx0Tlqd5SeU979zd+Yc/vFygRUhUmCLXa9hdLk08pHfmK9MEqHJ2PUO59iqikP/YX2BYaBKakMCPw05v/UIxrYaFi599wdg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2jcBMvP; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2jcBMvP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com [IPv6:2a00:1450:4864:20::32c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwS6b3xSyz30Tf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 11:59:03 +1100 (AEDT)
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso22757025e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 16:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160340; x=1798765140; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=y2jcBMvPKyLfAZXtP+gjDVnRvpEuCw3IyIXNHSH1KRG/YF/sNRKKs78RW7+cBeQBuo
         xTJD2a2S1x1OlPe8CxsPLp5s+hKHp2dbwsuwlV/1Y6LdeChlPxvBJJEc3scvnCmtbcu0
         7jZtVWsGETmWYbYiE+e/1b3RW82FA14jUgJqyMla/iz5co6LOatVjgrPcXNNIffPDBm1
         1LYQvJmVKAsq0d4WkP2Cz7eZJvz3MtFNIBi3BUbBpcDqdGmVhg3KiDcYeKhYZg1Y15uU
         Hp/OqCZhtEJ9ql5Qq0fmSK2s6tJovZwlDFYHwduSQj8ZKdtOeqZ2Re4lUiMl2mXj0x3p
         XZcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160340; x=1798765140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=0ZgEnaz2YcQjO9F6a8k/tKIfFJXWeK7h2l4LPdnsokDifhotIWvxvlamllat+6T0Tr
         5z1t4kleyhZMgisiaMZMZS9tbLcPJA0mgu4vHPlhDUvc4DkIAquXCpzokLdp04FoIb0K
         RDxPNm5A2qPGTvPbpeCrI6rIVeXKJR9t5LDsmSUSmE6IFno+oUAW+e6ccdeLTKe28J7B
         yMFsGfngB/cgTM5U58gFUUur+9gWzVDIM2y1cVzN3DcgDdprdupcY5LBzo+OmjaeIviH
         ScvExmvmJbbgoQpc7L4qQWzwRDLbpAJIMWgWU10g+RhXw0F7phNaRZFbJYbyyyTky9NR
         YllQ==
X-Forwarded-Encrypted: i=1; AL+hErEnkjxBIFel0yx+1sRiNcofV2HQhkWrOcYxzRhSIdBRXZIN00PU5aWAvMeeYsuzAvslJlediqiVqbiMN24=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHBuR3jWgFDyGQFnuwMlUzs0d34b7g7N33t05c4aZ+kq2MwK3xT
	g+vcYgt2we9OvvXyaKYrD6GXcNUTshWHhYerAj0QBQyawOkiQVGyyhFy
X-Gm-Gg: AZFdTZdcd7dsjf11cRxPZUPMGwgD9SfUBV2xnFcYJcG5pp1sHw4pzgls/140ss1PDap
	FpA4F84d84F7b2hqzaFO/g6gIUJ556RaSELPtzPvVfYG87cMz+lVwRcGteYEkzV0omMFQYZmJyL
	YHx0WGH7Nlpx3pUlCuC9bNM6bvm9Xl/W86mO7Ng+syuuPDBQvEcLyrztg1nfv4FI/HX7XuQ+RrG
	fIYsRjj3pBUQDkz1BbND9Wo8iX8mXA0gXigQuWMy5NDhmRWDopIvDoGPY8iZG9sJtk9mchEhPXm
	6L7BJq7nG3Cmfsroeli20eIAJst36UbujKThzK/fgRcutpeD4UaVflLWbc8szw60W26fclZY8G2
	GqSCsmBw5sgNLQnaJqS6LH4BAqQQDuIeGggwtwKvprM1685KZW1NMZtsAKxrm/8pwq68xHxWuSA
	Qp/NmoK9T5gIqnQfWcnv7hfS3rf/bGVOVRbdKwaoV7HqB9Rk8/l9pdeV2wwEt36/TRvDhUePoC5
	w1IzLHUzeleOa8gBX4Y5PAuzdkRIQ5rLP1tUDeW+jBNDiG5xFe8ISq2ybp/ItoOAJl0p4N1LyGd
	5hSIkTVWCShGOzwf50QHEI8KimBsBOgKoUz7EyX2OGeoEQPwKPVAU712cFu2UuFuJInZJvOph27
	qSKkHNBaY+EsbjVJGghxZLlksd3UEzDiyJJ6kAwxeZ/BimC+ok3k8zTU3IgSp05kIntKqE7ZEUG
	D0i97Fjvw3YB4OJEJwA+fSHTNVwPBmQBCQK2BwVv/TQFyVgMyus+hBC3PqZacnJboSCF2kebOki
	wI=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr179540655e9.12.1798160339987;
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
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
Subject: [PATCH v2 4/4] powerpc/module_32: Set the type and the flags of the .plt sections
Date: Fri, 25 Dec 2026 01:58:54 +0100
Message-ID: <20261225005854.61216-5-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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


