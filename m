Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961D9606A320
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 15:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISYHI0MA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jy39n5XLkz2xnS;
	Mon, 28 Dec 2026 02:22:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798384941;
	cv=none; b=XzXSAsaf2sajXZ1t7h4iyy46voR9g14rWSevWGf1Viv1txmKB8zmKtjpkUyd2G8Q1sGcAdRAzhCyOFXN/M6tLzw8HiZBmHZEV9TEFpIkXGoGESeezbR/UG04fGBn7YSVgj56LJ+WG6r0ESLslwEg08WhtsGH+7ap5iQCxEgWYk1fWuxu34qO/3ej9x55jjn4ZGjfjzLL4OrhzZyYqYmc35xHO3nofQ4Tp4fikIw7jON5ITCTTQMCcJVrYiSaG+tUEs2m0WpoyoydqCGxGyE2p6uT2mSa/LTBOHRzC5J/USs1jPRravdayatM6u/bUqVxygvYZoR6n4P3VyK+TQ8y3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798384941; c=relaxed/relaxed;
	bh=MMb2WgRl+UG5R5zt1d9tePCiMHnruNTLHY4HYJ+kpVI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IEZmgzpoSlUwQjfUGmNz+12Usv5A1u3+zHrVhaGQQ9DXScrIFHTggi+jyEOJVOPiyqz6ArMhbz6AWysUpJ7LXwv2F6Ak3E0OevHYdiysKRdINnAjr33+tK1F1PjaYcEyb/KmxQVW5b361FKu55dZO/pIllHQKF/4GEREkjtyj74DYN8xQJNzlxJnNnW6NW7EuQzN4auYrwcduXrogRZNscOMVLl9rC+jB1rE/k24m7xzAdJy+mdMgzvFYwNmz737k6iS3CovkdUXd7YIET3DQoGF5tzgknv4Ihz81ASEMSJpUm8O+tsuPkKvJv9BoFM0P4OwpbiyqqhaRctACFYohg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISYHI0MA; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISYHI0MA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com [IPv6:2a00:1450:4864:20::32d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy39m06NPz2xmk
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 02:22:19 +1100 (AEDT)
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso45032645e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 27 Dec 2026 07:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384934; x=1798989734; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MMb2WgRl+UG5R5zt1d9tePCiMHnruNTLHY4HYJ+kpVI=;
        b=ISYHI0MAtjdRRRHc8tzZwHdMHSZq6tXZTaiInZZuoGrzrlEUF57RtAk2IGYfl2Paj1
         R7EVDXCuPoFsFAmxzgBG1DBXeqvGBxD5+HrTu0EUtQ+jxRyeyWYOoAyLXJJLBQsi5gx6
         d0YPN3fbM1Gw1XL+/u273sPX+yfbHBIYGdwe1fsv+A42Vi+bu6vC5/rod7SRuCv1wsYB
         15fpV786qkkgmLJaoCnDZ0OAiih+z+d/kVuC6xeo7dKUa4SwH3fldI5OdHJFDjhD5MJk
         9L+LcfrBE3q/LLUfrv7uMgDZI0Oyyn9Up9h+bMHYEFeLqP4/8/hyEAXmS5F3/JDD8GZD
         wwzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384934; x=1798989734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MMb2WgRl+UG5R5zt1d9tePCiMHnruNTLHY4HYJ+kpVI=;
        b=P3eo/yNT9KxmZD5Q+DJ9vgcI51gHnw1l3YHuqe+cHyTniGda0W3+WsCSCv8byX6rVO
         TCgVbSQ2nXrJLdUTvi/vvdyNO5EO4QoBvb4jViWZMiZ7MV6gdJnsVyTuUPnRdHfGODIm
         6rWLOZZgM25H+HUoM+p2d4ObTQLo3J9j1ZuwIW51QrWMci1uJleGcxLbiAkrHkUZVxeB
         v+l4vw3NFC2PiS9MaFVZp/cEuQ7RUoYy/DG/TL7AohPWN3GuD8W3y7tHP2z9dXqxIg0Q
         XceqCI94LFfp5TMkIZTGO7uNSbF2CNsnhve6+xHJY9kXQ8hT7MFYVZa9ehAMSDE8rJE6
         X9+A==
X-Forwarded-Encrypted: i=1; AL+hErFtY1BJUVe2QQHYjQRyaGyot6FnXXjHnH5yLae4nc5nC30d4uC+oSYEFpFo/6fpavns3OYakHJZNwDU4iU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHinwxkelEuw9Ytnd3/ZED+hHZoyJz48kE4pkNVFZpjBYMh5uDg
	Te66N+9bu2a2NuzYtusye+4yJdPM9TqSNJ2bT74uQaJnl6hzNRFSJahD
X-Gm-Gg: AZFdTZds0i/RNYBBsKmdMYP+FEi8YSSFGGYB+4ksyWngmtralD6511cDZ4jzZR8oGys
	B0C13KtR++r3nOlJWSvfxDy7IzIOWFlUGnyjIqgffWx0PzUsJOD5x5FJN2BVbG71g8cc045aiGP
	UzHBBX8HZekt/UoyD0r/JB4IZ77hew2LVLT+hhq+peUSIkXVWSv+KG+9zS9oaa50ucOkYfsSdhL
	D2Dg0F1hCqtQ5Emph50WBXr2ik7uM8U1ykpa3Se+iy/BqP7HgwCtNrjkzb7dOvbYIY9lUPhfDbG
	E98uP5zPsQrwQ41LftAoUH+QvxfXVfSK3ORdgklwoOUTk1gjKfzmOtIjOSMXAmet4Fzm86YPGNc
	IafCywj/98nO6OnhWsT9HaKXKN2RKTV6M0hU9ANcm8t4S5GFz6mELeAo3geP7wZZC7fmHpi3r7p
	z3no9Nf+3K1cC3Ih62aZxMRBQRZl31Mf23GTNYiKYqAytCjSSxtA3Koif46aceJegYnWhhpEBR0
	UFfLNuPRbE2QC6qA9huS8NVD03IZpgHxy1ZCSlPkdVbtjpd7v/RgjhzFp9h2eszr7LhVeNmXEYq
	J7zgSeNqLxpBqT4z8Iib6wSosvbvmfUlgwjgqOA0Mx7AFeYvYN7Ik60H5A2jpSK+8Fa0vethj4p
	AH9ZiXTlS7DWjfuYwdztmgYWTTgu6jJJukvgFw4EMRWjSLDtEwQCHS63vl9n4ZRn/L8BdDZWS+A
	lQir+G6ngkrSh8Fn48hIncNuL0xJkUu71gBxOHlOa2G/gXUTws5QVozyGJBlJNqbPEQwVrcPlpU
	Q==
X-Received: by 2002:a05:600c:3ba7:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdcf8b92e8mr288155815e9.10.1798384934531;
        Sun, 27 Dec 2026 07:22:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm621942025e9.9.2026.12.27.07.22.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:14 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] powerpc/64e: Enable KUAP again
