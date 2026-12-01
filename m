Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3FF606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 21:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1umKEJD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfD4m4PTGz3dLj;
	Wed, 02 Dec 2026 08:08:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796157412;
	cv=pass; b=lv+te2cMiSww5hLTbSCdYP03vnf+YAc3U7MKfCKCbiTu4aIv27fuJA6DMDGYVpjuY+Bdii/p9YezCcQBWIjUL2a6VxVze6PikCpBIRZuBhefLgLNYfVG0TQPtr3xeHqLvNcmsTso+edqYF+TyvpYlJvOv3lr1TOKUJNByiZIkLnSxo/ZBwGW4CqMxsZldms6x+o5n68k+tCSSjpp+aX/EgQlCwqsZ+QVqFDgMkCHQkPisbev3PS3eCDMOaEfjB4sroCyKT9QgXj9syO3maX4MskO+3aR0yPjpdqx9QUXN8BCXykEuv/38BK1ux9O9akmsKS3gbE+VghD4Q0lB2cSvg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796157412; c=relaxed/relaxed;
	bh=gX5iP+sDP0rd3M5ksTodiKxRKjIohDsuMlQvUr7pjQc=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc; b=P+aeGoSBtyv/RQGVctV0hOj/pRo5Sw6lcE6sOKAQmq8zYUA69IccBavw1OhCfO5kPseu3wAf01cZehry1kDDTwD0yU3QSkIMlH5zRWdRUhrD3MmF9D6Avu84w6ItGzHKtfL/+Rkd2o2pgx03gMFFKgdtTfFDJkmNQAqh/9X9FiXfWrwNc7OAvATjMWeA6vgIB0hNJ06LhvvesUToIl7tVwrG+XzO0zgIR1NU1i3lG2r1H5uWQwRGBeVTu3er/N84t4pq5sk/eB+h0kUCEg78nHaJKNYTAC34cLH1o/hALo2HPgxJRBN5ByduWEPDvftJhCDpHcrh76QkbLAX1tQiZQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1umKEJD; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=devnull+zzjas98.gmail.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1umKEJD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=devnull+zzjas98.gmail.com@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfCNf2nb4z3cPl
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 07:36:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EDF260D15;
	Tue,  1 Dec 2026 20:36:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796157407;
	b=XoW71GJbg4PCqOiAKW3kAnU/OG6eOOrIqV4CJiNpen3EPr3+vVAaToQa7wDPHf7Af7Nh
	 2nA8JtA5J3r83vR0qm5TePH9YsVnqMN78lZRm4uDzUl/z3md1yHDxYCtKe0/3RzztVsAG
	 xbzEi/NN+CmSLSFMnVDfAYC58OuFod5YiTiKDwKUZd3OpSjrQQdwKanRnZuobS/tBJ5zX
	 oucRYYNseFfT/A76g6U5rBjVjRKIDTR1PB+ZMUyBVaag34OsbNmfBS0GRLlVM8mD91Arl
	 RT1VXI0dPbLnGeWgmeYdl0jie+sVgwSt4GQpqlBgMclecwy9sxMW5xuMZNEqkP3cgbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796157407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gX5iP+sDP0rd3M5ksTodiKxRKjIohDsuMlQvUr7pjQc=;
	b=1HwfYH38YPD8UQF2fjiKV7z0yff8VY2vdgx5WkjUVxRsyJDeUIZsvCbSziOWdygikPwp
	 ObZXiB1fQVNwkzFOPaketXyoNPbHdEtRqVL57esHJjdC8kerLYuPFmofNE4AlQA39g+fX
	 mqHlZvPg6ptEB5iwRCgYiSQruLmQO/t5Dkm+HkJ+wJsnvLDMnC5P/G+0d/djfYP2rBqzV
	 a92StaYBYlWtHMMlUAql32YSJ7RQhJdIQki6Kea8TVL0/+50gm10u/LxtWTx6VMuvZKFi
	 qubc+IP+pke4yDMV0sVqauM2nFA0Wtr8LkuDnKHk82Y4RJQH0NWwLdUERiUKybPpeVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E7811F00897;
	Tue,  1 Dec 2026 20:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157407;
	bh=gX5iP+sDP0rd3M5ksTodiKxRKjIohDsuMlQvUr7pjQc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=T1umKEJDLBvamxC64KFkzPTWf5feNJJhPCKiM0w4bdVNHNY1JzCirp9+meaX96+xB
	 /30ALx42Ikj3T6UXPZvJDyEohSjSaSUOtA8iIcAsl0nCga3pbJ5oXktnW1zsGN2BlV
	 Yws57dRV0x79UZJB7+JfO3FQDvxTRA4BQh2aAwCWlNhUZE3DqpY4W3cwR+1ODqqC0m
	 A75EPydlzYRZNA6bCaCY+CWHsUuwtLYFuuI05PJqJpBceKEwdn/KuE+4m9g/xnOAbt
	 5QTHbF4HNRj2rUki04uCkb1uzTWxEvwOrMZImfybsUkWF1WtAUmhaid/1IV/GKJ2av
	 /EfIKrtMqFteA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F011C4F0A3;
	Tue,  1 Dec 2026 20:36:43 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 14:36:44 -0600
