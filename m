Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD99606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cmZR27bv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgLq007sSz2xf8;
	Fri, 04 Dec 2026 04:15:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1348"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796318107;
	cv=none; b=kGAF01Y0PMjvYB94IrNvavdp4JlKsYY83H8BsS5VgNGnpQYRoA8/JH1uPt59QXGJzhbOvkqfh5/pOLVvx9u8d9S9+Xp1WTwsvcJESPQ7wymRwu0w8vBOFcjh9ZVUygeBJ6LY4ryJWBYtp22kaYPZJzqD1J1WZyFb1zZ+ikvbFQiq7dXp86NTFW8Z1nNEl+Z0A6I/HgHscyLfWZwR8Ne++98NOADSPtTu6Myzk6vJhB2kP0TpQnhgFiBlTLvIK/JqPP2DC3DK6BMdCuurd2KKcWMCHilE7oqN5crWAQfSfFKWvb92bc/yjXsKg2INX8VyYh3GdHb141AoIpd02hyUfw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796318107; c=relaxed/relaxed;
	bh=OXUECOg8N0F2thlVcenamPFVmIj/ry9x4PWPD2KOl0A=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=EJcBOqG0ryNV096gNyuvDQefOHRTpS+2pXfxttL7WrxbOlqm3zQCU+CqBjNmedAqudAhN8DfYjqK8XBMtLHgqFc7TE9SkHy5s6ay+oY+tfDg/CAkNuUBRDYJc4C623DIDQs1lDUoyPyKMk5OzDI+1gcW4a6atRH4qPVJ+xDDeeolvBcA2I9WrzidJTsTbDReTN8ezohB49zk885S6IbbrGRmCkZGHxAHAYtxy2WX3gfIuwLNPKlMoErq5iuMh7cmlTMktlolBnFr38A9KP5zqcH3X4SRccqYai+DOS0vM6SCInBTnI60J0m6t46RMsqDzxZCk+s3EMEG/P67kvJm6Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cmZR27bv; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1348; helo=mail-dy1-x1348.google.com; envelope-from=3l6mrawckdiqqzwomz0owwotm.kwutqv25xxk-lm3tq010.w7tij0.wzo@flex--irogers.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cmZR27bv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--irogers.bounces.google.com (client-ip=2607:f8b0:4864:20::1348; helo=mail-dy1-x1348.google.com; envelope-from=3l6mrawckdiqqzwomz0owwotm.kwutqv25xxk-lm3tq010.w7tij0.wzo@flex--irogers.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1348.google.com (mail-dy1-x1348.google.com [IPv6:2607:f8b0:4864:20::1348])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgLpy5bVFz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 04:15:05 +1100 (AEDT)
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-38355b03cb8so13774101eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 09:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318104; x=1796922904; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXUECOg8N0F2thlVcenamPFVmIj/ry9x4PWPD2KOl0A=;
        b=cmZR27bvCoHDBN5pW4gTiJWHtwIsaBRkhQIGBRVYuQkYplOjYC1I7c4Q/8ck7VDYax
         jTn4lJfw/ToYmKhWcK2UzcI3BcpAB2QGMqQU9w/tVFqcLHlDcerjhyCDZczH4VRAw6VT
         y8iIWOl9In6oBnpTm9Ru8EHSqBO6EChji1xMouq1rw8vvndw7CNoraKzzS3WWvXt0rBy
         CYe73QMIj6drtP3zSO/f3KfxCB8DMfV+WexeUQM/QZey4SBfayUBfmjMH3nrFeieSGIX
         r/dLDMbq3786M2ws0I4EDWBl1ylNsXriiGYWYEQntZWOEnSpdvfMYTK/mOgF/+Vqe76g
         JwmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318104; x=1796922904;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXUECOg8N0F2thlVcenamPFVmIj/ry9x4PWPD2KOl0A=;
        b=o+fxILMUhvowIpl06wIQaSjNfpV75dD6AkSOwZXTXdHRfRoXetZDiCGoCg8EkC0OtX
         zU38LXfPHQ6bGhZoIKjM3j+WPD+KxtAp6dyAQG1X+hM4If1SY/zsYu363o9Syydapg4q
         ngn9WaRCfTzCMnvr8UHljsuOQ25jy87i7mlEUlHKgayqZ8z4e3KUb+RCjAKlCqJg4amM
         a9+nenp7UWl2kuqCcqZW4z9Luszun/y5zHpRrFRbY9coktDtu7en9H1e5PMvjD7QBpNr
         yQnd6yFijCwdpXAz7Jmi72QyKsdy6AKSB+46LkWwHRFD7dtyhmZ1MYOdLQxHNz6BlRXc
         t8aA==
X-Forwarded-Encrypted: i=1; AL+hErEtbXZ8Pa6UFOZwlKRKqk78aiCwynMdIRhnpcAVj5mmG/1ifyTB4k6vSngnOCD9bLXFKBeuuS0UfI9R0Uw=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/HjWBI8Zabm3BUJgeNZlcGEodf4NhHDMBuYiIZx5wiVGtZN/+G
	mZeRlA8J9tLKxOQ40Um5Y8GEVkLEkIBLfcCtBwDhiPWoKycytKl/KRCWsbagn5Tl0wTNHxSYZa0
	COygfKT9gsQ==
X-Received: from dlgw19-n1.prod.google.com ([2002:a05:701a:cc93:10b0:1b5:7477:ff02])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2214:b0:1b5:cae0:473c
 with SMTP id a92af1059eb24-1b5cae047bfmr3375472c88.33.1796318103441; Thu, 03
 Dec 2026 09:15:03 -0800 (PST)
Date: Thu,  3 Dec 2026 09:14:04 -0800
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
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171404.435213-1-irogers@google.com>
Subject: [PATCH] swim3: Set .owner = THIS_MODULE in floppy_fops
From: Ian Rogers <irogers@google.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Finn Thain <fthain@linux-m68k.org>, Nathan Chancellor <nathan@kernel.org>, linux-block@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bdev_open() calls try_module_get(disk->fops->owner) and bdev_release()
calls module_put(disk->fops->owner). swim3 can be built as a module
(CONFIG_MAC_FLOPPY), though it currently lacks a module_exit() handler.

Set .owner = THIS_MODULE in floppy_fops for consistency with other
block_device_operations definitions and to prepare for annotating
struct block_device_operations::owner with Clang's
require_explicit_initialization attribute.

Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/block/swim3.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/swim3.c b/drivers/block/swim3.c
index a03de4c4d35f..898a5e642c80 100644
--- a/drivers/block/swim3.c
+++ b/drivers/block/swim3.c
@@ -1068,6 +1068,7 @@ static int floppy_revalidate(struct gendisk *disk)
 }
 
 static const struct block_device_operations floppy_fops = {
+	.owner		= THIS_MODULE,
 	.open		= floppy_unlocked_open,
 	.release	= floppy_release,
 	.ioctl		= floppy_ioctl,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog


