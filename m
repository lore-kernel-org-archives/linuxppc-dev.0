Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EBF606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAEZTdcH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ4W5HBJz30Wh;
	Fri, 11 Dec 2026 00:56:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910987;
	cv=none; b=fgYjbAMTw+Vbihzs2B2FniBrw22O1tAFF5NvqMMGm/qyH7qRHEcMB4/HZVLzDOC320nZZcEN8NLWq3zqahKklq/llCFXgdJiwXzbNqa1scWpSxuZgWxusf0b+mcB34efKXis5jMia9ooH+QtVDMDbUKG3dl5hFZAq9pic41bapdKknibPsV9kh0ikDV8D29Yh46h1r8jjcKta7YKauGH2i/3Jt6N4vMP5vLu6malNyYxzE5kWu4D7PDpfsw23piv1+sfv+Ys1PLl9CInip7yZX/BboM2bmhCVYLtMaWZ4EagIAnAe80HDtK/pC4lJzJ2ZQGJOMv7qO0nN2c0hK7JMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910987; c=relaxed/relaxed;
	bh=NiNLPf/e/40J2qG/Su5uR4FOyPH7/tMLL84kM9sVbMs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=J2wbZKhKWjyQFdB3WDvBEFwd+7VfkqrVjS6rpPOtPztf8aLpuN8/R42MfQNMyZjnNnfYcy36PRTWO0ov3pqqPp6bPY01V2ZxD565CcIbdSuUiUpVjNXFoM094Vu2D8mAg3uokC1ZF6h2H+DUybth+xo8pNTU4xmIdHahuKc1MNSJvGpahMISd7sA5UTFX6dSlWrbb/URJ6Jd2HXlw4QM+O02ukiSnaeSFv355clMdL4HwrgPpi4/1Pd0ZwmqatGthogM8hGbwkPsSdoEJ742BV9bEUt5QlJlGcTqytAgduXZcr7BkyLsnSAKChMQje/grIwIJfFzexjYfbAFi4xb9A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAEZTdcH; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAEZTdcH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ4W1C7Qz30Vs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49D5062468;
	Thu, 10 Dec 2026 13:56:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E09EE1F0092B;
	Thu, 10 Dec 2026 13:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910985;
	bh=NiNLPf/e/40J2qG/Su5uR4FOyPH7/tMLL84kM9sVbMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kAEZTdcHxARG3905ycmT3z0VwGA6YObvCgB9g7ikMaWGvbS8bk4KyJdIKBd44P6a0
	 aR8nUXUa/x9DPMFVgMUBycJ9cCVlnZCfKrXLlBI8c9u/PvWMCojkhUFKftUHdV59/6
	 f7t5WeOknby8bPc2ke4KbYaotaO8zzvMKtIHoKrX5XuWLLg071mq9debtwflGdntRo
	 OyFeVRdL3DjSbOZpjKB3GIZCEzdTG6EgGVUu7EUbg7QsYKipvCeywAj5Refq2vWDWv
	 bePAd1uuE1M+X5l1VqJy9LxG3qjR/qFD3g22OFcsCw8kLkR/70G9yf03WYkBVAVoQP
	 6xk1s10odOstA==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Paul Mackerras <paulus@ozlabs.org>,
	Jon Loeliger <jdl@jdl.com>,
	Haiying Wang <Haiying.Wang@freescale.com>,
	Xianghua Xiao <x.xiao@freescale.com>,
	Wei Zhang <Wei.Zhang@freescale.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 05/11] powerpc/fsl_pci: Ignore truncated PCI bus-range in fsl_add_bridge()
Date: Thu, 10 Dec 2026 14:55:11 +0100
Message-ID: <20261210135505.4738-18-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210135505.4738-13-blum@kernel.org>
References: <20261210135505.4738-13-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1150; i=blum@kernel.org; h=from:subject; bh=naBkU3w1iQrv54jAmJkhabRKdBDJEkkKDv+43EGKDnY=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlS6x3V2x7aT/fr3fnp8+ya9xwbW1fqB0fs/XL/eOua9 3/NDpWv7ihlYRDjYpAVU2R5MOvHDN/SmspNJhE7YeawMoEMYeDiFICJHNVl+GesetcvwtAy8fSl ic/Y52/V2CxvLn1igs7j0/J6GZ+fB+xjZPhu+HK+24HZml9tPFee2bcwyV05MtfT+qj2yVcH+hw ZF7AAAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fsl_add_bridge() reads both bus-range cells even after warning that the
property is too short. A truncated property can cause an out-of-bounds
read.

Clear bus_range if the length check fails so the host bridge uses the
default bus range.

Fixes: b809b3e86f39 ("[POWERPC] Add mpc8641hpcn PCI/PCI-Express platform files.")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/sysdev/fsl_pci.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/sysdev/fsl_pci.c b/arch/powerpc/sysdev/fsl_pci.c
index 600f83cea1cd..970c84fafbe0 100644
--- a/arch/powerpc/sysdev/fsl_pci.c
+++ b/arch/powerpc/sysdev/fsl_pci.c
@@ -549,9 +549,11 @@ static int fsl_add_bridge(struct platform_device *pdev, int is_primary)
 
 	/* Get bus range if any */
 	bus_range = of_get_property(dev, "bus-range", &len);
-	if (bus_range == NULL || len < 2 * sizeof(int))
+	if (!bus_range || len < 2 * sizeof(*bus_range)) {
 		printk(KERN_WARNING "Can't get bus-range for %pOF, assume"
 			" bus 0\n", dev);
+		bus_range = NULL;
+	}
 
 	pci_add_flags(PCI_REASSIGN_ALL_BUS);
 	hose = pcibios_alloc_controller(dev);