Subject: [PATCH] crypto: nx - Fix double of_node_put() in
 find_nx_device_tree()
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
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-kbug-l002-nx-powernv-v1-1-88a8525bb802@gmail.com>
X-B4-Tracking: v=1; b=H4sIANsvD2sC/yXMTQqDMBBA4avIrDuQiSKtV5EukjjaaUuUxD8Q7
 27U5bd4b4PIQThClW0QeJYovU+gRwbuY3zHKE0yaKVL0orwZ6cO/0pp9CsO/cLBz5i71tinKeh
 VEqR0CNzKem3r9+042S+78XzBvh/fi7NqeAAAAA==
X-Change-ID: 20261201-kbug-l002-nx-powernv-3cfab8a41961
To: Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yang Li <yang.lee@linux.alibaba.com>, Jonathan Cameron <jic23@kernel.org>, 
 linux-crypto@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796157403; l=2951;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=hkXq6JrF7R+T1UalvR3b1JkKkLwFeNj4C2bSox9+rvo=;
 b=jq1qrcpAFxKEgjgRFSY5F9FLpk6Za1lxCurpptKYKipPM2JiBqdi+UJp8nLi/rUyrD1aZD9Df
 VX7Zco6KRMgBpN4nX25SXTxm2Qt8F2p3Ob0wl/QHF8Fucez7kLHPH9k
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zijie Zhao <zzjas98@gmail.com>

nx_powernv_probe_vas() walks the children of an NX node with
for_each_child_of_node_scoped() and passes each child to
find_nx_device_tree(). When the child is a matching NX FIFO node and
vas_cfg_coproc_info() fails, find_nx_device_tree() drops the child
reference with of_node_put(). The caller then returns the error, and
the scoped iterator drops the same reference again when it goes out of
scope.

The helper never took a reference of its own, so the put there is
wrong. It was correct when the caller just returned, but
commit 1406f0f34402 ("crypto: nx - add missing call to of_node_put()")
added a second put in the caller's error path, which
commit f7738c07b5fe ("crypto: nx - Simplify with scoped for each OF
child loop") later turned into the scoped iterator cleanup.

With CONFIG_OF_DYNAMIC the node refcount is decremented once too often
when NX VAS configuration fails at init, which can make
of_node_release() complain about a bad of_node_put() on a node that is
still in the tree.

Remove the put from find_nx_device_tree() and leave the reference to
the iterator that owns it.

Jonathan Cameron pointed out this double put in 2024 while reviewing an
earlier conversion of this loop to the scoped iterator, but no fix
followed.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: 1406f0f34402 ("crypto: nx - add missing call to of_node_put()")
Link: https://lore.kernel.org/all/20240204210804.0febf2fc@jic23-huawei/
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The put is removed from the helper rather than the caller because, since
the switch to for_each_child_of_node_scoped(), the caller no longer has
an explicit put to drop. The same one-line removal also applies to trees
that still have the explicit of_node_put() in nx_powernv_probe_vas().

Testing:
- Compile-tested on powerpc (allmodconfig, W=1):
  drivers/crypto/nx/nx-common-powernv.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/crypto/nx/nx-common-powernv.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/crypto/nx/nx-common-powernv.c b/drivers/crypto/nx/nx-common-powernv.c
index d6185740ff93..92995af3ff29 100644
--- a/drivers/crypto/nx/nx-common-powernv.c
+++ b/drivers/crypto/nx/nx-common-powernv.c
@@ -895,11 +895,8 @@ static int __init find_nx_device_tree(struct device_node *dn, int chip_id,
 {
 	int ret = 0;
 
-	if (of_device_is_compatible(dn, devname)) {
+	if (of_device_is_compatible(dn, devname))
 		ret  = vas_cfg_coproc_info(dn, chip_id, vasid, type, ct);
-		if (ret)
-			of_node_put(dn);
-	}
 
 	return ret;
 }

---
base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
change-id: 20261201-kbug-l002-nx-powernv-3cfab8a41961

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>



