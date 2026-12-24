Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C21606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 20:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmVLSVEC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwLkS1MWnz30V6;
	Fri, 25 Dec 2026 07:56:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798145776;
	cv=none; b=PS5IQLHtkq35uwePXi5RufjqDebPczy+eyS/oUpHEsfqEUedmovKOg8ObK0DFZjENqWtx+mZZ0vq3Tk5z1DmWLXQBEiP9dOueBxsOpRl7teqPDcAUXwE6ELnt3cRIc7EsNgSgVUuMrt+p9OpHkpHYk5Nztt5s+/7/B+J4r6zQv0Cxgdty89n+mj0DM/D2g7gM8eBxMAqAB/eeVZV2BuDyRHIWFNdoigC6KWm6gkLAcifqJdRS/gBS0M/ykmOfBIVilnmPRqQ/oekIkPQYC2N0nhQkJvYPCJ6aJHWWLnELtJ1v2jgzJhTVE6V8ubWvcVeU19e/dlC+ZsLK8yXt0enDw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798145776; c=relaxed/relaxed;
	bh=OQY7HdaKn/8EPxuWuUGq9FLTL74PW2/XJQdbKm+7GXM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=kgjGWizstizHT6UNRkg5L4FLT2067EnRCn2tnKwBuXbbyT3vnMNrFv4p5r/ePLB02nnvI10NtKM9AC4bOor9JWFIDVB8JlykDBnRy+e7l2AjssDaTi504z9T60Y9cAjEGFh+7Vk8TPVSV7yd3tNJ8gfYtuz5P8SqCDdqLQUetHuwUL0+MyRv83dfGnDsNwo+3QSlxnH9j1lyO0QMpCUdikUQw5q/vs7eQaQ5lnP4gue9y7kQ11VFfoTOdkjs9/7DvxDl7Nmsio8fqb4p7yZigIkT7pyK7WHtGwHejds3nYzQ5NCgGItyJP9wOErRti8/DITzqfvXUj52Ewxf2QzbPg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmVLSVEC; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmVLSVEC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com [IPv6:2a00:1450:4864:20::331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwLkR2T5jz30Tf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 07:56:15 +1100 (AEDT)
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so29249655e9.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 12:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145772; x=1798750572; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQY7HdaKn/8EPxuWuUGq9FLTL74PW2/XJQdbKm+7GXM=;
        b=ZmVLSVECN4S1TSmL+gcNNB9zLNd7VQra1N7fkclmiB1N3T+223MsKKyWTSSwhJ1W4d
         QuM6yjZGuDJOQXzfdkmrdRZlpRnVktIx+kJkZ8LtAYnygAsE6sw5FQgayeyCh/VzMvAY
         /Jw/hYOCQuiBehA0Uz5pkOJ4h20OW3QDD0YEiG0rCmJXmNXq+wIkiGU0xIwt3H6JfzvF
         tYltxgjaNqrxr525t0djN0GgtRhPOF1OpzLE+fkNRIfGJiCkw4sjlth8KUWq5dE7dLlE
         CxX57/1hwLKiFeUZSrgz8LkDihrFuJWxh9dBnqIxRIgrqjbrffpJoSX0QMAtHEtOwwD3
         I14g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145772; x=1798750572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQY7HdaKn/8EPxuWuUGq9FLTL74PW2/XJQdbKm+7GXM=;
        b=OfCGOFQ2si2QgJ/+evpU5OAjyhs3f1k2q6ScDnwDsv9se48Cqey4lYtxevzdymrmWR
         t5MFnWaCjLbxCIZzCyTzmycQ5mtoeaOlH2WSAii5o0EvTk+3stMu3fhdVLsOCUOMvino
         zwD+7hmyxSQlOxjDx+8WnBi4aOTYo4MH8dqlUO8HVff7SmJJxcbR77FYFuaTvIZet1mP
         r6X2P7LMPEWfBgTlJHBpcyAJ/Cq8sVdo+MQBl57QEbzH8lspxjmcF3cBaIoBRX0kjoT7
         a67bd6I+/VmMi5+VYNL8hNlKmI0YNwzn7DG1Mj3V2FvDxHatKqVZwqk2SdFWh64ZYAZv
         MfAA==
X-Forwarded-Encrypted: i=1; AL+hErG6ovGWHJMjNt5ZWsEXz0KqcJlGtPB1arpMJ0/DftSNxNDIeb0KSEs7MwcAW/njMBolCngt2+q/UoRcQFg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEQo62fIaOiX6gp6/S3/UcUFXgKMJo0eBIYgjKlA2+ZFWwPuv7r
	Wjcjr6DX83ukxkB3BV3bRC34XcLgcQUa36WVLjjUmwXHZGTDqUlXKW4c
X-Gm-Gg: AZFdTZc1jhJH7bYJgRSMujy0dfw1hc7SHgAGzhPGJ13LKfasqkmRaCfkGfppQkSdmkE
	jZ6Myghr/cYFScZPLgurzrQg7W86hN/VshNdizK9vIFDJjFuYOpLuzolUvA3sl2Wy+rNUQRQDdc
	2NmqFgWBFr+nDfFA5PfbaHbpyoZBovST9ZmOCGEyARymBasCcMubI3HW9FYzAo9oU7wZQS1UYNp
	ee5vnnYGTtg5vy7a8K+s6ubch9kPSH1/FzJukKJSiaw0HD6fMtP5I+7X4rf3GZ5PZgQ7Y/33afI
	M8KglcapBDio1OE7pCLqny5ihRE9Di3WG1BfOA5kSFpfa+iuu28NtR2yxUuHBUJ3ukWNG+QmV9I
	2wxWoCp0B/9wLoCrN8ksDKuVNJuoexZpn5d19m5geZlcWYFhLqfTEAWBV9s4aNVxmLmNp9kDo3z
	5AxXHpjQYvfmX4gZHGQCobDe+bzR7awDY4QCinghHIecuKy7T8C71W/QJgwpdMQjCkzNlTHWUqO
	mRolLINpVNiS0KaSSgm6gEXCmKRd5wTlhMzPY9gLWy1iHcBjvAK3aiy0lEt61jLKNd60CxtUF28
	7T7qjJhmlwS6igblYnHLIJBi8G9WdqZ0KNKJWbCa4nWtEjEEGlIoD+Cs2HS5nN+pnYhu6KB48oF
	aMVD2U/x1ymmBBW/nithfSUUozhhxktiDufmqzepo9h03JHjvfxUgrUgo2yR8y7ZMAdhH2d9h2s
	vaVB4dDYs1SD3tBWseAiJDPiZHJifvPsRr/LJu4mQCh3R3GtByuYjyO3U6OseHoDyNjhFC3Uz3D
	4fEjDw9Dqdk+FqhB+g6I5qO
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr162529705e9.25.1798145771931;
        Thu, 24 Dec 2026 12:56:11 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm379870235e9.11.2026.12.24.12.56.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:56:11 -0800 (PST)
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
Subject: [PATCH] powerpc/module_32: Fix the debug message about a relative jump
Date: Thu, 24 Dec 2026 21:56:09 +0100
Message-ID: <20261224205609.40642-1-pepe.schlehofer@gmail.com>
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

With the debug messages of module_32.c turned on, loading of a module
ends with an Oops:

  BUG: Unable to handle kernel data access on read at 0x0104acfc
  NIP [c0016504] apply_relocate_add+0x27c/0x50c

The message uses a part of the address of the instruction as a pointer.
Print only the target and take it from branch_target(), which is right
for a jump back too. The messages above already show the address and the
instruction.

Fixes: e0c2ef43210b ("powerpc/modules: Use PPC_LI macros instead of opencoding")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/module_32.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kernel/module_32.c b/arch/powerpc/kernel/module_32.c
index 61152deff..58bb13e4c 100644
--- a/arch/powerpc/kernel/module_32.c
+++ b/arch/powerpc/kernel/module_32.c
@@ -266,9 +266,8 @@ int apply_relocate_add(Elf32_Shdr *sechdrs,
 
 			pr_debug("Location after: %08X.\n",
 			       *(uint32_t *)location);
-			pr_debug("ie. jump to %08X+%08X = %08X\n",
-				 *(uint32_t *)PPC_LI((uint32_t)location), (uint32_t)location,
-				 (*(uint32_t *)PPC_LI((uint32_t)location)) + (uint32_t)location);
+			pr_debug("ie. jump to %08lX\n",
+				 branch_target(location));
 			break;
 
 		case R_PPC_REL32:

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)


