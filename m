Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF57606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 12:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABLpecxF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf16M2XYsz3chS;
	Tue, 01 Dec 2026 23:53:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796129627;
	cv=none; b=e9Ld0rdeIy9umb55t1f9vpn3JrIxQvaxqkZ5A27GgrZbK+sDs0cjHiObQukH5kpld/Ystd/NaafP3gmXC+Ou2QcxdzjmOMIvjevY1bwQ1fNJx4DAXjUhMTYToQDeotrxModtYMSzMMeI1MVvaPr6h8vQzKAGYbf1LCwbmYpDp/gScMZCrILpbochm15Zm+lR7yuskisL732anoL97C566e2F1fUsUgQUw3q19/+6VOw53229HPFKLoxQXhL9tsdY/bahaQEqqUYU8+JfGcwCXrma3fnhtGDnAAXmVvzakkJANWpJ+zx3qoF6EhQRIf6uwpimSXXFn5uctnu+KzfwtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796129627; c=relaxed/relaxed;
	bh=M5RMXvWjWnfF2TVR94eZ/s2hqkwk8TzHuv0akOyEpzw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=l7XReCkUZ6FpsNJZYkDQ/O4/xihRSLwW+wftV6CdLtkZpTEhjNDeCPH0mXDYiNMto/9jBTKQXiaqhL1I426WJ7GLq8oBtN8xQ0t3RAV1op82PNWm7Xem5agte9wGrKf4jGkj8S03W5YkJozYmPrkCKLmVHeJco/i4U+xTqgXk3MKUIPntQ2ISS+u7vEDqBz/xxxB/RVlLn7jM1DKkvRjrIGUeHouTTExjHtR4Yhs0irjL9i9EI4jfOwHGJYxyWarVECSc7vg5X9enGPk9YTZBtmVim/UrvlJfLYM+G01GYHvCbnHMZbxVye9LLMW53gITsMjFuf7rwL2leQ7jhY3Eg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABLpecxF; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABLpecxF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf16L5NTLz3cZt
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 23:53:46 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 612EF62548;
	Tue,  1 Dec 2026 12:53:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02BF1F00893;
	Tue,  1 Dec 2026 12:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129623;
	bh=M5RMXvWjWnfF2TVR94eZ/s2hqkwk8TzHuv0akOyEpzw=;
	h=From:To:Cc:Subject:Date;
	b=ABLpecxFOSYr318g5zj22qYk05LVnrnpuv/gYOrn8gbNO5xYMEpoD2bW1cIhOX1VB
	 bVPt/Tlwi+KFUEjTdZq9o5hb8x0a/b0BTFeq+kXZHZH6/arC+3Ht2b7Y3uJInllcF7
	 21fIxNb746OFvUuI+tDLZPoO2mymABtoE1KX41Lo5o2o/xuw+T47KmpsWMKRDzYsye
	 IZg+3W6411YtYgL/gvKiRE6h0zw1nsWDv9YiVc0s9OD+uQEcosEp49H/6BWfwj2ij/
	 8rpcfRkecFOB7Iar4yKBLJ/P6L/HLhIJwTE0q/sQ4zJB7c/hTqC1Fe1AtlbFpWjx/9
	 I1h8JVvgYDDkA==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Mark A. Greer" <mgreer@mvista.com>,
	Paul Mackerras <paulus@ozlabs.org>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] powerpc/boot: Restore /chosen error check in of_console_open()
Date: Tue,  1 Dec 2026 13:52:57 +0100
Message-ID: <20261201125259.1590111-2-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=930; i=blum@kernel.org; h=from:subject; bh=vNcNahzjCKLwIx3DdahT/skK71zla4ZgrmNAZytJXu4=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNl8h7WtJCoMZncpirBxLzFZcX3X5f7JHU/r/Kza171qr /abEqfaUcrCIMbFICumyPJg1o8ZvqU1lZtMInbCzGFlAhnCwMUpABNZOIGR4UgHI/+xlErOW0J2 7vXy6btqAoxVk+z71Q96lzzgsV4/m+F/0UWXaf7LChI2cVkddv+sFx936/39BGumrCn/+XqX3WH lBAA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before the boot wrapper reorganization, the code checked if finddevice()
returned (void *)-1. The reorganization replaced that check with a NULL
check. Restore the (void *)-1 check so a failed lookup does not pass an
invalid handle to of_getprop().

Fixes: b2c5f61920ee ("[POWERPC] Start arch/powerpc/boot code reorganization")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/boot/ofconsole.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/boot/ofconsole.c b/arch/powerpc/boot/ofconsole.c
index 8eb0f1c452c5..6dbb0e46ed02 100644
--- a/arch/powerpc/boot/ofconsole.c
+++ b/arch/powerpc/boot/ofconsole.c
@@ -21,6 +21,7 @@ static int of_console_open(void)
 	void *devp;
 
 	if (((devp = of_finddevice("/chosen")) != NULL)
+	    && (devp != (void *)-1)
 	    && (of_getprop(devp, "stdout", &of_stdout_handle,
 			   sizeof(of_stdout_handle))
 		== sizeof(of_stdout_handle))) {

