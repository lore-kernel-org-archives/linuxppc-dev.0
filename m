Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980AC606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 06:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=cu4c/Mvs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrHsT2KzJz3bYx;
	Fri, 18 Dec 2026 17:33:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797575597;
	cv=none; b=HF7ZtVRg2qaFskXe4oUg0SaKq/Gytp58SFSHxUkbzm2XzGWYQMKSYFN+Zp4Ig5r6zoXsh2xtE+KtQ6H1cDRva0ueL3ORpbbWJEr0bYX8mh9PczRtlA++xFsiTmvB00a9LreznGsLkmIsyYoGjMPyiokVH5L3BUjPn9ro91IcCUz/GaMw6ZHgIoMuYIP7KWJAsMdiuNIsc9VlUB7qc/hczzEu7uaua06QBYPwxRjAqBrXYRhFGVvSSWuBkLciOFb9/+eRpStdv3zXBcu3U5WCJYi0+mDV02BgQQDLjnPbam6HNfsL656uVwuqSfMpg0JjFgTGn0e1yHZ9sblNbRXTVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797575597; c=relaxed/relaxed;
	bh=jdD6hiMa1kVC72yG7U1pPqEvqbqd4dIsOEwUmmtptaM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=iBGcZMfi/zlVW5cr8rHbmXfZzFKXqP5EeKlTLgr4JQavUSrIXI3J9W/dSlUDraU4FXIxYE3652iTq46emMWwiKggncPwoFAJ2wJNbsfQvev/V/fljV2o2IGdXrpn12EWCGaaqzLk3uHNq+gpLy4ijPFEy/MmWPXkRFTbttw3r+v8FWacFJy4kBJG2G3Ia7OQ6PwAkA7v38DBNuDHnLssmDCx3vHiShO8G/3FY9gG0vBUi6IHsi3fMkPuknUGUrn5ILR4uZJtI2wnRCh3neqs18MLyS4ZiAYnKW6AOnb5lvN1o61Q8bGyECsFQAdEhouYWWDb0eAO1hoHMvEudky+aA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=cu4c/Mvs; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=cu4c/Mvs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com [IPv6:2607:f8b0:4864:20::132b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrHsR3NmCz2ySp
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 17:33:14 +1100 (AEDT)
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2653090eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 22:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797575593; x=1798180393; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jdD6hiMa1kVC72yG7U1pPqEvqbqd4dIsOEwUmmtptaM=;
        b=cu4c/MvszAAz3s5oFXzvEV6yY5VUOIosvfWPxs9+WDhOlzVzAxPvI3jFykQ5ZhtYAQ
         Jp62S5QfFJZAGMyl9NIRXzOIHFVvl2/yyXy5vuc2qoU4hFRZtCM4WwQRt7bFZZUsrxwa
         H+LwxV5n/VkuiiFHknCmZvZ4emKohUW2X0I131cLZTq1OxcsOfoLDw12KhJKKarRPC6X
         T/Eli/zIHu01tVuc5ggJhiHPTCh3nM5xUPAqgwv5gbm+yr/zSIk0HrwiZQ21UoMY5hbu
         SFeGT3sgfiUtXck9k3oVp2vBnxZmgsuYfQhW3cKX+rnBQzd+QMlLieXKzgPETvcq/ub9
         cZDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575593; x=1798180393;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jdD6hiMa1kVC72yG7U1pPqEvqbqd4dIsOEwUmmtptaM=;
        b=I2s0qCttApEiloaCkZZC4HzVu6MsGX8VgMC7zdyvIJjZ2BKY6AaLuWmXT+P6KAMprK
         chwsHdxJXAJaSiA33NQAN3EjBiM6QqNNG6ca4n8J3d9H/UpMzxeKTz7vfylMV0qn4ilQ
         454cgoJwHgIXhQEvabazOfluxgqFrRSADj+hl/7tPKCUqEdy6dp6RkoQ83LiI52qxJ5E
         ZQWBb0Bv63qT5OGEhb6MGV8E966S/0KjjAmJhehw2vqjChXzUWkASN49jJUYBtG8sgiQ
         FGMTrW9VpU06A7zAwifgx/Egn47TmH+iMwS7x5R/j2U9Obo4FB86DcyfGfyA+CYJ+CUK
         Mjvw==
X-Gm-Message-State: AB4q+uH12fOvZyxsbxrr3E9OwKjZFLwlGb4DB2ztgjfAPD71vhv7itEF
	TbQvFNQfr1E6N+CpMzo41qGZioCQjs6ptAmWmgYJ2QeQ4HhQBQDQnUwz3BNk933W+PA5Mnk1uCN
	lIkc5q1PDJg==
X-Gm-Gg: AZFdTZcxI4mceVmRvizvPli3zf5PuA/zuYekz1KTCKR0cnBn/3Mb7ARfPjrbU574V7j
	Nk688USQEiB8+XIaYPHmBCxEyg9OjT8xC3ByybW+NF3iXmPYxHHB76cA9Y29hyIy793SBUWJ2dO
	/bpADp5+XBSOLGqzyU+RQ5l4T2DfoyWe9sNnHjwtluwMUca/CZrOPHs7Wfp50YNgbRlfm/oHUGb
	GjGG/ixoAPwnXQnoGqqPsTiwBsI5xS2vVDwse4hE0/MtLWvPbSgJFtc3YGnbdh/Sg+0tueYynnx
	cE5YoPUPawkj00vwm/6xJAQFCDR40MkEg40RgkHtoX947YdkgydU46lXZ4WypOk86QZj5GKW8FW
	NhE4J8BrVkK0p1z75Dgk3lmf2qRYVh+z2r65wRcXeLg6FMCZ2UlbANXa3LuIVO7NLL/N87Ts1Vb
	D+ZdUff7x/v43amnIt9EKMZlWxZmEG6paWkBL7P7xiOYpATezmMo4WmEdMZ5oLsZrJM1DvVBjqS
	c0FmhHh+ZpYnmhhYOybH0OXsYyFhEVYzsQ4H3u/1eaYZ7T2BF5ipbFzYrerT5bxppfzScWb32nb
	yUkWktAF/KPB1RJid5eDfh8itgbAZEnhbyezyNEk7+4e237v+Ejm0EGSnYthjx0R7yXpTb4tQ/s
	p7ernUvYVLZ740KGdzAm8FXfqpKj1S/0cIUsZ8lkOALzLLJzxN0TmeH66dmhWhNKpBP8jH2/RFq
	ltAM9zsaYwWi8Ty5pU
X-Received: by 2002:a05:7300:8c14:b0:386:548e:e533 with SMTP id 5a478bee46e88-38a7266bfcemr5555851eec.18.1797575592702;
        Thu, 17 Dec 2026 22:33:12 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e193-61f7-97ff-4985.sta.dodo.net.au. [2403:4800:34cf:9200:e193:61f7:97ff:4985])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30a7csm24857304eec.17.2026.12.17.22.33.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:33:12 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	stable@vger.kernel.org
Subject: [PATCH] powerpc/swsusp: Load restore_pblist through the right register
Date: Fri, 18 Dec 2026 17:33:01 +1100
Message-ID: <20261218063301.42146-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

swsusp_arch_resume() loads the address of restore_pblist into r11 and
then reads the list head through r12:

	LOAD_REG_ADDR(r11, restore_pblist)
	ld	r12,0(r12)

r12 is not set at that point. It holds whatever its last user left in
it, and what happens next depends on the build.

In a little-endian kernel with a distribution configuration it held the
address of fw_suspend(), the last function called through a pointer
before swsusp_arch_resume(). The start of that function's code is taken
for the list head and the copy loop faults on it:

  BUG: Unable to handle kernel data access at 0x3842f4d03c4c0119
  NIP [c000000000153870] copyloop+0x0/0x10
  LR [c00000000033d690] resume_target_kernel+0x190/0x230

0x3c4c0119 and 0x3842f4d0 are the addis/addi pair at fw_suspend()'s
global entry point.

In a big-endian ELFv2 kernel built from pseries_defconfig it was zero,
and the load itself faults:

  BUG: Kernel NULL pointer dereference on read at 0x00000000
  NIP [c000000000144540] swsusp_arch_resume+0x10/0x20
  LR [c00000000033d568] hibernation_restore+0x1b8/0x280

In the same kernel built for ELFv1 it pointed at a zero word. The list
was taken to be empty and nothing was copied back at all.

Before the commit below both lines used r12. Read through r11.

Tested in a QEMU pseries guest (TCG, POWER9, radix, XICS) on
powerpc/next, v7.4-rc4 based, in those three builds: hibernate, power
off, boot and resume. With this patch the copy loop runs to completion
in all three. Resume as a whole still does not work on that
configuration: it then stops at a tlbie that a radix guest may not
execute, which is a separate, older problem.

Fixes: dab3b8f4fd09 ("powerpc/64: asm use consistent global variable declaration and access")
Cc: stable@vger.kernel.org # v6.1+
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_asm64.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/kernel/swsusp_asm64.S b/arch/powerpc/kernel/swsusp_asm64.S
index f645652c2654..d977cc44a6ce 100644
--- a/arch/powerpc/kernel/swsusp_asm64.S
+++ b/arch/powerpc/kernel/swsusp_asm64.S
@@ -140,7 +140,7 @@ END_FTR_SECTION_IFSET(CPU_FTR_ALTIVEC)
 	sync
 
 	LOAD_REG_ADDR(r11, restore_pblist)
-	ld	r12,0(r12)
+	ld	r12,0(r11)
 
 	cmpdi	r12,0
 	beq-	nothing_to_copy

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.56.1