Date: Sun, 27 Dec 2026 16:22:12 +0100
Message-ID: <20261227152212.24084-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
References: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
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

Commit 26e041208291 ("powerpc/kuap: Use MMU_FTR_KUAP on all and refactor
disabling kuap") made KUAP depend on MMU_FTR_KUAP. setup_cpu_spec() sets
that feature on 32-bit and setup_kuap() sets it on 64-bit Book3S, but
nothing sets it on 64-bit Book3E. Its setup_kuap() only clears it for
nosmap.

The kernel still prints that it activates KUAP there, but LKDTM shows
that it does not work:

  lkdtm: FAIL: survived bad read

Set the feature in setup_cpu_spec() for 64-bit Book3E, too. On the e6500
this needs the check for KUAP faults from the previous patch.

Fixes: 26e041208291 ("powerpc/kuap: Use MMU_FTR_KUAP on all and refactor disabling kuap")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/cputable.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/kernel/cputable.c b/arch/powerpc/kernel/cputable.c
index 4731e27bb..8046467c2 100644
--- a/arch/powerpc/kernel/cputable.c
+++ b/arch/powerpc/kernel/cputable.c
@@ -67,8 +67,11 @@ static struct cpu_spec * __init setup_cpu_spec(unsigned long offset,
 		t->cpu_features |= old.cpu_features & CPU_FTR_PMAO_BUG;
 	}
 
-	/* Set kuap ON at startup, will be disabled later if cmdline has 'nosmap' */
-	if (IS_ENABLED(CONFIG_PPC_KUAP) && IS_ENABLED(CONFIG_PPC32))
+	/*
+	 * Set kuap ON at startup, will be disabled later if cmdline has 'nosmap'.
+	 * Book3S/64 sets it in setup_kuap().
+	 */
+	if (IS_ENABLED(CONFIG_PPC_KUAP) && !IS_ENABLED(CONFIG_PPC_BOOK3S_64))
 		t->mmu_features |= MMU_FTR_KUAP;
 
 	*PTRRELOC(&cur_cpu_spec) = &the_cpu_spec;
-- 
2.54.0 (Apple Git-157)


