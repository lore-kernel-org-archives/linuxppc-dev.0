Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1AE606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 10:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L8sJm8Qf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgnqK4kCPz2y32;
	Fri, 04 Dec 2026 21:31:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796351826;
	cv=none; b=AaIAb87VzOdX9BOVEQN6i5bXAP3IsQiu1BFG65bAlcaR9dui4x+MWl/1lkrjyuv8ha/+qq9vnVh1esyB1eS/G3PyOrQMBdhlyptFWdOwTwy+SAyBwopDmT5hs/+zaXZ6+B0f8eS+c8k1EBrbohfQCMWHVtyTavVfHPr93wqMP/BQTzLg1kl/E8F2GC6R3CFKymotmm9RNltjIm//KyHxkxvlRMLDtnKxXfA8wGcoZVWCbflBaus332dP3jYXAGA0BHhkrVIEHmPnWSnclU12W91eUWAZi0EHeqxHxWakbegP0T9zXIC3M6nFb8lx8wzsgQ208I6m5RJWgV10NnE1AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796351826; c=relaxed/relaxed;
	bh=ryDWM4JYA9RYIAljKzCdbpagyiXubRYaYXcpQ5qCQ/E=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=YJPLbGiLUC+Bm4YwlLzDggNs+bJ+mvT0DvVM6BNBxJOv9ThLlgAFlDLinbVig3KSvdL/iDyJ8yML4WsIBRVON+XI6PvW16G6fC7gjurI0M22QSLzT58xgDz1afW0tS9oIWDYhDUtlu7tUaLJzFrNTG2iaFYtqYX8xD+vDxu1ZbkIP9PVCexScQMwAeUmoTS7ugWL6QCx7iDH4o3F3Epz5yVKN3brvziE/CrIYJUfZrXG07DAhtUj44ynqYXVXP41p1g7/HOttPP2t1vx+8SLL02wIbMxcc5izhHDGXZXdDxhTM8ymkGQwsSygS/Ddw0bf9xwHhPA2yX682W0eV2y6g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L8sJm8Qf; dkim-atps=neutral; spf=pass (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L8sJm8Qf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgbHN19QJz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 13:37:01 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ry
	DWM4JYA9RYIAljKzCdbpagyiXubRYaYXcpQ5qCQ/E=; b=L8sJm8QfRLpKDKWNWm
	W55JRU0fAR042fD9iRXa9FbqYGT8hiyegUj06I9xxqyDsDyNQQiktbKElMbm6FEd
	zp94knbgedW0OiWlUDylE8golYrfUc4KQSEPIlt0Lbo0YZ7nofzqX9w7cIpbUsWQ
	rP0w4ZroE0MEAIt3+WKdZ1crU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3f1gfJxJrR60sNA--.2700S2;
	Fri, 04 Dec 2026 10:36:16 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Scott Wood <oss@buserror.net>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] powerpc/85xx: mpc85xx_rdb: use IS_ENABLED() for UCC_GETH and SERIAL_QE
Date: Fri,  4 Dec 2026 10:36:12 +0800
Message-ID: <179635177244.74470.16169435946819783993@163.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3f1gfJxJrR60sNA--.2700S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF4fAr4kJrW5tF15Zr1rCrg_yoW8Cr17pF
	Z3Cayrtan7Gry8tay2ya18Zr17C3Z5WrW2vr1DJa9rZFn5urWIyws2y3yUJr1DXry8J3ZY
	vas3A3s0vFZ8AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZYFPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QAx+WsSJyAlSQAA33
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On MPC85xx RDB the board configures QE pin multiplexing before the
Ethernet or serial driver probes. The setup is omitted when the
corresponding driver options are modular.

Use IS_ENABLED for the board-side decision. Leave the machine and
register mapping checks intact.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 04e358d896a7 ("powerpc/85xx: Add Quicc Engine support for p1025rdb")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The patch was prepared with Gemini and revised with Codex assistance
(Assisted-by: gpt 5).

Built mpc85xx_rdb.o with Clang 18.1.3 and W=1, with UCC_GETH=m and
SERIAL_QE=m. The build used the CONFIG_TARGET_CPU=8548 make override
rather than the default 8540 CPU that this compiler rejects. With the
same resolved configuration the QE global-utilities block was absent
from the preprocessed setup function before the change and present
afterwards. No board registers or pins were tested.

 arch/powerpc/platforms/85xx/mpc85xx_rdb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/85xx/mpc85xx_rdb.c b/arch/powerpc/platforms/85xx/mpc85xx_rdb.c
index e0cec670d8dbc95569b7303ac33bc504130e3b3b..a1a637e3c983ccb3598d001733b17bfdc462f4d8 100644
--- a/arch/powerpc/platforms/85xx/mpc85xx_rdb.c
+++ b/arch/powerpc/platforms/85xx/mpc85xx_rdb.c
@@ -59,7 +59,7 @@ static void __init mpc85xx_rdb_setup_arch(void)
 	fsl_pci_assign_primary();
 
 	mpc85xx_qe_par_io_init();
-#if defined(CONFIG_UCC_GETH) || defined(CONFIG_SERIAL_QE)
+#if IS_ENABLED(CONFIG_UCC_GETH) || IS_ENABLED(CONFIG_SERIAL_QE)
 	if (machine_is(p1025_rdb)) {
 		struct device_node *np;
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


