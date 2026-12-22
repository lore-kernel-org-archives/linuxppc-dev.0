Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FF0606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 13:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3Fc25Du
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtxDN44Fwz3bhH;
	Wed, 23 Dec 2026 00:43:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797901935;
	cv=none; b=IMLoPzHNfum1hj4ahXzBMdwo+snp8JPf/TnrEgBA1AIbTBxfztiw5NyCktjg3rw2hj4MTjWNof6dmO9VyWnccy3HeiTfTFyBrktqIw19t7TKKrmFBMN8AnKTvhmYJZMhu4aI4hcvgKgxvBFszwDMRp9PfFfrjrND/Vwym1IeZuXT+iP9110hkcgFWjNVTOM3xvDAeMUySY635u4RFk0Sh7JgyvBDbV++nwnBE5OBqGQeO5EzfRUKAshQZpu256lqfIMVdVgoLBAbhO/exq9T8rx8qwLb1k4n1yAy6ZhJ9/sqlbrJnDlRK222Znv/RS8G6N1OJ7S+YjKleo5H2e6jgw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797901935; c=relaxed/relaxed;
	bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=clITYDIavRqed1U0EwIsgk1mUlU3K53Et8B8jSjB9f8i6kE3DONK0D7eTBEV2R8uyXCdwWNI0T+V7Bbi6vOAYKvpJz9vOnfnoRdg5uohSmxzDWOrjzwR+HXSYkSX/C8VXCcdCrXFabJsUmAt4rZlxwlvAaoFZxz6wkNdcKZkydaYXuuS+c6pKNmf0bNawCKKyhDOTC04McmZ5hFS15R2eZmj6hZvar0J3F4IN0rQaXbQywi1PtETAOIDUXKzzh1CZcxoWuMLPloHu+XOmDRnvqZdOWqHLT0k4JFn39ef2o1sSyyl85Mr7QXbV7N1dWt+6pCu94hE3+JWfaEmPyra1g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3Fc25Du; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com; envelope-from=oss.patchbox@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3Fc25Du;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com; envelope-from=oss.patchbox@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com [IPv6:2607:f8b0:4864:20::331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtcYB4TBhz2ySm
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 12:12:14 +1100 (AEDT)
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-8664d69383eso207138a34.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797901932; x=1798506732; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
        b=U3Fc25DuOmcDmbAHi2P2uLfczzi9EdD/6k380p1hUCP87DZt4szEBOh6wsv7JYTcMy
         Ghrpc+oZHt8HnEpDmlsJLhp4a+z5bRKOw8M+lOkYDmma6dYvC4cuwjZv9JdNt+bzfz8Z
         PLRpUe7wI0vefPtMmryGem4hhKLUywAtlGY6gibkDNkCnOJEGjVBlVB0NVxMEVSmF2xP
         qTWpni0VQf02BraZ40juWU6Dd0NTuWBHjF9+aIjX7ffcl7AY+KS/pnO14NUW92jCR97U
         vx+CzQw0aGhEF3zTETHPCSbyOOpVKylaPruAT2FndS6pat776/fXRI8JPhMsTvbXl+4W
         kMNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901932; x=1798506732;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
        b=ZjWhB5bRS3U4Y7qrp964X8+RFkO8s9XY6eWZCSBx0pBYpUs8M5CYf3JqaNDSUwi5Nu
         LI+U/vsSK90Q/CEiT897KPN+4AmZOtDaTU3+ITmfPmdEtSvz4od6R+BEoz7LkR125Cam
         68s8WDyoPRswKM/dPY+dPMiRQ02vmBqaATEtQvLIFX18X8M/3OgC7nu1V/7g3u9GDub4
         v36jJRb5P+MKSnSZlRalEJpGTblNtLLztTY3Co8jCJ1PdTEvDL3PBw38OZEtH8Ke0J3o
         O0+IwyU1WZaMACfXocTIWnzD5VHBuseQ0UO+AhrLftnJFSQbw6Y5mrFEFTyqPUbLURbU
         iyOA==
X-Forwarded-Encrypted: i=1; AL+hErGOG6PQyb04MeWi0qK7q1+YNCqdU+6FMzcEsi43UdfU1fJboENWqNPzWyxaO3YFf6j/kJg5kWth2/hs92A=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEhJffXe1JJK1KHVaVUglrqO5NnmjvFbv+PSAihQ+v0z29oqzal
	01yFarqY9KlaRYJisFScqaxQ/6+fDaDRy6z3CMhD52PrWXx825eM9zeS
X-Gm-Gg: AZFdTZexm9o5ULjprT6LgbIEao/Hso+nZbO9zMR1FV5sNDf4EBdI8+5FGc8SqpzyDUR
	bNd99n+ApoHd6ewMOk2IDidVLea/qOPKI6Ic00PehI6Esdh0J+DMz8LOuVD/UplFC1dTRoQ0MW8
	3ymw+98o8qD5mjBzar5i+Hgo0eLCixl7PnzCSq1q2MLtv8f0CEbRWReNqhOfT/R5wwhfr/N1RMM
	XYhnPNvijyePrVbwmoto/WZhLlD610DeXMoWOH5EokZNSvlt02Imk53dMOkTmNK+pONt1oE+MXk
	ni8BbNBfQ1teuvC5vaAAX1AjUIB2J24t5w503l1GDffbK3KFbxSxI8TrheT6ZDcos0dZUSN3yJz
	9JLCgjr2OMmPFRSnF0y3VBIa/jZtikpE8UausVwDoPHHzwSjatm4mlxPrJh5r36VrbehqAoZjla
	OtJuiAfmlxByhHFeNi+gKs/zQV1wrdrXE8Bddybu49TcFI9ll/e+iwdajYTe2UyhRiLqr4uk71A
	3u92y5NsW0bmRDvnwAY6YixzT1oRm1YbF8gEDmbge3h9cpYwi6hwk3ntGmoBcUzS/73cVaita/P
	lpEYfQApY7m5raxZqPLr1nDlZMcarkj642bMWTVT0EqPO3qYk4MnmLlPhHs9AKgtYxYtKUQrTu4
	/PykEcOZt2iGF8dQItBWHJy4mc4M1KBBhY13EdYDGZzqhZmEILiNKi1PJYeJE0oNO65Bz5CDMHG
	ZkxL++WZiunFAE
X-Received: by 2002:a05:6808:1305:b0:582:e503:915b with SMTP id 5614622812f47-589a3ea2974mr420837b6e.55.1797901931696;
        Mon, 21 Dec 2026 17:12:11 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm2539684b6e.16.2026.12.21.17.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:12:11 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-serial@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] hvc/xen: End foreign access to the ring page on disconnect
