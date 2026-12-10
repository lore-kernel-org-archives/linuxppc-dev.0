Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55038606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOhirk0V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ4b4gldz30gp;
	Fri, 11 Dec 2026 00:56:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910991;
	cv=none; b=aab2rWzXWRlm9x+xfTz+1czAe1JE/Vyb0zCD+cnEU53sdJEBg8Oo2WCqt44Q/LzGaafrEcZbOftMpIGJCo60MgsFwkQekpjPgy1U4Li8Zg9myaKhHeejNKeEIl+/6+4QFyt8J5HILYqrr2eh3jB0kktdKDQU1pufvXbPDcGlP7U7FCnPpcOkgJAyV/nRFJwNuhBxb9zbdHFdtj4ZiBy2qYWmeNDSQpxHhltSaEgLWWvHvPzC+KxSofAFDnbs8/sbEBJlKoKQEq7N1IFj+f/tfT1K2JMZ9HOgkuTzqTXEwPg0qPrxcZSPlK5MMY6ZlOfLMYhfU9RNRphQjXlFY0YLKg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910991; c=relaxed/relaxed;
	bh=JU6mG0n9Y8CtEwi6LJautjhymLzYkcXlCYCJiF6tsmg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=GxlXrkHoAzcYYHjXMkTGlTgups2U3LQPrsZDNxCCRgdWoBsgi6DqrKyncT+XJVnitnEAOGDB8YUk5aSm+jX6C95roZZejh4QStGMOuZhMQ5Y2cqI1PYwINxy5l/AD6KFuEF/xNGpvx88FDK82ZS77C2Ti343Hgz8j2xE0kaM2SLHtXDOErJUYNcxrSwRx9LjhC71nb9GkWoioZHT2exrzdZQRCxKyfK3EVt36evyPI6PhYO5faiNk9Rv1B59LR9P6Ax3r1LY+AAwY0kzRuDrvMD0sI2tzK9uNi5FTXvQqWp079IGKNQNvHGx0GApq4yWMU1J/mPiWCu9atn5VX05/w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOhirk0V; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOhirk0V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ4b0rRZz30Vs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:31 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 975754587C;
	Thu, 10 Dec 2026 13:56:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115DD1F00936;
	Thu, 10 Dec 2026 13:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910989;
	bh=JU6mG0n9Y8CtEwi6LJautjhymLzYkcXlCYCJiF6tsmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OOhirk0V6jT6TrAp/UF55U5RXrFQKn90s2v30ei4jelOOK6X/FnE+gOtGDMQ6Y7tb
	 MkMy7Ol6P7jeAvCCIRyFFmjV1IZ3dBsTxJXzn8wRTE4e2hnGebpK1AaezJHRV+2fVI
	 PR9+Gj5F6SHi48KhjuUyTNDz1efXDNcGqB9gRhPtBquyYNB/AAFV7FBI59qPvqRvvP
	 cpYD0wAOP9b9DtgCx1uKsOB59vzWwXNTyZ5qOq05VIriwX/C/Eu089WoEuDjL6WjyV
	 +420onVOiQq0GKUbwG3gH5yW7HNbc3UQFoFR75iiIk08oZIZaMxSHWhc9qlzXKrAbi
	 h0ysbT1uHo+3g==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Kumar Gala <galak@gate.crashing.org>,
	Paul Mackerras <paulus@ozlabs.org>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 06/11] powerpc/fsl_pci: Ignore truncated PCI bus-range in mpc83xx_add_bridge()
Date: Thu, 10 Dec 2026 14:55:12 +0100
Message-ID: <20261210135505.4738-19-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=939; i=blum@kernel.org; h=from:subject; bh=t2GCPf0REDvHPwhXGW04k9iLjOxdkCi7GFsjR6F1Izg=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlS651bdGIN1l3t71zzvG7nAs+GiILF8gzsrBtOTt6YX nN+Qpd6RykLgxgXg6yYIsuDWT9m+JbWVG4yidgJM4eVCWQIAxenAEzE34iRYa1K4Oy9b47PKDm5 R0F/4ZyJ76S14gz37mdcubfW/eNBWwZGhsl+LmZ5tdxRv1K2vGaZZPIio6LwvGr/vtvnVKNLL59 8wAwA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mpc83xx_add_bridge() reads both bus-range cells even after warning that
the property is too short. A truncated property can cause an
out-of-bounds read.

Clear bus_range if the length check fails so the host bridge uses the
default bus range.

Fixes: 7d13d21ae85f ("[PATCH] powerpc: Add MPC834x SYS board to arch/powerpc")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/sysdev/fsl_pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/sysdev/fsl_pci.c b/arch/powerpc/sysdev/fsl_pci.c
index 970c84fafbe0..ece5bf0fbef8 100644
--- a/arch/powerpc/sysdev/fsl_pci.c
+++ b/arch/powerpc/sysdev/fsl_pci.c
@@ -862,6 +862,7 @@ int __init mpc83xx_add_bridge(struct device_node *dev)
 	if (bus_range == NULL || len < 2 * sizeof(int)) {
 		printk(KERN_WARNING "Can't get bus-range for %pOF, assume"
 		       " bus 0\n", dev);
+		bus_range = NULL;
 	}
 
 	pci_add_flags(PCI_REASSIGN_ALL_BUS);

