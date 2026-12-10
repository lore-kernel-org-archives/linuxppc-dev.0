Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6FF606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtL2yFzw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZ4l3vlVz30WX;
	Fri, 11 Dec 2026 00:56:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796910999;
	cv=none; b=OBKCvIVGd07/uDRtymotQpFVFoFWhg6WYoyCJJu5kPIbvc+jzlh5Oecem55tTn67zFtiPhn+cvEN7iEDhOUo0m7JXf4LSsKplqi5EuRJoki7yPY4wNZnz6oLplnCFSLLQ59F2JzpXmtuF6QJD45Loj09Odww9G17tT4DytxQcELqBvz7cyozrQgYefrIIukzqocUlMVf89+1JvJ+X3g//tD713/4LKDUqkDHcDpl4ByXcpEmZCklG7Q7GNQDPWjNIVTm9D/wH/vaxWWjZNTcMFxKVxsE1bJxupsm9XCCjgqJTKwiWd8mRpyVUb/pvTzFdIke80VHmAzUPZr/CnJQjA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796910999; c=relaxed/relaxed;
	bh=f6HfDzBaIzvpJIj0YJeOABvm1WL/kU3IQVscAZpzR14=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MhG0Mz6w0W61yDOo37j6RpHS0YcvKl+R2Z/oer5eb5bEc0a4oHtbbc690o9czEzkew4bvAJympA1F1b6vJT45+wm0LS0XaZ6w6OVHWHo9qSiQlhpX5S+GcisytRwoETp8voL6ZjpyXDgUehmjSrr2GuwM3pjzxOuE/klt63uxwPtLIq96AwhAiMRzOsVcZWwfI0xXAIbgJep1ROUfH6XkprdVcGUtSCpjBTf3h20Zq7fW3C3PMQcrbJseOSw9z8UvgKv/2UXk1Ee7sDE0BgNcw9Bz9GJadSUfFz3JXQxfTE3VCf3DGBbzVnaqyGTsjW7XZtK4BsyiTkd1K4m/UHOQQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtL2yFzw; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtL2yFzw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZ4k6TVKz30Vs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 00:56:38 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0AC9061231;
	Thu, 10 Dec 2026 13:56:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85C911F00A04;
	Thu, 10 Dec 2026 13:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910996;
	bh=f6HfDzBaIzvpJIj0YJeOABvm1WL/kU3IQVscAZpzR14=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BtL2yFzwiG53w2LoB1hwtNwDIAFxTNHCFanUvZF7+vSiDEy4pHhw4PDNB6ndC128K
	 BVyL2wCl8hiCfgJA8zyY/WBcvTSFPaC+ofC/dkdRKyFQ8cz1fwU/J8V0YQGF+JzqDU
	 QHrHuf5VN2wtsiUHsLom90acdK0yrH19mK24CHjNBRvQHQGUOk6vd4g91DM0jiWCIr
	 32XL4NOAFj6CiZU9l9mOe7fB/G3s/cR5OUJB+De1B8KLHEBuVQr9KgzpiGQ5TrO64r
	 wni6tVN4xy9LKTSpBhdLNdI13GPR1z0qT6/H8V77ykkiklY5Vc7WLvZ8zepY0tEzNA
	 2MLE2N7e0AQgQ==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jyoti Gupta <jyoti@linux.ibm.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 07/11] powerpc/powermac: Ignore truncated PCI bus-range
Date: Thu, 10 Dec 2026 14:55:13 +0100
Message-ID: <20261210135505.4738-20-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=943; i=blum@kernel.org; h=from:subject; bh=mJXVm8aS5Z42ETC+0MjBYQJ140ZHF1zX9jl6ks/GBas=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNlS691za+N25ciLWRw8cyDhz2YLn2wnic1T0nes5ltzo G3O1My6jlIWBjEuBlkxRZYHs37M8C2tqdxkErETZg4rE8gQBi5OAZjIopmMDGd2Tzc9uuNufV1r U0JfWdY/H1OH7y9b1jsKVpnLCq86eZqRYU7TvIYnEYHnc/aFTSmYqlkgcIcluJGN+7nylA3MQtN r2AE=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pmac_add_bridge() reads both bus-range cells even after warning that the
property is too short. A truncated property can cause an out-of-bounds
read.

Clear bus_range if the length check fails so the host bridge uses the
default bus range.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/powerpc/platforms/powermac/pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/platforms/powermac/pci.c b/arch/powerpc/platforms/powermac/pci.c
index d71359b5331c..d4843b7434c9 100644
--- a/arch/powerpc/platforms/powermac/pci.c
+++ b/arch/powerpc/platforms/powermac/pci.c
@@ -788,6 +788,7 @@ static int __init pmac_add_bridge(struct device_node *dev)
 	if (bus_range == NULL || len < 2 * sizeof(int)) {
 		printk(KERN_WARNING "Can't get bus-range for %pOF, assume"
 		       " bus 0\n", dev);
+		bus_range = NULL;
 	}
 
 	hose = pcibios_alloc_controller(dev);