Date: Tue, 22 Dec 2026 01:10:34 +0000
Message-ID: <20261222011206.1115572-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xencons_disconnect_backend() puts the ring grant reference back on the
free list with gnttab_free_grant_references() but never revokes it. The
backend keeps access to the page after xencons_free() frees it, and a
sysfs unbind frees the page while the backend still has it mapped.

Use gnttab_end_foreign_access(), which revokes the grant and, if the
backend still maps the page, keeps a page reference until it unmaps.

Fixes: 02e19f9c7cac ("hvc_xen: implement multiconsole support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run the reproduction test.

Tested on mainline f0457033b41d (x86_64, KASAN), HVM guest under
QEMU's KVM Xen emulation with a second xen-console. A test-only QEMU
change maps the old ring grant again 2 s after the frontend closes and,
if that works, writes a marker into the page. The guest unbinds
console-1 via sysfs, then allocates memory. Without the patch, 3/3 runs
crash once the freed page is reused (R13 is "XENCONS-", the marker):
    Oops: general protection fault, probably for non-canonical address 0xdffffc0000000005: 0000 [#1] SMP KASAN PTI
    KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
    RIP: 0010:free_percpu+0x42a/0x870
    R13: 2d534e4f434e4558 R14: ffff88802fe39000 R15: ffff8880311da5c0
With the patch, 3/3 runs: the grant can no longer be mapped, no
reports. make W=1 drivers/tty/hvc/hvc_xen.o: no new warnings.

 drivers/tty/hvc/hvc_xen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/hvc/hvc_xen.c b/drivers/tty/hvc/hvc_xen.c
index c407592442cd..06494274a083 100644
--- a/drivers/tty/hvc/hvc_xen.c
+++ b/drivers/tty/hvc/hvc_xen.c
@@ -410,7 +410,7 @@ static void xencons_disconnect_backend(struct xencons_info *info)
 		xenbus_free_evtchn(info->xbdev, info->evtchn);
 	info->evtchn = 0;
 	if (info->gntref > 0)
-		gnttab_free_grant_references(info->gntref);
+		gnttab_end_foreign_access(info->gntref, NULL);
 	info->gntref = 0;
 }
 

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.56.1


